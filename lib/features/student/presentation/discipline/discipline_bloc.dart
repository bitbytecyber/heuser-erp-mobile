import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/domain/campus_life_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

part 'discipline_bloc.freezed.dart';

/// Events of [DisciplineBloc].
@freezed
sealed class DisciplineEvent with _$DisciplineEvent {
  /// First load: the cached copy (if any), then the network.
  const factory DisciplineEvent.started() = DisciplineStarted;

  /// Pull to refresh or resume.
  const factory DisciplineEvent.refreshed() = DisciplineRefreshed;
}

/// State of [DisciplineBloc].
@freezed
sealed class DisciplineState with _$DisciplineState {
  /// Nothing cached yet.
  const factory DisciplineState.loading() = DisciplineLoading;

  /// The file; [refreshing] while a fetch runs behind it, [failure] when it
  /// failed and this is the cached copy.
  const factory DisciplineState.ready({
    required StudentDiscipline discipline,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = DisciplineReady;

  /// The first load failed and nothing is cached (`ModuleDisabled` when
  /// the college has switched the portal API off).
  const factory DisciplineState.failure(Failure failure) = DisciplineFailed;

  /// The portal is closed by a Restriction (as on the web).
  const factory DisciplineState.restricted(Restriction restriction) =
      DisciplineRestricted;
}

/// The student's discipline file, cache first. The endpoint does not answer
/// a Restriction, so `home/` is asked alongside it.
class DisciplineBloc extends Bloc<DisciplineEvent, DisciplineState> {
  /// Creates the bloc for the signed-in user (`userId`).
  DisciplineBloc(this._repo, this._student, {required this._userId})
    : super(const DisciplineState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<DisciplineStarted>(_onStarted, transformer: restartable());
    on<DisciplineRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
  }

  final DisciplineRepository _repo;
  final StudentRepository _student;
  final int _userId;

  Future<void> _onStarted(
    DisciplineStarted e,
    Emitter<DisciplineState> emit,
  ) async {
    final cached = await _repo.cached(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(DisciplineState.ready(discipline: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<DisciplineState> emit) async {
    final s = state;
    if (s is DisciplineReady && !s.refreshing) {
      emit(DisciplineState.ready(discipline: s.discipline, refreshing: true));
    }
    if (s is DisciplineFailed || s is DisciplineRestricted) {
      emit(const DisciplineState.loading());
    }
    final (r, restriction) = await (
      _repo.fetch(userId: _userId),
      restrictionNow(_student, userId: _userId),
    ).wait;
    if (emit.isDone) return;
    if (restriction != null) {
      emit(DisciplineState.restricted(restriction));
      return;
    }
    final now = state;
    emit(
      r.fold(
        (f) => now is DisciplineReady
            ? DisciplineState.ready(discipline: now.discipline, failure: f)
            : DisciplineState.failure(f),
        (d) => DisciplineState.ready(discipline: d),
      ),
    );
  }
}
