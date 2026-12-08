import 'dart:async';

import 'package:flutter/widgets.dart' show EditableText;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/domain/account_security_repository.dart';
import 'package:heuser_erp_mobile/features/account/presentation/security/security_bloc.dart';
import 'package:heuser_erp_mobile/features/account/presentation/security/security_page.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/recovery_codes_cubit.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/recovery_codes_page.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/totp_setup_cubit.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/totp_setup_page.dart';

import '../../helpers/pump_page.dart';
import '../student/presentation/today_harness.dart' show iPhone;
import 'account_fixtures.dart';

class _Repo extends Fake implements AccountSecurityRepository {
  _Repo(this.overview, {this.stale = false});
  final res.Result<SecurityOverview> overview;
  bool stale;
  final ended = <List<int>>[];
  final confirmations = <String>[];
  List<String> activated = <String>[];

  @override
  Future<SecurityOverview?> cached({required int userId}) async => null;
  @override
  Future<res.Result<SecurityOverview>> fetch({required int userId}) async =>
      overview;
  @override
  Future<res.Result<List<SignedInSession>>> endSessions(List<int> ids) async {
    if (stale) {
      return res.fail(
        const Failure.reauthenticationRequired(flows: ['reauthenticate']),
      );
    }
    ended.add(ids);
    return res.ok(const []);
  }

  @override
  Future<res.Result<void>> reauthenticate({
    String? password,
    String? code,
  }) async {
    confirmations.add(password ?? code ?? '');
    stale = false;
    return res.ok(null);
  }

  @override
  Future<res.Result<TotpSetup>> totpSetup() async => res.ok(
    TotpSetup.fromJson(
      accountJson('totp_not_set_up')['meta'] as Map<String, dynamic>,
    ),
  );
  @override
  Future<res.Result<void>> activateTotp(String code) async {
    activated = [...activated, code];
    return code == '000000'
        ? res.fail(
            const Failure.validation(
              code: 'incorrect_code',
              fieldErrors: {'code': 'Incorrect code.'},
            ),
          )
        : res.ok(null);
  }

  @override
  Future<res.Result<RecoveryCodes>> recoveryCodes() async =>
      res.ok(codesFixture());
  @override
  Future<res.Result<RecoveryCodes>> regenerateRecoveryCodes() async =>
      res.ok(codesFixture('recovery_codes_regenerated'));
}

void main() {
  Future<_Repo> pumpSecurity(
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
            SecurityBloc(repo, userId: 1)..add(const SecurityEvent.started()),
        child: SecurityPage(
          onPassword: () async {},
          onSetUpTwoStep: () async {},
          onRecoveryCodes: () async {},
        ),
      ),
      textScale: textScale,
      dark: dark,
    );
    return repo;
  }

  testWidgets('scorecard, two-step off and the captured devices', (
    tester,
  ) async {
    await pumpSecurity(tester, _Repo(res.ok(overviewOff())));
    expect(find.text('Set up'), findsOneWidget);
    expect(find.text('Change password'), findsOneWidget);
    expect(find.text('Off'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('This device'), 300);
    expect(find.text('Heuser app · iPhone · iOS 26.5'), findsOneWidget);
    expect(find.text('Heuser app · Android 17'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Sign out all others'), 300);
  });

  testWidgets('two-step on: codes left and Turn off', (tester) async {
    await pumpSecurity(tester, _Repo(res.ok(overviewOn())));
    expect(find.text('10 left'), findsOneWidget);
    expect(find.text('Turn off'), findsOneWidget);
    expect(find.text('On'), findsOneWidget);
  });

  testWidgets('ending a device on a stale login asks for the password', (
    tester,
  ) async {
    final repo = await pumpSecurity(
      tester,
      _Repo(res.ok(overviewOff()), stale: true),
    );
    await tester.scrollUntilVisible(find.text('Sign out').first, 300);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out').hitTestable().first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out').last);
    await tester.pumpAndSettle();
    expect(find.text("Confirm it's you"), findsOneWidget);
    await tester.enterText(find.byType(EditableText).last, 'changeme123');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(repo.confirmations, ['changeme123']);
    expect(repo.ended.single, hasLength(1));
    expect(find.text('Device signed out.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a failed first load: message and retry', (tester) async {
    await pumpSecurity(tester, _Repo(res.fail(const Failure.timeout())));
    expect(find.text("Couldn't load your security settings"), findsOneWidget);
  });

  testWidgets('lays out at 200% text, dark', (tester) async {
    await pumpSecurity(
      tester,
      _Repo(res.ok(overviewOn())),
      textScale: 2,
      dark: true,
    );
    expect(tester.takeException(), isNull);
  });

  Future<_Repo> pumpSetup(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => TotpSetupCubit(repo)..start().ignore(),
        child: const TotpSetupPage(hasPassword: true),
      ),
      textScale: textScale,
    );
    return repo;
  }

  testWidgets('setup: the key, a wrong code, then the recovery codes', (
    tester,
  ) async {
    final repo = await pumpSetup(tester, _Repo(res.ok(overviewOff())));
    final secret =
        (accountJson('totp_not_set_up')['meta'] as Map)['secret'] as String;
    expect(find.text(TotpSetupPage.grouped(secret)), findsOneWidget);
    expect(find.textContaining('Copy key'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), '000000');
    await tester.pumpAndSettle();
    expect(find.text('Incorrect code.'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), '123456');
    await tester.pumpAndSettle();
    expect(repo.activated.last, '123456');
    expect(find.text('Two-step verification is on'), findsOneWidget);
    expect(find.text("I've saved them"), findsOneWidget);
  });

  testWidgets('setup lays out at 200% text', (tester) async {
    await pumpSetup(tester, _Repo(res.ok(overviewOff())), textScale: 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('recovery codes: shown, and renewed after asking', (
    tester,
  ) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            RecoveryCodesCubit(_Repo(res.ok(overviewOn())))..start().ignore(),
        child: const RecoveryCodesPage(hasPassword: true),
      ),
    );
    expect(find.text('10 of 10 unused'), findsOneWidget);
    expect(find.text('6694 9472'), findsOneWidget);
    await tester.tap(find.text('Get new codes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get new codes').last);
    await tester.pumpAndSettle();
    expect(find.text('6983 0911'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('recovery codes at 200% text', (tester) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            RecoveryCodesCubit(_Repo(res.ok(overviewOn())))..start().ignore(),
        child: const RecoveryCodesPage(hasPassword: true),
      ),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('nothing cached: the skeleton', (tester) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            SecurityBloc(_Pending(), userId: 1)
              ..add(const SecurityEvent.started()),
        child: SecurityPage(
          onPassword: () async {},
          onSetUpTwoStep: () async {},
          onRecoveryCodes: () async {},
        ),
      ),
    );
    expect(find.text('Signed-in devices'), findsOneWidget);
  });
}

class _Pending extends _Repo {
  _Pending() : super(res.ok(const SecurityOverview()));
  @override
  Future<res.Result<SecurityOverview>> fetch({required int userId}) =>
      Completer<res.Result<SecurityOverview>>().future;
}
