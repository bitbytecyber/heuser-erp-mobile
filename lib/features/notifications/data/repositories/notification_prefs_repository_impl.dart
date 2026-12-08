import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/notifications/data/datasources/notification_prefs_api.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notification_prefs_repository.dart';

/// [NotificationPrefsRepository] over [NotificationPrefsApi]; the bundle is
/// cached per user (the cache is wiped on sign-out).
class NotificationPrefsRepositoryImpl implements NotificationPrefsRepository {
  /// Creates the repository.
  NotificationPrefsRepositoryImpl(this._api, JsonFileCache cache)
    : _cache = cache,
      _cached = CachedReads(cache);

  final NotificationPrefsApi _api;
  final JsonFileCache _cache;
  final CachedReads _cached;

  static String _key(int userId) => 'notification_prefs_$userId';

  @override
  Future<NotificationPrefs?> cached({required int userId}) =>
      _cached.read(_key(userId), NotificationPrefs.fromJson);

  @override
  Future<Result<NotificationPrefs>> fetch({required int userId}) =>
      _cached.fetch(_key(userId), _load, (p) => p.toJson());

  Future<Result<NotificationPrefs>> _load() async {
    final (categories, rows, settings) = await (
      _api.fetchCategories(),
      _api.fetchPreferences(),
      _api.fetchSettings(),
    ).wait;
    for (final f in [
      categories.failureOrNull,
      rows.failureOrNull,
      settings.failureOrNull,
    ]) {
      if (f != null) return fail(f);
    }
    return ok(
      NotificationPrefs(
        categories: categories.valueOrNull!,
        preferences: rows.valueOrNull!,
        settings: settings.valueOrNull!,
      ),
    );
  }

  @override
  Future<Result<List<PreferenceRow>>> savePreferences(
    List<PreferenceRow> rows,
  ) => _api.savePreferences(rows);

  @override
  Future<Result<NotificationSettings>> saveSettings(NotificationSettings s) =>
      _api.saveSettings(s);

  @override
  Future<void> remember(NotificationPrefs prefs, {required int userId}) =>
      _cache.write(_key(userId), prefs.toJson());
}
