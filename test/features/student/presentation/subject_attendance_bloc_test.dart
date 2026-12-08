import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/subject_attendance_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../attendance_fixtures.dart';
import '../student_fixtures.dart';

class _Att extends Mock implements AttendanceRepository;

class _Student extends Mock implements StudentRepository;

void main() {
  late _Att att;
  late _Student student;
  final media = subjectFixture('subject_media');
  final overview = overviewFixture();
  const offline = Failure.noConnection();
  SubjectAttendanceBloc build() => SubjectAttendanceBloc(
    att,
    userId: 1,
    course: 13,
    restrictionAfter: (f) => restrictionBehind(f, student, userId: 1),
  );

  setUp(() {
    att = _Att();
    student = _Student();
  });

  void given({
    SubjectHistory? cached,
    res.Result<SubjectHistory>? fetched,
    bool overviewCached = false,
  }) {
    when(() => att.cachedSubject(userId: 1, course: 13))
        .thenAnswer((_) async => cached);
    when(() => att.cachedOverview(userId: 1))
        .thenAnswer((_) async => overviewCached ? overview : null);
    when(() => att.fetchSubject(userId: 1, course: 13))
        .thenAnswer((_) async => fetched ?? res.ok(media));
    when(() => att.fetchOverview(userId: 1))
        .thenAnswer((_) async => res.ok(overview));
  }

  blocTest<SubjectAttendanceBloc, SubjectAttendanceState>(
    'no cache: the year with the standing figures',
    setUp: given,
    build: build,
    act: (b) => b.add(const SubjectAttendanceEvent.started()),
    expect: () => [
      SubjectAttendanceState.ready(history: media, overview: overview),
    ],
  );

  blocTest<SubjectAttendanceBloc, SubjectAttendanceState>(
    'cache first, then fresh',
    setUp: () => given(cached: media, overviewCached: true),
    build: build,
    act: (b) => b.add(const SubjectAttendanceEvent.started()),
    expect: () => [
      SubjectAttendanceState.ready(
        history: media,
        overview: overview,
        refreshing: true,
      ),
      SubjectAttendanceState.ready(history: media, overview: overview),
    ],
  );

  blocTest<SubjectAttendanceBloc, SubjectAttendanceState>(
    'a failed refresh keeps the cached year',
    setUp: () => given(cached: media, fetched: res.fail(offline)),
    build: build,
    act: (b) => b.add(const SubjectAttendanceEvent.started()),
    expect: () => [
      SubjectAttendanceState.ready(history: media, refreshing: true),
      SubjectAttendanceState.ready(
        history: media,
        overview: overview,
        failure: offline,
      ),
    ],
  );

  blocTest<SubjectAttendanceBloc, SubjectAttendanceState>(
    'no cache, 404: failure; a retry goes through loading',
    setUp: () => given(fetched: res.fail(const Failure.notFound())),
    build: build,
    act: (b) async {
      b.add(const SubjectAttendanceEvent.started());
      await Future<void>.delayed(Duration.zero);
      when(() => att.fetchSubject(userId: 1, course: 13))
          .thenAnswer((_) async => res.ok(media));
      b.add(const SubjectAttendanceEvent.refreshed());
    },
    expect: () => [
      const SubjectAttendanceState.failure(Failure.notFound()),
      const SubjectAttendanceState.loading(),
      SubjectAttendanceState.ready(history: media, overview: overview),
    ],
  );

  blocTest<SubjectAttendanceBloc, SubjectAttendanceState>(
    'a 403 asks home/ whether a Restriction is in force',
    setUp: () {
      given(fetched: res.fail(const Failure.forbidden()));
      when(() => student.fetchHome(userId: 1)).thenAnswer(
        (_) async => res.ok<StudentHome>(homeFixture('home_restricted')),
      );
    },
    build: build,
    act: (b) => b.add(const SubjectAttendanceEvent.started()),
    expect: () => [
      SubjectAttendanceState.restricted(
        homeFixture('home_restricted').restriction!,
      ),
    ],
  );
}
