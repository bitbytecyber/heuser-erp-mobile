import 'package:freezed_annotation/freezed_annotation.dart';

part 'sitting_detail.freezed.dart';
part 'sitting_detail.g.dart';

/// A section's marks sheet (`core.sheet_row`).
@freezed
abstract class MarkSheetRow with _$MarkSheetRow {
  /// Creates the sheet.
  const factory MarkSheetRow({
    required String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'submitted_by') String? submittedBy,
    @JsonKey(name: 'submitted_at') String? submittedAt,
    @JsonKey(name: 'decided_by') String? decidedBy,
    @JsonKey(name: 'decided_at') String? decidedAt,
    @Default('') String reason,
  }) = _MarkSheetRow;

  /// From JSON.
  factory MarkSheetRow.fromJson(Map<String, dynamic> json) =>
      _$MarkSheetRowFromJson(json);
}

/// One section sitting the assessment; [mine] when the caller may enter its
/// marks.
@freezed
abstract class SittingSection with _$SittingSection {
  /// Creates the section.
  const factory SittingSection({
    required int id,
    @Default('') String name,
    @JsonKey(name: 'handed_in_on') String? handedInOn,
    @Default(false) bool mine,
    MarkSheetRow? sheet,
  }) = _SittingSection;

  /// From JSON.
  factory SittingSection.fromJson(Map<String, dynamic> json) =>
      _$SittingSectionFromJson(json);
}

/// A student sitting it, with their current mark: [state] `sat` (with
/// [marks]), `zero` (missed, counts as zero) or `excused` (by the Head of
/// Academics), or `null` while nothing is entered.
@freezed
abstract class Candidate with _$Candidate {
  /// Creates the candidate.
  const factory Candidate({
    required int student,
    @JsonKey(name: 'group_id') required int groupId,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @JsonKey(name: 'full_name') @Default('') String fullName,
    @Default('') String group,
    double? marks,
    String? state,
    @Default('') String note,
    @JsonKey(name: 'raised_by') String? raisedBy,
  }) = _Candidate;

  /// From JSON.
  factory Candidate.fromJson(Map<String, dynamic> json) =>
      _$CandidateFromJson(json);
}

/// `GET assessment-ops/assessments/{id}/`, as a teacher reads it: the
/// sitting, its sections and their sheets, the caller's capabilities and
/// the candidates of the sections they teach.
@freezed
abstract class SittingDetail with _$SittingDetail {
  /// Creates the sitting.
  const factory SittingDetail({
    required int id,
    @Default('') String title,
    @Default('') String date,
    @Default('') String status,
    @JsonKey(name: 'max_marks') @Default(0) double maxMarks,
    @JsonKey(name: 'instrument_name') @Default('') String instrumentName,
    @JsonKey(name: 'on_calendar') @Default(true) bool onCalendar,
    @JsonKey(name: 'course_name') @Default('') String courseName,
    @JsonKey(name: 'cycle_title') @Default('') String cycleTitle,
    @JsonKey(name: 'marks_due_on') String? marksDueOn,
    @JsonKey(name: 'declared_by') String? declaredBy,
    @JsonKey(name: 'cancel_reason') @Default('') String cancelReason,
    @Default(<String, bool>{}) Map<String, bool> can,
    @Default(<SittingSection>[]) List<SittingSection> sections,
    @Default(<Candidate>[]) List<Candidate> candidates,
  }) = _SittingDetail;
  const SittingDetail._();

  /// From JSON.
  factory SittingDetail.fromJson(Map<String, dynamic> json) =>
      _$SittingDetailFromJson(json);

  /// Whether the caller holds [key] here.
  bool may(String key) => can[key] ?? false;
}

/// `POST …/marks/` answer.
typedef ScoresSaved = ({int entered, int changed});
