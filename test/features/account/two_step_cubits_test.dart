import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/domain/account_security_repository.dart';
import 'package:heuser_erp_mobile/features/account/presentation/reauth/reauth.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/recovery_codes_cubit.dart';
import 'package:heuser_erp_mobile/features/account/presentation/two_step/totp_setup_cubit.dart';
import 'package:mocktail/mocktail.dart';

import 'account_fixtures.dart';

class _Repo extends Mock implements AccountSecurityRepository;

void main() {
  late _Repo repo;
  setUp(() => repo = _Repo());
  final setup = TotpSetup.fromJson(
    accountJson('totp_not_set_up')['meta'] as Map<String, dynamic>,
  );
  final codes = codesFixture();
  final fresh = codesFixture('recovery_codes_regenerated');
  const reauth = Failure.reauthenticationRequired(flows: ['reauthenticate']);
  const wrong = Failure.validation(code: 'incorrect_code');

  group('TotpSetupCubit', () {
    blocTest<TotpSetupCubit, TotpSetupState>(
      'start reads the secret',
      setUp: () =>
          when(() => repo.totpSetup()).thenAnswer((_) async => res.ok(setup)),
      build: () => TotpSetupCubit(repo),
      act: (c) => c.start(),
      expect: () => [
        const TotpSetupState(),
        TotpSetupState(loading: false, setup: setup),
      ],
    );

    blocTest<TotpSetupCubit, TotpSetupState>(
      'start failure',
      setUp: () =>
          when(() => repo.totpSetup())
              .thenAnswer((_) async => res.fail(const Failure.noConnection())),
      build: () => TotpSetupCubit(repo),
      act: (c) => c.start(),
      skip: 1,
      expect: () => [
        const TotpSetupState(
          loading: false,
          loadFailure: Failure.noConnection(),
        ),
      ],
    );

    blocTest<TotpSetupCubit, TotpSetupState>(
      'activate: on, then the codes step',
      setUp: () {
        when(() => repo.activateTotp('123456'))
            .thenAnswer((_) async => res.ok(null));
        when(() => repo.recoveryCodes()).thenAnswer((_) async => res.ok(codes));
      },
      build: () => TotpSetupCubit(repo),
      seed: () => TotpSetupState(loading: false, setup: setup),
      act: (c) => c.activate('123456'),
      expect: () => [
        TotpSetupState(loading: false, setup: setup, activating: true),
        TotpSetupState(
          loading: false,
          setup: setup,
          step: TotpStep.codes,
          codes: codes,
        ),
      ],
    );

    blocTest<TotpSetupCubit, TotpSetupState>(
      'a wrong code stays on the pair step',
      setUp: () =>
          when(() => repo.activateTotp('000000'))
              .thenAnswer((_) async => res.fail(wrong)),
      build: () => TotpSetupCubit(repo),
      seed: () => TotpSetupState(loading: false, setup: setup),
      act: (c) => c.activate('000000'),
      skip: 1,
      expect: () => [
        TotpSetupState(
          loading: false,
          setup: setup,
          codeFailure: wrong,
          attempts: 1,
        ),
      ],
    );

    blocTest<TotpSetupCubit, TotpSetupState>(
      'stale login: confirm, then the same code again',
      setUp: () {
        var n = 0;
        when(
          () => repo.activateTotp('123456'),
        ).thenAnswer((_) async => n++ == 0 ? res.fail(reauth) : res.ok(null));
        when(() => repo.reauthenticate(password: 'pw'))
            .thenAnswer((_) async => res.ok(null));
        when(() => repo.recoveryCodes())
            .thenAnswer((_) async => res.fail(const Failure.noConnection()));
      },
      build: () => TotpSetupCubit(repo),
      seed: () => TotpSetupState(loading: false, setup: setup),
      act: (c) async {
        await c.activate('123456');
        await c.reauthenticate(const ReauthAnswer.password('pw'));
      },
      verify: (c) {
        expect(c.state.step, TotpStep.codes);
        expect(c.state.codes, isNull);
        verify(() => repo.activateTotp('123456')).called(2);
      },
    );

    blocTest<TotpSetupCubit, TotpSetupState>(
      'a refused confirmation asks again; cancel clears it',
      setUp: () {
        when(() => repo.activateTotp('1'))
            .thenAnswer((_) async => res.fail(reauth));
        when(() => repo.reauthenticate(code: '9'))
            .thenAnswer((_) async => res.fail(wrong));
      },
      build: () => TotpSetupCubit(repo),
      seed: () => TotpSetupState(loading: false, setup: setup),
      act: (c) async {
        await c.activate('1');
        await c.reauthenticate(const ReauthAnswer.code('9'));
        expect(c.state.reauth?.error, wrong);
        expect(c.state.reauth?.seq, 2);
        c.cancelReauth();
        await c.reauthenticate(const ReauthAnswer.code('9'));
      },
      verify: (c) {
        expect(c.state.reauth, isNull);
        verify(() => repo.reauthenticate(code: '9')).called(1);
      },
    );

    blocTest<TotpSetupCubit, TotpSetupState>(
      'a code that expired while confirming says so',
      setUp: () {
        var n = 0;
        when(() => repo.activateTotp('1')).thenAnswer(
          (_) async => n++ == 0 ? res.fail(reauth) : res.fail(wrong),
        );
        when(() => repo.reauthenticate(password: 'pw'))
            .thenAnswer((_) async => res.ok(null));
      },
      build: () => TotpSetupCubit(repo),
      seed: () => TotpSetupState(loading: false, setup: setup),
      act: (c) async {
        await c.activate('1');
        await c.reauthenticate(const ReauthAnswer.password('pw'));
      },
      verify: (c) => expect(
        c.state.codeFailure,
        const Failure.validation(code: TotpSetupCubit.codeExpired),
      ),
    );
  });

  group('RecoveryCodesCubit', () {
    blocTest<RecoveryCodesCubit, RecoveryCodesState>(
      'start reads the codes; none is a NotFound',
      setUp: () =>
          when(() => repo.recoveryCodes())
              .thenAnswer((_) async => res.ok(codes)),
      build: () => RecoveryCodesCubit(repo),
      act: (c) => c.start(),
      expect: () => [
        const RecoveryCodesState(),
        RecoveryCodesState(loading: false, codes: codes),
      ],
    );

    blocTest<RecoveryCodesCubit, RecoveryCodesState>(
      'stale login on read: confirm, read again',
      setUp: () {
        var n = 0;
        when(
          () => repo.recoveryCodes(),
        ).thenAnswer((_) async => n++ == 0 ? res.fail(reauth) : res.ok(codes));
        when(() => repo.reauthenticate(password: 'pw'))
            .thenAnswer((_) async => res.ok(null));
      },
      build: () => RecoveryCodesCubit(repo),
      act: (c) async {
        await c.start();
        expect(c.state.reauth, isNotNull);
        await c.reauthenticate(const ReauthAnswer.password('pw'));
      },
      verify: (c) => expect(c.state.codes, codes),
    );

    blocTest<RecoveryCodesCubit, RecoveryCodesState>(
      'cancel on a read shows why nothing is there',
      setUp: () =>
          when(() => repo.recoveryCodes())
              .thenAnswer((_) async => res.fail(reauth)),
      build: () => RecoveryCodesCubit(repo),
      act: (c) async {
        await c.start();
        c.cancelReauth();
      },
      verify: (c) =>
          expect(c.state.loadFailure, isA<ReauthenticationRequired>()),
    );

    blocTest<RecoveryCodesCubit, RecoveryCodesState>(
      'regenerate: new codes and a notice; failure keeps the old',
      setUp: () {
        var n = 0;
        when(() => repo.regenerateRecoveryCodes()).thenAnswer(
          (_) async =>
              n++ == 0 ? res.ok(fresh) : res.fail(const Failure.noConnection()),
        );
      },
      build: () => RecoveryCodesCubit(repo),
      seed: () => RecoveryCodesState(loading: false, codes: codes),
      act: (c) async {
        await c.regenerate();
        await c.regenerate();
      },
      expect: () => [
        RecoveryCodesState(loading: false, codes: codes, regenerating: true),
        RecoveryCodesState(loading: false, codes: fresh, noticeSeq: 1),
        RecoveryCodesState(
          loading: false,
          codes: fresh,
          regenerating: true,
          noticeSeq: 1,
        ),
        RecoveryCodesState(
          loading: false,
          codes: fresh,
          noticeSeq: 2,
          actionFailure: const Failure.noConnection(),
        ),
      ],
    );

    blocTest<RecoveryCodesCubit, RecoveryCodesState>(
      'stale login on regenerate retries once after confirming',
      setUp: () {
        var n = 0;
        when(
          () => repo.regenerateRecoveryCodes(),
        ).thenAnswer((_) async => n++ == 0 ? res.fail(reauth) : res.ok(fresh));
        when(() => repo.reauthenticate(code: '1'))
            .thenAnswer((_) async => res.ok(null));
      },
      build: () => RecoveryCodesCubit(repo),
      seed: () => RecoveryCodesState(loading: false, codes: codes),
      act: (c) async {
        await c.regenerate();
        await c.reauthenticate(const ReauthAnswer.code('1'));
      },
      verify: (c) => expect((c.state.codes, c.state.noticeSeq), (fresh, 1)),
    );

    blocTest<RecoveryCodesCubit, RecoveryCodesState>(
      'a refused confirmation asks again',
      setUp: () {
        when(() => repo.regenerateRecoveryCodes())
            .thenAnswer((_) async => res.fail(reauth));
        when(() => repo.reauthenticate(code: '1'))
            .thenAnswer((_) async => res.fail(wrong));
      },
      build: () => RecoveryCodesCubit(repo),
      seed: () => RecoveryCodesState(loading: false, codes: codes),
      act: (c) async {
        await c.regenerate();
        await c.reauthenticate(const ReauthAnswer.code('1'));
      },
      verify: (c) => expect(c.state.reauth?.error, wrong),
    );
  });
}
