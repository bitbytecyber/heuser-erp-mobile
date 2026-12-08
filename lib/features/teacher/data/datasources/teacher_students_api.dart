import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';

/// Students for a teacher: the search over the students they teach
/// (`academic-ops/student-search/`, `part_b.raise_teacher`) and a student's
/// record (`students/{id}/360/`) and attendance standing
/// (`academic-ops/students/{id}/attendance/standing/`, a student they teach).
class TeacherStudentsApi {
  /// Creates the api.
  TeacherStudentsApi(this._dio);

  final Dio _dio;

  /// `academic-ops/student-search/?campus=&q=`
  static const search = 'api/v1/academic-ops/student-search/';

  /// `students/{id}/360/`
  static String profile(int id) => 'api/v1/students/$id/360/';

  /// `academic-ops/students/{id}/attendance/standing/`
  static String standing(int id) =>
      'api/v1/academic-ops/students/$id/attendance/standing/';

  /// `GET student-search/?campus=&q=` (a bare list).
  Future<Result<List<StudentHit>>> searchStudents({
    required int campus,
    required String query,
  }) => safeCall(() async {
    final r = await _dio.get<List<dynamic>>(
      search,
      queryParameters: {'campus': campus, 'q': query},
    );
    return [
      for (final s in r.data ?? const <dynamic>[])
        StudentHit.fromJson(s as Map<String, dynamic>),
    ];
  });

  /// `GET students/{id}/360/` (enveloped).
  Future<Result<StudentBrief>> fetchStudent(int id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(profile(id));
    return StudentBrief.fromServer(unwrapEnvelope(r.data));
  });

  /// `GET academic-ops/students/{id}/attendance/standing/` (bare): the %
  /// per subject and overall, as the student portal shows it.
  Future<Result<AttendanceStanding>> fetchStanding(int id) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(standing(id));
        return AttendanceStanding.fromJson(r.data!);
      });
}
