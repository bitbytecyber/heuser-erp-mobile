import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/commitment_form_page.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_form_page.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../counselling_fixtures.dart';
import 'counselling_fakes.dart';

void main() {
  setUpAll(registerCounsellingFallbacks);
  late MockCounsellingRepository repo;
  setUp(() => repo = MockCounsellingRepository());
  DateTime clock() => DateTime(2026, 12, 2, 10);
  final logged = fixtureSession('session_logged');

  Future<void> form(
    WidgetTester t,
    Widget page,
    BlocProvider<dynamic> p, {
    double scale = 1,
  }) => pumpPage(
    t,
    MultiBlocProvider(providers: [p], child: page),
    textScale: scale,
  );

  group('SessionFormPage', () {
    SessionFormCubit log() => SessionFormCubit(
      repo,
      userId: 7,
      clock: clock,
      initial: SessionDraft(
        mode: SessionMode.log,
        student: 2266,
        studentLabel: 'Ahmed Abbasi',
        heldOn: DateTime(2026, 12, 2),
      ),
    );

    testWidgets('log: two separate notes, sent with the student note apart', (
      t,
    ) async {
      when(() => repo.create(any(), userId: any(named: 'userId')))
          .thenAnswer((_) async => res.ok(logged));
      final c = log();
      await form(
        t,
        SessionFormPage(clock: clock),
        BlocProvider<SessionFormCubit>.value(value: c),
      );
      expect(find.text('Student note'), findsOneWidget);
      expect(find.text('Private note'), findsOneWidget);
      await t.enterText(find.byKey(const ValueKey('student-note')), 'Read');
      await t.enterText(find.byKey(const ValueKey('private-note')), 'Worried');
      await t.tap(find.text('Log the session'));
      await t.pumpAndSettle();
      final sent =
          verify(() => repo.create(captureAny(), userId: 7)).captured.single
              as SessionDraft;
      expect((sent.studentNote, sent.privateNote), ('Read', 'Worried'));
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('Wellness hides both notes; a refusal shows under the fields', (
      t,
    ) async {
      when(() => repo.create(any(), userId: any(named: 'userId'))).thenAnswer(
        (_) async => res.fail(
          const Failure.forbidden(message: 'Only the student’s counsellor'),
        ),
      );
      await form(
        t,
        SessionFormPage(clock: clock),
        BlocProvider<SessionFormCubit>.value(value: log()),
      );
      await t.tap(find.text('Wellness'));
      await t.pumpAndSettle();
      expect(find.text('Private note'), findsNothing);
      expect(find.textContaining('keeps no notes'), findsOneWidget);
      await t.tap(find.text('Log the session'));
      await t.pumpAndSettle();
      expect(find.text('Only the student’s counsellor'), findsWidgets);
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('propose: pick a time and see the clash; hold; 200% text', (
      t,
    ) async {
      final c = SessionFormCubit(
        repo,
        userId: 7,
        clock: clock,
        initial: const SessionDraft(
          mode: SessionMode.propose,
          student: 1495,
          studentLabel: 'Yahya Memon',
        ),
      );
      await form(
        t,
        SessionFormPage(clock: clock),
        BlocProvider<SessionFormCubit>.value(value: c),
      );
      expect(find.text('Propose a session'), findsOneWidget);
      await t.scrollUntilVisible(
        find.textContaining('check them against'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('check them against'), findsOneWidget);
      await pumpPage(t, const SizedBox());
      await form(
        t,
        SessionFormPage(clock: clock),
        BlocProvider<SessionFormCubit>.value(
          value: SessionFormCubit(
            repo,
            userId: 7,
            session: 60,
            initial: const SessionDraft(mode: SessionMode.hold),
          ),
        ),
        scale: 2,
      );
      expect(find.text('Mark held'), findsWidgets);
      expectNoOverflow(t);
    });
  });

  testWidgets('CommitmentFormPage: what, by when, if not; problems first', (
    t,
  ) async {
    when(() => repo.commit(any(), any()))
        .thenAnswer((_) async => res.ok(logged));
    await form(
      t,
      CommitmentFormPage(clock: clock),
      BlocProvider<CommitmentFormCubit>(
        create: (_) => CommitmentFormCubit(repo, session: 65, clock: clock),
      ),
    );
    await t.tap(find.text('Add a commitment').last);
    await t.pumpAndSettle();
    expect(find.text('Say what the student will do.'), findsOneWidget);
    expect(find.text('Choose a day from today on.'), findsOneWidget);
    verifyNever(() => repo.commit(any(), any()));
    await form(
      t,
      CommitmentFormPage(clock: clock),
      BlocProvider<CommitmentFormCubit>(
        create: (_) => CommitmentFormCubit(repo, session: 65, clock: clock),
      ),
      scale: 2,
    );
    expectNoOverflow(t);
  });
}
