import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';

part 'exemption_draft.freezed.dart';

/// What stops an Exemption from being sent (the server's order:
/// `services/exemptions.py` `_validate`).
enum ExemptionProblem {
  /// No department or category.
  reason,

  /// No note (`note_required`).
  note,

  /// No date, or before today (`past_date`).
  date,

  /// The window does not end after it starts (`bad_window`).
  window,

  /// Nobody picked (`no_students`).
  students,
}

/// "Pull students out" as filled in: who, for what (a department's
/// category and a note), and the window on one day; off campus for a trip.
@freezed
abstract class ExemptionDraft with _$ExemptionDraft {
  /// Creates the draft.
  const factory ExemptionDraft({
    int? department,
    int? category,
    @Default('') String note,
    DateTime? date,

    /// Minutes after midnight.
    int? startsAt,
    int? endsAt,
    @Default(<ExemptStudent>[]) List<ExemptStudent> students,
    @Default(false) bool offCampus,

    /// The issuer saw the assessment clashes and goes ahead.
    @Default(false) bool acknowledgeClashes,
  }) = _ExemptionDraft;
  const ExemptionDraft._();

  /// What is missing or wrong on [today].
  Set<ExemptionProblem> problems(DateTime today) => {
    if (department == null || category == null) ExemptionProblem.reason,
    if (note.trim().isEmpty) ExemptionProblem.note,
    if (date == null || isoDay(date!).compareTo(isoDay(today)) < 0)
      ExemptionProblem.date,
    if (startsAt == null || endsAt == null || endsAt! <= startsAt!)
      ExemptionProblem.window,
    if (students.isEmpty) ExemptionProblem.students,
  };

  /// Starts the window at [minutes]; an end not after it moves to an hour
  /// later (clamped to the day), so the window stays valid.
  ExemptionDraft withStart(int minutes) => copyWith(
    startsAt: minutes,
    endsAt: endsAt == null || endsAt! <= minutes
        ? (minutes + 60).clamp(0, 23 * 60 + 55)
        : endsAt,
    acknowledgeClashes: false,
  );

  /// The `POST exemptions/preview/` body.
  Map<String, Object?> previewBody(int campus) => {
    'campus': campus,
    'date': date == null ? null : isoDay(date!),
    'starts_at': startsAt == null ? null : hhmm(startsAt!),
    'ends_at': endsAt == null ? null : hhmm(endsAt!),
    'students': [for (final s in students) s.student],
  };

  /// The `POST exemptions/` body.
  Map<String, Object?> body(int campus) => {
    ...previewBody(campus),
    'department': department,
    'category': category,
    'note': note.trim(),
    'off_campus': offCampus,
    'acknowledge_clashes': acknowledgeClashes,
  };
}
