import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/timetable/timetable_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  final week = TimetableWeek.fromJson(
    fixtureJson('timetable')! as Map<String, dynamic>,
  );
  final mon = DateTime(2026, 11, 23);
  final next = DateTime(2026, 11, 30);
  final wed = DateTime(2026, 11, 25);
  var now = DateTime(2026, 11, 25, 9);
  const offline = Failure.noConnection();

  setUpAll(() => registerFallbackValue(DateTime(2026)));

  setUp(() {
    repo = _Repo();
    now = DateTime(2026, 11, 25, 9);
    when(() => repo.cachedWeek(userId: 1, monday: any(named: 'monday')))
        .thenAnswer((_) async => null);
    // The prefetch of the following week succeeds quietly.
    when(() => repo.fetchWeek(userId: 1, monday: any(named: 'monday')))
        .thenAnswer((_) async => res.ok(week));
  });

  TimetableBloc build() => TimetableBloc(
    repo,
    userId: 1,
    clock: () => now,
    restrictionAfter: (f) => restrictionBehind(f, repo, userId: 1),
  );

  void network(DateTime monday, res.Result<TimetableWeek> r) =>
      when(() => repo.fetchWeek(userId: 1, monday: monday))
          .thenAnswer((_) async => r);

  test("opens on today's week and day", () {
    final b = build();
    expect(b.state, TimetableState.loading(monday: mon, day: wed));
    addTearDown(b.close);
  });

  blocTest<TimetableBloc, TimetableState>(
    'started: loading, then the week; the next week is prefetched',
    build: build,
    act: (b) => b.add(const TimetableEvent.started()),
    expect: () => [
      TimetableState.loading(monday: mon, day: wed),
      TimetableState.ready(week: week, monday: mon, day: wed),
    ],
    verify: (_) =>
        verify(() => repo.fetchWeek(userId: 1, monday: next)).called(1),
  );

  blocTest<TimetableBloc, TimetableState>(
    'started with a cached week: cached (refreshing), then fresh',
    setUp: () =>
        when(() => repo.cachedWeek(userId: 1, monday: mon))
            .thenAnswer((_) async => week),
    build: build,
    act: (b) => b.add(const TimetableEvent.started()),
    expect: () => [
      TimetableState.ready(week: week, monday: mon, day: wed, refreshing: true),
      TimetableState.ready(week: week, monday: mon, day: wed),
    ],
  );

  blocTest<TimetableBloc, TimetableState>(
    'first load fails: failed',
    setUp: () => network(mon, res.fail(offline)),
    build: build,
    act: (b) => b.add(const TimetableEvent.started()),
    expect: () => [
      TimetableState.loading(monday: mon, day: wed),
      TimetableState.failed(monday: mon, day: wed, failure: offline),
    ],
  );

  blocTest<TimetableBloc, TimetableState>(
    'refresh fails behind content: keeps it with the failure',
    setUp: () => network(mon, res.fail(offline)),
    build: build,
    seed: () => TimetableState.ready(week: week, monday: mon, day: wed),
    act: (b) => b.add(const TimetableEvent.refreshed(force: true)),
    expect: () => [
      TimetableState.ready(week: week, monday: mon, day: wed, refreshing: true),
      TimetableState.ready(week: week, monday: mon, day: wed, failure: offline),
    ],
  );

  blocTest<TimetableBloc, TimetableState>(
    'a 403 with a Restriction in force: restricted',
    setUp: () {
      network(mon, res.fail(const Failure.forbidden()));
      when(() => repo.fetchHome(userId: 1)).thenAnswer(
        (_) async => res.ok<StudentHome>(homeFixture('home_restricted')),
      );
    },
    build: build,
    act: (b) => b.add(const TimetableEvent.started()),
    skip: 1,
    expect: () => [
      TimetableState.restricted(homeFixture('home_restricted').restriction!),
    ],
  );

  blocTest<TimetableBloc, TimetableState>(
    'next week keeps the weekday; back again',
    build: build,
    seed: () => TimetableState.ready(week: week, monday: mon, day: wed),
    act: (b) async {
      b.add(const TimetableEvent.weekShifted(1));
      await b.stream.firstWhere((s) => s is TimetableReady);
    },
    expect: () => [
      TimetableState.loading(monday: next, day: DateTime(2026, 12, 2)),
      TimetableState.ready(
        week: week,
        monday: next,
        day: DateTime(2026, 12, 2),
      ),
    ],
  );

  blocTest<TimetableBloc, TimetableState>(
    'a recent week is shown from cache without a refetch',
    setUp: () =>
        when(() => repo.cachedWeek(userId: 1, monday: mon))
            .thenAnswer((_) async => week),
    build: build,
    act: (b) async {
      b.add(const TimetableEvent.started());
      await b.stream.firstWhere((s) => s is TimetableReady && !s.refreshing);
      b.add(const TimetableEvent.refreshed());
    },
    skip: 2,
    // The same week again: nothing new to emit, and no second request.
    expect: () => <TimetableState>[],
    verify: (_) =>
        verify(() => repo.fetchWeek(userId: 1, monday: mon)).called(1),
  );

  blocTest<TimetableBloc, TimetableState>(
    'a day selection keeps the week in every state',
    build: build,
    seed: () => TimetableState.ready(week: week, monday: mon, day: wed),
    act: (b) => b
      ..add(TimetableEvent.daySelected(DateTime(2026, 11, 27, 13)))
      ..add(TimetableEvent.daySelected(mon)),
    expect: () => [
      TimetableState.ready(
        week: week,
        monday: mon,
        day: DateTime(2026, 11, 27),
      ),
      TimetableState.ready(week: week, monday: mon, day: mon),
    ],
  );

  blocTest<TimetableBloc, TimetableState>(
    'day selection while loading',
    build: build,
    act: (b) => b.add(TimetableEvent.daySelected(mon)),
    expect: () => [TimetableState.loading(monday: mon, day: mon)],
  );

  blocTest<TimetableBloc, TimetableState>(
    'day selection after a failure keeps the failure',
    build: build,
    seed: () => TimetableState.failed(monday: mon, day: wed, failure: offline),
    act: (b) => b.add(TimetableEvent.daySelected(mon)),
    expect: () => [
      TimetableState.failed(monday: mon, day: mon, failure: offline),
    ],
  );

  blocTest<TimetableBloc, TimetableState>(
    'day selection while restricted changes nothing',
    build: build,
    seed: () =>
        TimetableState.restricted(homeFixture('home_restricted').restriction!),
    act: (b) => b.add(TimetableEvent.daySelected(mon)),
    expect: () => <TimetableState>[],
  );
}
