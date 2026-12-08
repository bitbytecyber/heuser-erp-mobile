import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';

/// Parent–teacher meeting requests (`communication/views.py`, behind the
/// `communication` module switch). A teacher sees the requests addressed to
/// them, invites a student's guardians, and responds.
class PtmApi {
  /// Creates the api.
  PtmApi(this._dio);

  final Dio _dio;

  /// `ptm-requests/`
  static const requests = 'api/v1/ptm-requests/';

  /// `ptm-requests/my-teacher/`
  static const self = 'api/v1/ptm-requests/my-teacher/';

  /// `ptm-requests/guardians-for-student/?student=`
  static const guardians = 'api/v1/ptm-requests/guardians-for-student/';

  /// `ptm-requests/{id}/`
  static String request(String id) => '$requests$id/';

  /// `ptm-requests/{id}/respond/`
  static String respond(String id) => '$requests$id/respond/';

  /// `GET ptm-requests/?campus=&ordering=-created_at&limit=100`
  Future<Result<PtmPage>> fetchRequests(int campus) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      requests,
      queryParameters: {
        'campus': campus,
        'ordering': '-created_at',
        'limit': 100,
      },
    );
    return PtmPage.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET ptm-requests/{id}/`
  Future<Result<PtmRequest>> fetchRequest(String id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(request(id));
    return PtmRequest.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET ptm-requests/my-teacher/`
  Future<Result<PtmSelf>> fetchSelf() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(self);
    return PtmSelf.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET ptm-requests/guardians-for-student/?student=` (a bare array).
  Future<Result<List<GuardianContact>>> fetchGuardians(int student) =>
      safeCall(() async {
        final r = await _dio.get<List<dynamic>>(
          guardians,
          queryParameters: {'student': student},
        );
        return [
          for (final g in r.data ?? const [])
            if (g is Map<String, dynamic>) GuardianContact.fromJson(g),
        ];
      });

  /// `POST ptm-requests/`
  Future<Result<PtmRequest>> create(Map<String, Object?> body) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(requests, data: body);
        return PtmRequest.fromJson(unwrapEnvelope(r.data));
      });

  /// `POST ptm-requests/{id}/respond/ {admin_comment, status}`
  Future<Result<PtmRequest>> sendResponse(String id, MeetingReply reply) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          respond(id),
          data: {'admin_comment': reply.comment, 'status': reply.status},
        );
        return PtmRequest.fromJson(unwrapEnvelope(r.data));
      });
}
