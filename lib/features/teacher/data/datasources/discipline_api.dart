import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';

/// Discipline records (`discipline/views.py`, behind the `discipline`
/// module switch: `503 module_disabled` while it is off) and the student
/// picker the record and meeting forms share (`students/summary/`).
class DisciplineApi {
  /// Creates the api.
  DisciplineApi(this._dio);

  final Dio _dio;

  /// `discipline-records/`
  static const records = 'api/v1/discipline-records/';

  /// `students/summary/?campus=&search=&limit=`
  static const students = 'api/v1/students/summary/';

  /// `discipline-records/{id}/`
  static String record(String id) => '$records$id/';

  /// `discipline-records/{id}/resolve/`
  static String resolve(String id) => '$records$id/resolve/';

  /// `GET discipline-records/?campus=&ordering=-incident_date&limit=100`
  Future<Result<DisciplineCases>> fetchRecords(int campus) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          records,
          queryParameters: {
            'campus': campus,
            'ordering': '-incident_date',
            'limit': 100,
          },
        );
        return DisciplineCases.fromJson(unwrapEnvelope(r.data));
      });

  /// `GET discipline-records/{id}/`
  Future<Result<DisciplineCase>> fetchRecord(String id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(record(id));
    return DisciplineCase.fromJson(unwrapEnvelope(r.data));
  });

  /// `POST discipline-records/` (JSON, no files).
  Future<Result<DisciplineCase>> create(DisciplineDraft d) => safeCall(
    () async {
      final r = await _dio.post<Map<String, dynamic>>(records, data: d.body());
      return DisciplineCase.fromJson(unwrapEnvelope(r.data));
    },
  );

  /// `POST discipline-records/{id}/resolve/ {action_taken}`
  Future<Result<DisciplineCase>> resolveRecord(String id, String action) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          resolve(id),
          data: {'action_taken': action},
        );
        return DisciplineCase.fromJson(unwrapEnvelope(r.data));
      });

  /// `GET students/summary/?campus=&search=&limit=25&offset=`: a teacher's
  /// students matching [query].
  Future<Result<List<StudentPick>>> searchStudents(
    int campus,
    String query, {
    int offset = 0,
  }) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      students,
      queryParameters: {
        'campus': campus,
        if (query.trim().isNotEmpty) 'search': query.trim(),
        'limit': 25,
        'offset': offset,
      },
    );
    return [
      for (final s in (unwrapEnvelope(r.data)['results'] as List? ?? const []))
        if (s is Map<String, dynamic>) StudentPick.fromJson(s),
    ];
  });
}
