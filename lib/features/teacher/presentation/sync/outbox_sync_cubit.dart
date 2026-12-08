import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_repository.dart';

part 'outbox_sync_cubit.freezed.dart';

/// What is still on the phone: registers and marks sheets not yet taken by
/// the server.
@freezed
abstract class Unsent with _$Unsent {
  /// Creates the state.
  const factory Unsent({
    @Default(<PendingMarks>[]) List<PendingMarks> registers,
    @Default(<PendingScores>[]) List<PendingScores> marks,
    @Default(false) bool syncing,
  }) = _Unsent;
  const Unsent._();

  /// Nothing waiting.
  bool get isEmpty => registers.isEmpty && marks.isEmpty;
}

/// The Teacher portal's shell-level send: every register and marks sheet
/// waiting in the outboxes goes when the connection comes back and when the
/// app returns to the front, not only when its page opens. Lives as long as
/// the teacher shell; Today and the sign-out warning read its counts.
class OutboxSyncCubit extends Cubit<Unsent> {
  /// Creates the cubit; [online] is the connectivity stream.
  OutboxSyncCubit(
    this._registers,
    this._marks, {
    required this.userId,
    Stream<bool>? online,
  }) : super(const Unsent()) {
    _online = online?.listen((o) {
      // Only on the way back: offline → online.
      if (o && _wasOnline == false) unawaited(sync());
      _wasOnline = o;
    });
  }

  final RegisterRepository _registers;
  final MarksRepository _marks;
  StreamSubscription<bool>? _online;
  bool? _wasOnline;
  Future<void>? _running;

  /// The signed-in user.
  final int userId;

  /// Re-reads both outboxes.
  Future<void> recount() async {
    final registers = await _registers.allPending(userId: userId);
    final marks = await _marks.allPending(userId: userId);
    if (!isClosed) {
      emit(state.copyWith(registers: registers, marks: marks));
    }
  }

  /// Sends everything waiting (a second call while one runs joins it).
  Future<void> sync() =>
      _running ??= _sync().whenComplete(() => _running = null);

  Future<void> _sync() async {
    await recount();
    if (isClosed || state.isEmpty) return;
    emit(state.copyWith(syncing: true));
    await _registers.flushPending(userId: userId);
    await _marks.flushPending(userId: userId);
    if (isClosed) return;
    emit(state.copyWith(syncing: false));
    await recount();
  }

  @override
  Future<void> close() async {
    await _online?.cancel();
    await super.close();
  }
}
