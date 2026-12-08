import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';

// Every fixture under test/fixtures/account/ was captured from the local
// backend (:8095, allauth app client) as the demo student, 2026-11-30:
//   session.json                  GET auth/session
//   authenticators_none.json      GET account/authenticators (TOTP off)
//   authenticators_totp.json      GET account/authenticators (TOTP on)
//   totp_not_set_up.json          GET account/authenticators/totp (404 + meta.secret)
//   totp_activate_bad_code.json   POST …/totp {code: 000000} (400)
//   reauthentication_required.json POST …/totp on a stale login (401 + flows)
//   reauthenticated.json / reauthenticate_wrong_password.json  POST auth/reauthenticate
//   mfa_reauthenticated.json      POST auth/2fa/reauthenticate
//   totp_activated.json / totp_deactivated.json  POST / DELETE …/totp
//   recovery_codes.json / recovery_codes_regenerated.json / recovery_codes_none.json
//   sessions.json / sessions_ended.json  GET / DELETE auth/sessions
//   password_changed.json / password_change_wrong.json  POST account/password/change
//   login_mfa_pending.json        POST auth/login with TOTP on (401 mfa_authenticate)

/// Raw JSON of a captured allauth response.
Map<String, dynamic> accountJson(String name) =>
    jsonDecode(File('test/fixtures/account/$name.json').readAsStringSync())
        as Map<String, dynamic>;

/// The captured sessions.
List<SignedInSession> sessionsFixture() => [
  for (final s in accountJson('sessions')['data'] as List)
    SignedInSession.fromJson(s as Map<String, dynamic>),
];

/// The overview with TOTP off.
SecurityOverview overviewOff() => SecurityOverview(sessions: sessionsFixture());

/// The overview with TOTP on and 10 codes.
SecurityOverview overviewOn() => SecurityOverview(
  sessions: sessionsFixture(),
  authenticators: [
    for (final a in accountJson('authenticators_totp')['data'] as List)
      Authenticator.fromJson(a as Map<String, dynamic>),
  ],
);

/// The captured codes.
RecoveryCodes codesFixture([String name = 'recovery_codes']) =>
    RecoveryCodes.fromJson(accountJson(name)['data'] as Map<String, dynamic>);
