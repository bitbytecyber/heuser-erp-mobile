import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

part 'results_bloc.freezed.dart';

/// Events of [ResultsBloc].
@freezed
sealed class ResultsEvent with _$ResultsEvent {
  /// First load: the cached copy (if any), then the network.
  const factory ResultsEvent.started() = ResultsStarted;

  /// Pull to refresh / resume pass [force].
  const factory ResultsEvent.refreshed({@Default(false) bool force}) =
      ResultsRefreshed;
}

/// State of [ResultsBloc].
@freezed
sealed class ResultsState with _$ResultsState {
  /// Nothing cached yet: the skeleton.
  const factory ResultsState.loading() = ResultsLoading;

  /// Content; [refreshing] while a fetch runs behind it, [failure] when it
  /// failed and this is the cached copy.
  const factory ResultsState.ready({
    required StudentRecords records,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = ResultsReady;

  /// The first load failed and nothing is cached.
  const factory ResultsState.failure(Failure failure) = ResultsFailed;

  /// The portal is restricted.
  const factory ResultsState.restricted(Restriction restriction) =
      ResultsRestricted;
}

/// The Results tab: marks, assessments coming up, issued reports and the
/// download lock; cache first.
class ResultsBloc extends Bloc<ResultsEvent, ResultsState> {
  /// Creates the bloc for the signed-in user (`userId`).
  ResultsBloc(
    this._repo, {
    required this._userId,
    DateTime Function()? clock,
    this.restrictionAfter,
  }) : _clock = clock ?? DateTime.now,
       super(const ResultsState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<ResultsStarted>(_onStarted, transformer: restartable());
    on<ResultsRefreshed>(_onRefreshed, transformer: restartable());
  }

  /// A non-forced refresh within this window is skipped.
  static const fresh = Duration(seconds: 30);

  final RecordsSource _repo;
  final int _userId;

  /// Looks up the Restriction behind a failure; only the student's own
  /// portal passes one (a Ward's data never answers a Restriction).
  final RestrictionLookup? restrictionAfter;
  final DateTime Function() _clock;
  DateTime? _loadedAt;

  Future<void> _onStarted(ResultsStarted e, Emitter<ResultsState> emit) async {
    final cached = await _repo.cachedRecords(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(ResultsState.ready(records: cached, refreshing: true));
    }
    await _fetch(emit, cached);
  }

  Future<void> _onRefreshed(
    ResultsRefreshed e,
    Emitter<ResultsState> emit,
  ) async {
    final at = _loadedAt;
    if (!e.force && at != null && _clock().difference(at) < fresh) return;
    final shown = switch (state) {
      ResultsReady(:final records) => records,
      _ => null,
    };
    emit(
      shown == null
          ? const ResultsState.loading()
          : ResultsState.ready(records: shown, refreshing: true),
    );
    await _fetch(emit, shown);
  }

  Future<void> _fetch(Emitter<ResultsState> emit, StudentRecords? shown) async {
    final r = await _repo.fetchRecords(userId: _userId);
    if (emit.isDone) return;
    await r.fold(
      (f) async {
        final restriction = await restrictionAfter?.call(f);
        if (emit.isDone) return;
        emit(
          restriction != null
              ? ResultsState.restricted(restriction)
              : shown == null
              ? ResultsState.failure(f)
              : ResultsState.ready(records: shown, failure: f),
        );
      },
      (records) async {
        _loadedAt = _clock();
        emit(ResultsState.ready(records: records));
      },
    );
  }
}
