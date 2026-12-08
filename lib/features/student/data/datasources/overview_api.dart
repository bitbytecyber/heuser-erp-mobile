import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';

/// The student's overview (`student-portal/overview/`, readable under every
/// Restriction) and the contact details on their own profile
/// (`me/profile/`).
class OverviewApi {
  /// Creates the api.
  OverviewApi(this._dio);

  final Dio _dio;

  /// `student-portal/overview/`
  static const overview = 'api/v1/student-portal/overview/';

  /// `me/profile/`
  static const profile = 'api/v1/me/profile/';

  /// `GET overview/`
  Future<Result<StudentOverview>> fetchOverview() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(overview);
    return StudentOverview.fromJson(r.data!);
  });

  /// `GET me/profile/`: email, phone, address and emergency contact.
  Future<Result<ProfileContact>> fetchContact() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(profile);
    return ProfileContact.fromProfile(r.data ?? const {});
  });

  /// `PATCH me/profile/ {user, person}`: the profile as saved. Field
  /// errors are nested (`{person: {cell_no: [...]}}`).
  Future<Result<ProfileContact>> patchProfile(Map<String, dynamic> body) =>
      safeCall(() async {
        final r = await _dio.patch<Map<String, dynamic>>(profile, data: body);
        return ProfileContact.fromProfile(r.data ?? const {});
      });
}
