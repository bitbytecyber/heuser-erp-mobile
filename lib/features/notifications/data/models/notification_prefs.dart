import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_prefs.freezed.dart';
part 'notification_prefs.g.dart';

/// One row of `GET notification-categories/` (`NotificationCategory`).
@freezed
abstract class NotificationCategory with _$NotificationCategory {
  /// Creates a category.
  const factory NotificationCategory({
    required int id,
    required String key,
    required String label,
    @Default('') String description,

    /// Transports the college sends this category on. Empty means the
    /// backend default (`in_app` + `websocket`).
    @JsonKey(name: 'default_transports')
    @Default(<String>[])
    List<String> defaultTransports,

    /// `false`: the college requires it; a user row cannot switch it off.
    @JsonKey(name: 'allow_user_disable') @Default(true) bool allowUserDisable,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
  }) = _NotificationCategory;

  /// From JSON.
  factory NotificationCategory.fromJson(Map<String, dynamic> json) =>
      _$NotificationCategoryFromJson(json);
}

/// One saved preference (`GET/PUT notifications/preferences/`). The list is
/// sparse: only rows the user saved. A `null` [categoryKey] is a global,
/// per-transport override.
@freezed
abstract class PreferenceRow with _$PreferenceRow {
  /// Creates a row.
  const factory PreferenceRow({
    required String transport,
    required bool enabled,
    @JsonKey(name: 'category_key') String? categoryKey,
  }) = _PreferenceRow;

  /// From JSON (`category_id` is ignored).
  factory PreferenceRow.fromJson(Map<String, dynamic> json) =>
      _$PreferenceRowFromJson(json);
}

/// `GET/PUT notifications/settings/`. Times are `HH:MM:SS`; the PUT takes
/// the full object.
@freezed
abstract class NotificationSettings with _$NotificationSettings {
  /// Creates the settings.
  const factory NotificationSettings({
    @JsonKey(name: 'quiet_hours_enabled')
    @Default(false)
    bool quietHoursEnabled,
    @JsonKey(name: 'quiet_hours_start') String? quietHoursStart,
    @JsonKey(name: 'quiet_hours_end') String? quietHoursEnd,

    /// `off`, `daily` or `weekly`.
    @JsonKey(name: 'digest_mode') @Default('off') String digestMode,
  }) = _NotificationSettings;

  /// From JSON.
  factory NotificationSettings.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsFromJson(json);
}

/// Everything the preferences page shows, cached as one document.
@freezed
abstract class NotificationPrefs with _$NotificationPrefs {
  /// Creates the bundle.
  const factory NotificationPrefs({
    @Default(<NotificationCategory>[]) List<NotificationCategory> categories,
    @Default(<PreferenceRow>[]) List<PreferenceRow> preferences,
    @Default(NotificationSettings()) NotificationSettings settings,
  }) = _NotificationPrefs;

  /// From JSON (the cached copy).
  factory NotificationPrefs.fromJson(Map<String, dynamic> json) =>
      _$NotificationPrefsFromJson(json);
}
