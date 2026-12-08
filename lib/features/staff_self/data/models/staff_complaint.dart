import 'package:freezed_annotation/freezed_annotation.dart';

part 'staff_complaint.freezed.dart';
part 'staff_complaint.g.dart';

/// A member of staff as HR lists them.
@freezed
abstract class StaffPerson with _$StaffPerson {
  /// Creates the person.
  const factory StaffPerson({
    required int id,
    @Default('') String name,
    @Default('') String code,
    @Default('') String department,
    @Default('') String designation,
  }) = _StaffPerson;

  /// From JSON.
  factory StaffPerson.fromJson(Map<String, dynamic> json) =>
      _$StaffPersonFromJson(json);
}

/// A line of a complaint's history.
@freezed
abstract class HrHistoryLine with _$HrHistoryLine {
  /// Creates the line.
  const factory HrHistoryLine({
    String? at,
    String? by,
    @Default('') String text,
  }) = _HrHistoryLine;

  /// From JSON.
  factory HrHistoryLine.fromJson(Map<String, dynamic> json) =>
      _$HrHistoryLineFromJson(json);
}

/// A staff complaint (`hr/api.py` `complaint_row`); HR only.
@freezed
abstract class StaffComplaint with _$StaffComplaint {
  /// Creates the complaint.
  const factory StaffComplaint({
    required int id,
    required StaffPerson complainant,
    @Default(<StaffPerson>[]) List<StaffPerson> subjects,
    @Default('other') String category,
    @JsonKey(name: 'category_label') @Default('') String categoryLabel,
    @Default('') String description,
    @JsonKey(name: 'incident_on') String? incidentOn,
    @Default('open') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @Default('') String outcome,
    @JsonKey(name: 'filed_by') String? filedBy,
    @JsonKey(name: 'filed_at') String? filedAt,
    @JsonKey(name: 'closed_at') String? closedAt,
    @Default(<HrHistoryLine>[]) List<HrHistoryLine> history,
  }) = _StaffComplaint;
  const StaffComplaint._();

  /// From JSON.
  factory StaffComplaint.fromJson(Map<String, dynamic> json) =>
      _$StaffComplaintFromJson(json);

  /// Open or under review.
  bool get isOpen => status == 'open' || status == 'under_review';
}

/// `GET hr/complaints/?campus=`.
@freezed
abstract class ComplaintList with _$ComplaintList {
  /// Creates the list.
  const factory ComplaintList({
    @Default(<StaffComplaint>[]) List<StaffComplaint> complaints,
    @JsonKey(name: 'can_manage') @Default(false) bool canManage,
  }) = _ComplaintList;

  /// From JSON.
  factory ComplaintList.fromJson(Map<String, dynamic> json) =>
      _$ComplaintListFromJson(json);
}

/// A choice HR offers.
@freezed
abstract class HrChoice with _$HrChoice {
  /// Creates the choice.
  const factory HrChoice({required String value, @Default('') String label}) =
      _HrChoice;

  /// From JSON.
  factory HrChoice.fromJson(Map<String, dynamic> json) =>
      _$HrChoiceFromJson(json);
}

/// What the complaint form picks from (`hr/options/`).
@freezed
abstract class ComplaintOptions with _$ComplaintOptions {
  /// Creates the options.
  const factory ComplaintOptions({
    @Default(<StaffPerson>[]) List<StaffPerson> employees,
    @JsonKey(name: 'complaint_categories')
    @Default(<HrChoice>[])
    List<HrChoice> complaintCategories,
  }) = _ComplaintOptions;

  /// From JSON.
  factory ComplaintOptions.fromJson(Map<String, dynamic> json) =>
      _$ComplaintOptionsFromJson(json);
}
