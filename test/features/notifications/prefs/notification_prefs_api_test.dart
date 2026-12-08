import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/notifications/data/datasources/notification_prefs_api.dart';
import 'package:heuser_erp_mobile/features/notifications/data/datasources/notifications_api.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/data/repositories/notification_prefs_repository_impl.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import 'prefs_fixtures.dart';

void main() {
  (Dio, StubAdapter) dio(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    return (
      Dio(BaseOptions(baseUrl: 'https://api.test/'))
        ..httpClientAdapter = adapter,
      adapter,
    );
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    expect(NotificationPrefsApi.categories, 'api/v1/notification-categories/');
    expect(
      NotificationPrefsApi.preferences,
      'api/v1/notifications/preferences/',
    );
    expect(NotificationPrefsApi.settings, 'api/v1/notifications/settings/');
  });

  test('categories ask for 100 and parse the captured page', () async {
    final (d, a) = dio([StubReply(200, notificationsJson('categories'))]);
    final list = value(await NotificationPrefsApi(d).fetchCategories());
    expect(a.requests.single.queryParameters, {'limit': 100});
    expect(list, hasLength(74));
    final e = list.firstWhere((c) => c.key == 'announcement.emergency');
    expect(e.allowUserDisable, isFalse);
    expect(e.defaultTransports, ['in_app', 'websocket', 'push']);
  });

  test('preferences: GET parses; PUT sends the rows', () async {
    final (d, a) = dio([
      StubReply(200, notificationsJson('preferences')),
      StubReply(200, notificationsJson('preferences_put')),
    ]);
    final api = NotificationPrefsApi(d);
    expect(value(await api.fetchPreferences()).first.transport, 'email');
    final saved = value(
      await api.savePreferences(const [
        PreferenceRow(
          categoryKey: 'library.due_soon',
          transport: 'in_app',
          enabled: false,
        ),
        PreferenceRow(transport: 'push', enabled: false),
      ]),
    );
    final put = a.requests.last;
    expect((put.method, put.path), ('PUT', NotificationPrefsApi.preferences));
    expect(put.data, {
      'preferences': [
        {
          'category_key': 'library.due_soon',
          'transport': 'in_app',
          'enabled': false,
        },
        {'transport': 'push', 'enabled': false},
      ],
    });
    expect(saved.map((r) => r.transport), ['in_app', 'websocket']);
  });

  test('switching off a required category is a validation failure', () async {
    final (d, _) = dio([
      StubReply(400, notificationsJson('preferences_locked_error')),
    ]);
    final f = (await NotificationPrefsApi(d).savePreferences(const []))
        .failureOrNull;
    expect(f, isA<Validation>());
    expect((f! as Validation).message, contains('cannot be disabled'));
  });

  test('settings: GET and the full-object PUT', () async {
    final (d, a) = dio([
      StubReply(200, notificationsJson('settings')),
      StubReply(200, notificationsJson('settings_put')),
    ]);
    final api = NotificationPrefsApi(d);
    expect(value(await api.fetchSettings()).digestMode, 'daily');
    const s = NotificationSettings(
      quietHoursStart: '22:00:00',
      quietHoursEnd: '07:00:00',
    );
    final saved = value(await api.saveSettings(s));
    expect(a.requests.last.method, 'PUT');
    expect(a.requests.last.data, {
      'quiet_hours_enabled': false,
      'quiet_hours_start': '22:00:00',
      'quiet_hours_end': '07:00:00',
      'digest_mode': 'off',
    });
    expect(saved.quietHoursEnd, '07:00:00');
  });

  test('the inbox asks for undismissed rows; dismiss posts', () async {
    final (d, a) = dio([
      StubReply(200, notificationsJson('inbox')),
      StubReply(200, notificationsJson('dismiss')),
    ]);
    final api = NotificationsApi(d);
    final page = value(await api.page(1));
    expect(a.requests.first.queryParameters, {
      'page': 1,
      'is_dismissed': false,
    });
    expect(page.items, hasLength(5));
    expect(page.items.first.title, 'Counselling session moved');
    expect((await api.dismiss(4)).isOk, isTrue);
    expect(
      (a.requests.last.method, a.requests.last.path),
      ('POST', 'api/v1/notifications/4/dismiss/'),
    );
  });

  test('the repository fetches all three, caches, and remembers', () async {
    final dir = Directory.systemTemp.createTempSync('prefs');
    addTearDown(() => dir.deleteSync(recursive: true));
    final cache = JsonFileCache('t', root: () async => dir);
    final d = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = PathAdapter({
        NotificationPrefsApi.categories: StubReply(
          200,
          notificationsJson('categories'),
        ),
        NotificationPrefsApi.preferences: StubReply(
          200,
          notificationsJson('preferences'),
        ),
        NotificationPrefsApi.settings: StubReply(
          200,
          notificationsJson('settings'),
        ),
      });
    final repo = NotificationPrefsRepositoryImpl(
      NotificationPrefsApi(d),
      cache,
    );
    expect(await repo.cached(userId: 1), isNull);
    final p = value(await repo.fetch(userId: 1));
    expect((p.categories.length, p.preferences.length), (74, 2));
    expect((await repo.cached(userId: 1))!.settings, p.settings);
    await repo.remember(p.copyWith(preferences: const []), userId: 1);
    expect((await repo.cached(userId: 1))!.preferences, isEmpty);
  });

  test('one failed read fails the whole fetch', () async {
    final dir = Directory.systemTemp.createTempSync('prefs');
    addTearDown(() => dir.deleteSync(recursive: true));
    final (d, _) = dio([const StubReply(500)]);
    final repo = NotificationPrefsRepositoryImpl(
      NotificationPrefsApi(d),
      JsonFileCache('t', root: () async => dir),
    );
    expect((await repo.fetch(userId: 1)).failureOrNull, isA<Server>());
  });
}
