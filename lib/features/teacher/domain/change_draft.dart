import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_draft.freezed.dart';

/// What stops a request from being sent.
enum ChangeProblem {
  /// No student.
  student,

  /// No subject chosen.
  subject,

  /// A section move with no section chosen.
  section,
}

/// "Ask for a subject change": a teacher asks to withdraw a student they
/// teach from that subject (`drop`) or to move them to another section of
/// it (`teacher`). Counselling hears it first (§19).
@freezed
abstract class ChangeDraft with _$ChangeDraft {
  /// Creates the draft.
  const factory ChangeDraft({
    int? student,
    @Default('') String studentLabel,
    @Default('drop') String category,
    int? course,
    int? toGroup,
    @Default('') String reason,
  }) = _ChangeDraft;
  const ChangeDraft._();

  /// What is missing.
  Set<ChangeProblem> get problems => {
    if (student == null) ChangeProblem.student,
    if (course == null) ChangeProblem.subject,
    if (category == 'teacher' && toGroup == null) ChangeProblem.section,
  };

  /// The `POST subject-change/requests/` body.
  Map<String, Object?> body(int campus) => {
    'campus': campus,
    'student': student,
    'category': category,
    'raised_as': 'teacher',
    'drop_course': category == 'drop' ? course : null,
    'to_group': category == 'teacher' ? toGroup : null,
    'reason': reason.trim(),
  };
}
