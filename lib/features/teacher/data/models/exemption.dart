import 'package:freezed_annotation/freezed_annotation.dart';

part 'exemption.freezed.dart';
part 'exemption.g.dart';

/// A named thing with an id (a department, a category).
@freezed
abstract class Named with _$Named {
  /// Creates the pair.
  const factory Named({
    required int id,
    @Default('') String name,
    @JsonKey(name: 'hidden_from_student') @Default(false) bool hidden,
  }) = _Named;

  /// From JSON.
  factory Named.fromJson(Map<String, dynamic> json) => _$NamedFromJson(json);
}

/// A student pulled out, and when they came back ([releasedAt]).
@freezed
abstract class ExemptStudent with _$ExemptStudent {
  /// Creates the row.
  const factory ExemptStudent({
    required int student,
    @Default('') String name,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @JsonKey(name: 'released_at') String? releasedAt,
  }) = _ExemptStudent;

  /// From JSON.
  factory ExemptStudent.fromJson(Map<String, dynamic> json) =>
      _$ExemptStudentFromJson(json);
}

/// An Exemption (`academic_ops/services/exemptions.py` `row()`): students
/// a department pulls out of class for a window, Excused in the register.
@freezed
abstract class Exemption with _$Exemption {
  /// Creates the exemption.
  const factory Exemption({
    required int id,
    @Default('') String date,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @JsonKey(name: 'ends_at') @Default('') String endsAt,
    Named? department,
    Named? category,
    @Default('') String note,
    @Default('') String label,
    @JsonKey(name: 'off_campus') @Default(false) bool offCampus,
    @JsonKey(name: 'issued_by') String? issuedBy,
    @JsonKey(name: 'cancelled_at') String? cancelledAt,
    @Default('active') String status,
    @Default(<ExemptStudent>[]) List<ExemptStudent> students,
    @JsonKey(name: 'can_manage') @Default(false) bool canManage,
  }) = _Exemption;

  /// From JSON.
  factory Exemption.fromJson(Map<String, dynamic> json) =>
      _$ExemptionFromJson(json);
}

/// `GET academic-ops/exemptions/`.
@freezed
abstract class ExemptionList with _$ExemptionList {
  /// Creates the list.
  const factory ExemptionList({
    @Default(<Exemption>[]) List<Exemption> exemptions,
  }) = _ExemptionList;

  /// From JSON.
  factory ExemptionList.fromJson(Map<String, dynamic> json) =>
      _$ExemptionListFromJson(json);
}

/// A department the caller issues for, with its categories.
@freezed
abstract class IssuerDepartment with _$IssuerDepartment {
  /// Creates the department.
  const factory IssuerDepartment({
    required int id,
    @Default('') String name,
    @Default(<Named>[]) List<Named> categories,
  }) = _IssuerDepartment;

  /// From JSON.
  factory IssuerDepartment.fromJson(Map<String, dynamic> json) =>
      _$IssuerDepartmentFromJson(json);
}

/// `GET academic-ops/exemptions/options/`.
@freezed
abstract class ExemptionOptions with _$ExemptionOptions {
  /// Creates the options.
  const factory ExemptionOptions({
    @JsonKey(name: 'can_issue') @Default(false) bool canIssue,
    @JsonKey(name: 'can_off_campus') @Default(false) bool canOffCampus,
    @Default(<IssuerDepartment>[]) List<IssuerDepartment> departments,
    String? today,
  }) = _ExemptionOptions;

  /// From JSON.
  factory ExemptionOptions.fromJson(Map<String, dynamic> json) =>
      _$ExemptionOptionsFromJson(json);
}

/// A class group to pull out together.
@freezed
abstract class ExemptGroup with _$ExemptGroup {
  /// Creates the group.
  const factory ExemptGroup({
    required int id,
    @Default('') String name,
    @Default('') String subject,
    @JsonKey(name: 'type_label') @Default('') String typeLabel,
  }) = _ExemptGroup;

  /// From JSON.
  factory ExemptGroup.fromJson(Map<String, dynamic> json) =>
      _$ExemptGroupFromJson(json);
}

/// A class a student would miss that has an assessment (the 409
/// `assessment_clash`), or a student the server will not pull out.
@freezed
abstract class ExemptClash with _$ExemptClash {
  /// Creates the clash.
  const factory ExemptClash({
    required int student,
    @Default('') String name,
    String? subject,
    String? reason,
  }) = _ExemptClash;

  /// From JSON.
  factory ExemptClash.fromJson(Map<String, dynamic> json) =>
      _$ExemptClashFromJson(json);
}

/// `POST academic-ops/exemptions/preview/`: what an Exemption would do
/// (writes nothing): who the server will not pull out, and the classes
/// with an assessment the students would miss.
@freezed
abstract class ExemptPreview with _$ExemptPreview {
  /// Creates the preview.
  const factory ExemptPreview({
    @Default(<ExemptClash>[]) List<ExemptClash> blocked,
    @Default(<ExemptClash>[]) List<ExemptClash> clashes,

    /// Classes the students would miss, all told.
    @Default(0) int classes,
  }) = _ExemptPreview;

  /// From JSON.
  factory ExemptPreview.fromJson(Map<String, dynamic> json) =>
      _$ExemptPreviewFromJson(json);

  /// From the server's answer (counts the classes per student).
  factory ExemptPreview.fromServer(Map<String, dynamic> json) =>
      ExemptPreview.fromJson({
        ...json,
        'classes': [
          for (final s in json['students'] as List? ?? const [])
            if (s is Map) ...(s['classes'] as List? ?? const []),
        ].length,
      });
}
