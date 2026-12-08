import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/decide_cubit.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/decide_sheet.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../staff_portal_fixtures.dart';
import 'staff_portal_fakes.dart';

/// Opens the sheet over a host page and records what it closed with.
Future<List<Object?>> _open(
  WidgetTester t,
  MockStaffPortalRepository repo,
  ApprovalItem item, {
  double textScale = 1,
  bool dark = false,
}) async {
  final closed = <Object?>[];
  final facts = TutorFacts.fromJson(staffPortalMap('tutor_facts'));
  await pumpPage(
    t,
    Builder(
      builder: (context) => GestureDetector(
        key: const ValueKey('open'),
        behavior: HitTestBehavior.opaque,
        onTap: () async => closed.add(
          await Navigator.of(context).push<bool>(
            PageRouteBuilder(
              pageBuilder: (_, _, _) => MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => DecideCubit(repo, item)),
                  BlocProvider(
                    create: (_) => ReadCubit<TutorFacts>(
                      cached: () async => null,
                      fetch: () async => res.ok(facts),
                    )..start().ignore(),
                  ),
                ],
                child: const DecideSheet(),
              ),
            ),
          ),
        ),
        child: const SizedBox.expand(),
      ),
    ),
    textScale: textScale,
    dark: dark,
  );
  await t.tap(find.byKey(const ValueKey('open')));
  await t.pumpAndSettle();
  return closed;
}

void main() {
  setUpAll(registerStaffPortalFallbacks);
  final inbox = ApprovalsInbox.fromJson(staffPortalMap('approvals_hoa'));
  ApprovalItem of(ApprovalKind k) => inbox.items.firstWhere((i) => i.kind == k);

  testWidgets('leave: what approving does, then approved and closed', (
    t,
  ) async {
    final repo = MockStaffPortalRepository();
    when(() => repo.decide(any(), any())).thenAnswer((_) async => res.ok(null));
    final closed = await _open(t, repo, of(ApprovalKind.leave));
    expect(find.text('Leave request'), findsOneWidget);
    expect(find.text('Noor Khan · 2026000016'), findsOneWidget);
    expect(find.textContaining('marked Excused (on leave)'), findsOneWidget);
    await t.scrollUntilVisible(
      find.text('Never shown to the family'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Never shown to the family'), findsOneWidget);
    await t.tap(find.text('Approve'));
    await t.pumpAndSettle();
    verify(
      () => repo.decide(
        of(ApprovalKind.leave),
        const ApprovalDecision(approve: true),
      ),
    ).called(1);
    expect(closed, [true]);
    await t.pump(const Duration(seconds: 4));
  });

  testWidgets('CRP appeal: the decision is written before it goes', (t) async {
    final repo = MockStaffPortalRepository();
    when(() => repo.decide(any(), any())).thenAnswer(
      (_) async =>
          res.fail(const Failure.validation(code: 'x', message: 'Full')),
    );
    await _open(t, repo, of(ApprovalKind.crpAppeal));
    expect(find.text('Uphold'), findsOneWidget);
    await t.tap(find.text("Don't uphold"));
    await t.pumpAndSettle();
    // Toasted where the buttons are, and under the field.
    expect(find.text('Write your decision before sending it.'), findsWidgets);
    verifyNever(() => repo.decide(any(), any()));
    await t.pump(const Duration(seconds: 4));
    await t.scrollUntilVisible(
      find.byType(EditableText),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await t.enterText(find.byType(EditableText), 'Grounds accepted');
    await t.tap(find.text('Uphold'));
    await t.pumpAndSettle();
    expect(find.text('Full'), findsWidgets); // the refusal, under the field
    await t.pump(const Duration(seconds: 4));
  });

  testWidgets('tutor: the figures beside it; 200% text in dark', (t) async {
    await _open(
      t,
      MockStaffPortalRepository(),
      of(ApprovalKind.tutor),
      textScale: 2,
      dark: true,
    );
    expect(find.text('Satisfactory'), findsOneWidget);
    expect(find.text('83%'), findsOneWidget);
    expectNoOverflow(t);
  });
}
