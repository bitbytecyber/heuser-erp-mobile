import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/results/results_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  final cached = recordsFixture(locked: true);
  final fresh = recordsFixture();
  const offline = Failure.noConnection();
  var now = DateTime(2026, 11, 29, 9);

  setUp(() {
    repo = _Repo();
    now = DateTime(2026, 11, 29, 9);
  });

  ResultsBloc build() => ResultsBloc(
    repo,
    userId: 1,
    clock: () => now,
    restrictionAfter: (f) => restrictionBehind(f, repo, userId: 1),
  );
  void cache(StudentRecords? r) =>
      when(() => repo.cachedRecords(userId: 1)).thenAnswer((_) async => r);
  void network(res.Result<StudentRecords> r) =>
      when(() => repo.fetchRecords(userId: 1)).thenAnswer((_) async => r);

  blocTest<ResultsBloc, ResultsState>(
    'started with a cache: cached (refreshing), then fresh',
    setUp: () {
      cache(cached);
      network(res.ok(fresh));
    },
    build: build,
    act: (b) => b.add(const ResultsEvent.started()),
    expect: () => [
      ResultsState.ready(records: cached, refreshing: true),
      ResultsState.ready(records: fresh),
    ],
  );

  blocTest<ResultsBloc, ResultsState>(
    'started without a cache, fails: failure',
    setUp: () {
      cache(null);
      network(res.fail(offline));
    },
    build: build,
    act: (b) => b.add(const ResultsEvent.started()),
    expect: () => [const ResultsState.failure(offline)],
  );

  blocTest<ResultsBloc, ResultsState>(
    'started with a cache, fails: keeps it with the failure',
    setUp: () {
      cache(cached);
      network(res.fail(offline));
    },
    build: build,
    act: (b) => b.add(const ResultsEvent.started()),
    expect: () => [
      ResultsState.ready(records: cached, refreshing: true),
      ResultsState.ready(records: cached, failure: offline),
    ],
  );

  blocTest<ResultsBloc, ResultsState>(
    'a 403 with a Restriction in force: restricted',
    setUp: () {
      cache(null);
      network(res.fail(const Failure.forbidden()));
      when(() => repo.fetchHome(userId: 1)).thenAnswer(
        (_) async => res.ok<StudentHome>(homeFixture('home_restricted')),
      );
    },
    build: build,
    act: (b) => b.add(const ResultsEvent.started()),
    expect: () => [
      ResultsState.restricted(homeFixture('home_restricted').restriction!),
    ],
  );

  blocTest<ResultsBloc, ResultsState>(
    'retry after a failure: loading, then content',
    setUp: () => network(res.ok(fresh)),
    build: build,
    seed: () => const ResultsState.failure(offline),
    act: (b) => b.add(const ResultsEvent.refreshed(force: true)),
    expect: () => [
      const ResultsState.loading(),
      ResultsState.ready(records: fresh),
    ],
  );

  blocTest<ResultsBloc, ResultsState>(
    'a non-forced refresh right after a load is skipped; a stale one runs',
    setUp: () {
      cache(null);
      network(res.ok(fresh));
    },
    build: build,
    act: (b) async {
      b.add(const ResultsEvent.started());
      await b.stream.firstWhere((s) => s is ResultsReady);
      b.add(const ResultsEvent.refreshed());
      await Future<void>.value();
      now = now.add(ResultsBloc.fresh);
      b.add(const ResultsEvent.refreshed());
    },
    expect: () => [
      ResultsState.ready(records: fresh),
      ResultsState.ready(records: fresh, refreshing: true),
      ResultsState.ready(records: fresh),
    ],
    verify: (_) => verify(() => repo.fetchRecords(userId: 1)).called(2),
  );
}
