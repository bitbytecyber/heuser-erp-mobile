import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';

part 'complaint_draft.freezed.dart';

/// What stops a complaint from being filed (`hr.services.file_complaint`).
enum ComplaintProblem {
  /// Nobody making it.
  complainant,

  /// Nobody it is about, or the complainant among them.
  subjects,

  /// No description.
  description,

  /// An incident day still to come.
  date,
}

/// A staff complaint as HR files it: who is making it, who it is about,
/// the category, what happened and, optionally, when.
@freezed
abstract class ComplaintDraft with _$ComplaintDraft {
  /// Creates the draft.
  const factory ComplaintDraft({
    int? complainant,
    @Default('') String complainantName,
    @Default(<int, String>{}) Map<int, String> subjects,
    @Default('other') String category,
    @Default('') String description,
    DateTime? incidentOn,
  }) = _ComplaintDraft;
  const ComplaintDraft._();

  /// What is missing or wrong on [today].
  Set<ComplaintProblem> problems(DateTime today) => {
    if (complainant == null) ComplaintProblem.complainant,
    if (subjects.isEmpty || subjects.containsKey(complainant))
      ComplaintProblem.subjects,
    if (description.trim().isEmpty) ComplaintProblem.description,
    if (incidentOn != null &&
        DateTime(
          incidentOn!.year,
          incidentOn!.month,
          incidentOn!.day,
        ).isAfter(DateTime(today.year, today.month, today.day)))
      ComplaintProblem.date,
  };

  /// The `POST hr/complaints/` body on [campus].
  Map<String, Object?> body(int campus) => {
    'campus': campus,
    'complainant': complainant,
    'subjects': subjects.keys.toList(),
    'category': category,
    'description': description.trim(),
    if (incidentOn != null) 'incident_on': isoDay(incidentOn!),
  };
}
