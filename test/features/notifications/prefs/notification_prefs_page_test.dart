import 'dart:async';

import 'package:flutter/cupertino.dart' show CupertinoSwitch;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notification_prefs_repository.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/prefs/notification_prefs_bloc.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/prefs/notification_prefs_page.dart';

import '../../../helpers/pump_page.dart';
import '../../student/presentation/today_harness.dart' show iPhone;
import 'prefs_fixtures.dart';

class _Repo extends Fake implements NotificationPrefsRepository {
  _Repo(this.result, {this.saveFails = false});
  final res.Result<NotificationPrefs> result;
  final bool saveFails;
  final saved = <List<PreferenceRow>>[];
  final settings = <NotificationSettings>[];

  @override
  Future<NotificationPrefs?> cached({required int userId}) async => null;

  @override
  Future<res.Result<NotificationPrefs>> fetch({required int userId}) async =>
      result;

  @override
  Future<res.Result<List<PreferenceRow>>> savePreferences(
    List<PreferenceRow> rows,
  ) async {
    saved.add(rows);
    return saveFails
        ? res.fail(const Failure.validation(code: 'x', message: 'Refused.'))
        : res.ok(rows);
  }

  @override
  Future<res.Result<NotificationSettings>> saveSettings(
    NotificationSettings s,
  ) async {
    settings.add(s);
    return res.ok(s);
  }

  @override
  Future<void> remember(NotificationPrefs prefs, {required int userId}) async {}
}

class _Pending extends _Repo {
  _Pending() : super(res.ok(const NotificationPrefs()));
  @override
  Future<res.Result<NotificationPrefs>> fetch({required int userId}) =>
      Completer<res.Result<NotificationPrefs>>().future;
}

void main() {
  Future<_Repo> pump(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
    bool dark = false,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            NotificationPrefsBloc(repo, userId: 1)
              ..add(const NotificationPrefsEvent.started()),
        child: const NotificationPrefsPage(),
      ),
      textScale: textScale,
      dark: dark,
    );
    return repo;
  }

  final captured = prefsFixture().copyWith(
    settings: const NotificationSettings(),
  );

  testWidgets('sections, chips and the required category (captured)', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(captured)));
    expect(find.text('Quiet hours'), findsOneWidget);
    expect(find.text('From the college'), findsOneWidget);
    expect(find.text('Emergency Announcement'), findsOneWidget);
    expect(find.text('Required by the college'), findsWidgets);
    expect(find.text('Staff Check-In'), findsNothing);
    expect(find.text('HR Notice'), findsNothing);
    await tester.scrollUntilVisible(find.text('Support Ticket Resolved'), 400);
    expect(find.text('Helpdesk'), findsOneWidget);
  });

  testWidgets('tapping a chip saves both in-app transports', (tester) async {
    final repo = await pump(tester, _Repo(res.ok(captured)));
    await tester.tap(find.text('In the app').first);
    await tester.pumpAndSettle();
    expect(
      repo.saved.single.map((r) => (r.categoryKey, r.transport, r.enabled)),
      [
        ('announcement.general', 'in_app', false),
        ('announcement.general', 'websocket', false),
      ],
    );
  });

  testWidgets('quiet hours switch on with 22:00 to 07:00', (tester) async {
    final repo = await pump(tester, _Repo(res.ok(captured)));
    await tester.tap(find.byType(CupertinoSwitch));
    await tester.pumpAndSettle();
    expect(repo.settings.single.quietHoursStart, '22:00:00');
    expect(find.text('From'), findsOneWidget);
    expect(find.text('Until'), findsOneWidget);
  });

  testWidgets('a refused change says why', (tester) async {
    await pump(tester, _Repo(res.ok(captured), saveFails: true));
    await tester.tap(find.text('Email').first);
    await tester.pump();
    await tester.pump();
    expect(find.text('Refused.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a failed first load: message and retry', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.noConnection())));
    expect(
      find.text("Couldn't load your notification settings"),
      findsOneWidget,
    );
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('nothing cached: the skeleton', (tester) async {
    await pump(tester, _Pending());
    expect(find.text('Quiet hours'), findsOneWidget);
  });

  testWidgets('lays out at 200% text, dark', (tester) async {
    await pump(tester, _Repo(res.ok(captured)), textScale: 2, dark: true);
    expect(tester.takeException(), isNull);
  });

  testWidgets('quiet hours at 200% text stack the times', (tester) async {
    await pump(
      tester,
      _Repo(
        res.ok(
          captured.copyWith(
            settings: const NotificationSettings(
              quietHoursEnabled: true,
              quietHoursStart: '22:00:00',
              quietHoursEnd: '07:00:00',
            ),
          ),
        ),
      ),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(find.text('10:00 PM'), findsOneWidget);
    final from = tester.getTopLeft(find.text('From'));
    final until = tester.getTopLeft(find.text('Until'));
    expect(until.dy, greaterThan(from.dy));
  });
}
