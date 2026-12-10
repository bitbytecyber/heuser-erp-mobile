import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';

part 'draft_form_cubit.freezed.dart';

/// State of a [DraftFormCubit]: the draft, whether its problems are shown
/// (after the first try to send), the send, and what it made.
@freezed
abstract class DraftFormState<D, R> with _$DraftFormState<D, R> {
  /// Creates the state.
  const factory DraftFormState({
    required D draft,
    @Default(false) bool checked,
    @Default(false) bool sending,
    Failure? failure,
    R? done,
  }) = _DraftFormState<D, R>;
}

/// One form that sends once (a quiz, a record, a request): edits the draft,
/// refuses to send while [isValid] says no (and from then on shows the
/// problems), sends once (a second tap while sending is ignored), and keeps
/// the draft after a failure for another go.
class DraftFormCubit<D, R> extends Cubit<DraftFormState<D, R>> {
  /// Creates the cubit over [initial].
  DraftFormCubit({
    required this.initial,
    required this.send,
    required this.isValid,
  }) : super(DraftFormState<D, R>(draft: initial));

  /// The draft as opened (anything else is something to lose).
  final D initial;

  /// Sends the draft.
  final Future<Result<R>> Function(D draft) send;

  /// Whether the draft can go.
  final bool Function(D draft) isValid;

  /// Edits the draft.
  void edit(D Function(D d) change) =>
      emit(state.copyWith(draft: change(state.draft), failure: null));

  /// Checks and sends.
  Future<void> submit() async {
    if (state.sending || state.done != null) return;
    if (!isValid(state.draft)) {
      emit(state.copyWith(checked: true));
      return;
    }
    emit(state.copyWith(checked: true, sending: true, failure: null));
    final r = await send(state.draft);
    if (isClosed) return;
    r.fold(
      (f) => emit(state.copyWith(sending: false, failure: f)),
      (v) => emit(state.copyWith(sending: false, done: v)),
    );
  }
}
