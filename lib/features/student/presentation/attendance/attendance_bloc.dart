import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';

part 'attendance_bloc.freezed.dart';

/// Events of [AttendanceBloc].
@freezed
sealed class AttendanceEvent with _$AttendanceEvent {
  /// First load: the cached copies (if any), then the network.
  const factory AttendanceEvent.started() = AttendanceStarted;

  /// Pull to refresh or resume.
  const factory AttendanceEvent.refreshed() = AttendanceRefreshed;
}

/// State of [AttendanceBloc].
@freezed
sealed class AttendanceState with _$AttendanceState {
  /// Nothing cached yet.
  const factory AttendanceState.loading() = AttendanceLoading;

  /// Content. [home] (gate today, the SOP ladder) and [crp] (CRP places
  /// with their own %) are the copies the Today and CRP screens already
  /// keep, `null` until known. [refreshing] while a fetch runs behind it;
  /// [failure] when it failed and this is the cached copy.
  const factory AttendanceState.ready({
    required AttendanceOverview overview,
    StudentHome? home,
    StudentCrp? crp,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = AttendanceReady;

  /// The first load failed and nothing is cached.
  const factory AttendanceState.failure(Failure failure) = AttendanceFailed;

  /// The portal is restricted: the reason and the fix replace the page.
  const factory AttendanceState.restricted(Restriction restriction) =
      AttendanceRestricted;
}

/// The Attendance page: standing, counters, gate today and CRP, cache first.
/// It reuses `home/` (already cached by Today) for the gate and the ladder,
/// and `crp/` for the CRP %, rather than asking twice.
class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  /// Creates the bloc for the signed-in user (`userId`).
  AttendanceBloc(this._repo, this._student, this._crp, {required this._userId})
    : super(const AttendanceState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<AttendanceStarted>(_onStarted, transformer: restartable());
    on<AttendanceRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
  }

  final AttendanceRepository _repo;
  final StudentRepository _student;
  final CrpRepository _crp;
  final int _userId;

  Future<void> _onStarted(
    AttendanceStarted e,
    Emitter<AttendanceState> emit,
  ) async {
    final (overview, home, crp) = await (
      _repo.cachedOverview(userId: _userId),
      _student.cachedHome(userId: _userId),
      _crp.cached(userId: _userId),
    ).wait;
    if (emit.isDone) return;
    if (overview != null) {
      emit(
        AttendanceState.ready(
          overview: overview,
          home: home,
          crp: crp,
          refreshing: true,
        ),
      );
    }
    await _fetch(emit, home: home, crp: crp);
  }

  Future<void> _fetch(
    Emitter<AttendanceState> emit, {
    StudentHome? home,
    StudentCrp? crp,
  }) async {
    final s = state;
    if (s is AttendanceReady && !s.refreshing) {
      emit(
        AttendanceState.ready(
          overview: s.overview,
          home: s.home,
          crp: s.crp,
          refreshing: true,
          failure: s.failure,
        ),
      );
    }
    if (s is AttendanceFailed) emit(const AttendanceState.loading());
    final (overview, freshHome, freshCrp) = await (
      _repo.fetchOverview(userId: _userId),
      _student.fetchHome(userId: _userId),
      _crp.fetch(userId: _userId),
    ).wait;
    if (emit.isDone) return;
    final now = state;
    final keptHome =
        freshHome.valueOrNull ?? (now is AttendanceReady ? now.home : home);
    final keptCrp =
        freshCrp.valueOrNull ?? (now is AttendanceReady ? now.crp : crp);
    // `home/` answers a Restriction as data, so no second request is needed.
    final restriction = freshHome.valueOrNull?.restriction;
    if (restriction != null) {
      emit(AttendanceState.restricted(restriction));
      return;
    }
    overview.fold(
      (f) => emit(switch (now) {
        AttendanceReady() => AttendanceState.ready(
          overview: now.overview,
          home: keptHome,
          crp: keptCrp,
          failure: f,
        ),
        _ => AttendanceState.failure(f),
      }),
      (o) => emit(
        AttendanceState.ready(overview: o, home: keptHome, crp: keptCrp),
      ),
    );
  }
}
