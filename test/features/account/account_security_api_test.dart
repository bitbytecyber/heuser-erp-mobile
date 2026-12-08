import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/auth/auth_signals.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/account/data/datasources/account_security_api.dart';
import 'package:heuser_erp_mobile/features/account/data/repositories/account_security_repository_impl.dart';

import '../../helpers/path_adapter.dart';
import '../../helpers/stub_adapter.dart';
import 'account_fixtures.dart';

void main() {
  (AccountSecurityApi, PathAdapter) api(Map<String, StubReply> replies) {
    final adapter = PathAdapter(replies);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (AccountSecurityApi(dio), adapter);
  }

  StubReply r(int status, String name) => StubReply(status, accountJson(name));
  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths are the allauth app client', () {
    expect(
      AccountSecurityApi.totp,
      '_allauth/app/v1/account/authenticators/totp',
    );
    expect(AccountSecurityApi.sessions, '_allauth/app/v1/auth/sessions');
    expect(
      AccountSecurityApi.mfaReauthenticate,
      '_allauth/app/v1/auth/2fa/reauthenticate',
    );
  });

  test('overview reads: password, authenticators, sessions', () async {
    final (x, _) = api({
      AccountSecurityApi.session: r(200, 'session'),
      AccountSecurityApi.authenticators: r(200, 'authenticators_totp'),
      AccountSecurityApi.sessions: r(200, 'sessions'),
    });
    expect(value(await x.fetchHasUsablePassword()), isTrue);
    final auths = value(await x.fetchAuthenticators());
    expect(auths.map((e) => e.type), ['totp', 'recovery_codes']);
    expect(auths.last.unusedCodeCount, 10);
    final sessions = value(await x.fetchSessions());
    expect(sessions.where((s) => s.isCurrent), hasLength(1));
    expect(sessions.first.createdAt, isNotNull);
  });

  test('TOTP: the 404 carries the secret; a 200 means already on', () async {
    final (x, _) = api({AccountSecurityApi.totp: r(404, 'totp_not_set_up')});
    final s = value(await x.fetchTotpSetup());
    expect(s.secret, hasLength(32));
    expect(s.totpUrl, startsWith('otpauth://totp/'));
    final (y, _) = api({AccountSecurityApi.totp: r(200, 'totp_activated')});
    expect((await y.fetchTotpSetup()).failureOrNull, isA<Conflict>());
  });

  test('activate: POST with the code; a wrong code is a field error', () async {
    final (x, ad) = api({
      'POST ${AccountSecurityApi.totp}': r(200, 'totp_activated'),
    });
    expect((await x.activateTotp('123456')).isOk, isTrue);
    expect(ad.requests.single.data, {'code': '123456'});
    final (y, _) = api({
      'POST ${AccountSecurityApi.totp}': r(400, 'totp_activate_bad_code'),
    });
    final f = (await y.activateTotp('000000')).failureOrNull! as Validation;
    expect(
      (f.code, f.fieldErrors['code']),
      ('incorrect_code', 'Incorrect code.'),
    );
  });

  test('a stale login is ReauthenticationRequired with the flows', () async {
    final (x, _) = api({
      'POST ${AccountSecurityApi.totp}': r(401, 'reauthentication_required'),
    });
    final f = (await x.activateTotp('1')).failureOrNull;
    expect(
      f,
      const Failure.reauthenticationRequired(flows: ['reauthenticate']),
    );
  });

  test('reauthenticate: password and code; a wrong password', () async {
    final (x, ad) = api({
      AccountSecurityApi.reauthenticate: r(200, 'reauthenticated'),
      AccountSecurityApi.mfaReauthenticate: r(200, 'mfa_reauthenticated'),
    });
    expect((await x.reauthenticateWithPassword('pw')).isOk, isTrue);
    expect((await x.reauthenticateWithCode('123456')).isOk, isTrue);
    expect(ad.requests.map((q) => q.data), [
      {'password': 'pw'},
      {'code': '123456'},
    ]);
    final (y, _) = api({
      AccountSecurityApi.reauthenticate: r(
        400,
        'reauthenticate_wrong_password',
      ),
    });
    final f =
        (await y.reauthenticateWithPassword('x')).failureOrNull! as Validation;
    expect(f.fieldErrors['password'], 'Incorrect password.');
  });

  test('deactivate, recovery codes (none is a 404), regenerate', () async {
    final (x, ad) = api({
      'DELETE ${AccountSecurityApi.totp}': r(200, 'totp_deactivated'),
      'GET ${AccountSecurityApi.recoveryCodes}': r(200, 'recovery_codes'),
      'POST ${AccountSecurityApi.recoveryCodes}': r(
        200,
        'recovery_codes_regenerated',
      ),
    });
    expect((await x.deactivateTotp()).isOk, isTrue);
    expect(value(await x.fetchRecoveryCodes()).unusedCodes, hasLength(10));
    final fresh = value(await x.regenerateRecoveryCodes());
    expect(fresh.unusedCodes.first, isNot(codesFixture().unusedCodes.first));
    expect(ad.requests.map((q) => q.method), ['DELETE', 'GET', 'POST']);
    final (y, _) = api({
      AccountSecurityApi.recoveryCodes: r(404, 'recovery_codes_none'),
    });
    expect((await y.fetchRecoveryCodes()).failureOrNull, isA<NotFound>());
  });

  test('end sessions: DELETE with the ids; answers with the rest', () async {
    final (x, ad) = api({
      'DELETE ${AccountSecurityApi.sessions}': r(200, 'sessions_ended'),
    });
    final left = value(await x.endSessions([36]));
    expect(ad.requests.single.data, {
      'sessions': [36],
    });
    expect(left.map((s) => s.id), isNot(contains(36)));
  });

  test('failure mapping', () {
    expect(
      AccountSecurityApi.failureFrom(401, const {}),
      isA<Unauthenticated>(),
    );
    expect(
      AccountSecurityApi.failureFrom(410, const {}),
      isA<Unauthenticated>(),
    );
    expect(AccountSecurityApi.failureFrom(429, const {}), isA<RateLimited>());
    expect(AccountSecurityApi.failureFrom(409, const {}), isA<Conflict>());
    expect(AccountSecurityApi.failureFrom(403, const {}), isA<Forbidden>());
  });

  group('repository', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('sec'));
    tearDown(() => dir.deleteSync(recursive: true));

    test('fetch caches the overview; a dead session is reported', () async {
      final signals = AuthSignals();
      var rejected = 0;
      signals.onSessionRejected = (_, _) => rejected++;
      final (x, _) = api({
        AccountSecurityApi.session: r(200, 'session'),
        AccountSecurityApi.authenticators: r(200, 'authenticators_none'),
        AccountSecurityApi.sessions: r(200, 'sessions'),
        AccountSecurityApi.totp: const StubReply(410, {'status': 410}),
      });
      final repo = AccountSecurityRepositoryImpl(
        x,
        JsonFileCache('t', root: () async => dir),
        signals,
      );
      final o = value(await repo.fetch(userId: 1));
      expect(
        (o.hasUsablePassword, o.totpEnabled, o.sessions.length),
        (true, false, 9),
      );
      expect((await repo.cached(userId: 1))!.sessions, o.sessions);
      expect((await repo.totpSetup()).failureOrNull, isA<Unauthenticated>());
      expect(rejected, 1);
    });

    test('codes are sent without spaces', () async {
      final (x, ad) = api({
        AccountSecurityApi.mfaReauthenticate: r(200, 'mfa_reauthenticated'),
        AccountSecurityApi.totp: r(200, 'totp_activated'),
      });
      final repo = AccountSecurityRepositoryImpl(
        x,
        JsonFileCache('t', root: () async => dir),
        AuthSignals(),
      );
      await repo.reauthenticate(code: '1234 5678');
      await repo.activateTotp('123 456');
      expect(ad.requests.map((q) => q.data), [
        {'code': '12345678'},
        {'code': '123456'},
      ]);
    });
  });
}
