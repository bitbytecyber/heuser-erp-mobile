import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/question_rules.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

part 'ask_question_cubit.freezed.dart';

/// The ask form: a single state with `copyWith` (a form with several
/// orthogonal fields, bloc rules).
@freezed
abstract class AskQuestionState with _$AskQuestionState {
  /// Creates the state.
  const factory AskQuestionState({
    @Default(QuestionCategory.unclearInstructions) QuestionCategory category,
    @Default('') String subject,
    @Default('') String message,
    @Default(false) bool private,
    @Default(false) bool sending,

    /// The form's own checks, by field.
    @Default(<String, AskProblem>{}) Map<String, AskProblem> problems,

    /// A refusal from the server (field errors live inside it).
    Failure? failure,

    /// The question as created; the page closes with it.
    HomeworkQuestion? sent,
  }) = _AskQuestionState;
}

/// Asks the teacher about homework [_homework].
class AskQuestionCubit extends Cubit<AskQuestionState> {
  /// Creates the cubit.
  AskQuestionCubit(this._repo, this._homework)
    : super(const AskQuestionState());

  final HomeworkRepository _repo;
  final String _homework;

  /// The category changed.
  void categoryChanged(QuestionCategory c) => emit(state.copyWith(category: c));

  /// The subject line changed.
  void subjectChanged(String v) => emit(
    state.copyWith(
      subject: v,
      problems: {...state.problems}..remove('subject'),
    ),
  );

  /// The message changed.
  void messageChanged(String v) => emit(
    state.copyWith(
      message: v,
      problems: {...state.problems}..remove('message'),
    ),
  );

  /// Private to the teacher, or visible to the class.
  void privateChanged({required bool private}) =>
      emit(state.copyWith(private: private));

  /// Checks and sends.
  Future<void> submit() async {
    if (state.sending) return;
    final problems = checkAsk(subject: state.subject, message: state.message);
    if (problems.isNotEmpty) {
      emit(state.copyWith(problems: problems, failure: null));
      return;
    }
    emit(state.copyWith(sending: true, problems: const {}, failure: null));
    final r = await _repo.ask(
      homework: _homework,
      category: state.category,
      subject: state.subject.trim(),
      message: state.message.trim(),
      private: state.private,
    );
    if (isClosed) return;
    r.fold(
      (f) => emit(state.copyWith(sending: false, failure: f)),
      (q) => emit(state.copyWith(sending: false, sent: q)),
    );
  }
}
