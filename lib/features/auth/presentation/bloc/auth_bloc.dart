import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_outcome.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_repository.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_user.dart';
import 'package:heuser_erp_mobile/features/auth/domain/pending_flow.dart';
import 'package:heuser_erp_mobile/features/auth/domain/portal_choice_store.dart';
import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

/// Root session state. Reacts to the repository's [SessionEvent]s so every
/// sign-in path (password, code, social, cold start) lands here, and the
/// router's `redirect` reads it.
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  /// Creates the bloc.
  AuthBloc(this._repo, {this._choices}) : super(const AuthState.unknown()) {
    on<AuthStarted>(_onStarted);
    // sequential: a sign-in reads the remembered portal before it emits, and
    // a sign-out right behind it must not land first.
    on<AuthSessionEventReceived>(_onSessionEvent, transformer: sequential());
    on<AuthSignOutRequested>(_onSignOut);
    on<AuthAppResumed>(_onResumed);
    on<AuthPortalSwitched>(_onPortalSwitched);
    _sub = _repo.events.listen((e) => add(AuthEvent.sessionEventReceived(e)));
  }

  static const _resumeRefreshAfter = Duration(minutes: 10);

  final AuthRepository _repo;
  final PortalChoiceStore? _choices;
  StreamSubscription<SessionEvent>? _sub;
  DateTime? _lastAbilitiesRefresh;

  Future<void> _onStarted(AuthStarted event, Emitter<AuthState> emit) async {
    // The repository emits the resulting SessionEvent itself; the outcome is
    // only used for the offline-without-snapshot case, which has no event.
    final result = await _repo.restoreSession();
    result.fold((_) {
      if (state is AuthUnknown) {
        emit(
          const AuthState.unauthenticated(reason: SignOutReason.serverRejected),
        );
      }
    }, (_) {});
  }

  Future<void> _onSessionEvent(
    AuthSessionEventReceived event,
    Emitter<AuthState> emit,
  ) async {
    switch (event.event) {
      case SessionSignedIn(:final user, :final abilities, :final fromSnapshot):
        _lastAbilitiesRefresh = fromSnapshot ? null : DateTime.now();
        final portal = await _portalFor(user.id, abilities);
        if (emit.isDone) return;
        emit(
          AuthState.authenticated(
            user: user,
            abilities: abilities,
            portal: portal,
            fromSnapshot: fromSnapshot,
          ),
        );
      case SessionSignedOut(:final reason):
        emit(AuthState.unauthenticated(reason: reason));
      case SessionPending(:final flow, :final email):
        emit(AuthState.pending(flow: flow, email: email));
    }
  }

  Future<void> _onSignOut(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) => _repo.signOut();

  Future<void> _onResumed(AuthAppResumed event, Emitter<AuthState> emit) async {
    final current = state;
    if (current is! AuthAuthenticated) return;
    final last = _lastAbilitiesRefresh;
    if (!current.fromSnapshot &&
        last != null &&
        DateTime.now().difference(last) < _resumeRefreshAfter) {
      return;
    }
    final result = await _repo.refreshAbilities();
    if (isClosed) return;
    result.fold((_) {}, (abilities) {
      _lastAbilitiesRefresh = DateTime.now();
      final now = state;
      if (now is AuthAuthenticated) {
        // Keep the portal on screen while the account still holds it.
        final portal = abilities.portals.contains(now.portal)
            ? now.portal
            : abilities.portal;
        emit(
          now.copyWith(
            abilities: abilities,
            portal: portal,
            fromSnapshot: false,
          ),
        );
      }
    });
  }

  /// The portal to open: the one last chosen while the account still holds
  /// it, else the abilities' own default.
  Future<Portal> _portalFor(int userId, Abilities abilities) async {
    final chosen = await _choices?.read(userId);
    if (chosen != null && abilities.portals.contains(chosen)) return chosen;
    return abilities.portal;
  }

  Future<void> _onPortalSwitched(
    AuthPortalSwitched event,
    Emitter<AuthState> emit,
  ) async {
    final now = state;
    if (now is! AuthAuthenticated ||
        now.portal == event.portal ||
        !now.abilities.portals.contains(event.portal)) {
      return;
    }
    emit(now.copyWith(portal: event.portal));
    await _choices?.write(now.user.id, event.portal);
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return await super.close();
  }
}
