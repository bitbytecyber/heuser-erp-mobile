// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_prefs.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationCategory _$NotificationCategoryFromJson(
  Map<String, dynamic> json,
) => _NotificationCategory(
  id: (json['id'] as num).toInt(),
  key: json['key'] as String,
  label: json['label'] as String,
  description: json['description'] as String? ?? '',
  defaultTransports:
      (json['default_transports'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  allowUserDisable: json['allow_user_disable'] as bool? ?? true,
  isActive: json['is_active'] as bool? ?? true,
);

Map<String, dynamic> _$NotificationCategoryToJson(
  _NotificationCategory instance,
) => <String, dynamic>{
  'id': instance.id,
  'key': instance.key,
  'label': instance.label,
  'description': instance.description,
  'default_transports': instance.defaultTransports,
  'allow_user_disable': instance.allowUserDisable,
  'is_active': instance.isActive,
};

_PreferenceRow _$PreferenceRowFromJson(Map<String, dynamic> json) =>
    _PreferenceRow(
      transport: json['transport'] as String,
      enabled: json['enabled'] as bool,
      categoryKey: json['category_key'] as String?,
    );

Map<String, dynamic> _$PreferenceRowToJson(_PreferenceRow instance) =>
    <String, dynamic>{
      'transport': instance.transport,
      'enabled': instance.enabled,
      'category_key': instance.categoryKey,
    };

_NotificationSettings _$NotificationSettingsFromJson(
  Map<String, dynamic> json,
) => _NotificationSettings(
  quietHoursEnabled: json['quiet_hours_enabled'] as bool? ?? false,
  quietHoursStart: json['quiet_hours_start'] as String?,
  quietHoursEnd: json['quiet_hours_end'] as String?,
  digestMode: json['digest_mode'] as String? ?? 'off',
);

Map<String, dynamic> _$NotificationSettingsToJson(
  _NotificationSettings instance,
) => <String, dynamic>{
  'quiet_hours_enabled': instance.quietHoursEnabled,
  'quiet_hours_start': instance.quietHoursStart,
  'quiet_hours_end': instance.quietHoursEnd,
  'digest_mode': instance.digestMode,
};

_NotificationPrefs _$NotificationPrefsFromJson(
  Map<String, dynamic> json,
) => _NotificationPrefs(
  categories:
      (json['categories'] as List<dynamic>?)
          ?.map((e) => NotificationCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <NotificationCategory>[],
  preferences:
      (json['preferences'] as List<dynamic>?)
          ?.map((e) => PreferenceRow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PreferenceRow>[],
  settings: json['settings'] == null
      ? const NotificationSettings()
      : NotificationSettings.fromJson(json['settings'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NotificationPrefsToJson(_NotificationPrefs instance) =>
    <String, dynamic>{
      'categories': instance.categories.map((e) => e.toJson()).toList(),
      'preferences': instance.preferences.map((e) => e.toJson()).toList(),
      'settings': instance.settings.toJson(),
    };
