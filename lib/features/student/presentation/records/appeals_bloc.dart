import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

part 'appeals_bloc.freezed.dart';

/// Events of [AppealsBloc].
@freezed
sealed class AppealsEvent with _$AppealsEvent {
  /// First load: the cached copy (if any), then the network.
  const factory AppealsEvent.started() = AppealsStarted;

  /// Pull to refresh or resume.
  const factory AppealsEvent.refreshed() = AppealsRefreshed;

  /// File an appeal in writing against [item].
  const factory AppealsEvent.fileRequested(Appealable item, String grounds) =
      AppealsFileRequested;
}

/// One-shot outcomes for the page to toast.
@freezed
sealed class AppealsNotice with _$AppealsNotice {
  /// The appeal is on file.
  const factory AppealsNotice.filed(AppealRow appeal) = AppealsNoticeFiled;

  /// Filing failed.
  const factory AppealsNotice.failed(Failure failure) = AppealsNoticeFailed;
}

/// State of [AppealsBloc].
@freezed
sealed class AppealsState with _$AppealsState {
  /// Nothing cached yet.
  const factory AppealsState.loading() = AppealsLoading;

  /// Content. [busyKey] (`kind:id`) while an appeal is being filed;
  /// [notice] once per [noticeSeq].
  const factory AppealsState.ready({
    required StudentAppeals appeals,
    @Default(false) bool refreshing,
    Failure? failure,
    String? busyKey,
    AppealsNotice? notice,
    @Default(0) int noticeSeq,
  }) = AppealsReady;

  /// The first load failed and nothing is cached.
  const factory AppealsState.failure(Failure failure) = AppealsFailed;

  /// A Restriction other than a suspension closes appeals too.
  const factory AppealsState.restricted(Restriction restriction) =
      AppealsRestricted;
}

/// Appeals (§49.2): what may still be appealed and the student's appeals,
/// cache first; file one. Open while suspended.
class AppealsBloc extends Bloc<AppealsEvent, AppealsState> {
  /// Creates the bloc; [_student] tells a Restriction from a refusal.
  AppealsBloc(this._repo, this._student, {required this._userId})
    : super(const AppealsState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<AppealsStarted>(_onStarted, transformer: restartable());
    on<AppealsRefreshed>((e, emit) => _fetch(emit), transformer: restartable());
    // droppable: one appeal at a time; a double tap is ignored.
    on<AppealsFileRequested>(_onFile, transformer: droppable());
  }

  final AppealsRepository _repo;
  final StudentRepository _student;
  final int _userId;

  /// Busy key of [a].
  static String keyOf(Appealable a) => '${a.kind}:${a.id}';

  static AppealsState _ready(
    AppealsReady s, {
    StudentAppeals? appeals,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
    String? busyKey,
    bool keepBusy = true,
    AppealsNotice? notice,
  }) => AppealsState.ready(
    appeals: appeals ?? s.appeals,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
    busyKey: busyKey ?? (keepBusy ? s.busyKey : null),
    notice: notice ?? s.notice,
    noticeSeq: notice == null ? s.noticeSeq : s.noticeSeq + 1,
  );

  Future<void> _onStarted(AppealsStarted e, Emitter<AppealsState> emit) async {
    final cached = await _repo.cached(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(AppealsState.ready(appeals: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<AppealsState> emit) async {
    final s = state;
    if (s is AppealsReady && !s.refreshing) emit(_ready(s, refreshing: true));
    if (s is AppealsFailed || s is AppealsRestricted) {
      emit(const AppealsState.loading());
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
              ? AppealsState.restricted(restriction)
              : now is AppealsReady
              ? _ready(now, refreshing: false, failure: f)
              : AppealsState.failure(f),
        );
      },
      (a) async {
        final now = state;
        emit(
          now is AppealsReady
              ? _ready(now, appeals: a, refreshing: false, keepFailure: false)
              : AppealsState.ready(appeals: a),
        );
      },
    );
  }

  Future<void> _onFile(
    AppealsFileRequested e,
    Emitter<AppealsState> emit,
  ) async {
    final s = state;
    if (s is! AppealsReady) return;
    emit(_ready(s, busyKey: keyOf(e.item)));
    final r = await _repo.file(
      kind: e.item.kind,
      id: e.item.id,
      grounds: e.grounds,
    );
    if (emit.isDone) return;
    final now = state as AppealsReady;
    await r.fold(
      (f) async =>
          emit(_ready(now, keepBusy: false, notice: AppealsNotice.failed(f))),
      (row) async {
        // Show it at once (moved from "can appeal" to "yours"), then re-read.
        final appeals = now.appeals.copyWith(
          appealable: [
            for (final a in now.appeals.appealable)
              if (keyOf(a) != keyOf(e.item)) a,
          ],
          appeals: [row, ...now.appeals.appeals],
        );
        emit(
          _ready(
            now,
            appeals: appeals,
            keepBusy: false,
            notice: AppealsNotice.filed(row),
          ),
        );
        await _fetch(emit);
      },
    );
  }
}
