import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';

/// The student's subject and teacher change requests
/// (`student-portal/changes/`, SOP Part B). Refusals are
/// `400 {code, detail, details}`.
class SubjectChangeApi {
  /// Creates the api.
  SubjectChangeApi(this._dio);

  final Dio _dio;

  /// `student-portal/changes/`
  static const changes = 'api/v1/student-portal/changes/';

  /// `changes/{id}/withdraw/`
  static String withdraw(int id) => '$changes$id/withdraw/';

  /// `changes/{id}/appeal/`
  static String appeal(int id) => '$changes$id/appeal/';

  /// `GET changes/`
  Future<Result<SubjectChanges>> fetch() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(changes);
    return SubjectChanges.fromJson(r.data!);
  });

  /// `POST changes/`: the submission is the student's consent (§21.1).
  Future<Result<ChangeRequestRow>> submit(ChangeDraft d) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(changes, data: d.toBody());
    return ChangeRequestRow.fromJson(r.data!);
  });

  /// `POST changes/{id}/withdraw/`
  Future<Result<ChangeRequestRow>> withdrawRequest(int id) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(withdraw(id));
        return ChangeRequestRow.fromJson(r.data!);
      });

  /// `POST changes/{id}/appeal/ {text}`: a refusal, to the Dean (§49.1).
  Future<Result<ChangeRequestRow>> appealRefusal(int id, String text) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          appeal(id),
          data: {'text': text},
        );
        return ChangeRequestRow.fromJson(r.data!);
      });
}
