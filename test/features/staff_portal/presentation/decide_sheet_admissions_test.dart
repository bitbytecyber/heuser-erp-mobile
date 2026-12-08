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

/// Opens the sheet on [item] over a host page; records what it closed with.
Future<List<Object?>> _open(
  WidgetTester t,
  MockStaffPortalRepository repo,
  ApprovalItem item, {
  double textScale = 1,
  bool dark = false,
}) async {
  final closed = <Object?>[];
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
                      fetch: () async => res.ok(const TutorFacts()),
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

Future<void> _scrollTo(WidgetTester t, Finder f) =>
    t.scrollUntilVisible(f, 200, scrollable: find.byType(Scrollable).first);

void main() {
  setUpAll(registerStaffPortalFallbacks);
  final inbox = ApprovalsInbox.fromJson(staffPortalMap('approvals_hoa_offers'));
  ApprovalItem of(ApprovalKind k, {bool held = false}) =>
      inbox.items.firstWhere((i) => i.kind == k && i.held == held);

  testWidgets('offer: the figures, then approved and closed', (t) async {
    final repo = MockStaffPortalRepository();
    when(() => repo.decide(any(), any())).thenAnswer((_) async => res.ok(null));
    final offer = of(ApprovalKind.admOffer);
    final closed = await _open(t, repo, offer);
    expect(find.text('Admissions offer'), findsOneWidget);
    expect(find.text('Applicant'), findsOneWidget);
    expect(find.text('In scholarships'), findsOneWidget);
    expect(find.text('65%'), findsOneWidget);
    expect(find.text('25% · A* in Physics and Maths'), findsOneWidget);
    await _scrollTo(t, find.text('Due now'));
    expect(find.text('Due now'), findsOneWidget);
    await _scrollTo(t, find.text('No deadline'));
    expect(find.textContaining('edit the offer on the web'), findsOneWidget);
    expect(find.text('Hold'), findsOneWidget);
    await t.tap(find.text('Approve'));
    await t.pumpAndSettle();
    verify(() => repo.decide(offer, const ApprovalDecision(approve: true)))
        .called(1);
    expect(closed, [true]);
    await t.pump(const Duration(seconds: 4));
  });

  testWidgets('offer: holding asks for the reason first', (t) async {
    final repo = MockStaffPortalRepository();
    when(() => repo.decide(any(), any())).thenAnswer((_) async => res.ok(null));
    final offer = of(ApprovalKind.admOffer);
    await _open(t, repo, offer);
    await t.tap(find.text('Hold'));
    await t.pumpAndSettle();
    expect(find.text("Say why you're holding the offer."), findsWidgets);
    verifyNever(() => repo.decide(any(), any()));
    await t.pump(const Duration(seconds: 4));
    await _scrollTo(t, find.byType(EditableText));
    await t.enterText(find.byType(EditableText), 'Check the slip');
    await t.tap(find.text('Hold'));
    await t.pumpAndSettle();
    verify(
      () => repo.decide(
        offer,
        const ApprovalDecision(approve: false, note: 'Check the slip'),
      ),
    ).called(1);
    expect(find.text('Offer on hold'), findsOneWidget);
    await t.pump(const Duration(seconds: 4));
  });

  testWidgets('a held offer: its reason shown, approve only', (t) async {
    await _open(
      t,
      MockStaffPortalRepository(),
      of(ApprovalKind.admOffer, held: true),
    );
    expect(find.text('You put it on hold'), findsOneWidget);
    expect(find.text('Check the Physics result slip first'), findsOneWidget);
    expect(find.text('Approve'), findsOneWidget);
    expect(find.text('Hold'), findsNothing);
    expect(find.text('If you hold it'), findsNothing);
  });

  testWidgets('rejection: confirm or overturn; a refusal inline', (t) async {
    final repo = MockStaffPortalRepository();
    when(() => repo.decide(any(), any())).thenAnswer(
      (_) async => res.fail(
        const Failure.validation(
          code: 'nothing_proposed',
          message: 'No rejection is waiting for a decision.',
        ),
      ),
    );
    final rejection = of(ApprovalKind.admRejection);
    await _open(t, repo, rejection);
    expect(find.text('Proposed rejection'), findsOneWidget);
    expect(find.text('Grades well below the line.'), findsOneWidget);
    expect(find.text('Confirm rejection'), findsOneWidget);
    await t.tap(find.text('Overturn'));
    await t.pumpAndSettle();
    verify(() => repo.decide(rejection, const ApprovalDecision(approve: false)))
        .called(1);
    expect(find.text('No rejection is waiting for a decision.'), findsWidgets);
    await t.pump(const Duration(seconds: 4));
  });

  testWidgets('plan and interviewer read; 200% text in dark', (t) async {
    await _open(
      t,
      MockStaffPortalRepository(),
      of(ApprovalKind.admPlan),
      textScale: 2,
      dark: true,
    );
    expect(find.text('Half and half'), findsOneWidget);
    expectNoOverflow(t);
  });

  testWidgets('interviewer request: who and what they said', (t) async {
    await _open(
      t,
      MockStaffPortalRepository(),
      of(ApprovalKind.admInterviewer),
    );
    expect(find.text('Interviewer request'), findsOneWidget);
    expect(find.text('Staff member'), findsOneWidget);
    expect(find.text('teacher0@college.test'), findsOneWidget);
    expect(find.text('I teach Physics and can take Tuesdays.'), findsOneWidget);
    expect(find.text('Decline'), findsOneWidget);
  });
}
