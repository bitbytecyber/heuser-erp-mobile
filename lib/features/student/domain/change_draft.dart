import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';

part 'change_draft.freezed.dart';

/// What a subject-change request asks for (§16–22), as the web's
/// `ChangeForm` offers it.
enum ChangeCategory {
  /// Keep every subject and join one more (up to five).
  add('add'),

  /// Leave a subject and add nothing (at least three remain).
  drop('drop'),

  /// Leave one subject and join another, decided together.
  transition('transition'),

  /// Move to another section of the same subject.
  teacher('teacher');

  ChangeCategory(this.wire);

  /// The backend's `category`.
  final String wire;
}

/// A rule note the form shows for the current choice (§19).
enum ChangeWarning {
  /// Dropping while holding three: goes to the Dean.
  belowThree,

  /// Adding while holding five: needs the Dean.
  aboveFive,
}

/// The prescribed form (§21.1) as the student fills it in.
@freezed
abstract class ChangeDraft with _$ChangeDraft {
  /// Creates the draft.
  const factory ChangeDraft({
    @Default(ChangeCategory.add) ChangeCategory category,
    int? dropCourse,
    int? addCourse,
    int? addCourse2,

    /// For a teacher change: the subject, then the section to move to.
    int? teacherSubject,
    int? toGroup,
    @Default('') String reason,
  }) = _ChangeDraft;
  const ChangeDraft._();

  /// A new category starts the choices over but keeps the reason.
  ChangeDraft withCategory(ChangeCategory c) =>
      ChangeDraft(category: c, reason: reason);

  /// True once the form has what its category needs.
  bool get complete => switch (category) {
    ChangeCategory.add => addCourse != null,
    ChangeCategory.drop => dropCourse != null,
    ChangeCategory.transition => dropCourse != null && addCourse != null,
    ChangeCategory.teacher => toGroup != null,
  };

  /// Whether the category asks for the subject to leave.
  bool get needsDrop =>
      category == ChangeCategory.drop || category == ChangeCategory.transition;

  /// Whether the category asks for a subject to join.
  bool get needsAdd =>
      category == ChangeCategory.add || category == ChangeCategory.transition;

  /// The rule note for this choice given how many subjects are held.
  ChangeWarning? warning(int held) => switch (category) {
    ChangeCategory.drop when held <= 3 => ChangeWarning.belowThree,
    ChangeCategory.add when held >= 5 => ChangeWarning.aboveFive,
    _ => null,
  };

  /// The other sections of the chosen teacher-change subject.
  List<SectionChoice> sectionsIn(ChangeOptions o) => [
    for (final h in o.held)
      if (h.course == teacherSubject) ...h.sections,
  ];

  /// The second choice may be any addable subject but the first.
  List<AddableSubject> secondChoices(ChangeOptions o) => [
    for (final a in o.addable)
      if (a.course != addCourse) a,
  ];

  /// The `POST changes/` body.
  Map<String, Object?> toBody() => {
    'category': category.wire,
    'drop_course': needsDrop ? dropCourse : null,
    'add_course': needsAdd ? addCourse : null,
    'add_course_2': category == ChangeCategory.transition ? addCourse2 : null,
    'to_group': category == ChangeCategory.teacher ? toGroup : null,
    'reason': reason.trim(),
  };
}

/// Whether the student may file a new request now: enrolled, the window
/// open (not after it), and nothing else in progress.
bool canRequestChange(ChangeOptions o) =>
    o.enrolled && o.phase == 'open' && o.openRequest == null;
