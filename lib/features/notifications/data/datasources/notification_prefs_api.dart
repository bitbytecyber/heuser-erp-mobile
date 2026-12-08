import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';

/// Notification categories, the user's preferences and delivery settings.
/// Every response comes in the `{ok, data}` envelope; refusals are
/// `400 {ok: false, code, message, details}`.
class NotificationPrefsApi {
  /// Creates the api.
  NotificationPrefsApi(this._dio);

  final Dio _dio;

  /// `notification-categories/` (limit/offset; the default limit is 10).
  static const categories = 'api/v1/notification-categories/';

  /// `notifications/preferences/`
  static const preferences = 'api/v1/notifications/preferences/';

  /// `notifications/settings/`
  static const settings = 'api/v1/notifications/settings/';

  /// `GET notification-categories/?limit=100`: every category, staff ones
  /// included (the domain keeps the student's).
  Future<Result<List<NotificationCategory>>> fetchCategories() =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          categories,
          queryParameters: {'limit': 100},
        );
        final results = unwrapEnvelope(r.data)['results'];
        return [
          if (results is List)
            for (final e in results)
              if (e is Map)
                NotificationCategory.fromJson(Map<String, dynamic>.from(e)),
        ];
      });

  /// `GET preferences/`: the sparse saved rows.
  Future<Result<List<PreferenceRow>>> fetchPreferences() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(preferences);
    return _rows(r.data);
  });

  /// `PUT preferences/ {preferences: [...]}`: upserts [rows] and answers with
  /// them. Switching off a category the college requires is a `400`.
  Future<Result<List<PreferenceRow>>> savePreferences(
    List<PreferenceRow> rows,
  ) => safeCall(() async {
    final r = await _dio.put<Map<String, dynamic>>(
      preferences,
      data: {
        'preferences': [
          for (final p in rows)
            {
              'category_key': ?p.categoryKey,
              'transport': p.transport,
              'enabled': p.enabled,
            },
        ],
      },
    );
    return _rows(r.data);
  });

  /// `GET settings/`
  Future<Result<NotificationSettings>> fetchSettings() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(settings);
    return NotificationSettings.fromJson(unwrapEnvelope(r.data));
  });

  /// `PUT settings/` with the full object.
  Future<Result<NotificationSettings>> saveSettings(NotificationSettings s) =>
      safeCall(() async {
        final r = await _dio.put<Map<String, dynamic>>(
          settings,
          data: s.toJson(),
        );
        return NotificationSettings.fromJson(unwrapEnvelope(r.data));
      });

  static List<PreferenceRow> _rows(Object? body) {
    final list = unwrapEnvelope(body)['preferences'];
    return [
      if (list is List)
        for (final e in list)
          if (e is Map) PreferenceRow.fromJson(Map<String, dynamic>.from(e)),
    ];
  }
}
