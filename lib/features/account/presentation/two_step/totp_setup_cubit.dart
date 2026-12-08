import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/domain/account_security_repository.dart';
import 'package:heuser_erp_mobile/features/account/presentation/reauth/reauth.dart';

part 'totp_setup_cubit.freezed.dart';

/// Where the setup is.
enum TotpStep {
  /// Add the key to an authenticator app, then type its code.
  pair,

  /// Switched on: keep the recovery codes.
  codes,
}

/// State of [TotpSetupCubit] (a form: one class with `copyWith`).
@freezed
abstract class TotpSetupState with _$TotpSetupState {
  /// Creates the state.
  const factory TotpSetupState({
    @Default(TotpStep.pair) TotpStep step,
    @Default(true) bool loading,
    TotpSetup? setup,
    Failure? loadFailure,
    @Default(false) bool activating,

    /// Why the code was refused (shown under the field).
    Failure? codeFailure,

    /// Refused codes so far (the page clears the field for each).
    @Default(0) int attempts,

    /// Ask the page to confirm the user ("confirm it's you").
    ReauthPrompt? reauth,

    /// The codes to keep, once switched on (`null` when they could not be
    /// read: Security shows them later).
    RecoveryCodes? codes,
  }) = _TotpSetupState;
}

/// "Turn on two-step verification": reads a fresh secret, activates it
/// with the first code (confirming the user first if allauth asks), then
/// shows the recovery codes once.
class TotpSetupCubit extends Cubit<TotpSetupState> {
  /// Creates the cubit; [start] loads the secret.
  TotpSetupCubit(this._repo) : super(const TotpSetupState());

  final AccountSecurityRepository _repo;
  String? _pendingCode;

  /// Reads the secret.
  Future<void> start() async {
    emit(state.copyWith(loading: true, loadFailure: null));
    final r = await _repo.totpSetup();
    if (isClosed) return;
    r.fold(
      (f) => emit(state.copyWith(loading: false, loadFailure: f)),
      (s) => emit(state.copyWith(loading: false, setup: s)),
    );
  }

  /// Activates with [code] from the authenticator app.
  Future<void> activate(String code, {bool retried = false}) async {
    if (state.activating) return;
    emit(state.copyWith(activating: true, codeFailure: null, reauth: null));
    final r = await _repo.activateTotp(code);
    if (isClosed) return;
    final f = r.failureOrNull;
    if (f == null) {
      _pendingCode = null;
      final codes = await _repo.recoveryCodes();
      if (isClosed) return;
      emit(
        state.copyWith(
          activating: false,
          step: TotpStep.codes,
          codes: codes.valueOrNull,
        ),
      );
      return;
    }
    if (f case ReauthenticationRequired(:final flows) when !retried) {
      _pendingCode = code;
      emit(
        state.copyWith(
          activating: false,
          reauth: ReauthPrompt(flows: flows, seq: 1),
        ),
      );
      return;
    }
    _pendingCode = null;
    // Codes last 30 seconds: one typed before "confirm it's you" has often
    // expired by the retry. Say so, rather than "incorrect".
    final expired = retried && f is Validation && f.code == 'incorrect_code';
    emit(
      state.copyWith(
        activating: false,
        codeFailure: expired ? const Failure.validation(code: codeExpired) : f,
        attempts: state.attempts + 1,
      ),
    );
  }

  /// [TotpSetupState.codeFailure]'s code when the code timed out while the
  /// user confirmed who they are.
  static const codeExpired = 'code_expired';

  /// The user confirmed it's them: retry the activation once.
  Future<void> reauthenticate(ReauthAnswer answer) async {
    final code = _pendingCode;
    final prompt = state.reauth;
    if (code == null || prompt == null) return;
    emit(state.copyWith(activating: true));
    final r = await switch (answer) {
      ReauthWithPassword(:final password) => _repo.reauthenticate(
        password: password,
      ),
      ReauthWithCode(:final code) => _repo.reauthenticate(code: code),
    };
    if (isClosed) return;
    final f = r.failureOrNull;
    if (f != null) {
      emit(
        state.copyWith(
          activating: false,
          reauth: prompt.copyWith(error: f, seq: prompt.seq + 1),
        ),
      );
      return;
    }
    emit(state.copyWith(activating: false, reauth: null));
    await activate(code, retried: true);
  }

  /// The user closed "confirm it's you".
  void cancelReauth() {
    _pendingCode = null;
    emit(state.copyWith(reauth: null, activating: false));
  }
}
