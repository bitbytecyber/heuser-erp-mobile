import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/domain/account_security_repository.dart';
import 'package:heuser_erp_mobile/features/account/presentation/reauth/reauth.dart';

part 'security_bloc.freezed.dart';

/// Events of [SecurityBloc].
@freezed
sealed class SecurityEvent with _$SecurityEvent {
  /// First load: the cached copy (if any), then the network.
  const factory SecurityEvent.started() = SecurityStarted;

  /// Pull to refresh, or back from a sub-page that changed something.
  const factory SecurityEvent.refreshed() = SecurityRefreshed;

  /// Sign one other device out (the page has confirmed).
  const factory SecurityEvent.endSession(int id) = SecurityEndSession;

  /// Sign every other device out (the page has confirmed).
  const factory SecurityEvent.endOthers() = SecurityEndOthers;

  /// Switch two-step verification off (the page has confirmed).
  const factory SecurityEvent.disableTotp() = SecurityDisableTotp;

  /// The student confirmed it's them; retry the action once.
  const factory SecurityEvent.reauthenticated(ReauthAnswer answer) =
      SecurityReauthenticated;

  /// The student closed "confirm it's you".
  const factory SecurityEvent.reauthCancelled() = SecurityReauthCancelled;
}

/// What a finished action tells the page.
enum SecurityNotice {
  /// A device was signed out.
  sessionEnded,

  /// Every other device was signed out.
  othersEnded,

  /// Two-step verification is off.
  totpDisabled,

  /// The action failed (see [SecurityReady.actionFailure]).
  failed,
}

/// State of [SecurityBloc].
@freezed
sealed class SecurityState with _$SecurityState {
  /// Nothing cached yet.
  const factory SecurityState.loading() = SecurityLoading;

  /// Content. [busy] names the running action (`session:<id>`, `others`,
  /// `totp`); [reauth] asks the page to confirm the user; [notice] once per
  /// [noticeSeq].
  const factory SecurityState.ready({
    required SecurityOverview overview,
    @Default(false) bool refreshing,
    Failure? failure,
    String? busy,
    ReauthPrompt? reauth,
    SecurityNotice? notice,
    Failure? actionFailure,
    @Default(0) int noticeSeq,
  }) = SecurityReady;

  /// The first load failed and nothing is cached.
  const factory SecurityState.failure(Failure failure) = SecurityFailed;
}

/// The Security page: password state, two-step verification and devices.
/// Sensitive actions that allauth refuses on a stale login ask the page to
/// confirm the user, then run again once.
class SecurityBloc extends Bloc<SecurityEvent, SecurityState> {
  /// Creates the bloc for the signed-in user.
  SecurityBloc(this._repo, {required this._userId})
    : super(const SecurityState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<SecurityStarted>(_onStarted, transformer: restartable());
    on<SecurityRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
    // droppable: one account change at a time; a second tap is ignored.
    on<SecurityEndSession>(
      (e, emit) => _act(
        emit,
        'session:${e.id}',
        SecurityNotice.sessionEnded,
        () => _end([e.id]),
      ),
      transformer: droppable(),
    );
    on<SecurityEndOthers>(
      (e, emit) =>
          _act(emit, 'others', SecurityNotice.othersEnded, () => _end(_others)),
      transformer: droppable(),
    );
    on<SecurityDisableTotp>(
      (e, emit) =>
          _act(emit, 'totp', SecurityNotice.totpDisabled, _repo.deactivateTotp),
      transformer: droppable(),
    );
    on<SecurityReauthenticated>(_onReauth, transformer: droppable());
    on<SecurityReauthCancelled>(_onCancel);
  }

  final AccountSecurityRepository _repo;
  final int _userId;

  /// The action waiting for the user to confirm it's them.
  ({String busy, SecurityNotice notice, Future<Result<void>> Function() run})?
  _pending;

  List<int> get _others => switch (state) {
    SecurityReady(:final overview) => [
      for (final s in overview.sessions)
        if (!s.isCurrent) s.id,
    ],
    _ => const [],
  };

