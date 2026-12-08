import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_join_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements PeerRepository;

class _Student extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  late _Student student;
  final full = peerFixture('peer_learning');
  final blocked = peerFixture('peer_learning_blocked');
  final row = peerClassFixture('peer_class_joined');
  final approval = TutorApprovalRow.fromJson(
    fixtureJson('peer_offer_accepted')! as Map<String, dynamic>,
  );
  const offline = Failure.noConnection();
  const refused = Failure.validation(code: 'x', message: 'Refused.');
  PeerBloc build() => PeerBloc(repo, student, userId: 1);

  setUpAll(() => registerFallbackValue(ClassAction.join));

  setUp(() {
    repo = _Repo();
    student = _Student();
    when(() => repo.fetch(userId: 1)).thenAnswer((_) async => res.ok(full));
  });

  blocTest<PeerBloc, PeerState>(
    'cache, then fresh',
    setUp: () =>
        when(() => repo.cached(userId: 1)).thenAnswer((_) async => blocked),
    build: build,
    act: (b) => b.add(const PeerEvent.started()),
    expect: () => [
      PeerState.ready(peer: blocked, refreshing: true),
      PeerState.ready(peer: full),
    ],
  );

  blocTest<PeerBloc, PeerState>(
    'no cache, failure; a failed refresh keeps the content',
    setUp: () {
      when(() => repo.cached(userId: 1)).thenAnswer((_) async => null);
      when(() => repo.fetch(userId: 1))
          .thenAnswer((_) async => res.fail(offline));
    },
    build: build,
    act: (b) async {
      b.add(const PeerEvent.started());
      await b.stream.firstWhere((s) => s is PeerFailed);
      when(() => repo.fetch(userId: 1)).thenAnswer((_) async => res.ok(full));
      b.add(const PeerEvent.refreshed());
      await b.stream.firstWhere((s) => s is PeerReady);
      when(() => repo.fetch(userId: 1))
          .thenAnswer((_) async => res.fail(offline));
      b.add(const PeerEvent.refreshed());
    },
    expect: () => [
      const PeerState.failure(offline),
      const PeerState.loading(),
      PeerState.ready(peer: full),
      PeerState.ready(peer: full, refreshing: true),
      PeerState.ready(peer: full, failure: offline),
    ],
  );

  blocTest<PeerBloc, PeerState>(
    'a 403 with a Restriction: restricted',
    setUp: () {
      when(() => repo.cached(userId: 1)).thenAnswer((_) async => null);
      when(() => repo.fetch(userId: 1))
          .thenAnswer((_) async => res.fail(const Failure.forbidden()));
      when(() => student.fetchHome(userId: 1)).thenAnswer(
        (_) async => res.ok<StudentHome>(homeFixture('home_restricted')),
      );
    },
    build: build,
    act: (b) => b.add(const PeerEvent.started()),
    expect: () => [
      PeerState.restricted(homeFixture('home_restricted').restriction!),
    ],
  );

  // Every action: busy key, a "done" notice, then a re-read.
  final actions = <(String, PeerEvent, String, PeerDone, void Function())>[
    (
      'leave a class',
      const PeerEvent.leaveClass(8),
      'class:8',
      PeerDone.leftClass,
      () =>
          when(() => repo.actOnClass(8, ClassAction.leave))
              .thenAnswer((_) async => res.ok(row)),
    ),
    (
      'apply',
      const PeerEvent.apply(1, 'note'),
      'apply',
      PeerDone.applied,
      () =>
          when(() => repo.apply(1, 'note'))
              .thenAnswer((_) async => res.ok(approval)),
    ),
    (
      'accept an offer',
      const PeerEvent.approvalAction(18, ApprovalAction.accept),
      'approval:18',
      PeerDone.accepted,
      () =>
          when(() => repo.actOnApproval(18, ApprovalAction.accept))
              .thenAnswer((_) async => res.ok(approval)),
    ),
    (
      'decline an offer',
      const PeerEvent.approvalAction(18, ApprovalAction.decline),
      'approval:18',
      PeerDone.declined,
      () =>
          when(() => repo.actOnApproval(18, ApprovalAction.decline))
              .thenAnswer((_) async => res.ok(approval)),
    ),
    (
      'withdraw',
      const PeerEvent.approvalAction(18, ApprovalAction.withdraw),
      'approval:18',
      PeerDone.withdrawn,
      () =>
          when(() => repo.actOnApproval(18, ApprovalAction.withdraw))
              .thenAnswer((_) async => res.ok(approval)),
    ),
    (
      'edit a class',
      const PeerEvent.editClass(7, title: 'T'),
      'class:7',
      PeerDone.edited,
      () =>
          when(() => repo.editClass(7, title: 'T'))
              .thenAnswer((_) async => res.ok(row)),
    ),
    (
      'cancel a class',
      const PeerEvent.cancelClass(7, 'Ill.'),
      'class:7',
      PeerDone.classCancelled,
      () =>
          when(() => repo.actOnClass(7, ClassAction.cancel, reason: 'Ill.'))
              .thenAnswer((_) async => res.ok(row)),
    ),
    (
      'cancel a session',
      const PeerEvent.cancelSession(18738, 'Mocks.'),
      'session:18738',
      PeerDone.sessionCancelled,
      () => when(() => repo.cancelSession(18738, 'Mocks.')).thenAnswer(
        (_) async =>
            res.ok(const PeerSessionRow(id: 18738, date: '2026-12-03')),
      ),
    ),
  ];
  for (final (name, event, key, done, stub) in actions) {
    blocTest<PeerBloc, PeerState>(
      '$name: busy, a notice, then a re-read',
      setUp: stub,
      build: build,
      seed: () => PeerState.ready(peer: full),
      act: (b) => b.add(event),
      expect: () => [
        PeerState.ready(peer: full, busyKey: key),
        PeerState.ready(
          peer: full,
          notice: PeerNotice.done(done),
          noticeSeq: 1,
        ),
        isA<PeerReady>().having((s) => s.refreshing, 'refreshing', isTrue),
        isA<PeerReady>().having((s) => s.refreshing, 'refreshing', isFalse),
      ],
    );
  }

  blocTest<PeerBloc, PeerState>(
    'a refused action: the server text as a notice',
    setUp: () =>
        when(() => repo.apply(1, ''))
            .thenAnswer((_) async => res.fail(refused)),
    build: build,
    seed: () => PeerState.ready(peer: full),
    act: (b) => b.add(const PeerEvent.apply(1, '')),
    skip: 1,
    expect: () => [
      PeerState.ready(
        peer: full,
        notice: const PeerNotice.failed(refused),
        noticeSeq: 1,
      ),
      isA<PeerReady>(),
      isA<PeerReady>(),
    ],
  );

  blocTest<PeerBloc, PeerState>(
    'an action with nothing shown does nothing',
    build: build,
    act: (b) => b.add(const PeerEvent.leaveClass(1)),
    expect: () => <PeerState>[],
  );

  group('PeerJoinCubit', () {
    const okCheck = PeerCheck();
    final blockedCheck = PeerCheck.fromJson(
      fixtureJson('peer_check_blocked')! as Map<String, dynamic>,
    );

    blocTest<PeerJoinCubit, PeerJoinState>(
      'no blocks: check, then join',
      setUp: () {
        when(() => repo.check(8)).thenAnswer((_) async => res.ok(okCheck));
        when(() => repo.actOnClass(8, ClassAction.join))
            .thenAnswer((_) async => res.ok(row));
      },
      build: () => PeerJoinCubit(repo, 8),
      act: (c) async {
        await c.check();
        await c.join();
      },
      expect: () => [
        const PeerJoinState.checking(),
        const PeerJoinState.checked(okCheck),
        const PeerJoinState.checked(okCheck, joining: true),
        PeerJoinState.joined(row),
      ],
    );

    blocTest<PeerJoinCubit, PeerJoinState>(
      'a block: no join is possible',
      setUp: () =>
          when(() => repo.check(9))
              .thenAnswer((_) async => res.ok(blockedCheck)),
      build: () => PeerJoinCubit(repo, 9),
      act: (c) async {
        await c.check();
        await c.join();
      },
      expect: () => [
        const PeerJoinState.checking(),
        PeerJoinState.checked(blockedCheck),
      ],
      verify: (_) => verifyNever(() => repo.actOnClass(any(), any())),
    );

    blocTest<PeerJoinCubit, PeerJoinState>(
      'a failed check, then a refused join',
      setUp: () {
        when(() => repo.check(10)).thenAnswer((_) async => res.fail(offline));
        when(() => repo.actOnClass(10, ClassAction.join))
            .thenAnswer((_) async => res.fail(refused));
      },
      build: () => PeerJoinCubit(repo, 10),
      seed: () => const PeerJoinState.checked(okCheck),
      act: (c) async {
        await c.join();
        await c.check();
      },
      expect: () => [
        const PeerJoinState.checked(okCheck, joining: true),
        const PeerJoinState.checked(okCheck, failure: refused),
        const PeerJoinState.checking(),
        const PeerJoinState.checkFailed(offline),
      ],
    );
  });
}
