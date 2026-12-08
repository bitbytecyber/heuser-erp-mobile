import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';

// Every fixture under test/fixtures/notifications/ was captured from the
// local backend (:8095) as the demo student, 2026-11-30:
//   categories.json       GET notification-categories/?limit=100
//   preferences.json      GET notifications/preferences/ (2 saved rows)
//   preferences_put.json  PUT preferences/ (library.due_soon in_app+websocket off)
//   preferences_locked_error.json  PUT disabling announcement.emergency (400)
//   settings.json / settings_put.json  GET / PUT notifications/settings/
//   inbox.json / inbox_after_dismiss.json  GET notifications/?is_dismissed=false
//   dismiss.json / mark_read.json  POST {id}/dismiss/ and {id}/mark-read/

/// Raw JSON of a captured notifications response.
Map<String, dynamic> notificationsJson(String name) => jsonDecode(
  File('test/fixtures/notifications/$name.json').readAsStringSync(),
) as Map<String, dynamic>;

Map<String, dynamic> _data(String name) =>
    notificationsJson(name)['data'] as Map<String, dynamic>;

/// The 74 captured categories.
List<NotificationCategory> categoriesFixture() => [
  for (final c in _data('categories')['results'] as List)
    NotificationCategory.fromJson(c as Map<String, dynamic>),
];

/// The captured saved rows.
List<PreferenceRow> preferencesFixture([String name = 'preferences']) => [
  for (final p in _data(name)['preferences'] as List)
    PreferenceRow.fromJson(p as Map<String, dynamic>),
];

/// The captured settings.
NotificationSettings settingsFixture([String name = 'settings']) =>
    NotificationSettings.fromJson(_data(name));

/// Everything the page shows.
NotificationPrefs prefsFixture() => NotificationPrefs(
  categories: categoriesFixture(),
  preferences: preferencesFixture(),
  settings: settingsFixture(),
);

/// One category by key.
NotificationCategory category(String key) =>
    categoriesFixture().firstWhere((c) => c.key == key);
