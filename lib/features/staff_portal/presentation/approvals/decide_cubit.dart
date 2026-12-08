import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_rules.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/staff_portal_repository.dart';

part 'decide_cubit.freezed.dart';

/// The approval sheet: the note, the send, and the answer. [short] holds
/// the server's warning when HR leave would take a balance below zero
/// (409), so the sheet can offer "Approve anyway".
@freezed
abstract class DecideState with _$DecideState {
  /// Creates the state.
  const factory DecideState({
    @Default('') String note,
    @Default(false) bool checked,

    /// The answer last tried (`approve` or not), so a note required for
    /// that answer alone (holding an offer) is asked for after it.
    @Default(true) bool tried,
    @Default(false) bool sending,
    Failure? failure,
    String? short,

    /// The decision the server took (`approve`), once it did.
    bool? done,
  }) = _DecideState;
}

/// Decides one [item]. A second tap while one is on its way is ignored;
/// a refusal keeps the note for another go.
class DecideCubit extends Cubit<DecideState> {
  /// Creates the cubit.
  DecideCubit(this._repo, this.item) : super(const DecideState());

  final StaffPortalRepository _repo;

  /// What is being decided.
  final ApprovalItem item;

  /// Edits the note.
  void note(String value) =>
      emit(state.copyWith(note: value, failure: null, short: null));

  /// Whether [s] lacks the note its last tried answer needs.
  bool missingNote(DecideState s) =>
      noteRequired(item.kind, approve: s.tried) && s.note.trim().isEmpty;

  /// Sends approve (uphold, confirm) or not (decline, hold, overturn);
  /// `force` after a short-balance warning.
  Future<void> decide({required bool approve, bool force = false}) async {
    if (state.sending || state.done != null) return;
    final d = ApprovalDecision(
      approve: approve,
      note: state.note.trim(),
      force: force,
    );
    if (!decisionReady(item, d)) {
      emit(state.copyWith(checked: true, tried: approve));
      return;
    }
    emit(
      state.copyWith(
        checked: true,
        tried: approve,
        sending: true,
        failure: null,
      ),
    );
    final r = await _repo.decide(item, d);
    if (isClosed) return;
    r.fold(
      (f) => emit(switch (f) {
        Conflict(:final message)
            when approve && item.kind == ApprovalKind.staffLeave =>
          state.copyWith(sending: false, short: message ?? ''),
        _ => state.copyWith(sending: false, failure: f),
      }),
      (_) => emit(state.copyWith(sending: false, done: approve)),
    );
  }

  /// Leaves the short-balance warning without approving.
  void keepPending() => emit(state.copyWith(short: null));
}
