import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Left, Right;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';

part 'register_bloc.freezed.dart';
part 'register_event.dart';
part 'register_state.dart';

/// One class's register: the roster cache first, the marks a marker enters,
/// and sending them. The bloc owns the send queue (Dio never retries a
/// write): a submission is written to the phone's outbox before it goes,
/// sent once, and kept there through a lost connection or a server error
/// until the connection is back ([RegisterEvent.connectivityChanged]) or the
/// page opens again. Sends run one at a time (`sequential()`), and each is
/// worked out from where the rows stand after the last one, so nothing is
/// sent twice; a repeat after a lost answer is harmless, the server skips
/// unchanged marks.
class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  /// Creates the bloc for class [session].
  RegisterBloc(
    this._repo, {
    required this.session,
    required this.userId,
    Stream<bool>? online,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(const RegisterState()) {
    on<RegisterStarted>(_onStarted);
    on<RegisterRefreshed>((e, emit) => _load(emit));
    on<RegisterMarked>(_onMarked);
    on<RegisterRestPresent>(_onRestPresent);
    on<RegisterDoorClosedSet>(
      (e, emit) => emit(state.copyWith(doorClosed: e.minutes)),
    );
    on<RegisterClassEndedSet>(
      (e, emit) => emit(state.copyWith(classEnded: e.minutes)),
    );
    // One send at a time, whoever asks (Save, reconnect, reopen).
    on<RegisterSaved>(_onSaved, transformer: sequential());
    on<RegisterConnectivityChanged>(_onConnectivity);
    _online = online?.listen(
      (o) => add(RegisterEvent.connectivityChanged(online: o)),
    );
  }

  final RegisterRepository _repo;
  final DateTime Function() _clock;
  StreamSubscription<bool>? _online;

  /// The class.
  final int session;

  /// The signed-in user (cache and outbox keys).
  final int userId;

  Future<void> _onStarted(
    RegisterStarted e,
    Emitter<RegisterState> emit,
  ) async {
    final cached = await _repo.cachedRegister(session, userId: userId);
    final pending = await _repo.pending(session, userId: userId);
    if (cached != null) emit(_opened(cached, pending));
    await _load(emit, pending: pending);
    if (pending != null && !isClosed) {
      add(const RegisterEvent.saved(auto: true));
    }
  }

  /// [r] on screen, with [pending]'s unsent marks and times laid over it.
  RegisterState _opened(SessionRegister r, PendingMarks? pending) =>
      state.copyWith(
        loading: false,
        register: r,
        draft: {
          ...initialDraft(r),
          for (final m in pending?.marks ?? const <PendingMark>[])
            m.student: m.state,
        },
        doorClosed:
            minutesOf(pending?.actualStart) ?? minutesOf(r.session.actualStart),
        classEnded:
            minutesOf(pending?.actualEnd) ?? minutesOf(r.session.actualEnd),
        send: pending == null ? state.send : SendStatus.queued,
      );

  Future<void> _load(
    Emitter<RegisterState> emit, {
    PendingMarks? pending,
  }) async {
    emit(state.copyWith(refreshing: true, refreshFailure: null));
    final r = await _repo.fetchRegister(session, userId: userId);
    if (emit.isDone) return;
    r.fold(
      (f) => emit(
        state.register == null
            ? state.copyWith(loading: false, refreshing: false, loadFailure: f)
            : state.copyWith(refreshing: false, refreshFailure: f),
      ),
      (fresh) => emit(_rebased(fresh, pending).copyWith(refreshing: false)),
    );
  }

  /// [fresh] from the server, keeping what was entered here and not sent:
  /// rows changed in the draft (or waiting in [pending]) keep their mark.
  RegisterState _rebased(SessionRegister fresh, PendingMarks? pending) {
    final old = state.register;
    if (old == null) return _opened(fresh, pending);
    final mine = {for (final m in changedMarks(old, state.draft)) m.student};
    return state.copyWith(
      loading: false,
      loadFailure: null,
      register: fresh,
      draft: {
        ...initialDraft(fresh),
        for (final id in mine) id: state.draft[id]!,
      },
      doorClosed: state.timesChanged
          ? state.doorClosed
          : minutesOf(fresh.session.actualStart),
      classEnded: state.timesChanged
          ? state.classEnded
          : minutesOf(fresh.session.actualEnd),
    );
  }

  void _onMarked(RegisterMarked e, Emitter<RegisterState> emit) {
    final r = state.register;
    if (r == null || whyReadOnly(r, _clock()) != null) return;
    final row = r.students.where((s) => s.student == e.student).firstOrNull;
    if (row == null ||
        !isOpen(row, r) ||
        !choicesFor(row, r).contains(e.state)) {
      return;
    }
    emit(state.copyWith(draft: {...state.draft, e.student: e.state}));
  }

  void _onRestPresent(RegisterRestPresent e, Emitter<RegisterState> emit) {
    final r = state.register;
    if (r == null || whyReadOnly(r, _clock()) != null) return;
    emit(state.copyWith(draft: restPresent(r, state.draft)));
  }

  Future<void> _onSaved(RegisterSaved e, Emitter<RegisterState> emit) async {
    final r = state.register;
    // Nothing read yet (offline, no copy): the outbox waits for a later try.
    if (r == null) return;
    // A queued copy still goes when the register has since closed: the server
    // refuses it with its reason, and the marks stay on screen.
    if (!e.auto && whyReadOnly(r, _clock()) != null) return;
    if (!state.dirty) {
      // Nothing left to send (a queued copy already went through).
      if (e.auto) await _repo.clearPending(session, userId: userId);
      if (state.send == SendStatus.queued) {
        emit(state.copyWith(send: SendStatus.idle));
      }
      return;
    }
    final now = _clock();
    final out = PendingMarks(
      session: session,
      label: classLabel(r.session.groupName),
      date: r.date,
      marks: state.changes,
      actualStart: state.timesChanged && state.doorClosed != null
          ? hhmm(state.doorClosed!)
          : null,
      actualEnd: state.timesChanged && state.classEnded != null
          ? hhmm(state.classEnded!)
          : null,
      queuedAt: now.toIso8601String(),
    );
    // On the phone first: a crash or a dead battery mid-send loses nothing.
    await _repo.keepPending(out, userId: userId);
    emit(state.copyWith(send: SendStatus.sending, sendFailure: null));
    final res = await _repo.send(out);
    if (isClosed) return;
    switch (res) {
      case Right(value: final result):
        await _repo.clearPending(session, userId: userId);
        emit(
          state.copyWith(
            register: withSent(r, out),
            send: SendStatus.sent,
            result: result,
            sentAt: _clock(),
          ),
        );
        await _load(emit);
      case Left(value: final f) when f.isTransient:
        // Kept on the phone; sent again when the connection is back.
        emit(state.copyWith(send: SendStatus.queued, sendFailure: f));
      case Left(value: final f):
        // Refused by a rule: re-sending would be refused again. The marks
        // stay on screen to fix; nothing waits in the outbox.
        await _repo.clearPending(session, userId: userId);
        emit(state.copyWith(send: SendStatus.failed, sendFailure: f));
    }
  }

  void _onConnectivity(
    RegisterConnectivityChanged e,
    Emitter<RegisterState> emit,
  ) {
    if (e.online && state.send == SendStatus.queued) {
      add(const RegisterEvent.saved(auto: true));
    }
  }

  @override
  Future<void> close() async {
    await _online?.cancel();
    await super.close();
  }
}
