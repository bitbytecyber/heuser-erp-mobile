import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

part 'subject_attendance_bloc.freezed.dart';

/// Events of [SubjectAttendanceBloc].
@freezed
sealed class SubjectAttendanceEvent with _$SubjectAttendanceEvent {
  /// First load: the cached copies (if any), then the network.
  const factory SubjectAttendanceEvent.started() = SubjectAttendanceStarted;

  /// Pull to refresh.
  const factory SubjectAttendanceEvent.refreshed() = SubjectAttendanceRefreshed;
}

/// State of [SubjectAttendanceBloc].
@freezed
sealed class SubjectAttendanceState with _$SubjectAttendanceState {
  /// Nothing cached yet.
  const factory SubjectAttendanceState.loading() = SubjectAttendanceLoading;

  /// The subject's year ([history]) and its figures in [overview] (the
  /// standing the Attendance page cached, `null` until known).
  const factory SubjectAttendanceState.ready({
    required SubjectHistory history,
    AttendanceOverview? overview,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = SubjectAttendanceReady;

  /// The first load failed and nothing is cached.
  const factory SubjectAttendanceState.failure(Failure failure) =
      SubjectAttendanceFailed;

  /// The portal is restricted.
  const factory SubjectAttendanceState.restricted(Restriction restriction) =
      SubjectAttendanceRestricted;
}

/// One subject: its marks this year, the % week by week and the steps
/// reached, with the subject's standing figures. Cache first.
class SubjectAttendanceBloc
    extends Bloc<SubjectAttendanceEvent, SubjectAttendanceState> {
  /// Creates the bloc for [course] and the signed-in user (`userId`).
  SubjectAttendanceBloc(
    this._repo, {
    required this._userId,
    required this.course,
    this.restrictionAfter,
  }) : super(const SubjectAttendanceState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<SubjectAttendanceStarted>(_onStarted, transformer: restartable());
    on<SubjectAttendanceRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
  }

  final AttendanceRepository _repo;
  final int _userId;

  /// Looks up the Restriction behind a failure; only the student's own
  /// portal passes one (a Ward's data never answers a Restriction).
  final RestrictionLookup? restrictionAfter;

  /// The subject (course id).
  final int course;

  Future<void> _onStarted(
    SubjectAttendanceStarted e,
    Emitter<SubjectAttendanceState> emit,
  ) async {
    final (history, overview) = await (
      _repo.cachedSubject(userId: _userId, course: course),
      _repo.cachedOverview(userId: _userId),
    ).wait;
    if (emit.isDone) return;
    if (history != null) {
      emit(
        SubjectAttendanceState.ready(
          history: history,
          overview: overview,
          refreshing: true,
        ),
      );
    }
    await _fetch(emit, overview: overview);
  }

  Future<void> _fetch(
    Emitter<SubjectAttendanceState> emit, {
    AttendanceOverview? overview,
  }) async {
    final s = state;
    if (s is SubjectAttendanceReady && !s.refreshing) {
      emit(
        SubjectAttendanceState.ready(
          history: s.history,
          overview: s.overview,
          refreshing: true,
          failure: s.failure,
        ),
      );
    }
    if (s is SubjectAttendanceFailed) {
      emit(const SubjectAttendanceState.loading());
    }
    final (history, freshOverview) = await (
      _repo.fetchSubject(userId: _userId, course: course),
      _repo.fetchOverview(userId: _userId),
    ).wait;
    if (emit.isDone) return;
    final now = state;
    final kept =
        freshOverview.valueOrNull ??
        (now is SubjectAttendanceReady ? now.overview : overview);
    await history.fold(
      (f) async {
        final restriction = await restrictionAfter?.call(f);
        if (emit.isDone) return;
        emit(
          restriction != null
              ? SubjectAttendanceState.restricted(restriction)
              : now is SubjectAttendanceReady
              ? SubjectAttendanceState.ready(
                  history: now.history,
                  overview: kept,
                  failure: f,
                )
              : SubjectAttendanceState.failure(f),
        );
      },
      (h) async =>
          emit(SubjectAttendanceState.ready(history: h, overview: kept)),
    );
  }
}
