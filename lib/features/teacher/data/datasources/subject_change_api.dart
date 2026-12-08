import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/change_request.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';

/// Subject change requests a teacher raises (`subject_change/api.py`,
/// capability `part_b.raise_teacher`): to withdraw a student from the
/// subject they teach, or to move them to another section of it.
class SubjectChangeApi {
  /// Creates the api.
  SubjectChangeApi(this._dio);

  final Dio _dio;

  /// `subject-change/requests/?campus=&stage=all`
  static const requests = 'api/v1/subject-change/requests/';

  /// `subject-change/options/?campus=&student=`
  static const options = 'api/v1/subject-change/options/';

  /// `subject-change/requests/{id}/`
  static String request(int id) => '$requests$id/';

  /// `GET requests/?campus=&stage=all`: every request the teacher raised.
  Future<Result<ChangeList>> fetchRequests(int campus) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      requests,
      queryParameters: {'campus': campus, 'stage': 'all'},
    );
    return ChangeList.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET requests/{id}/`
  Future<Result<ChangeRequest>> fetchRequest(int id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(request(id));
    return ChangeRequest.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET options/?campus=&student=`
  Future<Result<RaiseOptions>> fetchOptions(int campus, int student) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          options,
          queryParameters: {'campus': campus, 'student': student},
        );
        return RaiseOptions.fromJson(unwrapEnvelope(r.data));
      });

  /// `POST requests/ {campus, student, category, drop_course|to_group, reason, raised_as: teacher}`
  Future<Result<ChangeRequest>> raise(int campus, ChangeDraft d) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          requests,
          data: d.body(campus),
        );
        return ChangeRequest.fromJson(unwrapEnvelope(r.data));
      });
}
