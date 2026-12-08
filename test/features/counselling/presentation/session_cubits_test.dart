import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/session_check.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../counselling_fixtures.dart';
import 'counselling_fakes.dart';

void main() {
  setUpAll(registerCounsellingFallbacks);
  late MockCounsellingRepository repo;
  setUp(() => repo = MockCounsellingRepository());
  final session = fixtureSession('session_logged');
  const refused = Failure.conflict(
    message: 'Only a proposed session can be cancelled.',
  );
  DateTime clock() => DateTime(2026, 12, 2, 10);

  group('SessionActions', () {
    test('each action returns the session; a refusal is the failure', () async {
      when(() => repo.miss(any())).thenAnswer((_) async => res.ok(session));
      when(() => repo.cancel(any(), any()))
          .thenAnswer((_) async => res.fail(refused));
      when(() => repo.closeCommitment(any(), any(), any()))
          .thenAnswer((_) async => res.ok(session));
      when(
        () => repo.share(
          any(),
          departments: any(named: 'departments'),
          users: any(named: 'users'),
        ),
      ).thenAnswer((_) async => res.ok(session));
      when(() => repo.unshare(any(), any()))
          .thenAnswer((_) async => res.ok(session));
      final a = SessionActions(repo);
      expect(await a.miss(60), isTrue);
      expect(a.state.result, session);
      expect(await a.cancel(60, 'Ill'), isFalse);
      expect(a.state.failure, refused);
      expect(await a.closeCommitment(11, 'kept', ''), isTrue);
      expect(await a.share(65, users: [5]), isTrue);
      expect(await a.unshare(65, 2), isTrue);
      expect(a.state.done, 4);
    });
  });

  group('SessionFormCubit', () {
    test('a log sends once through create', () async {
      when(() => repo.create(any(), userId: any(named: 'userId')))
          .thenAnswer((_) async => res.ok(session));
      final c = SessionFormCubit(
        repo,
        userId: 7,
        clock: clock,
        initial: SessionDraft(
          mode: SessionMode.log,
          student: 2266,
          heldOn: DateTime(2026, 12, 2),
        ),
      );
      await c.submit();
      expect(c.state.done, session);
      verify(() => repo.create(any(), userId: 7)).called(1);
      await c.close();
    });

    test('mark held goes to hold; a failure keeps the draft', () async {
      when(() => repo.hold(any(), any()))
          .thenAnswer((_) async => res.fail(refused));
      final c = SessionFormCubit(
        repo,
        userId: 7,
        session: 60,
        clock: clock,
        initial: const SessionDraft(mode: SessionMode.hold, studentNote: 'n'),
      );
      await c.submit();
      expect(
        (c.state.failure, c.state.done, c.state.draft.studentNote),
        (refused, null, 'n'),
      );
      verify(() => repo.hold(60, any())).called(1);
      await c.close();
    });

    test('an invalid draft is not sent and shows its problems', () async {
      final c = SessionFormCubit(
        repo,
        userId: 7,
        clock: clock,
        initial: const SessionDraft(mode: SessionMode.log),
      );
      await c.submit();
      expect(c.state.checked, isTrue);
      verifyNever(() => repo.create(any(), userId: any(named: 'userId')));
      await c.close();
    });

    test(
      'the time check runs for a full proposal only, and reports a failure',
      () async {
        when(
          () => repo.check(any(), any(), any(), userId: any(named: 'userId')),
        ).thenAnswer(
          (_) async => res.ok(
            const SessionCheck(classes: [ClashClass(subject: 'Physics')]),
          ),
        );
        final c = SessionFormCubit(
          repo,
          userId: 7,
          clock: clock,
          initial: const SessionDraft(mode: SessionMode.propose, student: 1495),
        );
        await c.recheck();
        expect(c.check.state, isNull);
        c.edit(
          (d) => d.copyWith(day: DateTime(2026, 12, 3), hour: 9, minute: 0),
        );
        await c.recheck();
        expect(
          (c.check.state! as ReadReady<SessionCheck>)
              .value
              .classes
              .single
              .subject,
          'Physics',
        );
        verify(() => repo.check(1495, DateTime(2026, 12, 3, 9), 30, userId: 7))
            .called(1);
        when(
          () => repo.check(any(), any(), any(), userId: any(named: 'userId')),
        ).thenAnswer((_) async => res.fail(const Failure.noConnection()));
        await c.recheck();
        expect(c.check.state, isA<ReadFailed<SessionCheck>>());
        await c.close();
        expect(c.check.isClosed, isTrue);
      },
    );
  });

  test('CommitmentFormCubit sends to the session', () async {
    when(() => repo.commit(any(), any()))
        .thenAnswer((_) async => res.ok(session));
    final c = CommitmentFormCubit(repo, session: 65, clock: clock)
      ..edit(
        (d) => d.copyWith(
          what: 'w',
          consequence: 'c',
          dueOn: DateTime(2026, 12, 9),
        ),
      );
    await c.submit();
    expect(c.state.done, session);
    verify(() => repo.commit(65, any())).called(1);
  });

  test(
    'FreezeFormCubit turns the new id into the freeze; a refusal stays',
    () async {
      when(() => repo.freeze(any(), any(), userId: any(named: 'userId')))
          .thenAnswer((_) async => res.ok(3));
      final c =
          FreezeFormCubit(
            repo,
            student: 2266,
            userId: 7,
            clock: () => DateTime.utc(2026, 12, 2, 11),
          )..edit(
            (d) =>
                d.copyWith(reason: ' Calls ', reviewOn: DateTime(2026, 12, 9)),
          );
      await c.submit();
      expect(
        c.state.done,
        const FreezeMark(
          id: 3,
          reason: 'Calls',
          reviewOn: '2026-12-09',
          since: '2026-12-02T11:00:00.000Z',
        ),
      );
      when(() => repo.freeze(any(), any(), userId: any(named: 'userId')))
          .thenAnswer(
            (_) async =>
                res.fail(const Failure.conflict(message: 'already frozen')),
          );
      final d = FreezeFormCubit(repo, student: 2266, userId: 7)
        ..edit((x) => x.copyWith(reason: 'r'));
      await d.submit();
      expect(d.state.failure, isA<Conflict>());
    },
  );

  test('RecommendFormCubit sends probation or suspension', () async {
    when(() => repo.recommend(any(), any(), userId: any(named: 'userId')))
        .thenAnswer((_) async => res.ok(const Recommendation(id: 2)));
    final c = RecommendFormCubit(repo, student: 2266, userId: 7);
    await c.submit();
    expect(c.state.checked, isTrue);
    c.edit((d) => d.copyWith(reason: 'Three sessions, no change'));
    await c.submit();
    expect(c.state.done!.id, 2);
    verify(
      () => repo.recommend(
        2266,
        const RecommendDraft(reason: 'Three sessions, no change'),
        userId: 7,
      ),
    ).called(1);
  });
}
