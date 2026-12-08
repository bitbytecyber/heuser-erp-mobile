import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/domain/account_security_repository.dart';
import 'package:heuser_erp_mobile/features/account/presentation/reauth/reauth.dart';

part 'recovery_codes_cubit.freezed.dart';

/// State of [RecoveryCodesCubit].
@freezed
abstract class RecoveryCodesState with _$RecoveryCodesState {
  /// Creates the state.
  const factory RecoveryCodesState({
    @Default(true) bool loading,
    RecoveryCodes? codes,

    /// The read failed (a `404` means there are none yet).
    Failure? loadFailure,
    @Default(false) bool regenerating,

    /// Ask the page to confirm the user.
    ReauthPrompt? reauth,

    /// The last regeneration failed; once per [noticeSeq].
    Failure? actionFailure,

    /// Bumped after every regeneration (success or failure).
    @Default(0) int noticeSeq,
  }) = _RecoveryCodesState;
}

/// The recovery codes sheet: read them (confirming the user first if
/// allauth asks) and make a new set.
class RecoveryCodesCubit extends Cubit<RecoveryCodesState> {
  /// Creates the cubit; [start] reads the codes.
  RecoveryCodesCubit(this._repo) : super(const RecoveryCodesState());

  final AccountSecurityRepository _repo;

  /// `true` while the pending action is a regeneration, `false` for a read.
  bool? _pendingRegenerate;

  /// Reads the codes.
  Future<void> start({bool retried = false}) async {
    emit(state.copyWith(loading: true, loadFailure: null, reauth: null));
    final r = await _repo.recoveryCodes();
    if (isClosed) return;
    _settle(r, regenerate: false, retried: retried);
  }

  /// A new set of codes (the old ones stop working).
  Future<void> regenerate({bool retried = false}) async {
    if (state.regenerating) return;
    emit(state.copyWith(regenerating: true, reauth: null));
    final r = await _repo.regenerateRecoveryCodes();
    if (isClosed) return;
    _settle(r, regenerate: true, retried: retried);
  }

  void _settle(
    Result<RecoveryCodes> r, {
    required bool regenerate,
    required bool retried,
  }) {
    final f = r.failureOrNull;
    final done = state.copyWith(loading: false, regenerating: false);
    if (f == null) {
      _pendingRegenerate = null;
      emit(
        done.copyWith(
          codes: r.valueOrNull,
          loadFailure: null,
          actionFailure: null,
          noticeSeq: regenerate ? state.noticeSeq + 1 : state.noticeSeq,
        ),
      );
      return;
    }
    if (f case ReauthenticationRequired(:final flows) when !retried) {
      _pendingRegenerate = regenerate;
      emit(done.copyWith(reauth: ReauthPrompt(flows: flows, seq: 1)));
      return;
    }
    _pendingRegenerate = null;
    emit(
      regenerate
          ? done.copyWith(actionFailure: f, noticeSeq: state.noticeSeq + 1)
          : done.copyWith(loadFailure: f),
    );
  }

  /// The user confirmed it's them: run the pending action again once.
  Future<void> reauthenticate(ReauthAnswer answer) async {
    final pending = _pendingRegenerate;
    final prompt = state.reauth;
    if (pending == null || prompt == null) return;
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
          reauth: prompt.copyWith(error: f, seq: prompt.seq + 1),
        ),
      );
      return;
    }
    if (pending) {
      await regenerate(retried: true);
    } else {
      await start(retried: true);
    }
  }

  /// The user closed "confirm it's you".
  void cancelReauth() {
    final readFailed = _pendingRegenerate == false;
    _pendingRegenerate = null;
    emit(
      state.copyWith(
        reauth: null,
        loadFailure: readFailed
            ? const Failure.reauthenticationRequired()
            : state.loadFailure,
      ),
    );
  }
}