  Future<Result<void>> _end(List<int> ids) async =>
      (await _repo.endSessions(ids)).mapOk((_) {});

  static SecurityState _ready(
    SecurityReady s, {
    SecurityOverview? overview,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
    String? busy,
    bool keepBusy = true,
    ReauthPrompt? reauth,
    bool keepReauth = true,
    SecurityNotice? notice,
    Failure? actionFailure,
  }) => SecurityState.ready(
    overview: overview ?? s.overview,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
    busy: busy ?? (keepBusy ? s.busy : null),
    reauth: reauth ?? (keepReauth ? s.reauth : null),
    notice: notice ?? s.notice,
    actionFailure: notice == null ? s.actionFailure : actionFailure,
    noticeSeq: notice == null ? s.noticeSeq : s.noticeSeq + 1,
  );

  Future<void> _onStarted(
    SecurityStarted e,
    Emitter<SecurityState> emit,
  ) async {
    final cached = await _repo.cached(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(SecurityState.ready(overview: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<SecurityState> emit) async {
    final s = state;
    if (s is SecurityReady && !s.refreshing) emit(_ready(s, refreshing: true));
    if (s is SecurityFailed) emit(const SecurityState.loading());
    final r = await _repo.fetch(userId: _userId);
    if (emit.isDone) return;
    final now = state;
    r.fold(
      (f) => emit(
        now is SecurityReady
            ? _ready(now, refreshing: false, failure: f)
            : SecurityState.failure(f),
      ),
      (o) => emit(
        now is SecurityReady
            ? _ready(now, overview: o, refreshing: false, keepFailure: false)
            : SecurityState.ready(overview: o),
      ),
    );
  }

  Future<void> _act(
    Emitter<SecurityState> emit,
    String busy,
    SecurityNotice notice,
    Future<Result<void>> Function() run, {
    bool retried = false,
  }) async {
    final s = state;
    if (s is! SecurityReady) return;
    emit(_ready(s, busy: busy, keepReauth: false));
    final r = await run();
    if (emit.isDone) return;
    final now = state as SecurityReady;
    final f = r.failureOrNull;
    if (f == null) {
      _pending = null;
      emit(_ready(now, keepBusy: false, notice: notice));
      await _fetch(emit);
      return;
    }
    if (f case ReauthenticationRequired(:final flows) when !retried) {
      _pending = (busy: busy, notice: notice, run: run);
      emit(
        _ready(
          now,
          keepBusy: false,
          reauth: ReauthPrompt(flows: flows, seq: now.noticeSeq + 1),
        ),
      );
      return;
    }
    _pending = null;
    emit(
      _ready(
        now,
        keepBusy: false,
        notice: SecurityNotice.failed,
        actionFailure: f,
      ),
    );
  }

  Future<void> _onReauth(
    SecurityReauthenticated e,
    Emitter<SecurityState> emit,
  ) async {
    final s = state;
    final pending = _pending;
    if (s is! SecurityReady || pending == null) return;
    final prompt = s.reauth ?? const ReauthPrompt();
    emit(_ready(s, busy: pending.busy));
    final r = await switch (e.answer) {
      ReauthWithPassword(:final password) => _repo.reauthenticate(
        password: password,
      ),
      ReauthWithCode(:final code) => _repo.reauthenticate(code: code),
    };
    if (emit.isDone) return;
    final f = r.failureOrNull;
    if (f != null) {
      // Ask again, saying why.
      final now = state as SecurityReady;
      emit(
        _ready(
          now,
          keepBusy: false,
          reauth: prompt.copyWith(error: f, seq: prompt.seq + 1),
        ),
      );
      return;
    }
    await _act(emit, pending.busy, pending.notice, pending.run, retried: true);
  }

  void _onCancel(SecurityReauthCancelled e, Emitter<SecurityState> emit) {
    _pending = null;
    final s = state;
    if (s is SecurityReady) emit(_ready(s, keepBusy: false, keepReauth: false));
  }
}
