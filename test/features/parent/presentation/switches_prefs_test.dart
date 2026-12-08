import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_user.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';
import 'package:heuser_erp_mobile/features/me/presentation/widgets/portal_switch.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notification_prefs_repository.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/pref_audience.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/prefs/notification_prefs_bloc.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/prefs/notification_prefs_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_cubit.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_scope.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_switch.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../notifications/prefs/prefs_fixtures.dart';
import '../../student/presentation/today_harness.dart' show iPhone;
import '../parent_fixtures.dart';
import 'parent_harness.dart';

class _Auth extends MockBloc<AuthEvent, AuthState> implements AuthBloc;

class _Prefs extends Fake implements NotificationPrefsRepository {
  @override
  Future<NotificationPrefs?> cached({required int userId}) async => null;

  @override
  Future<Result<NotificationPrefs>> fetch({required int userId}) async =>
      ok(prefsFixture());

  @override
  Future<void> remember(NotificationPrefs prefs, {required int userId}) async {}
}

void main() {
  setUpAll(() => registerFallbackValue(const AuthEvent.started()));

  group('WardSwitch', () {
    testWidgets('lists every Ward and switches to the one chosen', (t) async {
      final wards = wardCubit(selected: minahil());
      when(() => wards.select(any())).thenAnswer((_) async {});
      await pumpWardPage<void>(
        t,
        const Center(child: WardSwitch()),
        wards: wards,
      );
      expect(find.text('Minahil Rizvi'), findsOneWidget);
      expect(find.text('AS Level · 2026-27'), findsOneWidget);
      await t.tap(find.text('Minahil Rizvi'));
      await t.pumpAndSettle();
      expect(find.text('Show a child'), findsOneWidget);
      await t.tap(find.text('Zain Chaudhry'));
      await t.pumpAndSettle();
      verify(() => wards.select(1427)).called(1);
    });

    testWidgets('one Ward is a plain label; a left Ward says so', (t) async {
      await pumpWardPage<void>(
        t,
        const Center(child: WardSwitch()),
        wards: wardCubit(selected: zainLeft(), wards: [zainLeft()]),
      );
      expect(find.text('Left college · read only'), findsOneWidget);
      await t.tap(find.text('Zain Chaudhry'));
      await t.pumpAndSettle();
      expect(find.text('Show a child'), findsNothing);
    });

    testWidgets('200% text', (t) async {
      await pumpWardPage<void>(
        t,
        const Center(child: WardSwitch(tone: HContextSwitchTone.band)),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('WardScope', () {
    Future<void> pump(WidgetTester t, WardState state) async {
      final c = FakeWardCubit();
      whenListen(c, const Stream<WardState>.empty(), initialState: state);
      when(c.refresh).thenAnswer((_) async {});
      await pumpWardPage<void>(
        t,
        WardScope(
          title: 'Today',
          builder: (_, w) => Text('for ${w.firstName}'),
        ),
        wards: c,
      );
    }

    testWidgets('builds for the Ward on screen', (t) async {
      await pump(t, WardState.ready(wards: wardsFixture(), selected: zain()));
      expect(find.text('for Zain'), findsOneWidget);
    });

    testWidgets('no Wards and a failure say so', (t) async {
      await pump(t, const WardState.none());
      expect(find.text('No children to show'), findsOneWidget);
      expect(
        find.textContaining('academics@heusercollege.com'),
        findsOneWidget,
      );
      await pump(t, const WardState.failed(offline));
      expect(find.text("Couldn't load your children"), findsOneWidget);
    });
  });

  group('PortalSwitch', () {
    const user = AuthUser(id: 7, email: 'p@heuser.test');
    Future<_Auth> pump(WidgetTester t, Abilities a, Portal p) async {
      final auth = _Auth();
      whenListen(
        auth,
        const Stream<AuthState>.empty(),
        initialState: AuthState.authenticated(
          user: user,
          abilities: a,
          portal: p,
        ),
      );
      iPhone(t);
      await pumpPage(
        t,
        BlocProvider<AuthBloc>.value(
          value: auth,
          child: const Center(child: PortalSwitch()),
        ),
      );
      return auth;
    }

    testWidgets('a parent who applied can switch to Applications', (t) async {
      final auth = await pump(
        t,
        const Abilities(
          capabilities: {'adm_apply.use', 'dashboard.view_parent'},
        ),
        Portal.parent,
      );
      expect(find.text('Parent portal'), findsOneWidget);
      expect(find.text('Also on this account: Applications'), findsOneWidget);
      await t.tap(find.text('Parent portal'));
      await t.pumpAndSettle();
      await t.tap(find.text('Applications'));
      await t.pumpAndSettle();
      verify(() => auth.add(const AuthEvent.portalSwitched(Portal.apply)))
          .called(1);
    });

    testWidgets('a single portal shows nothing', (t) async {
      await pump(t, Abilities.fromJson(parentJson('abilities')), Portal.parent);
      expect(find.text('Parent portal'), findsNothing);
    });
  });

  group('Notification preferences for a Guardian', () {
    Future<void> pump(WidgetTester t, {double textScale = 1}) async {
      iPhone(t);
      await pumpPage(
        t,
        BlocProvider(
          create: (_) =>
              NotificationPrefsBloc(_Prefs(), userId: 7)
                ..add(const NotificationPrefsEvent.started()),
          child: const NotificationPrefsPage(audience: PrefAudience.parent),
        ),
        textScale: textScale,
      );
    }

    testWidgets(
      'the Ward first; locked parent.* say college policy (captured)',
      (t) async {
        await pump(t);
        expect(find.text('About your child'), findsOneWidget);
        expect(find.text('Suspension and probation'), findsOneWidget);
        expect(find.text('Required by college policy'), findsWidgets);
        // Student-only categories are not a Guardian's.
        expect(find.text('My work'), findsNothing);
      },
    );

    testWidgets('200% text', (t) async {
      await pump(t, textScale: 2);
      expect(t.takeException(), isNull);
    });
  });
}
