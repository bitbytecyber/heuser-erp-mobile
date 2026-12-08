import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/guided_study.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

part 'guided_study_bloc.freezed.dart';

/// Events of [GuidedStudyBloc].
@freezed
sealed class GuidedStudyEvent with _$GuidedStudyEvent {
  /// First load: the cached copy (if any), then the network.
  const factory GuidedStudyEvent.started() = GuidedStudyStarted;

  /// Pull to refresh.
  const factory GuidedStudyEvent.refreshed() = GuidedStudyRefreshed;
}

/// State of [GuidedStudyBloc].
@freezed
sealed class GuidedStudyState with _$GuidedStudyState {
  /// Nothing cached yet.
  const factory GuidedStudyState.loading() = GuidedStudyLoading;

  /// Content; [failure] when a refresh behind the cached copy failed.
  const factory GuidedStudyState.ready({
    required GuidedStudy study,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = GuidedStudyReady;

  /// The first load failed and nothing is cached.
  const factory GuidedStudyState.failure(Failure failure) = GuidedStudyFailed;

  /// The portal is restricted.
  const factory GuidedStudyState.restricted(Restriction restriction) =
      GuidedStudyRestricted;
}

/// Guided Study and the Distinction Track, cache first.
class GuidedStudyBloc extends Bloc<GuidedStudyEvent, GuidedStudyState> {
  /// Creates the bloc for the signed-in user (`userId`).
  GuidedStudyBloc(this._repo, this._student, {required this._userId})
    : super(const GuidedStudyState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<GuidedStudyStarted>(_onStarted, transformer: restartable());
    on<GuidedStudyRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
  }

  final HomeworkRepository _repo;
  final StudentRepository _student;
  final int _userId;

  Future<void> _onStarted(
    GuidedStudyStarted e,
    Emitter<GuidedStudyState> emit,
  ) async {
    final cached = await _repo.cachedGuidedStudy(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(GuidedStudyState.ready(study: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<GuidedStudyState> emit) async {
    final s = state;
    if (s is GuidedStudyReady && !s.refreshing) {
      emit(GuidedStudyState.ready(study: s.study, refreshing: true));
    }
    if (s is GuidedStudyFailed) emit(const GuidedStudyState.loading());
    final r = await _repo.fetchGuidedStudy(userId: _userId);
    if (emit.isDone) return;
    await r.fold((f) async {
      final restriction = await restrictionBehind(f, _student, userId: _userId);
      if (emit.isDone) return;
      final now = state;
      emit(
        restriction != null
            ? GuidedStudyState.restricted(restriction)
            : now is GuidedStudyReady
            ? GuidedStudyState.ready(study: now.study, failure: f)
            : GuidedStudyState.failure(f),
      );
    }, (g) async => emit(GuidedStudyState.ready(study: g)));
  }
}
