import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';

/// Notification categories, the user's saved preferences and delivery
/// settings, cache first.
abstract interface class NotificationPrefsRepository {
  /// The cached bundle, or `null`.
  Future<NotificationPrefs?> cached({required int userId});

  /// Categories, preferences and settings in one go; a success is cached.
  Future<Result<NotificationPrefs>> fetch({required int userId});

  /// Upserts [rows]; answers with what the server saved.
  Future<Result<List<PreferenceRow>>> savePreferences(List<PreferenceRow> rows);

  /// Replaces the delivery settings.
  Future<Result<NotificationSettings>> saveSettings(NotificationSettings s);

  /// Writes [prefs] as the cached copy (after a saved change).
  Future<void> remember(NotificationPrefs prefs, {required int userId});
}
