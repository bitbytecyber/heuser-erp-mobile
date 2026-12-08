import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notice.dart';

/// The notice board (`announcements/`): published notices the server scopes
/// to the account, for a Guardian or a teacher alike.
class NoticesApi {
  /// Creates the api.
  NoticesApi(this._dio);

  final Dio _dio;

  /// `announcements/` (published, newest first; scoped by the server).
  static const notices = 'api/v1/announcements/';

  /// `GET announcements/?status=published&ordering=-published_at&limit=&offset=`
  Future<Result<NoticePage>> fetchNotices({int limit = 20, int offset = 0}) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          notices,
          queryParameters: {
            'status': 'published',
            'ordering': '-published_at',
            'limit': limit,
            'offset': offset,
          },
        );
        return NoticePage.fromJson(unwrapEnvelope(r.data));
      });
}
