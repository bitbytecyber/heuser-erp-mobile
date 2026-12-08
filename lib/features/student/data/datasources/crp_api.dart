import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';

/// The student's Career Readiness Program endpoints
/// (`/api/v1/student-portal/crp/…`, `crp/api_student.py`). Refusals are
/// `400 {code, detail, details}`.
class CrpApi {
  /// Creates the api.
  CrpApi(this._dio);

  final Dio _dio;

  /// `student-portal/crp/`
  static const page = 'api/v1/student-portal/crp/';

  /// `crp/groups/{id}/check/`
  static String check(int group) => '${page}groups/$group/check/';

  /// `crp/groups/{id}/join/`
  static String join(int group) => '${page}groups/$group/join/';

  /// `crp/memberships/{id}/leave/`
  static String leave(int membership) =>
      '${page}memberships/$membership/leave/';

  /// `crp/withdrawals/{id}/appeal/`
  static String appeal(int withdrawal) =>
      '${page}withdrawals/$withdrawal/appeal/';

  /// `GET crp/`
  Future<Result<StudentCrp>> fetch() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(page);
    return StudentCrp.fromJson(r.data!);
  });

  /// `GET crp/groups/{id}/check/`: a refusal is data (`allowed: false`).
  Future<Result<CrpCheck>> checkGroup(int group) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(check(group));
    return CrpCheck.fromJson(r.data!);
  });

  /// `POST crp/groups/{id}/join/`: the new place (a seat held until paid).
  Future<Result<CrpPlace>> joinGroup(int group) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(join(group));
    return CrpPlace.fromJson(r.data!);
  });

  /// `POST crp/memberships/{id}/leave/`: before the group's second class.
  Future<Result<CrpPlace>> leavePlace(int membership) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(leave(membership));
    return CrpPlace.fromJson(r.data!);
  });

  /// `POST crp/withdrawals/{id}/appeal/ {grounds}`.
  Future<Result<int>> appealWithdrawal(int withdrawal, String grounds) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          appeal(withdrawal),
          data: {'grounds': grounds},
        );
        return (r.data!['id'] as num).toInt();
      });
}
