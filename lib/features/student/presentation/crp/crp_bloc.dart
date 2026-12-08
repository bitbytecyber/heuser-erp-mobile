import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';

part 'crp_bloc.freezed.dart';

/// Events of [CrpBloc].
@freezed
sealed class CrpEvent with _$CrpEvent {
  /// First load: the cached copy (if any), then the network.
  const factory CrpEvent.started() = CrpStarted;

  /// Pull to refresh, resume, or a place just taken in the join sheet.
  const factory CrpEvent.refreshed() = CrpRefreshed;

  /// Leave a place (the page has confirmed).
  const factory CrpEvent.leaveRequested(int membership) = CrpLeaveRequested;

  /// Appeal a withdrawal with the student's [grounds].
  const factory CrpEvent.appealRequested(int withdrawal, String grounds) =
      CrpAppealRequested;
}

/// One-shot outcomes for the page to toast.
@freezed
sealed class CrpNotice with _$CrpNotice {
  /// Left [crp].
  const factory CrpNotice.left(String crp) = CrpNoticeLeft;

  /// The appeal was sent.
  const factory CrpNotice.appealed() = CrpNoticeAppealed;

  /// An action failed (the server's text is shown).
  const factory CrpNotice.failed(Failure failure) = CrpNoticeFailed;
}

/// State of [CrpBloc].
@freezed
sealed class CrpState with _$CrpState {
  /// Nothing cached yet.
  const factory CrpState.loading() = CrpLoading;

  /// Content; [busyKey] while a leave or appeal runs (`leave:3`,
  /// `appeal:5`); [notice] once per [noticeSeq].
  const factory CrpState.ready({
    required StudentCrp crp,
    @Default(false) bool refreshing,
    Failure? failure,
    String? busyKey,
    CrpNotice? notice,
    @Default(0) int noticeSeq,
  }) = CrpReady;

  /// The first load failed and nothing is cached.
  const factory CrpState.failure(Failure failure) = CrpFailed;

  /// The portal is restricted (a CRP Head's block among others).
  const factory CrpState.restricted(Restriction restriction) = CrpRestricted;
}

/// The Career Readiness page: places and open CRPs, cache first; leave a
/// place, appeal a withdrawal. Joining runs in the join sheet's own cubit.
class CrpBloc extends Bloc<CrpEvent, CrpState> {
  /// Creates the bloc for the signed-in user (`userId`).
  CrpBloc(this._repo, this._student, {required this._userId})
    : super(const CrpState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<CrpStarted>(_onStarted, transformer: restartable());
    on<CrpRefreshed>((e, emit) => _fetch(emit), transformer: restartable());
    // droppable: one action at a time.
    on<CrpLeaveRequested>(
      (e, emit) => _act(
        emit,
        'leave:${e.membership}',
        () async =>
            (await _repo.leave(e.membership))
                .map((p) => CrpNotice.left(p.crpName)),
      ),
      transformer: droppable(),
    );
    on<CrpAppealRequested>(
      (e, emit) => _act(
        emit,
        'appeal:${e.withdrawal}',
        () async => (await _repo.appeal(
          e.withdrawal,
          e.grounds,
        )).map((_) => const CrpNotice.appealed()),
      ),
      transformer: droppable(),
    );
  }

  final CrpRepository _repo;
  final StudentRepository _student;
  final int _userId;

  /// [s] with some fields replaced (sealed states get no `copyWith`).
  static CrpState _ready(
    CrpReady s, {
    StudentCrp? crp,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
    String? busyKey,
    bool keepBusy = true,
    CrpNotice? notice,
  }) => CrpState.ready(
    crp: crp ?? s.crp,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
    busyKey: busyKey ?? (keepBusy ? s.busyKey : null),
    notice: notice ?? s.notice,
    noticeSeq: notice == null ? s.noticeSeq : s.noticeSeq + 1,
  );

  Future<void> _onStarted(CrpStarted e, Emitter<CrpState> emit) async {
    final cached = await _repo.cached(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) emit(CrpState.ready(crp: cached, refreshing: true));
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<CrpState> emit) async {
    final s = state;
    if (s is CrpReady && !s.refreshing) emit(_ready(s, refreshing: true));
    if (s is CrpFailed) emit(const CrpState.loading());
    final r = await _repo.fetch(userId: _userId);
    if (emit.isDone) return;
    await r.fold(
      (f) async {
        final restriction = await restrictionBehind(
          f,
          _student,
          userId: _userId,
        );
        if (emit.isDone) return;
        final now = state;
        emit(
          restriction != null
              ? CrpState.restricted(restriction)
              : now is CrpReady
              ? _ready(now, refreshing: false, failure: f)
              : CrpState.failure(f),
        );
      },
      (crp) async {
        final now = state;
        emit(
          now is CrpReady
              ? _ready(now, crp: crp, refreshing: false, keepFailure: false)
              : CrpState.ready(crp: crp),
        );
      },
    );
  }

  /// Runs an action with [key] busy, toasts its outcome, then re-reads.
  Future<void> _act(
    Emitter<CrpState> emit,
    String key,
    Future<Result<CrpNotice>> Function() run,
  ) async {
    final s = state;
    if (s is! CrpReady) return;
    emit(_ready(s, busyKey: key));
    final r = await run();
    if (emit.isDone) return;
    final now = state as CrpReady;
    final notice = r.fold(CrpNotice.failed, (n) => n);
    emit(_ready(now, keepBusy: false, notice: notice));
    await _fetch(emit);
  }
}
