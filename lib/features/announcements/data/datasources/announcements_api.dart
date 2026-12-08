import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/audience_options.dart';

/// The web's announcement endpoints (`notifications/api/announcement_views
/// .py`, enveloped `{ok, data, meta}`): the list the server scopes to the
/// caller (their own, their campuses' if they may write, and what they
/// received), one announcement, a draft saved or changed, sent now; the
/// audience preview (`notifications/audience-preview/`, writes nothing);
/// the roles (`rbac/roles/`) and people (`users/?search=`, `user.view`)
/// an audience is picked from.
class AnnouncementsApi {
  /// Creates the api.
  AnnouncementsApi(this._dio);

  final Dio _dio;

  /// `announcements/`
  static const list = 'api/v1/announcements/';

  /// `announcements/{id}/`
  static String one(int id) => '$list$id/';

  /// `announcements/{id}/publish/`
  static String publishPath(int id) => '$list$id/publish/';

  /// `notifications/audience-preview/`
  static const previewPath = 'api/v1/notifications/audience-preview/';

  /// `rbac/roles/`
  static const rolesPath = 'api/v1/rbac/roles/';

  /// `users/`
  static const peoplePath = 'api/v1/users/';

  /// Rows a page.
  static const pageSize = 20;

  /// `GET announcements/?status=&limit=&offset=&ordering=-created_at`
  Future<Result<AnnouncementsPage>> fetchList(String? status, int offset) =>
      safeCall(() async {
        final r = await _dio.get<Object?>(
          list,
          queryParameters: {
            'status': ?status,
            'ordering': '-created_at',
            'limit': pageSize,
            'offset': offset,
          },
        );
        return AnnouncementsPage.fromJson(unwrapEnvelope(r.data));
      });

  /// `GET announcements/{id}/`
  Future<Result<Announcement>> fetchOne(int id) => safeCall(() async {
    final r = await _dio.get<Object?>(one(id));
    return Announcement.fromJson(unwrapEnvelope(r.data));
  });

  /// `POST announcements/` (a new draft) or `PATCH announcements/{id}/`.
  Future<Result<Announcement>> save(Map<String, dynamic> body, {int? id}) =>
      safeCall(() async {
        final r = id == null
            ? await _dio.post<Object?>(list, data: body)
            : await _dio.patch<Object?>(one(id), data: body);
        return Announcement.fromJson(unwrapEnvelope(r.data));
      });

  /// `POST announcements/{id}/publish/` `{}`: now.
  Future<Result<Announcement>> publish(int id) => safeCall(() async {
    final r = await _dio.post<Object?>(
      publishPath(id),
      data: <String, Object?>{},
    );
    return Announcement.fromJson(unwrapEnvelope(r.data));
  });

  /// `POST notifications/audience-preview/` `{combinator, clauses}`.
  Future<Result<AudiencePreview>> preview(Map<String, dynamic> filter) =>
      safeCall(() async {
        final r = await _dio.post<Object?>(previewPath, data: filter);
        return AudiencePreview.fromJson(unwrapEnvelope(r.data));
      });

  /// `GET rbac/roles/?ordering=name&limit=100`
  Future<Result<List<RoleOption>>> roles() => safeCall(() async {
    final r = await _dio.get<Object?>(
      rolesPath,
      queryParameters: {'ordering': 'name', 'limit': 100},
    );
    final rows = unwrapEnvelope(r.data)['results'] as List? ?? const [];
    return [
      for (final e in rows) RoleOption.fromJson(e as Map<String, dynamic>),
    ];
  });

  /// `GET users/?search=`
  Future<Result<List<PersonOption>>> people(String query) => safeCall(() async {
    final r = await _dio.get<Object?>(
      peoplePath,
      queryParameters: {'search': query, 'limit': 20},
    );
    final rows = unwrapEnvelope(r.data)['results'] as List? ?? const [];
    return [
      for (final e in rows) PersonOption.fromJson(e as Map<String, dynamic>),
    ];
  });
}
