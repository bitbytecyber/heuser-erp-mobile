import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/leave/leave_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../features/student/student_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  final full = leaveFixture('leave');
  final empty = leaveFixture('leave_empty');
  final withdrawn = leaveRowFixture('leave_withdrawn');
  const offline = Failure.noConnection();
  LeaveBloc build() => LeaveBloc(
    repo,
    userId: 1,
    restrictionAfter: (f) => restrictionBehind(f, repo, userId: 1),
  );

  setUp(() => repo = _Repo());
  void cache(StudentLeave? l) =>
      when(() => repo.cachedLeave(userId: 1)).thenAnswer((_) async => l);
  void network(res.Result<StudentLeave> r) =>
      when(() => repo.fetchLeave(userId: 1)).thenAnswer((_) async => r);

  blocTest<LeaveBloc, LeaveState>(
    'cache, then fresh',
    setUp: () {
      cache(empty);
      network(res.ok(full));
    },
    build: build,
    act: (b) => b.add(const LeaveEvent.started()),
    expect: () => [
      LeaveState.ready(leave: empty, refreshing: true),
      LeaveState.ready(leave: full),
    ],
  );

  blocTest<LeaveBloc, LeaveState>(
    'no cache, failure: failure; retry: loading, then content',
    setUp: () {
      cache(null);
      network(res.fail(offline));
    },
    build: build,
    act: (b) async {
      b.add(const LeaveEvent.started());
      await b.stream.firstWhere((s) => s is LeaveFailed);
      network(res.ok(full));
      b.add(const LeaveEvent.refreshed());
    },
    expect: () => [
      const LeaveState.failure(offline),
      const LeaveState.loading(),
      LeaveState.ready(leave: full),
    ],
  );

  blocTest<LeaveBloc, LeaveState>(
    'a failed refresh keeps the content with the failure',
    setUp: () => network(res.fail(offline)),
    build: build,
    seed: () => LeaveState.ready(leave: full),
    act: (b) => b.add(const LeaveEvent.refreshed()),
    expect: () => [
      LeaveState.ready(leave: full, refreshing: true),
      LeaveState.ready(leave: full, failure: offline),
    ],
  );

  blocTest<LeaveBloc, LeaveState>(
    'a 403 with a Restriction: restricted',
    setUp: () {
      cache(null);
      network(res.fail(const Failure.forbidden()));
      when(() => repo.fetchHome(userId: 1)).thenAnswer(
        (_) async => res.ok<StudentHome>(homeFixture('home_restricted')),
      );
    },
    build: build,
    act: (b) => b.add(const LeaveEvent.started()),
    expect: () => [
      LeaveState.restricted(homeFixture('home_restricted').restriction!),
    ],
  );

  blocTest<LeaveBloc, LeaveState>(
    'withdraw: busy, the row withdrawn with a notice, then a re-read',
    setUp: () {
      when(() => repo.withdrawLeave(10))
          .thenAnswer((_) async => res.ok(withdrawn));
      network(res.ok(full));
    },
    build: build,
    seed: () => LeaveState.ready(leave: full),
    act: (b) => b.add(const LeaveEvent.withdrawRequested(10)),
    expect: () => [
      LeaveState.ready(leave: full, busyId: 10),
      isA<LeaveReady>()
          .having((s) => s.busyId, 'busyId', isNull)
          .having((s) => s.notice, 'notice', const LeaveNotice.withdrawn())
          .having((s) => s.noticeSeq, 'seq', 1),
      isA<LeaveReady>().having((s) => s.refreshing, 'refreshing', isTrue),
      isA<LeaveReady>()
          .having((s) => s.refreshing, 'refreshing', isFalse)
          .having((s) => s.leave, 'leave', full),
    ],
  );

  blocTest<LeaveBloc, LeaveState>(
    'withdraw refused (409 already_decided): the server text, then a re-read',
    setUp: () {
      when(() => repo.withdrawLeave(10)).thenAnswer(
        (_) async => res.fail(
          const Failure.conflict(
            message: 'This request has already been decided.',
          ),
        ),
      );
      network(res.ok(full));
    },
    build: build,
    seed: () => LeaveState.ready(leave: full),
    act: (b) => b.add(const LeaveEvent.withdrawRequested(10)),
    expect: () => [
      LeaveState.ready(leave: full, busyId: 10),
      const TypeMatcher<LeaveReady>()
          .having((s) => s.busyId, 'busyId', isNull)
          .having(
            (s) => s.notice,
            'notice',
            const LeaveNotice.failed(
              Failure.conflict(
                message: 'This request has already been decided.',
              ),
            ),
          ),
      isA<LeaveReady>().having((s) => s.refreshing, 'refreshing', isTrue),
      isA<LeaveReady>().having((s) => s.refreshing, 'refreshing', isFalse),
    ],
    verify: (_) => verify(() => repo.fetchLeave(userId: 1)).called(1),
  );

  blocTest<LeaveBloc, LeaveState>(
    'withdraw while nothing is shown does nothing',
    build: build,
    act: (b) => b.add(const LeaveEvent.withdrawRequested(10)),
    expect: () => <LeaveState>[],
  );

  blocTest<LeaveBloc, LeaveState>(
    'no restriction lookup (a Ward): a 403 is a plain failure',
    setUp: () {
      cache(null);
      network(res.fail(const Failure.forbidden()));
    },
    build: () => LeaveBloc(repo, userId: 1),
    act: (b) => b.add(const LeaveEvent.started()),
    expect: () => [const LeaveState.failure(Failure.forbidden())],
    verify: (_) => verifyNever(() => repo.fetchHome(userId: 1)),
  );
}
