import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Left, Right;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';

part 'sitting_bloc.freezed.dart';
part 'sitting_event.dart';
part 'sitting_state.dart';

/// One sitting's marks sheet: the server's marks cache first, the rows a
/// teacher types on the pad, and sending them. As the register does, the
/// bloc owns the send queue (Dio never retries a write): every "Next" keeps
/// the typed rows in the phone's outbox, a quiet send follows when typing
/// stops ([quietSend]), and a send that fails on the connection stays in the
/// outbox until the connection is back or the sheet opens again. Sends run
/// one at a time (`sequential()`) and carry only rows that differ from the
/// server's, so a repeat after a lost answer is harmless.
class SittingBloc extends Bloc<SittingEvent, SittingState> {
  /// Creates the bloc for sitting [sitting].
  SittingBloc(
    this._repo, {
    required this.sitting,
    required this.userId,
    Stream<bool>? online,
    this.quietSend = const Duration(seconds: 2),
  }) : super(const SittingState()) {
    on<SittingStarted>(_onStarted);
    on<SittingRefreshed>((e, emit) => _load(emit));
    on<SittingPicked>(
      (e, emit) => emit(state.copyWith(cursor: e.student, keyRefused: false)),
    );
    on<SittingKeyed>(_onKeyed);
    on<SittingAbsentToggled>(_onAbsent);
    on<SittingAdvanced>(_onAdvanced);
    on<SittingSectionShown>(
      (e, emit) => emit(state.copyWith(section: e.group)),
    );
    on<SittingOnlyLeftToggled>(
      (e, emit) => emit(state.copyWith(onlyLeft: !state.onlyLeft)),
    );
    // One send at a time, whoever asks (Save, the quiet send, reconnect).
    on<SittingSaved>(_onSaved, transformer: sequential());
    on<SittingConnectivityChanged>(_onConnectivity);
    // A second tap while a section is on its way is dropped.
    on<SittingSectionSubmitted>(_onSubmit, transformer: droppable());
    _online = online?.listen(
      (o) => add(SittingEvent.connectivityChanged(online: o)),
    );
  }

  final MarksRepository _repo;
  StreamSubscription<bool>? _online;
  Timer? _quiet;

  /// The sitting.
  final int sitting;

  /// The signed-in user (cache and outbox keys).
  final int userId;

  /// How long after the last "Next" the marks go on their own.
  final Duration quietSend;

  Future<void> _onStarted(SittingStarted e, Emitter<SittingState> emit) async {
    final cached = await _repo.cachedSitting(sitting, userId: userId);
    final pending = await _repo.pending(sitting, userId: userId);
    if (cached != null) emit(_opened(cached, pending));
    await _load(emit, pending: pending);
    if (pending != null && !isClosed) {
      add(const SittingEvent.saved(auto: true));
    }
  }

  SittingState _opened(SittingDetail s, PendingScores? pending) {
    final mine = {
      for (final g in s.sections)
        if (g.mine) g.id,
    };
    return state.copyWith(
      loading: false,
      sitting: s,
      draft: {
        for (final r in pending?.rows ?? const <PendingScore>[])
          r.student: entryOfScore(r),
      },
      section: mine.length == 1 ? mine.single : state.section,
      send: pending == null ? state.send : MarksSend.queued,
    );
  }

  Future<void> _load(
    Emitter<SittingState> emit, {
    PendingScores? pending,
  }) async {
    emit(state.copyWith(refreshing: true, refreshFailure: null));
    final r = await _repo.fetchSitting(sitting, userId: userId);
    if (emit.isDone) return;
    r.fold(
      (f) => emit(
        state.sitting == null
            ? state.copyWith(loading: false, refreshing: false, loadFailure: f)
            : state.copyWith(refreshing: false, refreshFailure: f),
      ),
      (fresh) => emit(
        (state.sitting == null
                ? _opened(fresh, pending)
                : state.copyWith(
                    sitting: fresh,
                    loadFailure: null,
                    // Rows typed here and not sent keep what was typed.
                    draft: {
                      for (final c in state.changes)
                        c.student: state.draft[c.student]!,
                      ?state.cursor: ?state.draft[state.cursor],
                    },
                  ))
            .copyWith(refreshing: false),
      ),
    );
  }

  Candidate? _row(int? student) =>
      state.sitting?.candidates.where((c) => c.student == student).firstOrNull;

  Future<void> _onKeyed(SittingKeyed e, Emitter<SittingState> emit) async {
    final s = state.sitting;
    final c = _row(state.cursor);
    if (s == null || c == null || !canEnter(c, s)) return;
    final now = state.entryFor(c) ?? (state: Score.sat, text: '');
    final from = now.state == Score.sat ? now.text : '';
    final next = typed(from, e.key, s.maxMarks);
    if (next == null) {
      emit(
        state.copyWith(refusedKeys: state.refusedKeys + 1, keyRefused: true),
      );
      return;
    }
    emit(
      state.copyWith(
        draft: {...state.draft, c.student: (state: Score.sat, text: next)},
        keyRefused: false,
      ),
    );
    await _keep(s);
  }

