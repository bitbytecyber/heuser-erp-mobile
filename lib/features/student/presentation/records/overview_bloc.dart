import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';

part 'overview_bloc.freezed.dart';

/// Events of [OverviewBloc].
@freezed
sealed class OverviewEvent with _$OverviewEvent {
  /// First load: the cached copy (if any), then the network.
  const factory OverviewEvent.started() = OverviewStarted;

  /// Pull to refresh or resume.
  const factory OverviewEvent.refreshed() = OverviewRefreshed;

  /// The student saved their details: show them at once.
  const factory OverviewEvent.contactChanged(ProfileContact contact) =
      OverviewContactChanged;
}

/// State of [OverviewBloc]. The overview is answered under every
/// Restriction, so there is no restricted state: the page shows the
/// Restriction the payload carries above it.
@freezed
sealed class OverviewState with _$OverviewState {
  /// Nothing cached yet.
  const factory OverviewState.loading() = OverviewLoading;

  /// Content; [refreshing] while a fetch runs behind it, [failure] when it
  /// failed and this is the cached copy.
  const factory OverviewState.ready({
    required OverviewBundle bundle,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = OverviewReady;

  /// The first load failed and nothing is cached.
  const factory OverviewState.failure(Failure failure) = OverviewFailed;
}

/// The student's overview, cache first.
class OverviewBloc extends Bloc<OverviewEvent, OverviewState> {
  /// Creates the bloc for the signed-in user (`userId`).
  OverviewBloc(this._repo, {required this._userId})
    : super(const OverviewState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<OverviewStarted>(_onStarted, transformer: restartable());
    on<OverviewRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
    on<OverviewContactChanged>((e, emit) {
      final s = state;
      if (s is OverviewReady) {
        emit(
          OverviewState.ready(
            bundle: s.bundle.copyWith(contact: e.contact),
            refreshing: s.refreshing,
            failure: s.failure,
          ),
        );
      }
    });
  }

  final OverviewRepository _repo;
  final int _userId;

  Future<void> _onStarted(
    OverviewStarted e,
    Emitter<OverviewState> emit,
  ) async {
    final cached = await _repo.cached(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(OverviewState.ready(bundle: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<OverviewState> emit) async {
    final s = state;
    if (s is OverviewReady && !s.refreshing) {
      emit(OverviewState.ready(bundle: s.bundle, refreshing: true));
    }
    if (s is OverviewFailed) emit(const OverviewState.loading());
    final r = await _repo.fetch(userId: _userId);
    if (emit.isDone) return;
    final now = state;
    emit(
      r.fold(
        (f) => now is OverviewReady
            ? OverviewState.ready(bundle: now.bundle, failure: f)
            : OverviewState.failure(f),
        (b) => OverviewState.ready(bundle: b),
      ),
    );
  }
}
