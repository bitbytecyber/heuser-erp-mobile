import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/attendance_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/attendance_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/calendar_bloc.dart';

import '../../../helpers/pump_page.dart';
import '../attendance_fixtures.dart';
import 'today_harness.dart' show iPhone;

/// The campus day the fixtures were captured on.
final captureDay = DateTime(2026, 11, 30, 18);

/// Attendance answers from the captured fixtures (or [failure]).
class FakeAttendance extends Fake implements AttendanceRepository {
  /// Creates the fake.
  FakeAttendance({this.failure});

  /// Every fetch fails with this when set.
  final Failure? failure;

  res.Result<T> _or<T>(T value) =>
      failure == null ? res.ok(value) : res.fail(failure!);

  @override
  Future<AttendanceOverview?> cachedOverview({required int userId}) async =>
      null;

  @override
  Future<res.Result<AttendanceOverview>> fetchOverview({
    required int userId,
  }) async => _or(overviewFixture());

  @override
  Future<AttendanceMonth?> cachedMonth({
    required int userId,
    required DateTime month,
  }) async => null;

  @override
  Future<res.Result<AttendanceMonth>> fetchMonth({
    required int userId,
    required DateTime month,
  }) async => _or(
    monthFixture(month.month == 10 ? 'calendar_2026_10' : 'calendar_2026_11'),
  );

  @override
  Future<SubjectHistory?> cachedSubject({
    required int userId,
    required int course,
  }) async => null;

  @override
  Future<res.Result<SubjectHistory>> fetchSubject({
    required int userId,
    required int course,
  }) async =>
      _or(subjectFixture(course == 4 ? 'subject_chemistry' : 'subject_media'));
}

/// `home/` and the CRP page from the same capture ([home] overrides).
class FakeStudent extends Fake implements StudentRepository {
  /// Creates the fake.
  FakeStudent({this.home});

  /// The `home/` answer.
  final StudentHome? home;

  @override
  Future<StudentHome?> cachedHome({required int userId}) async => null;

  @override
  Future<res.Result<StudentHome>> fetchHome({required int userId}) async =>
      res.ok(home ?? homeGateFixture());
}

/// The captured CRP page.
class FakeCrp extends Fake implements CrpRepository {
  @override
  Future<StudentCrp?> cached({required int userId}) async => null;

  @override
  Future<res.Result<StudentCrp>> fetch({required int userId}) async =>
      res.ok(attendanceCrpFixture());
}

/// Pumps the Attendance page at iPhone size over the fakes.
Future<void> pumpAttendance(
  WidgetTester tester, {
  AttendanceRepository? att,
  StudentRepository? student,
  ValueChanged<int>? onSubject,
  VoidCallback? onLeave,
  double textScale = 1,
  bool dark = false,
}) async {
  iPhone(tester);
  final a = att ?? FakeAttendance();
  await pumpPage(
    tester,
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              AttendanceBloc(a, student ?? FakeStudent(), FakeCrp(), userId: 1)
                ..add(const AttendanceEvent.started()),
        ),
        BlocProvider(
          create: (_) =>
              CalendarBloc(a, userId: 1, today: captureDay)
                ..add(const CalendarEvent.started()),
        ),
      ],
      child: AttendancePage(
        today: captureDay,
        clock: () => captureDay,
        onSubject: (s) => onSubject?.call(s.course!),
        onLeave: onLeave ?? () {},
      ),
    ),
    textScale: textScale,
    dark: dark,
  );
}

/// Scrolls [f] into view (the page is one sliver, so everything is built
/// and `scrollUntilVisible` would not move).
Future<void> show(WidgetTester tester, Finder f) async {
  await Scrollable.ensureVisible(tester.element(f.first), alignment: 0.5);
  await tester.pumpAndSettle();
}
