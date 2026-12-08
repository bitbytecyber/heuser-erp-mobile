import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/support_repository.dart';

part 'ticket_thread_bloc.freezed.dart';

/// Events of [TicketThreadBloc].
@freezed
sealed class TicketThreadEvent with _$TicketThreadEvent {
  /// First load: the cached copy (if any), then the network.
  const factory TicketThreadEvent.started() = TicketThreadStarted;

  /// Pull to refresh.
  const factory TicketThreadEvent.refreshed() = TicketThreadRefreshed;
}

/// State of [TicketThreadBloc].
@freezed
sealed class TicketThreadState with _$TicketThreadState {
  /// Nothing cached yet.
  const factory TicketThreadState.loading() = TicketThreadLoading;

  /// Content; [failure] when a refresh failed and this is the cached copy.
  const factory TicketThreadState.ready({
    required TicketThread thread,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = TicketThreadReady;

  /// The first load failed and nothing is cached.
  const factory TicketThreadState.failure(Failure failure) = TicketThreadFailed;
}

/// One ticket's read-only thread, cache first.
class TicketThreadBloc extends Bloc<TicketThreadEvent, TicketThreadState> {
  /// Creates the bloc for ticket [_name] of the signed-in user.
  TicketThreadBloc(this._repo, this._name, {required this._userId})
    : super(const TicketThreadState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<TicketThreadStarted>(_onStarted, transformer: restartable());
    on<TicketThreadRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
  }

  final SupportRepository _repo;
  final String _name;
  final int _userId;

  Future<void> _onStarted(
    TicketThreadStarted e,
    Emitter<TicketThreadState> emit,
  ) async {
    final cached = await _repo.cachedThread(_name, userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(TicketThreadState.ready(thread: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<TicketThreadState> emit) async {
    final s = state;
    if (s is TicketThreadReady && !s.refreshing) {
      emit(TicketThreadState.ready(thread: s.thread, refreshing: true));
    }
    if (s is TicketThreadFailed) emit(const TicketThreadState.loading());
    final r = await _repo.fetchThread(_name, userId: _userId);
    if (emit.isDone) return;
    final now = state;
    r.fold(
      (f) => emit(
        now is TicketThreadReady
            ? TicketThreadState.ready(thread: now.thread, failure: f)
            : TicketThreadState.failure(f),
      ),
      (t) => emit(TicketThreadState.ready(thread: t)),
    );
  }
}
