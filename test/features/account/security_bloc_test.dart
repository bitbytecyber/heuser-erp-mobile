import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/domain/account_security_repository.dart';
import 'package:heuser_erp_mobile/features/account/presentation/reauth/reauth.dart';
import 'package:heuser_erp_mobile/features/account/presentation/security/security_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'account_fixtures.dart';

class _Repo extends Mock implements AccountSecurityRepository;

void main() {
  late _Repo repo;
  final off = overviewOff();
  final on = overviewOn();
  const offline = Failure.noConnection();
  const reauth = Failure.reauthenticationRequired(
    flows: ['reauthenticate', 'mfa_reauthenticate'],
  );
  SecurityBloc build() => SecurityBloc(repo, userId: 1);

  setUp(() => repo = _Repo());
  void cache(SecurityOverview? o) =>
      when(() => repo.cached(userId: 1)).thenAnswer((_) async => o);
  void network(res.Result<SecurityOverview> r) =>
      when(() => repo.fetch(userId: 1)).thenAnswer((_) async => r);

  blocTest<SecurityBloc, SecurityState>(
    'cache, then fresh',
    setUp: () {
      cache(off);
      network(res.ok(on));
    },
    build: build,
    act: (b) => b.add(const SecurityEvent.started()),
    expect: () => [
      SecurityState.ready(overview: off, refreshing: true),
      SecurityState.ready(overview: on),
    ],
  );

  blocTest<SecurityBloc, SecurityState>(
    'no cache, failure; retry loads',
    setUp: () {
      cache(null);
      network(res.fail(offline));
    },
    build: build,
    act: (b) async {
      b.add(const SecurityEvent.started());
      await b.stream.firstWhere((s) => s is SecurityFailed);
      network(res.ok(off));
      b.add(const SecurityEvent.refreshed());
    },
    expect: () => [
      const SecurityState.failure(offline),
      const SecurityState.loading(),
      SecurityState.ready(overview: off),
    ],
  );

  blocTest<SecurityBloc, SecurityState>(
    'a failed refresh keeps the content',
    setUp: () => network(res.fail(offline)),
    build: build,
    seed: () => SecurityState.ready(overview: off),
    act: (b) => b.add(const SecurityEvent.refreshed()),
    expect: () => [
      SecurityState.ready(overview: off, refreshing: true),
      SecurityState.ready(overview: off, failure: offline),
    ],
  );

  blocTest<SecurityBloc, SecurityState>(
    'end one session: busy, notice, re-read',
    setUp: () {
      when(() => repo.endSessions([24]))
          .thenAnswer((_) async => res.ok(const []));
      network(res.ok(off));
    },
    build: build,
    seed: () => SecurityState.ready(overview: off),
    act: (b) => b.add(const SecurityEvent.endSession(24)),
    expect: () => [
      SecurityState.ready(overview: off, busy: 'session:24'),
      SecurityState.ready(
        overview: off,
        notice: SecurityNotice.sessionEnded,
        noticeSeq: 1,
      ),
      isA<SecurityReady>().having((s) => s.refreshing, 'refreshing', isTrue),
      isA<SecurityReady>().having((s) => s.refreshing, 'refreshing', isFalse),
    ],
  );

  blocTest<SecurityBloc, SecurityState>(
    'sign out of others ends every non-current session',
    setUp: () {
      when(() => repo.endSessions(any()))
          .thenAnswer((_) async => res.ok(const []));
      network(res.ok(off));
    },
    build: build,
    seed: () => SecurityState.ready(overview: off),
    act: (b) => b.add(const SecurityEvent.endOthers()),
    verify: (_) {
      final ids =
          verify(() => repo.endSessions(captureAny())).captured.single
              as List<int>;
      expect(ids, hasLength(8));
      expect(ids, isNot(contains(35)));
    },
  );

  blocTest<SecurityBloc, SecurityState>(
    'turn off: a stale login asks to confirm, then retries once',
    setUp: () {
      var calls = 0;
      when(
        () => repo.deactivateTotp(),
      ).thenAnswer((_) async => calls++ == 0 ? res.fail(reauth) : res.ok(null));
      when(() => repo.reauthenticate(password: 'pw'))
          .thenAnswer((_) async => res.ok(null));
      network(res.ok(off));
    },
    build: build,
    seed: () => SecurityState.ready(overview: on),
    act: (b) async {
      b.add(const SecurityEvent.disableTotp());
      await b.stream.firstWhere((s) => s is SecurityReady && s.reauth != null);
      b.add(const SecurityEvent.reauthenticated(ReauthAnswer.password('pw')));
    },
    expect: () => [
      SecurityState.ready(overview: on, busy: 'totp'),
      isA<SecurityReady>().having((s) => s.busy, 'busy', isNull).having(
        (s) => s.reauth?.flows,
        'flows',
        ['reauthenticate', 'mfa_reauthenticate'],
      ),
      isA<SecurityReady>().having((s) => s.busy, 'busy', 'totp'),
      isA<SecurityReady>()
          .having((s) => s.busy, 'busy', 'totp')
          .having((s) => s.reauth, 'reauth', isNull),
      isA<SecurityReady>().having(
        (s) => s.notice,
        'notice',
        SecurityNotice.totpDisabled,
      ),
      isA<SecurityReady>().having((s) => s.refreshing, 'refreshing', isTrue),
      SecurityState.ready(
        overview: off,
        notice: SecurityNotice.totpDisabled,
        noticeSeq: 1,
      ),
    ],
    verify: (_) => verify(() => repo.deactivateTotp()).called(2),
  );

  blocTest<SecurityBloc, SecurityState>(
    'a wrong password asks again with the reason',
    setUp: () {
      when(() => repo.deactivateTotp())
          .thenAnswer((_) async => res.fail(reauth));
      when(() => repo.reauthenticate(code: '123456')).thenAnswer(
        (_) async => res.fail(const Failure.validation(code: 'incorrect_code')),
      );
    },
    build: build,
    seed: () => SecurityState.ready(overview: on),
    act: (b) async {
      b.add(const SecurityEvent.disableTotp());
      await b.stream.firstWhere((s) => s is SecurityReady && s.reauth != null);
      b.add(const SecurityEvent.reauthenticated(ReauthAnswer.code('123456')));
    },
    skip: 3,
    expect: () => [
      isA<SecurityReady>()
          .having((s) => s.reauth?.error, 'error', isA<Validation>())
          .having((s) => s.reauth?.seq, 'seq', 2),
    ],
  );

  blocTest<SecurityBloc, SecurityState>(
    'cancelling forgets the action; a second refusal is a failure',
    setUp: () =>
        when(() => repo.deactivateTotp())
            .thenAnswer((_) async => res.fail(offline)),
    build: build,
    seed: () =>
        SecurityState.ready(overview: on, reauth: const ReauthPrompt(seq: 1)),
    act: (b) async {
      b
        ..add(const SecurityEvent.reauthCancelled())
        ..add(const SecurityEvent.reauthenticated(ReauthAnswer.password('x')))
        ..add(const SecurityEvent.disableTotp());
    },
    expect: () => [
      SecurityState.ready(overview: on),
      SecurityState.ready(overview: on, busy: 'totp'),
      SecurityState.ready(
        overview: on,
        notice: SecurityNotice.failed,
        actionFailure: offline,
        noticeSeq: 1,
      ),
    ],
  );

  blocTest<SecurityBloc, SecurityState>(
    'actions while loading do nothing',
    build: build,
    act: (b) => b
      ..add(const SecurityEvent.endSession(1))
      ..add(const SecurityEvent.reauthCancelled()),
    expect: () => <SecurityState>[],
  );
}
