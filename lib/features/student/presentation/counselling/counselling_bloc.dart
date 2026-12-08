import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';

part 'counselling_bloc.freezed.dart';

/// Events of [CounsellingBloc].
@freezed
sealed class CounsellingEvent with _$CounsellingEvent {
  /// First load: the cached copy (if any), then the network.
  const factory CounsellingEvent.started() = CounsellingStarted;

  /// Pull to refresh / resume.
  const factory CounsellingEvent.refreshed() = CounsellingRefreshed;

  /// Accept, or reject with [reason], commitment [id].
  const factory CounsellingEvent.answered(
    int id, {
    required bool accept,
    @Default('') String reason,
  }) = CounsellingAnswered;
}

/// One-shot outcomes for the page to toast.
@freezed
sealed class CounsellingNotice with _$CounsellingNotice {
  /// The commitment was accepted or rejected.
  const factory CounsellingNotice.answered({required bool accepted}) =
      CounsellingNoticeAnswered;

  /// The answer failed (e.g. `409 too_late`).
  const factory CounsellingNotice.failed(Failure failure) =
      CounsellingNoticeFailed;
}

/// State of [CounsellingBloc].
@freezed
sealed class CounsellingState with _$CounsellingState {
  /// Nothing cached yet.
  const factory CounsellingState.loading() = CounsellingLoading;

  /// Content; [busyId] while an answer is being sent; [notice] once per
  /// [noticeSeq].
  const factory CounsellingState.ready({
    required StudentCounselling counselling,
    @Default(false) bool refreshing,
    Failure? failure,
    int? busyId,
    CounsellingNotice? notice,
    @Default(0) int noticeSeq,
  }) = CounsellingReady;

  /// The first load failed and nothing is cached.
  const factory CounsellingState.failure(Failure failure) = CounsellingFailed;

  /// The portal is restricted.
  const factory CounsellingState.restricted(Restriction restriction) =
      CounsellingRestricted;
}

/// The Counselling page: counsellor, sessions and commitments, cache first;
/// the student's answers to commitments.
class CounsellingBloc extends Bloc<CounsellingEvent, CounsellingState> {
  /// Creates the bloc for the signed-in user (`userId`).
  CounsellingBloc(this._repo, {required this._userId})
    : super(const CounsellingState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<CounsellingStarted>(_onStarted, transformer: restartable());
    on<CounsellingRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
    // droppable: one answer at a time.
    on<CounsellingAnswered>(_onAnswered, transformer: droppable());
  }

  final StudentRepository _repo;
  final int _userId;

  /// [s] with some fields replaced (sealed states get no `copyWith`).
  static CounsellingState _ready(
    CounsellingReady s, {
    StudentCounselling? counselling,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
    int? busyId,
    bool keepBusy = true,
    CounsellingNotice? notice,
  }) => CounsellingState.ready(
    counselling: counselling ?? s.counselling,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
    busyId: busyId ?? (keepBusy ? s.busyId : null),
    notice: notice ?? s.notice,
    noticeSeq: notice == null ? s.noticeSeq : s.noticeSeq + 1,
  );

  Future<void> _onStarted(
    CounsellingStarted e,
    Emitter<CounsellingState> emit,
  ) async {
    final cached = await _repo.cachedCounselling(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(CounsellingState.ready(counselling: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<CounsellingState> emit) async {
    final s = state;
    if (s is CounsellingReady && !s.refreshing) {
      emit(_ready(s, refreshing: true));
    }
    if (s is CounsellingFailed) emit(const CounsellingState.loading());
    final r = await _repo.fetchCounselling(userId: _userId);
    if (emit.isDone) return;
    await r.fold(
      (f) async {
        final restriction = await restrictionBehind(f, _repo, userId: _userId);
        if (emit.isDone) return;
        final now = state;
        emit(
          restriction != null
              ? CounsellingState.restricted(restriction)
              : now is CounsellingReady
              ? _ready(now, refreshing: false, failure: f)
              : CounsellingState.failure(f),
        );
      },
      (c) async {
        final now = state;
        emit(
          now is CounsellingReady
              ? _ready(
                  now,
                  counselling: c,
                  refreshing: false,
                  keepFailure: false,
                )
              : CounsellingState.ready(counselling: c),
        );
      },
    );
  }

  Future<void> _onAnswered(
    CounsellingAnswered e,
    Emitter<CounsellingState> emit,
  ) async {
    final s = state;
    if (s is! CounsellingReady) return;
    emit(_ready(s, busyId: e.id));
    final r = await _repo.answerCommitment(
      e.id,
      accept: e.accept,
      reason: e.reason,
    );
    if (emit.isDone) return;
    final now = state as CounsellingReady;
    await r.fold(
      (f) async {
        emit(_ready(now, keepBusy: false, notice: CounsellingNotice.failed(f)));
        // `answered` / `too_late`: the list on screen is stale.
        await _fetch(emit);
      },
      (c) async {
        final list = now.counselling.copyWith(
          commitments: [
            for (final x in now.counselling.commitments)
              if (x.id == c.id) c else x,
          ],
        );
        emit(
          _ready(
            now,
            counselling: list,
            keepBusy: false,
            notice: CounsellingNotice.answered(accepted: e.accept),
          ),
        );
      },
    );
  }
}
