import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/crp/crp_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/crp/crp_join_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements CrpRepository;

class _Student extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  late _Student student;
  final full = crpFixture('crp');
  final empty = crpFixture('crp_none_mine');
  const offline = Failure.noConnection();
  const late = Failure.validation(
    code: 'too_late',
    message: "The group's second class has been held.",
  );
  CrpBloc build() => CrpBloc(repo, student, userId: 1);

  setUp(() {
    repo = _Repo();
    student = _Student();
  });
  void cache(StudentCrp? c) =>
      when(() => repo.cached(userId: 1)).thenAnswer((_) async => c);
  void network(res.Result<StudentCrp> r) =>
      when(() => repo.fetch(userId: 1)).thenAnswer((_) async => r);

  group('CrpBloc', () {
    blocTest<CrpBloc, CrpState>(
      'cache, then fresh',
      setUp: () {
        cache(empty);
        network(res.ok(full));
      },
      build: build,
      act: (b) => b.add(const CrpEvent.started()),
      expect: () => [
        CrpState.ready(crp: empty, refreshing: true),
        CrpState.ready(crp: full),
      ],
    );

    blocTest<CrpBloc, CrpState>(
      'no cache, failure; retry: loading, then content',
      setUp: () {
        cache(null);
        network(res.fail(offline));
      },
      build: build,
      act: (b) async {
        b.add(const CrpEvent.started());
        await b.stream.firstWhere((s) => s is CrpFailed);
        network(res.ok(full));
        b.add(const CrpEvent.refreshed());
      },
      expect: () => [
        const CrpState.failure(offline),
        const CrpState.loading(),
        CrpState.ready(crp: full),
      ],
    );

    blocTest<CrpBloc, CrpState>(
      'a failed refresh keeps the content',
      setUp: () => network(res.fail(offline)),
      build: build,
      seed: () => CrpState.ready(crp: full),
      act: (b) => b.add(const CrpEvent.refreshed()),
      expect: () => [
        CrpState.ready(crp: full, refreshing: true),
        CrpState.ready(crp: full, failure: offline),
      ],
    );

    blocTest<CrpBloc, CrpState>(
      'a 403 with a Restriction (a CRP Head block among others): restricted',
      setUp: () {
        cache(null);
        network(res.fail(const Failure.forbidden()));
        when(() => student.fetchHome(userId: 1)).thenAnswer(
          (_) async => res.ok<StudentHome>(homeFixture('home_restricted')),
        );
      },
      build: build,
      act: (b) => b.add(const CrpEvent.started()),
      expect: () => [
        CrpState.restricted(homeFixture('home_restricted').restriction!),
      ],
    );

    blocTest<CrpBloc, CrpState>(
      'leave: busy, a notice with the CRP name, then a re-read',
      setUp: () {
        when(() => repo.leave(17)).thenAnswer(
          (_) async => res.ok(
            const CrpPlace(
              id: 17,
              crpName: 'Media & journalism',
              status: 'left',
            ),
          ),
        );
        network(res.ok(empty));
      },
      build: build,
      seed: () => CrpState.ready(crp: full),
      act: (b) => b.add(const CrpEvent.leaveRequested(17)),
      expect: () => [
        CrpState.ready(crp: full, busyKey: 'leave:17'),
        CrpState.ready(
          crp: full,
          notice: const CrpNotice.left('Media & journalism'),
          noticeSeq: 1,
        ),
        isA<CrpReady>().having((s) => s.refreshing, 'refreshing', isTrue),
        isA<CrpReady>().having((s) => s.crp, 'crp', empty),
      ],
    );

    blocTest<CrpBloc, CrpState>(
      'leave too late: the server text as a notice',
      setUp: () {
        when(() => repo.leave(17)).thenAnswer((_) async => res.fail(late));
        network(res.ok(full));
      },
      build: build,
      seed: () => CrpState.ready(crp: full),
      act: (b) => b.add(const CrpEvent.leaveRequested(17)),
      skip: 1,
      expect: () => [
        CrpState.ready(
          crp: full,
          notice: const CrpNotice.failed(late),
          noticeSeq: 1,
        ),
        isA<CrpReady>(),
        isA<CrpReady>(),
      ],
    );

    blocTest<CrpBloc, CrpState>(
      'appeal sends the grounds',
      setUp: () {
        when(() => repo.appeal(5, 'In hospital.'))
            .thenAnswer((_) async => res.ok(2));
        network(res.ok(full));
      },
      build: build,
      seed: () => CrpState.ready(crp: full),
      act: (b) => b.add(const CrpEvent.appealRequested(5, 'In hospital.')),
      expect: () => [
        CrpState.ready(crp: full, busyKey: 'appeal:5'),
        CrpState.ready(
          crp: full,
          notice: const CrpNotice.appealed(),
          noticeSeq: 1,
        ),
        isA<CrpReady>(),
        isA<CrpReady>(),
      ],
    );

    blocTest<CrpBloc, CrpState>(
      'an action with nothing shown does nothing',
      build: build,
      act: (b) => b.add(const CrpEvent.leaveRequested(1)),
      expect: () => <CrpState>[],
    );
  });

  group('CrpJoinCubit', () {
    final ok = crpCheckFixture('crp_check_ok');
    final clash = crpCheckFixture('crp_check_clash');
    final joined = CrpPlace.fromJson(
      fixtureJson('crp_joined')! as Map<String, dynamic>,
    );

    blocTest<CrpJoinCubit, CrpJoinState>(
      'allowed: check, then join on confirmation',
      setUp: () {
        when(() => repo.check(19)).thenAnswer((_) async => res.ok(ok));
        when(() => repo.join(19)).thenAnswer((_) async => res.ok(joined));
      },
      build: () => CrpJoinCubit(repo, 19),
      act: (c) async {
        await c.check();
        await c.join();
      },
      expect: () => [
        const CrpJoinState.checking(),
        CrpJoinState.checked(ok),
        CrpJoinState.checked(ok, joining: true),
        CrpJoinState.joined(joined),
      ],
    );

    blocTest<CrpJoinCubit, CrpJoinState>(
      'a clash: no join is possible',
      setUp: () =>
          when(() => repo.check(20)).thenAnswer((_) async => res.ok(clash)),
      build: () => CrpJoinCubit(repo, 20),
      act: (c) async {
        await c.check();
        await c.join();
      },
      expect: () => [
        const CrpJoinState.checking(),
        CrpJoinState.checked(clash),
      ],
      verify: (_) => verifyNever(() => repo.join(any())),
    );

    blocTest<CrpJoinCubit, CrpJoinState>(
      'the check fails; a join refused keeps the check with the failure',
      setUp: () {
        when(() => repo.check(19)).thenAnswer((_) async => res.fail(offline));
        when(() => repo.join(19)).thenAnswer((_) async => res.fail(late));
      },
      build: () => CrpJoinCubit(repo, 19),
      seed: () => CrpJoinState.checked(ok),
      act: (c) async {
        await c.join();
        await c.check();
      },
      expect: () => [
        CrpJoinState.checked(ok, joining: true),
        CrpJoinState.checked(ok, failure: late),
        const CrpJoinState.checking(),
        const CrpJoinState.checkFailed(offline),
      ],
    );
  });
}
