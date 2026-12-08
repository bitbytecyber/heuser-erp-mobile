import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/bloc/student_home_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  final cached = homeFixture('home');
  final fresh = homeFixture('home_weekday');
  const offline = Failure.noConnection();
  var now = DateTime(2026, 11, 23, 9);

  setUp(() {
    repo = _Repo();
    now = DateTime(2026, 11, 23, 9);
  });

  StudentHomeBloc build() => StudentHomeBloc(repo, userId: 7, clock: () => now);

  void cache(StudentHome? home) =>
      when(() => repo.cachedHome(userId: 7)).thenAnswer((_) async => home);
  void network(res.Result<StudentHome> r) =>
      when(() => repo.fetchHome(userId: 7)).thenAnswer((_) async => r);

  blocTest<StudentHomeBloc, StudentHomeState>(
    'started with a cache: cached (refreshing), then fresh',
    setUp: () {
      cache(cached);
      network(res.ok(fresh));
    },
    build: build,
    act: (b) => b.add(const StudentHomeEvent.started()),
    expect: () => [
      StudentHomeState.ready(home: cached, refreshing: true),
      StudentHomeState.ready(home: fresh),
    ],
  );

  blocTest<StudentHomeBloc, StudentHomeState>(
    'started without a cache: stays loading, then fresh',
    setUp: () {
      cache(null);
      network(res.ok(fresh));
    },
    build: build,
    act: (b) => b.add(const StudentHomeEvent.started()),
    expect: () => [StudentHomeState.ready(home: fresh)],
  );

  blocTest<StudentHomeBloc, StudentHomeState>(
    'started without a cache, fetch fails: failure',
    setUp: () {
      cache(null);
      network(res.fail(offline));
    },
    build: build,
    act: (b) => b.add(const StudentHomeEvent.started()),
    expect: () => [const StudentHomeState.failure(offline)],
  );

  blocTest<StudentHomeBloc, StudentHomeState>(
    'started with a cache, fetch fails: keeps the cache with the failure',
    setUp: () {
      cache(cached);
      network(res.fail(offline));
    },
    build: build,
    act: (b) => b.add(const StudentHomeEvent.started()),
    expect: () => [
      StudentHomeState.ready(home: cached, refreshing: true),
      StudentHomeState.ready(home: cached, failure: offline),
    ],
  );

  blocTest<StudentHomeBloc, StudentHomeState>(
    'a non-forced refresh right after a load is skipped; force reloads',
    setUp: () {
      cache(null);
      network(res.ok(fresh));
    },
    build: build,
    act: (b) async {
      b.add(const StudentHomeEvent.started());
      await b.stream.firstWhere((s) => s is StudentHomeReady);
      b
        ..add(const StudentHomeEvent.refreshed())
        ..add(const StudentHomeEvent.refreshed(force: true));
    },
    expect: () => [
      StudentHomeState.ready(home: fresh),
      StudentHomeState.ready(home: fresh, refreshing: true),
      StudentHomeState.ready(home: fresh),
    ],
    verify: (_) => verify(() => repo.fetchHome(userId: 7)).called(2),
  );

  blocTest<StudentHomeBloc, StudentHomeState>(
    'a stale non-forced refresh reloads',
    setUp: () {
      cache(null);
      network(res.ok(fresh));
    },
    build: build,
    act: (b) async {
      b.add(const StudentHomeEvent.started());
      await b.stream.firstWhere((s) => s is StudentHomeReady);
      now = now.add(StudentHomeBloc.fresh);
      b.add(const StudentHomeEvent.refreshed());
    },
    skip: 1,
    expect: () => [
      StudentHomeState.ready(home: fresh, refreshing: true),
      StudentHomeState.ready(home: fresh),
    ],
  );

  blocTest<StudentHomeBloc, StudentHomeState>(
    'retry after a failed first load shows loading, then content',
    setUp: () => network(res.ok(fresh)),
    build: build,
    seed: () => const StudentHomeState.failure(offline),
    act: (b) => b.add(const StudentHomeEvent.refreshed(force: true)),
    expect: () => [
      const StudentHomeState.loading(),
      StudentHomeState.ready(home: fresh),
    ],
  );

  blocTest<StudentHomeBloc, StudentHomeState>(
    'a forced refresh that fails keeps the content with the failure',
    setUp: () => network(res.fail(offline)),
    build: build,
    seed: () => StudentHomeState.ready(home: fresh),
    act: (b) => b.add(const StudentHomeEvent.refreshed(force: true)),
    expect: () => [
      StudentHomeState.ready(home: fresh, refreshing: true),
      StudentHomeState.ready(home: fresh, failure: offline),
    ],
  );
}
