import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

part 'peer_bloc.freezed.dart';
part 'peer_event.dart';

/// What a finished action was, for the page's toast.
enum PeerDone {
  /// Left a class as a learner.
  leftClass,

  /// Applied to tutor.
  applied,

  /// Accepted an offer.
  accepted,

  /// Declined an offer.
  declined,

  /// Withdrew an application or offer.
  withdrawn,

  /// Edited a class.
  edited,

  /// Cancelled a whole class.
  classCancelled,

  /// Cancelled one session.
  sessionCancelled,
}

/// One-shot outcomes for the page to toast.
@freezed
sealed class PeerNotice with _$PeerNotice {
  /// An action went through.
  const factory PeerNotice.done(PeerDone what) = PeerNoticeDone;

  /// An action was refused (the server's text is shown).
  const factory PeerNotice.failed(Failure failure) = PeerNoticeFailed;
}

/// State of [PeerBloc].
@freezed
sealed class PeerState with _$PeerState {
  /// Nothing cached yet.
  const factory PeerState.loading() = PeerLoading;

  /// Content; [busyKey] while an action runs; [notice] once per
  /// [noticeSeq].
  const factory PeerState.ready({
    required StudentPeer peer,
    @Default(false) bool refreshing,
    Failure? failure,
    String? busyKey,
    PeerNotice? notice,
    @Default(0) int noticeSeq,
  }) = PeerReady;

  /// The first load failed and nothing is cached.
  const factory PeerState.failure(Failure failure) = PeerFailed;

  /// The portal is restricted.
  const factory PeerState.restricted(Restriction restriction) = PeerRestricted;
}

/// The Peer Learning page, both sides: classes to join (joining runs in the
/// join sheet's cubit) and tutoring (apply, answer offers, run classes).
class PeerBloc extends Bloc<PeerEvent, PeerState> {
  /// Creates the bloc for the signed-in user (`userId`).
  PeerBloc(this._repo, this._student, {required this._userId})
    : super(const PeerState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<PeerStarted>(_onStarted, transformer: restartable());
    on<PeerRefreshed>((e, emit) => _fetch(emit), transformer: restartable());
    // droppable: one action at a time.
    on<PeerLeaveClass>(
      (e, emit) => _act(
        emit,
        'class:${e.id}',
        PeerDone.leftClass,
        () => _repo.actOnClass(e.id, ClassAction.leave),
      ),
      transformer: droppable(),
    );
    on<PeerApply>(
      (e, emit) => _act(
        emit,
        'apply',
        PeerDone.applied,
        () => _repo.apply(e.course, e.note),
      ),
      transformer: droppable(),
    );
    on<PeerApprovalAction>(
      (e, emit) => _act(emit, 'approval:${e.id}', switch (e.action) {
        ApprovalAction.accept => PeerDone.accepted,
        ApprovalAction.decline => PeerDone.declined,
        ApprovalAction.withdraw => PeerDone.withdrawn,
      }, () => _repo.actOnApproval(e.id, e.action)),
      transformer: droppable(),
    );
    on<PeerEditClass>(
      (e, emit) => _act(
        emit,
        'class:${e.id}',
        PeerDone.edited,
        () => _repo.editClass(
          e.id,
          title: e.title,
          capacity: e.capacity,
          room: e.room,
        ),
      ),
      transformer: droppable(),
    );
    on<PeerCancelClass>(
      (e, emit) => _act(
        emit,
        'class:${e.id}',
        PeerDone.classCancelled,
        () => _repo.actOnClass(e.id, ClassAction.cancel, reason: e.reason),
      ),
      transformer: droppable(),
    );
    on<PeerCancelSession>(
      (e, emit) => _act(
        emit,
        'session:${e.id}',
        PeerDone.sessionCancelled,
        () => _repo.cancelSession(e.id, e.reason),
      ),
      transformer: droppable(),
    );
  }

  final PeerRepository _repo;
  final StudentRepository _student;
  final int _userId;

  /// [s] with some fields replaced (sealed states get no `copyWith`).
  static PeerState _ready(
    PeerReady s, {
    StudentPeer? peer,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
    String? busyKey,
    bool keepBusy = true,
    PeerNotice? notice,
  }) => PeerState.ready(
    peer: peer ?? s.peer,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
    busyKey: busyKey ?? (keepBusy ? s.busyKey : null),
    notice: notice ?? s.notice,
    noticeSeq: notice == null ? s.noticeSeq : s.noticeSeq + 1,
  );

  Future<void> _onStarted(PeerStarted e, Emitter<PeerState> emit) async {
    final cached = await _repo.cached(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) emit(PeerState.ready(peer: cached, refreshing: true));
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<PeerState> emit) async {
    final s = state;
    if (s is PeerReady && !s.refreshing) emit(_ready(s, refreshing: true));
    if (s is PeerFailed) emit(const PeerState.loading());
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
              ? PeerState.restricted(restriction)
              : now is PeerReady
              ? _ready(now, refreshing: false, failure: f)
              : PeerState.failure(f),
        );
      },
      (peer) async {
        final now = state;
        emit(
          now is PeerReady
              ? _ready(now, peer: peer, refreshing: false, keepFailure: false)
              : PeerState.ready(peer: peer),
        );
      },
    );
  }

  /// Runs an action with [key] busy, toasts its outcome, then re-reads the
  /// page (the server's rows are the truth).
  Future<void> _act(
    Emitter<PeerState> emit,
    String key,
    PeerDone done,
    Future<Result<Object>> Function() run,
  ) async {
    final s = state;
    if (s is! PeerReady) return;
    emit(_ready(s, busyKey: key));
    final r = await run();
    if (emit.isDone) return;
    final now = state as PeerReady;
    final notice = r.fold(PeerNotice.failed, (_) => PeerNotice.done(done));
    emit(_ready(now, keepBusy: false, notice: notice));
    await _fetch(emit);
  }
}
