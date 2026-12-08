import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/attendance_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../attendance_fixtures.dart';
import '../student_fixtures.dart';

class _Att extends Mock implements AttendanceRepository;

class _Student extends Mock implements StudentRepository;

class _Crp extends Mock implements CrpRepository;

void main() {
  late _Att att;
  late _Student student;
  late _Crp crp;
  final overview = overviewFixture();
  final home = homeGateFixture();
  final places = attendanceCrpFixture();
  const offline = Failure.noConnection();
  AttendanceBloc build() => AttendanceBloc(att, student, crp, userId: 1);

  setUp(() {
    att = _Att();
    student = _Student();
    crp = _Crp();
  });

  void caches({AttendanceOverview? o, StudentHome? h, StudentCrp? c}) {
    when(() => att.cachedOverview(userId: 1)).thenAnswer((_) async => o);
    when(() => student.cachedHome(userId: 1)).thenAnswer((_) async => h);
    when(() => crp.cached(userId: 1)).thenAnswer((_) async => c);
  }

  void network({
    res.Result<AttendanceOverview>? o,
    res.Result<StudentHome>? h,
    res.Result<StudentCrp>? c,
  }) {
    when(() => att.fetchOverview(userId: 1))
        .thenAnswer((_) async => o ?? res.ok(overview));
    when(() => student.fetchHome(userId: 1))
        .thenAnswer((_) async => h ?? res.ok(home));
    when(() => crp.fetch(userId: 1))
        .thenAnswer((_) async => c ?? res.ok(places));
  }

  blocTest<AttendanceBloc, AttendanceState>(
    'no cache: the network answer, with home and CRP beside it',
    setUp: () {
      caches();
      network();
    },
    build: build,
    act: (b) => b.add(const AttendanceEvent.started()),
    expect: () => [
      AttendanceState.ready(overview: overview, home: home, crp: places),
    ],
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'cache first (refreshing), then fresh',
    setUp: () {
      caches(o: overview, h: home);
      network();
    },
    build: build,
    act: (b) => b.add(const AttendanceEvent.started()),
    expect: () => [
      AttendanceState.ready(overview: overview, home: home, refreshing: true),
      AttendanceState.ready(overview: overview, home: home, crp: places),
    ],
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'a failed refresh keeps the cache and says so; home/CRP keep theirs',
    setUp: () {
      caches(o: overview, h: home, c: places);
      network(o: res.fail(offline), h: res.fail(offline), c: res.fail(offline));
    },
    build: build,
    act: (b) => b.add(const AttendanceEvent.started()),
    expect: () => [
      AttendanceState.ready(
        overview: overview,
        home: home,
        crp: places,
        refreshing: true,
      ),
      AttendanceState.ready(
        overview: overview,
        home: home,
        crp: places,
        failure: offline,
      ),
    ],
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'no cache and a failure: failure; refresh goes through loading',
    setUp: () {
      caches();
      network(o: res.fail(offline), h: res.fail(offline));
    },
    build: build,
    act: (b) async {
      b.add(const AttendanceEvent.started());
      await Future<void>.delayed(Duration.zero);
      network();
      b.add(const AttendanceEvent.refreshed());
    },
    expect: () => [
      const AttendanceState.failure(offline),
      const AttendanceState.loading(),
      AttendanceState.ready(overview: overview, home: home, crp: places),
    ],
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'a Restriction on home/ replaces the page (no second request)',
    setUp: () {
      caches();
      network(
        o: res.fail(const Failure.forbidden()),
        h: res.ok(homeFixture('home_restricted')),
      );
    },
    build: build,
    act: (b) => b.add(const AttendanceEvent.started()),
    expect: () => [
      AttendanceState.restricted(homeFixture('home_restricted').restriction!),
    ],
    verify: (_) => verify(() => student.fetchHome(userId: 1)).called(1),
  );
}
