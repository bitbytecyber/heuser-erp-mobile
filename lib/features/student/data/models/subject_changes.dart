import 'package:freezed_annotation/freezed_annotation.dart';

part 'subject_changes.freezed.dart';
part 'subject_changes.g.dart';

/// `GET student-portal/changes/` (`subject_change/api_student.py`, SOP
/// Part B): the window, what can be asked for, and the student's requests.
@freezed
abstract class SubjectChanges with _$SubjectChanges {
  /// Creates the payload.
  const factory SubjectChanges({
    @Default(ChangeOptions()) ChangeOptions options,
    @Default(<ChangeRequestRow>[]) List<ChangeRequestRow> requests,
  }) = _SubjectChanges;

  /// From JSON.
  factory SubjectChanges.fromJson(Map<String, dynamic> json) =>
      _$SubjectChangesFromJson(json);
}

/// The window and the choices on the prescribed form (§21.1).
@freezed
abstract class ChangeOptions with _$ChangeOptions {
  /// Creates the block.
  const factory ChangeOptions({
    @Default(false) bool enrolled,
    String? program,
    @Default(0) int count,
    @Default(<HeldSubject>[]) List<HeldSubject> held,
    @Default(<AddableSubject>[]) List<AddableSubject> addable,
    ChangeWindow? window,

    /// `open`, `late` (after the window: the Dean, §27) or `closed`.
    String? phase,

    /// The request still in progress, if any: only one at a time.
    @JsonKey(name: 'open_request') int? openRequest,
  }) = _ChangeOptions;

  /// From JSON.
  factory ChangeOptions.fromJson(Map<String, dynamic> json) =>
      _$ChangeOptionsFromJson(json);
}

/// A subject the student holds, with the other sections they could move to.
@freezed
abstract class HeldSubject with _$HeldSubject {
  /// Creates the row.
  const factory HeldSubject({
    required int course,
    @Default('') String name,
    String? section,
    @Default(<SectionChoice>[]) List<SectionChoice> sections,
  }) = _HeldSubject;

  /// From JSON.
  factory HeldSubject.fromJson(Map<String, dynamic> json) =>
      _$HeldSubjectFromJson(json);
}

/// Another section (teacher) of a subject.
@freezed
abstract class SectionChoice with _$SectionChoice {
  /// Creates the row.
  const factory SectionChoice({required int id, @Default('') String name}) =
      _SectionChoice;

  /// From JSON.
  factory SectionChoice.fromJson(Map<String, dynamic> json) =>
      _$SectionChoiceFromJson(json);
}

/// A subject of the programme the student does not hold.
@freezed
abstract class AddableSubject with _$AddableSubject {
  /// Creates the row.
  const factory AddableSubject({
    required int course,
    @Default('') String name,
  }) = _AddableSubject;

  /// From JSON.
  factory AddableSubject.fromJson(Map<String, dynamic> json) =>
      _$AddableSubjectFromJson(json);
}

/// The year's dates for requests (`subject_change.windows.as_dict`).
@freezed
abstract class ChangeWindow with _$ChangeWindow {
  /// Creates the block.
  const factory ChangeWindow({
    @JsonKey(name: 'opens_at') String? opensAt,
    @JsonKey(name: 'closes_at') String? closesAt,
    @JsonKey(name: 'decision_on') String? decisionOn,
    @JsonKey(name: 'effective_on') String? effectiveOn,
    @JsonKey(name: 'appeal_by') String? appealBy,
  }) = _ChangeWindow;

  /// From JSON.
  factory ChangeWindow.fromJson(Map<String, dynamic> json) =>
      _$ChangeWindowFromJson(json);
}

/// A request as the student sees it: where it is and the decision with its
/// rule, never the internal reason or who decided.
@freezed
abstract class ChangeRequestRow with _$ChangeRequestRow {
  /// Creates the row.
  const factory ChangeRequestRow({
    required int id,
    @Default('') String category,
    @JsonKey(name: 'category_label') @Default('') String categoryLabel,

    /// "add Psychology", "Chemistry: change teacher from … to …".
    @Default('') String what,
    @Default('') String reason,

    /// `student`, `teacher` or `staff`.
    @JsonKey(name: 'raised_as') @Default('student') String raisedAs,
    @JsonKey(name: 'raised_as_label') @Default('') String raisedAsLabel,
    @JsonKey(name: 'submitted_at') String? submittedAt,
    @Default(false) bool late,

    /// `gate1`, `gate2`, `hoa`, `ready`, `issued`, `withdrawn`, …
    @Default('') String stage,

    /// `approved` / `refused` once issued.
    @Default('') String outcome,
    @Default('') String rule,
    @JsonKey(name: 'effective_on') String? effectiveOn,
    @JsonKey(name: 'placed_group') String? placedGroup,
    @JsonKey(name: 'student_status') @Default('') String studentStatus,
    ChangeAppealRow? appeal,
    @JsonKey(name: 'can_appeal') @Default(false) bool canAppeal,
  }) = _ChangeRequestRow;
  const ChangeRequestRow._();

  /// From JSON.
  factory ChangeRequestRow.fromJson(Map<String, dynamic> json) =>
      _$ChangeRequestRowFromJson(json);

  /// Still in progress: it can be withdrawn.
  bool get live => stage != 'issued' && stage != 'withdrawn';
}

/// An appeal to the Dean against a refusal (§49.1).
@freezed
abstract class ChangeAppealRow with _$ChangeAppealRow {
  /// Creates the row.
  const factory ChangeAppealRow({
    @JsonKey(name: 'filed_at') String? filedAt,

    /// `allowed` / `dismissed` once decided.
    String? outcome,
    @JsonKey(name: 'outcome_label') @Default('') String outcomeLabel,

    /// Allowed: whether a place was free.
    bool? placed,
  }) = _ChangeAppealRow;

  /// From JSON.
  factory ChangeAppealRow.fromJson(Map<String, dynamic> json) =>
      _$ChangeAppealRowFromJson(json);
}
