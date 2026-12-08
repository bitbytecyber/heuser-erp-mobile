import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

part 'changes_bloc.freezed.dart';

/// Events of [ChangesBloc].
@freezed
sealed class ChangesEvent with _$ChangesEvent {
  /// First load: the cached copy (if any), then the network.
  const factory ChangesEvent.started() = ChangesStarted;

  /// Pull to refresh, resume, or a request just sent.
  const factory ChangesEvent.refreshed() = ChangesRefreshed;

  /// Withdraw a request in progress (the page has confirmed).
  const factory ChangesEvent.withdrawRequested(int id) =
      ChangesWithdrawRequested;

  /// Appeal a refusal to the Dean.
  const factory ChangesEvent.appealRequested(int id, String text) =
      ChangesAppealRequested;
}

/// One-shot outcomes for the page to toast.
@freezed
sealed class ChangesNotice with _$ChangesNotice {
  /// The request was withdrawn.
  const factory ChangesNotice.withdrawn() = ChangesNoticeWithdrawn;

  /// The appeal is with the Dean.
  const factory ChangesNotice.appealed() = ChangesNoticeAppealed;

  /// An action failed.
  const factory ChangesNotice.failed(Failure failure) = ChangesNoticeFailed;
}

/// State of [ChangesBloc].
@freezed
sealed class ChangesState with _$ChangesState {
  /// Nothing cached yet.
  const factory ChangesState.loading() = ChangesLoading;

  /// Content; [busyId] while an action on that request runs.
  const factory ChangesState.ready({
    required SubjectChanges changes,
    @Default(false) bool refreshing,
    Failure? failure,
    int? busyId,
    ChangesNotice? notice,
    @Default(0) int noticeSeq,
  }) = ChangesReady;

  /// The first load failed and nothing is cached.
  const factory ChangesState.failure(Failure failure) = ChangesFailed;

  /// The portal is restricted.
  const factory ChangesState.restricted(Restriction restriction) =
      ChangesRestricted;
}

/// Subject and teacher change requests, cache first; withdraw, appeal.
class ChangesBloc extends Bloc<ChangesEvent, ChangesState> {
  /// Creates the bloc; [_student] tells a Restriction from a refusal.
  ChangesBloc(this._repo, this._student, {required this._userId})
    : super(const ChangesState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<ChangesStarted>(_onStarted, transformer: restartable());
    on<ChangesRefreshed>((e, emit) => _fetch(emit), transformer: restartable());
    // droppable: one write at a time; a double tap is ignored.
    on<ChangesWithdrawRequested>(
      (e, emit) => _act(emit, e.id, () => _repo.withdraw(e.id), withdraw: true),
      transformer: droppable(),
    );
    on<ChangesAppealRequested>(
      (e, emit) => _act(emit, e.id, () => _repo.appeal(e.id, e.text)),
      transformer: droppable(),
    );
  }

  final SubjectChangeRepository _repo;
  final StudentRepository _student;
  final int _userId;

  static ChangesState _ready(
    ChangesReady s, {
    SubjectChanges? changes,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
    int? busyId,
    bool keepBusy = true,
    ChangesNotice? notice,
  }) => ChangesState.ready(
    changes: changes ?? s.changes,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
    busyId: busyId ?? (keepBusy ? s.busyId : null),
    notice: notice ?? s.notice,
    noticeSeq: notice == null ? s.noticeSeq : s.noticeSeq + 1,
  );

  Future<void> _onStarted(ChangesStarted e, Emitter<ChangesState> emit) async {
    final cached = await _repo.cached(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(ChangesState.ready(changes: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<ChangesState> emit) async {
    final s = state;
    if (s is ChangesReady && !s.refreshing) emit(_ready(s, refreshing: true));
    if (s is ChangesFailed || s is ChangesRestricted) {
      emit(const ChangesState.loading());
    }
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
              ? ChangesState.restricted(restriction)
              : now is ChangesReady
              ? _ready(now, refreshing: false, failure: f)
              : ChangesState.failure(f),
        );
      },
      (c) async {
        final now = state;
        emit(
          now is ChangesReady
              ? _ready(now, changes: c, refreshing: false, keepFailure: false)
              : ChangesState.ready(changes: c),
        );
      },
    );
  }

  Future<void> _act(
    Emitter<ChangesState> emit,
    int id,
    Future<Result<ChangeRequestRow>> Function() run, {
    bool withdraw = false,
  }) async {
    final s = state;
    if (s is! ChangesReady) return;
    emit(_ready(s, busyId: id));
    final r = await run();
    if (emit.isDone) return;
    final now = state as ChangesReady;
    await r.fold(
      (f) async {
        emit(_ready(now, keepBusy: false, notice: ChangesNotice.failed(f)));
        // A refusal usually means the list on screen is stale.
        await _fetch(emit);
      },
      (row) async {
        final changes = now.changes.copyWith(
          requests: [
            for (final x in now.changes.requests)
              if (x.id == row.id) row else x,
          ],
          options: withdraw
              ? now.changes.options.copyWith(openRequest: null)
              : now.changes.options,
        );
        emit(
          _ready(
            now,
            changes: changes,
            keepBusy: false,
            notice: withdraw
                ? const ChangesNotice.withdrawn()
                : const ChangesNotice.appealed(),
          ),
        );
        await _fetch(emit);
      },
    );
  }
}
