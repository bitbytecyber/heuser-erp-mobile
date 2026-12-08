import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

part 'fees_bloc.freezed.dart';

/// Events of [FeesBloc].
@freezed
sealed class FeesEvent with _$FeesEvent {
  /// First load: the cached copy (if any), then the network.
  const factory FeesEvent.started() = FeesStarted;

  /// Pull to refresh / resume pass [force].
  const factory FeesEvent.refreshed({@Default(false) bool force}) =
      FeesRefreshed;
}

/// State of [FeesBloc].
@freezed
sealed class FeesState with _$FeesState {
  /// Nothing cached yet.
  const factory FeesState.loading() = FeesLoading;

  /// Content; [refreshing] while a fetch runs behind it, [failure] when it
  /// failed and this is the cached copy.
  const factory FeesState.ready({
    required StudentFees fees,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = FeesReady;

  /// The first load failed and nothing is cached.
  const factory FeesState.failure(Failure failure) = FeesFailed;
}

/// The Fees page and the Me tab's outstanding total: cache first, then the
/// network.
class FeesBloc extends Bloc<FeesEvent, FeesState> {
  /// Creates the bloc for the signed-in user (`userId`).
  FeesBloc(this._repo, {required this._userId, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(const FeesState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<FeesStarted>(_onStarted, transformer: restartable());
    on<FeesRefreshed>(_onRefreshed, transformer: restartable());
  }

  /// A non-forced refresh within this window is skipped.
  static const fresh = Duration(seconds: 30);

  final FeesSource _repo;
  final int _userId;
  final DateTime Function() _clock;
  DateTime? _loadedAt;

  Future<void> _onStarted(FeesStarted e, Emitter<FeesState> emit) async {
    final cached = await _repo.cachedFees(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) emit(FeesState.ready(fees: cached, refreshing: true));
    await _fetch(emit, cached);
  }

  Future<void> _onRefreshed(FeesRefreshed e, Emitter<FeesState> emit) async {
    final at = _loadedAt;
    if (!e.force && at != null && _clock().difference(at) < fresh) return;
    final shown = switch (state) {
      FeesReady(:final fees) => fees,
      _ => null,
    };
    emit(
      shown == null
          ? const FeesState.loading()
          : FeesState.ready(fees: shown, refreshing: true),
    );
    await _fetch(emit, shown);
  }

  Future<void> _fetch(Emitter<FeesState> emit, StudentFees? shown) async {
    final r = await _repo.fetchFees(userId: _userId);
    if (emit.isDone) return;
    r.fold(
      (f) => emit(
        shown == null
            ? FeesState.failure(f)
            : FeesState.ready(fees: shown, failure: f),
      ),
      (v) {
        _loadedAt = _clock();
        emit(FeesState.ready(fees: v));
      },
    );
  }
}
