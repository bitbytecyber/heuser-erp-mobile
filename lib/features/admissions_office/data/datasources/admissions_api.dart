import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';

/// The admissions office's endpoints the phone uses (`intake/api/office.py`,
/// `office_work.py`; raw JSON, errors `400 {code, detail, details}`, the
/// `admissions` switch off is `503 module_disabled`). Opening an
/// application with `adm_application.review` marks it opened (a received
/// one moves to Under review), exactly as on the web.
class AdmissionsApi {
  /// Creates the api.
  AdmissionsApi(this._dio);

  final Dio _dio;

  /// `intake/office/sessions/?day=`
  static const sessions = 'api/v1/intake/office/sessions/';

  /// `intake/offers/approvals/`
  static const approvals = 'api/v1/intake/offers/approvals/';

  /// `intake/applications/`
  static const applications = 'api/v1/intake/applications/';

  /// `intake/applications/{id}/`
  static String application(int id) => '$applications$id/';

  /// `intake/applications/{id}/decide-rejection/` `{confirm, note}`
  static String decideRejectionPath(int id) =>
      '$applications$id/decide-rejection/';

  /// `intake/interviews/{id}/state/` `{state, note}`
  static String interviewState(int id) => 'api/v1/intake/interviews/$id/state/';

  /// Rows a page.
  static const pageSize = 25;

  /// `GET office/sessions/?day=YYYY-MM-DD`
  Future<Result<List<OfficeSession>>> fetchSessions(String day) =>
      safeCall(() async {
        final r = await _dio.get<List<dynamic>>(
          sessions,
          queryParameters: {'day': day},
        );
        return [
          for (final e in r.data!)
            OfficeSession.fromJson(e as Map<String, dynamic>),
        ];
      });

  /// `GET offers/approvals/`
  Future<Result<AdmissionsApprovals>> fetchApprovals() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(approvals);
    return AdmissionsApprovals.fromJson(r.data!);
  });

  /// `GET applications/?q=&status=&limit=&offset=`
  Future<Result<ApplicationRowsPage>> fetchApplications({
    required String query,
    required String? status,
    required int offset,
  }) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      applications,
      queryParameters: {
        if (query.isNotEmpty) 'q': query,
        'status': ?status,
        'limit': pageSize,
        'offset': offset,
      },
    );
    return ApplicationRowsPage.fromJson(r.data!);
  });

  /// `GET applications/{id}/`
  Future<Result<StaffApplication>> fetchApplication(int id) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(application(id));
        return StaffApplication.fromJson(r.data!);
      });

  /// `POST interviews/{id}/state/`
  Future<Result<void>> setInterviewState(int id, String state) =>
      safeCall(() async {
        await _dio.post<Map<String, dynamic>>(
          interviewState(id),
          data: {'state': state, 'note': ''},
        );
      });

  /// `POST applications/{id}/decide-rejection/`
  Future<Result<StaffApplication>> decideRejection(
    int id, {
    required bool confirm,
    required String note,
  }) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      decideRejectionPath(id),
      data: {'confirm': confirm, 'note': note},
    );
    return StaffApplication.fromJson(r.data!);
  });
}
