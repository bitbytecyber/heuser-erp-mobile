import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/support_repository.dart';

part 'helpdesk_bloc.freezed.dart';

/// Events of [HelpdeskBloc].
@freezed
sealed class HelpdeskEvent with _$HelpdeskEvent {
  /// First load: the cached copy (if any), then the network.
  const factory HelpdeskEvent.started() = HelpdeskStarted;

  /// Pull to refresh, or a ticket was just raised.
  const factory HelpdeskEvent.refreshed() = HelpdeskRefreshed;
}

/// State of [HelpdeskBloc].
@freezed
sealed class HelpdeskState with _$HelpdeskState {
  /// Nothing cached yet.
  const factory HelpdeskState.loading() = HelpdeskLoading;

  /// Content; [failure] when a refresh failed and this is the cached copy.
  const factory HelpdeskState.ready({
    required MyTickets tickets,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = HelpdeskReady;

  /// The first load failed and nothing is cached.
  const factory HelpdeskState.failure(Failure failure) = HelpdeskFailed;
}

/// The Helpdesk page: the student's tickets, cache first.
class HelpdeskBloc extends Bloc<HelpdeskEvent, HelpdeskState> {
  /// Creates the bloc for the signed-in user.
  HelpdeskBloc(this._repo, {required this._userId})
    : super(const HelpdeskState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<HelpdeskStarted>(_onStarted, transformer: restartable());
    on<HelpdeskRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
  }

  final SupportRepository _repo;
  final int _userId;

  Future<void> _onStarted(
    HelpdeskStarted e,
    Emitter<HelpdeskState> emit,
  ) async {
    final cached = await _repo.cachedTickets(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(HelpdeskState.ready(tickets: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<HelpdeskState> emit) async {
    final s = state;
    if (s is HelpdeskReady && !s.refreshing) {
      emit(HelpdeskState.ready(tickets: s.tickets, refreshing: true));
    }
    if (s is HelpdeskFailed) emit(const HelpdeskState.loading());
    final r = await _repo.fetchTickets(userId: _userId);
    if (emit.isDone) return;
    final now = state;
    r.fold(
      (f) => emit(
        now is HelpdeskReady
            ? HelpdeskState.ready(tickets: now.tickets, failure: f)
            : HelpdeskState.failure(f),
      ),
      (t) => emit(HelpdeskState.ready(tickets: t)),
    );
  }
}
