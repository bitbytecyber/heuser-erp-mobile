import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';

part 'change_form_cubit.freezed.dart';

/// The "New request" form. A single state with `copyWith`: the screen is a
/// form with several orthogonal fields (bloc rules).
@freezed
abstract class ChangeFormState with _$ChangeFormState {
  /// Creates the state.
  const factory ChangeFormState({
    @Default(ChangeDraft()) ChangeDraft draft,
    @Default(false) bool sending,

    /// Send was pressed before the form had what it needs.
    @Default(false) bool incomplete,

    /// The server's refusal (`detail`, shown verbatim) or another failure.
    Failure? failure,

    /// The request as created; the page closes with it.
    ChangeRequestRow? sent,
  }) = _ChangeFormState;
}

/// Edits and sends a subject or teacher change request.
class ChangeFormCubit extends Cubit<ChangeFormState> {
  /// Creates the cubit.
  ChangeFormCubit(this._repo) : super(const ChangeFormState());

  final SubjectChangeRepository _repo;

  void _set(ChangeDraft d) =>
      emit(state.copyWith(draft: d, incomplete: false, failure: null));

  /// What is asked for (the choices start over, the reason stays).
  void categoryChanged(ChangeCategory c) {
    if (c != state.draft.category) _set(state.draft.withCategory(c));
  }

  /// The subject to leave.
  void dropChanged(int? course) =>
      _set(state.draft.copyWith(dropCourse: course));

  /// The subject to join (a second choice equal to it is cleared).
  void addChanged(int? course) {
    final d = state.draft;
    _set(
      d.copyWith(
        addCourse: course,
        addCourse2: d.addCourse2 == course ? null : d.addCourse2,
      ),
    );
  }

  /// The second choice (a change of subject only).
  void secondChanged(int? course) =>
      _set(state.draft.copyWith(addCourse2: course));

  /// The subject whose teacher should change (the section starts over).
  void teacherSubjectChanged(int? course) =>
      _set(state.draft.copyWith(teacherSubject: course, toGroup: null));

  /// The section to move to.
  void sectionChanged(int? group) => _set(state.draft.copyWith(toGroup: group));

  /// Why.
  void reasonChanged(String reason) =>
      emit(state.copyWith(draft: state.draft.copyWith(reason: reason)));

  /// Sends the request; a refusal keeps the form open with its text.
  Future<void> submit() async {
    if (state.sending) return;
    if (!state.draft.complete) {
      emit(state.copyWith(incomplete: true));
      return;
    }
    emit(state.copyWith(sending: true, failure: null, incomplete: false));
    final r = await _repo.submit(state.draft);
    if (isClosed) return;
    emit(
      r.fold(
        (f) => state.copyWith(sending: false, failure: f),
        (row) => state.copyWith(sending: false, sent: row),
      ),
    );
  }
}
