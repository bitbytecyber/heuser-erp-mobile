import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/counselling/counselling_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  final full = counsellingFixture('counselling');
  final empty = counsellingFixture('counselling_empty');
  final awaiting = full.commitments.firstWhere(
    (c) => c.status == CommitmentStatus.awaiting,
  );
  const offline = Failure.noConnection();
  const late = Failure.conflict(
    message: 'The time to answer has passed; your counsellor will be in touch.',
  );
  CounsellingBloc build() => CounsellingBloc(repo, userId: 1);

  setUp(() => repo = _Repo());
  void cache(StudentCounselling? c) =>
      when(() => repo.cachedCounselling(userId: 1)).thenAnswer((_) async => c);
  void network(res.Result<StudentCounselling> r) =>
      when(() => repo.fetchCounselling(userId: 1)).thenAnswer((_) async => r);

  blocTest<CounsellingBloc, CounsellingState>(
    'cache, then fresh',
    setUp: () {
      cache(empty);
      network(res.ok(full));
    },
    build: build,
    act: (b) => b.add(const CounsellingEvent.started()),
    expect: () => [
      CounsellingState.ready(counselling: empty, refreshing: true),
      CounsellingState.ready(counselling: full),
    ],
  );

  blocTest<CounsellingBloc, CounsellingState>(
    'no cache, failure: failure; retry: loading, then content',
    setUp: () {
      cache(null);
      network(res.fail(offline));
    },
    build: build,
    act: (b) async {
      b.add(const CounsellingEvent.started());
      await b.stream.firstWhere((s) => s is CounsellingFailed);
      network(res.ok(full));
      b.add(const CounsellingEvent.refreshed());
    },
    expect: () => [
      const CounsellingState.failure(offline),
      const CounsellingState.loading(),
      CounsellingState.ready(counselling: full),
    ],
  );

  blocTest<CounsellingBloc, CounsellingState>(
    'a failed refresh keeps the content with the failure',
    setUp: () => network(res.fail(offline)),
    build: build,
    seed: () => CounsellingState.ready(counselling: full),
    act: (b) => b.add(const CounsellingEvent.refreshed()),
    expect: () => [
      CounsellingState.ready(counselling: full, refreshing: true),
      CounsellingState.ready(counselling: full, failure: offline),
    ],
  );

  blocTest<CounsellingBloc, CounsellingState>(
    'a 403 with a Restriction: restricted',
    setUp: () {
      cache(null);
      network(res.fail(const Failure.forbidden()));
      when(() => repo.fetchHome(userId: 1)).thenAnswer(
        (_) async => res.ok<StudentHome>(homeFixture('home_restricted')),
      );
    },
    build: build,
    act: (b) => b.add(const CounsellingEvent.started()),
    expect: () => [
      CounsellingState.restricted(homeFixture('home_restricted').restriction!),
    ],
  );

  blocTest<CounsellingBloc, CounsellingState>(
    'accept: busy, then the answered row and a notice',
    setUp: () => when(() => repo.answerCommitment(awaiting.id, accept: true))
        .thenAnswer(
          (_) async =>
              res.ok(awaiting.copyWith(status: CommitmentStatus.accepted)),
        ),
    build: build,
    seed: () => CounsellingState.ready(counselling: full),
    act: (b) => b.add(CounsellingEvent.answered(awaiting.id, accept: true)),
    expect: () => [
      CounsellingState.ready(counselling: full, busyId: awaiting.id),
      isA<CounsellingReady>()
          .having((s) => s.busyId, 'busy', isNull)
          .having(
            (s) => s.counselling.commitments
                .firstWhere((c) => c.id == awaiting.id)
                .status,
            'status',
            CommitmentStatus.accepted,
          )
          .having(
            (s) => s.notice,
            'notice',
            const CounsellingNotice.answered(accepted: true),
          ),
    ],
  );

  blocTest<CounsellingBloc, CounsellingState>(
    'reject sends the reason; too late: a failure notice and a re-read',
    setUp: () {
      when(
        () => repo.answerCommitment(
          awaiting.id,
          accept: false,
          reason: 'Clashes with my exams.',
        ),
      ).thenAnswer((_) async => res.fail(late));
      network(res.ok(full));
    },
    build: build,
    seed: () => CounsellingState.ready(counselling: full),
    act: (b) => b.add(
      CounsellingEvent.answered(
        awaiting.id,
        accept: false,
        reason: 'Clashes with my exams.',
      ),
    ),
    expect: () => [
      CounsellingState.ready(counselling: full, busyId: awaiting.id),
      isA<CounsellingReady>().having(
        (s) => s.notice,
        'notice',
        const CounsellingNotice.failed(late),
      ),
      isA<CounsellingReady>().having((s) => s.refreshing, 'refreshing', isTrue),
      isA<CounsellingReady>().having(
        (s) => s.refreshing,
        'refreshing',
        isFalse,
      ),
    ],
  );

  blocTest<CounsellingBloc, CounsellingState>(
    'an answer while nothing is shown does nothing',
    build: build,
    act: (b) => b.add(const CounsellingEvent.answered(1, accept: true)),
    expect: () => <CounsellingState>[],
  );
}
