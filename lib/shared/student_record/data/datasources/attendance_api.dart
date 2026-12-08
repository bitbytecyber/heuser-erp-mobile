import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';

/// The student's own attendance (`/api/v1/student-portal/attendance/…`,
/// `assessment_ops/api_student.py`). Every call answers a Restriction with
/// a 403 (only `home/` answers it as data).
class AttendanceApi {
  /// Creates the api.
  AttendanceApi(this._dio);

  final Dio _dio;

  /// `student-portal/attendance/`: lates, bunks and their ladder steps.
  static const counters = '${StudentApi.base}attendance/';

  /// `student-portal/attendance/standing/`
  static const standing = '${counters}standing/';

  /// `student-portal/attendance/calendar/` (`?month=YYYY-MM`)
  static const calendar = '${counters}calendar/';

  /// `student-portal/attendance/subject/{course}/`
  static String subject(int course) => '${counters}subject/$course/';

  /// `GET standing/`
  Future<Result<AttendanceStanding>> fetchStanding() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(standing);
    return AttendanceStanding.fromJson(r.data!);
  });

  /// `GET attendance/`
  Future<Result<AttendanceCounters>> fetchCounters() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(counters);
    return AttendanceCounters.fromJson(r.data!);
  });

  /// `GET calendar/?month=`: the month containing [month].
  Future<Result<AttendanceMonth>> fetchMonth(DateTime month) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          calendar,
          queryParameters: {'month': monthKey(month)},
        );
        return AttendanceMonth.fromJson(r.data!);
      });

  /// `GET subject/{course}/`; `404` when it is not one of their subjects.
  Future<Result<SubjectHistory>> fetchSubject(int course) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(subject(course));
    return SubjectHistory.fromJson(r.data!);
  });

  /// `YYYY-MM` of [d].
  static String monthKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}';
}
