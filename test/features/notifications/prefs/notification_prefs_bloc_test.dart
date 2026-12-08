import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notification_prefs_repository.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/preference_matrix.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/prefs/notification_prefs_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'prefs_fixtures.dart';

class _Repo extends Mock implements NotificationPrefsRepository;

void main() {
  late _Repo repo;
  final prefs = prefsFixture();
  final empty = prefs.copyWith(preferences: const []);
  const offline = Failure.noConnection();
  NotificationPrefsBloc build() => NotificationPrefsBloc(repo, userId: 1);

  setUpAll(() {
    registerFallbackValue(const NotificationSettings());
    registerFallbackValue(const NotificationPrefs());
  });
  setUp(() {
    repo = _Repo();
    when(() => repo.remember(any(), userId: 1)).thenAnswer((_) async {});
  });
  void cache(NotificationPrefs? p) =>
      when(() => repo.cached(userId: 1)).thenAnswer((_) async => p);
  void network(res.Result<NotificationPrefs> r) =>
      when(() => repo.fetch(userId: 1)).thenAnswer((_) async => r);

  blocTest<NotificationPrefsBloc, NotificationPrefsState>(
    'cache, then fresh',
    setUp: () {
      cache(empty);
      network(res.ok(prefs));
    },
    build: build,
    act: (b) => b.add(const NotificationPrefsEvent.started()),
    expect: () => [
      NotificationPrefsState.ready(prefs: empty, refreshing: true),
      NotificationPrefsState.ready(prefs: prefs),
    ],
  );

  blocTest<NotificationPrefsBloc, NotificationPrefsState>(
    'no cache, failure; retry loads',
    setUp: () {
      cache(null);
      network(res.fail(offline));
    },
    build: build,
    act: (b) async {
      b.add(const NotificationPrefsEvent.started());
      await b.stream.firstWhere((s) => s is NotificationPrefsFailed);
      network(res.ok(prefs));
      b.add(const NotificationPrefsEvent.refreshed());
    },
    expect: () => [
      const NotificationPrefsState.failure(offline),
      const NotificationPrefsState.loading(),
      NotificationPrefsState.ready(prefs: prefs),
    ],
  );

  blocTest<NotificationPrefsBloc, NotificationPrefsState>(
    'a failed refresh keeps the content with the failure',
    setUp: () => network(res.fail(offline)),
    build: build,
    seed: () => NotificationPrefsState.ready(prefs: prefs),
    act: (b) => b.add(const NotificationPrefsEvent.refreshed()),
    expect: () => [
      NotificationPrefsState.ready(prefs: prefs, refreshing: true),
      NotificationPrefsState.ready(prefs: prefs, failure: offline),
    ],
  );

  const off = [
    PreferenceRow(
      categoryKey: 'library.due_soon',
      transport: 'in_app',
      enabled: false,
    ),
    PreferenceRow(
      categoryKey: 'library.due_soon',
      transport: 'websocket',
      enabled: false,
    ),
  ];

  blocTest<NotificationPrefsBloc, NotificationPrefsState>(
    'toggle: shown at once, saved, remembered',
    setUp: () =>
        when(() => repo.savePreferences(off))
            .thenAnswer((_) async => res.ok(off)),
    build: build,
    seed: () => NotificationPrefsState.ready(prefs: prefs),
    act: (b) => b.add(
      const NotificationPrefsEvent.toggled(
        categoryKey: 'library.due_soon',
        transport: PrefTransport.inApp,
        enabled: false,
      ),
    ),
    expect: () => [
      isA<NotificationPrefsReady>().having(
        (s) => s.prefs.preferences
            .where((r) => r.categoryKey == 'library.due_soon')
            .length,
        'rows',
        3,
      ),
      // The saved rows equal the optimistic ones: no second emission.
    ],
    verify: (_) {
      verify(() => repo.savePreferences(off)).called(1);
      verify(() => repo.remember(any(), userId: 1)).called(1);
    },
  );

  blocTest<NotificationPrefsBloc, NotificationPrefsState>(
    'toggle refused: rolled back with the failure',
    setUp: () => when(() => repo.savePreferences(off)).thenAnswer(
      (_) async => res.fail(const Failure.validation(code: 'VALIDATION_ERROR')),
    ),
    build: build,
    seed: () => NotificationPrefsState.ready(prefs: prefs),
    act: (b) => b.add(
      const NotificationPrefsEvent.toggled(
        categoryKey: 'library.due_soon',
        transport: PrefTransport.inApp,
        enabled: false,
      ),
    ),
    skip: 1,
    expect: () => [
      isA<NotificationPrefsReady>()
          .having(
            (s) => s.prefs.preferences.toSet(),
            'rows',
            prefs.preferences.toSet(),
          )
          .having((s) => s.saveFailureSeq, 'seq', 1)
          .having((s) => s.saveFailure, 'failure', isA<Validation>()),
    ],
  );

  blocTest<NotificationPrefsBloc, NotificationPrefsState>(
    'toggling a locked or unknown category does nothing',
    build: build,
    seed: () => NotificationPrefsState.ready(prefs: prefs),
    act: (b) => b
      ..add(
        const NotificationPrefsEvent.toggled(
          categoryKey: 'announcement.emergency',
          transport: PrefTransport.push,
          enabled: false,
        ),
      )
      ..add(
        const NotificationPrefsEvent.toggled(
          categoryKey: 'nope',
          transport: PrefTransport.push,
          enabled: false,
        ),
      ),
    expect: () => <NotificationPrefsState>[],
  );

  const quiet = NotificationSettings(
    quietHoursEnabled: true,
    quietHoursStart: '22:00:00',
    quietHoursEnd: '07:00:00',
  );

  blocTest<NotificationPrefsBloc, NotificationPrefsState>(
    'settings: shown at once and saved',
    setUp: () =>
        when(() => repo.saveSettings(quiet))
            .thenAnswer((_) async => res.ok(quiet)),
    build: build,
    seed: () => NotificationPrefsState.ready(prefs: empty),
    act: (b) => b.add(const NotificationPrefsEvent.settingsChanged(quiet)),
    expect: () => [
      NotificationPrefsState.ready(prefs: empty.copyWith(settings: quiet)),
    ],
    verify: (_) => verify(() => repo.remember(any(), userId: 1)).called(1),
  );

  blocTest<NotificationPrefsBloc, NotificationPrefsState>(
    'settings refused: rolled back with the failure',
    setUp: () =>
        when(() => repo.saveSettings(quiet))
            .thenAnswer((_) async => res.fail(offline)),
    build: build,
    seed: () => NotificationPrefsState.ready(prefs: empty),
    act: (b) => b.add(const NotificationPrefsEvent.settingsChanged(quiet)),
    expect: () => [
      NotificationPrefsState.ready(prefs: empty.copyWith(settings: quiet)),
      NotificationPrefsState.ready(
        prefs: empty,
        saveFailure: offline,
        saveFailureSeq: 1,
      ),
    ],
  );

  blocTest<NotificationPrefsBloc, NotificationPrefsState>(
    'changes while loading are ignored',
    build: build,
    act: (b) => b.add(const NotificationPrefsEvent.settingsChanged(quiet)),
    expect: () => <NotificationPrefsState>[],
  );
}
