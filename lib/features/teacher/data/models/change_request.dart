import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_request.freezed.dart';
part 'change_request.g.dart';

/// The appeal on a refused request, as a teacher sees it.
@freezed
abstract class ChangeAppeal with _$ChangeAppeal {
  /// Creates the appeal.
  const factory ChangeAppeal({
    @JsonKey(name: 'filed_at') String? filedAt,
    @Default('') String outcome,
    @JsonKey(name: 'outcome_label') @Default('') String outcomeLabel,
  }) = _ChangeAppeal;

  /// From JSON.
  factory ChangeAppeal.fromJson(Map<String, dynamic> json) =>
      _$ChangeAppealFromJson(json);
}

/// A subject change request (`subject_change/api.py` `row()`, the fields a
/// teacher who raised it receives).
@freezed
abstract class ChangeRequest with _$ChangeRequest {
  /// Creates the request.
  const factory ChangeRequest({
    required int id,
    required int student,
    @JsonKey(name: 'student_name') @Default('') String studentName,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @Default('') String category,
    @JsonKey(name: 'category_label') @Default('') String categoryLabel,
    @Default('') String what,
    @Default('') String reason,
    @JsonKey(name: 'raised_by') @Default('') String raisedBy,
    @JsonKey(name: 'submitted_at') String? submittedAt,
    @Default(false) bool late,
    @Default('') String stage,
    @JsonKey(name: 'stage_label') @Default('') String stageLabel,
    @Default('') String outcome,
    @JsonKey(name: 'outcome_label') @Default('') String outcomeLabel,
    @Default('') String rule,
    @JsonKey(name: 'effective_on') String? effectiveOn,
    @JsonKey(name: 'issued_at') String? issuedAt,
    @JsonKey(name: 'placed_group') String? placedGroup,
    @JsonKey(name: 'from_group') String? fromGroup,
    @JsonKey(name: 'to_group') String? toGroup,
    String? subject,
    @JsonKey(name: 'withdrawn_at') String? withdrawnAt,
    @JsonKey(name: 'gate1_due') String? gate1Due,
    ChangeAppeal? appeal,
  }) = _ChangeRequest;

  /// From JSON.
  factory ChangeRequest.fromJson(Map<String, dynamic> json) =>
      _$ChangeRequestFromJson(json);
}

/// `GET subject-change/requests/`: the requests the teacher raised.
@freezed
abstract class ChangeList with _$ChangeList {
  /// Creates the list.
  const factory ChangeList({
    @Default(<ChangeRequest>[]) List<ChangeRequest> requests,
  }) = _ChangeList;

  /// From JSON.
  factory ChangeList.fromJson(Map<String, dynamic> json) =>
      _$ChangeListFromJson(json);
}

/// A section of a subject the student could move to.
@freezed
abstract class ChangeSection with _$ChangeSection {
  /// Creates the section.
  const factory ChangeSection({required int id, @Default('') String name}) =
      _ChangeSection;

  /// From JSON.
  factory ChangeSection.fromJson(Map<String, dynamic> json) =>
      _$ChangeSectionFromJson(json);
}

/// A subject the student takes that the teacher teaches them.
@freezed
abstract class HeldSubject with _$HeldSubject {
  /// Creates the subject.
  const factory HeldSubject({
    required int course,
    @Default('') String name,
    String? section,
    @Default(<ChangeSection>[]) List<ChangeSection> sections,
  }) = _HeldSubject;

  /// From JSON.
  factory HeldSubject.fromJson(Map<String, dynamic> json) =>
      _$HeldSubjectFromJson(json);
}

/// `GET subject-change/options/`: what a teacher may ask for a student.
@freezed
abstract class RaiseOptions with _$RaiseOptions {
  /// Creates the options.
  const factory RaiseOptions({
    @Default(false) bool enrolled,
    @Default('') String program,
    @Default(0) int count,
    @Default(<HeldSubject>[]) List<HeldSubject> held,
    String? phase,
    @JsonKey(name: 'open_request') int? openRequest,
  }) = _RaiseOptions;

  /// From JSON.
  factory RaiseOptions.fromJson(Map<String, dynamic> json) =>
      _$RaiseOptionsFromJson(json);
}