  /// Every keystroke is on the phone at once: a closed app loses nothing.
  Future<void> _keep(SittingDetail s) => state.dirty
      ? _repo.keepPending(_outgoing(s), userId: userId)
      : _repo.clearPending(sitting, userId: userId);

  Future<void> _onAbsent(
    SittingAbsentToggled e,
    Emitter<SittingState> emit,
  ) async {
    final s = state.sitting;
    final c = _row(state.cursor);
    if (s == null || c == null || !canEnter(c, s)) return;
    final now = state.entryFor(c);
    final next = now?.state == Score.zero
        ? (state: Score.sat, text: '')
        : (state: Score.zero, text: '');
    emit(state.copyWith(draft: {...state.draft, c.student: next}));
    await _keep(s);
  }

  Future<void> _onAdvanced(
    SittingAdvanced e,
    Emitter<SittingState> emit,
  ) async {
    final s = state.sitting;
    final at = state.cursor;
    if (s == null || at == null) return;
    emit(
      state.copyWith(
        cursor: nextStudent(state.shown, at, state.draft, s),
        keyRefused: false,
      ),
    );
    // To the server when typing stops (already on the phone).
    if (state.dirty) {
      _quiet?.cancel();
      _quiet = Timer(quietSend, () {
        if (!isClosed) add(const SittingEvent.saved(auto: true));
      });
    }
  }

  PendingScores _outgoing(SittingDetail s) => PendingScores(
    assessment: sitting,
    label: s.title,
    rows: state.changes,
    queuedAt: DateTime.now().toIso8601String(),
  );

  Future<void> _onSaved(SittingSaved e, Emitter<SittingState> emit) async {
    _quiet?.cancel();
    final s = state.sitting;
    if (s == null) return;
    if (!state.dirty) {
      if (e.auto) await _repo.clearPending(sitting, userId: userId);
      if (state.send == MarksSend.queued) {
        emit(state.copyWith(send: MarksSend.idle));
      }
      return;
    }
    final out = _outgoing(s);
    await _repo.keepPending(out, userId: userId);
    emit(
      state.copyWith(
        send: MarksSend.sending,
        sendFailure: null,
        refusedStudent: null,
      ),
    );
    final res = await _repo.send(out);
    if (isClosed) return;
    switch (res) {
      case Right(value: final saved):
        await _repo.clearPending(sitting, userId: userId);
        final done = {for (final r in out.rows) r.student};
        emit(
          state.copyWith(
            sitting: withSaved(s, out.rows),
            // What was typed since this send left stays in the draft.
            draft: {
              for (final MapEntry(:key, :value) in state.draft.entries)
                if (!done.contains(key) ||
                    !out.rows.any(
                      (r) => r.student == key && entryOfScore(r) == value,
                    ))
                  key: value,
            },
            send: MarksSend.sent,
            saved: saved,
          ),
        );
      case Left(value: final f) when f.isTransient:
        emit(state.copyWith(send: MarksSend.queued, sendFailure: f));
      case Left(value: final f):
        // Refused by a rule: sending again would be refused again. The
        // rows stay on screen to fix; nothing waits in the outbox.
        await _repo.clearPending(sitting, userId: userId);
        final who = switch (f) {
          Validation(:final details) => (details?['student'] as num?)?.toInt(),
          _ => null,
        };
        emit(
          state.copyWith(
            send: MarksSend.failed,
            sendFailure: f,
            refusedStudent: who,
            cursor: who ?? state.cursor,
          ),
        );
    }
  }

  void _onConnectivity(
    SittingConnectivityChanged e,
    Emitter<SittingState> emit,
  ) {
    if (e.online && state.send == MarksSend.queued) {
      add(const SittingEvent.saved(auto: true));
    }
  }

  Future<void> _onSubmit(
    SittingSectionSubmitted e,
    Emitter<SittingState> emit,
  ) async {
    final s = state.sitting;
    if (s == null || state.dirty || !canSubmit(s, e.group)) return;
    emit(state.copyWith(submitting: e.group, submitFailure: null));
    final r = await _repo.submitSection(sitting, e.group);
    if (isClosed) return;
    switch (r) {
      case Right():
        emit(state.copyWith(submitting: null, submitted: e.group));
        await _load(emit);
      case Left(value: final f):
        emit(state.copyWith(submitting: null, submitFailure: f));
    }
  }

  @override
  Future<void> close() async {
    _quiet?.cancel();
    await _online?.cancel();
    await super.close();
  }
}
