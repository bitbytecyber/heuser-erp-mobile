import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';

part 'discipline_draft.freezed.dart';

/// The categories the server knows (`choices.py` `DisciplineCategory`).
const disciplineCategories = [
  'behavior',
  'academic_dishonesty',
  'bullying',
  'property_damage',
  'attendance',
  'dress_code',
  'other',
];

/// The severities, mildest first.
const disciplineSeverities = ['minor', 'moderate', 'major', 'severe'];

/// What stops a record from being sent.
enum DisciplineProblem {
  /// No student.
  student,

  /// No date, or a date after today.
  date,

  /// No description.
  description,

  /// Points not a whole number from 0.
  points,
}

/// "New discipline record" as filled in. Visibility starts `internal`
/// (staff only), as on the web: making it `public` shows it to the student
/// and their guardians, and tells the guardians.
@freezed
abstract class DisciplineDraft with _$DisciplineDraft {
  /// Creates the draft.
  const factory DisciplineDraft({
    int? student,
    @Default('') String studentLabel,
    DateTime? date,
    @Default('other') String category,
    @Default('minor') String severity,
    @Default('internal') String visibility,
    @Default('0') String points,
    @Default('') String description,
    @Default('') String actionTaken,
  }) = _DisciplineDraft;
  const DisciplineDraft._();

  /// What is missing or wrong on [today].
  Set<DisciplineProblem> problems(DateTime today) => {
    if (student == null) DisciplineProblem.student,
    if (date == null || isoDay(date!).compareTo(isoDay(today)) > 0)
      DisciplineProblem.date,
    if (description.trim().isEmpty) DisciplineProblem.description,
    if (int.tryParse(points.trim()) == null || int.parse(points.trim()) < 0)
      DisciplineProblem.points,
  };

  /// The `POST discipline-records/` body.
  Map<String, Object?> body() => {
    'student': student,
    'incident_date': date == null ? null : isoDay(date!),
    'category': category,
    'severity': severity,
    'visibility': visibility,
    'points': int.tryParse(points.trim()) ?? 0,
    'description': description.trim(),
    if (actionTaken.trim().isNotEmpty) 'action_taken': actionTaken.trim(),
  };
}
