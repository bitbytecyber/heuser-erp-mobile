import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

part 'leave_bloc.freezed.dart';

/// Events of [LeaveBloc].
@freezed
sealed class LeaveEvent with _$LeaveEvent {
  /// First load: the cached copy (if any), then the network.
  const factory LeaveEvent.started() = LeaveStarted;

  /// Pull to refresh, resume, or a request just sent.
  const factory LeaveEvent.refreshed() = LeaveRefreshed;

  /// Withdraw a pending request (the page has confirmed).
  const factory LeaveEvent.withdrawRequested(int id) = LeaveWithdrawRequested;
}

/// One-shot outcomes for the page to toast.
@freezed
sealed class LeaveNotice with _$LeaveNotice {
  /// The request was withdrawn.
  const factory LeaveNotice.withdrawn() = LeaveNoticeWithdrawn;

  /// An action failed.
  const factory LeaveNotice.failed(Failure failure) = LeaveNoticeFailed;
}

/// State of [LeaveBloc].
@freezed
sealed class LeaveState with _$LeaveState {
  /// Nothing cached yet.
  const factory LeaveState.loading() = LeaveLoading;

  /// Content. [refreshing] while a fetch runs behind it; [failure] when it
  /// failed and this is the cached copy; [busyId] while a withdrawal runs;
  /// [notice] once per [noticeSeq].
  const factory LeaveState.ready({
    required StudentLeave leave,
    @Default(false) bool refreshing,
    Failure? failure,
    int? busyId,
    LeaveNotice? notice,
    @Default(0) int noticeSeq,
  }) = LeaveReady;

  /// The first load failed and nothing is cached.
  const factory LeaveState.failure(Failure failure) = LeaveFailed;

  /// The portal is restricted.
  const factory LeaveState.restricted(Restriction restriction) =
      LeaveRestricted;
}

/// The Leave page: requests and uninformed absences, cache first; withdraw.
class LeaveBloc extends Bloc<LeaveEvent, LeaveState> {
  /// Creates the bloc for the signed-in user (`userId`). [restrictionAfter]
  /// tells whether a failure hides a Restriction; only the student's own
  /// portal has one (a Guardian reading a Ward's leave passes none).
  LeaveBloc(this._repo, {required this._userId, this.restrictionAfter})
    : super(const LeaveState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<LeaveStarted>(_onStarted, transformer: restartable());
    on<LeaveRefreshed>((e, emit) => _fetch(emit), transformer: restartable());
    // droppable: one withdrawal at a time.
    on<LeaveWithdrawRequested>(_onWithdraw, transformer: droppable());
  }

  final LeaveSource _repo;
  final int _userId;

  /// Looks up the Restriction behind a failure, if the portal has any.
  final RestrictionLookup? restrictionAfter;

  /// [s] with some fields replaced (sealed states get no `copyWith`).
  static LeaveState _ready(
    LeaveReady s, {
    StudentLeave? leave,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
    int? busyId,
    bool keepBusy = true,
    LeaveNotice? notice,
  }) => LeaveState.ready(
    leave: leave ?? s.leave,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
    busyId: busyId ?? (keepBusy ? s.busyId : null),
    notice: notice ?? s.notice,
    noticeSeq: notice == null ? s.noticeSeq : s.noticeSeq + 1,
  );

  StudentLeave? get _shown => switch (state) {
    LeaveReady(:final leave) => leave,
    _ => null,
  };

  Future<void> _onStarted(LeaveStarted e, Emitter<LeaveState> emit) async {
    final cached = await _repo.cachedLeave(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(LeaveState.ready(leave: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<LeaveState> emit) async {
    final shown = _shown;
    final s = state;
    if (s is LeaveReady && !s.refreshing) emit(_ready(s, refreshing: true));
    if (s is LeaveFailed) emit(const LeaveState.loading());
    final r = await _repo.fetchLeave(userId: _userId);
    if (emit.isDone) return;
    await r.fold(
      (f) async {
        final restriction = await restrictionAfter?.call(f);
        if (emit.isDone) return;
        final now = state;
        emit(
          restriction != null
              ? LeaveState.restricted(restriction)
              : now is LeaveReady
              ? _ready(now, refreshing: false, failure: f)
              : shown == null
              ? LeaveState.failure(f)
              : LeaveState.ready(leave: shown, failure: f),
        );
      },
      (leave) async {
        final now = state;
        emit(
          now is LeaveReady
              ? _ready(now, leave: leave, refreshing: false, keepFailure: false)
              : LeaveState.ready(leave: leave),
        );
      },
    );
  }

  Future<void> _onWithdraw(
    LeaveWithdrawRequested e,
    Emitter<LeaveState> emit,
  ) async {
    final s = state;
    if (s is! LeaveReady) return;
    emit(_ready(s, busyId: e.id));
    final r = await _repo.withdrawLeave(e.id);
    if (emit.isDone) return;
    final now = state as LeaveReady;
    await r.fold(
      (f) async {
        emit(_ready(now, keepBusy: false, notice: LeaveNotice.failed(f)));
        // `409 already_decided`: the list on screen is stale.
        await _fetch(emit);
      },
      (row) async {
        // Show the withdrawn row at once, then re-read the list.
        final leave = now.leave.copyWith(
          leave: [
            for (final x in now.leave.leave)
              if (x.id == row.id) row else x,
          ],
        );
        emit(
          _ready(
            now,
            leave: leave,
            keepBusy: false,
            notice: const LeaveNotice.withdrawn(),
          ),
        );
        await _fetch(emit);
      },
    );
  }
}
