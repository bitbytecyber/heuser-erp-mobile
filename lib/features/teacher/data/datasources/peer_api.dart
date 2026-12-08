import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/peer_overview.dart';

/// Peer Learning as a subject teacher sees it (`peer_learning/api.py`): the
/// tutor applications of their students to decide, the approved tutors and
/// the classes they run.
class PeerApi {
  /// Creates the api.
  PeerApi(this._dio);

  final Dio _dio;

  /// `peer-learning/overview/?campus=`
  static const overview = 'api/v1/peer-learning/overview/';

  /// `peer-learning/approvals/{id}/{decide|revoke|withdraw}/`
  static String approval(int id, String action) =>
      'api/v1/peer-learning/approvals/$id/$action/';

  /// `peer-learning/classes/{id}/cancel/`
  static String cancelClass(int id) =>
      'api/v1/peer-learning/classes/$id/cancel/';

  /// `peer-learning/sessions/{id}/no-show/`
  static String noShow(int id) => 'api/v1/peer-learning/sessions/$id/no-show/';

  /// `GET overview/?campus=`
  Future<Result<PeerOverview>> fetchOverview(int campus) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      overview,
      queryParameters: {'campus': campus},
    );
    return PeerOverview.fromJson(unwrapEnvelope(r.data));
  });

  /// `POST` one of the actions; the server's answer is not needed (the
  /// overview is read again).
  Future<Result<void>> act(String path, Map<String, Object?> body) =>
      safeCall(() async {
        await _dio.post<Map<String, dynamic>>(path, data: body);
      });
}
