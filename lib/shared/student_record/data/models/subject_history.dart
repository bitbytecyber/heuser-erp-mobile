import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';

part 'subject_history.freezed.dart';
part 'subject_history.g.dart';

/// `GET student-portal/attendance/subject/{course}/`
/// (`standing.subject_history`): every class of the subject this year, the %
/// week by week, and each ladder step and threshold flag.
@freezed
abstract class SubjectHistory with _$SubjectHistory {
  /// Creates the payload.
  const factory SubjectHistory({
    required int course,
    @Default(<SubjectClass>[]) List<SubjectClass> classes,
    @Default(<WeekPoint>[]) List<WeekPoint> series,
    @Default(<SubjectStep>[]) List<SubjectStep> steps,
  }) = _SubjectHistory;

  /// From JSON.
  factory SubjectHistory.fromJson(Map<String, dynamic> json) =>
      _$SubjectHistoryFromJson(json);
}

/// One class of the subject and the student's mark, oldest first.
@freezed
abstract class SubjectClass with _$SubjectClass {
  /// Creates the row.
  const factory SubjectClass({
    required String date,
    @Default('') String period,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @Default('') String kind,
    @Default('regular') String pool,
    @Default('') String group,
    @Default('') String state,

    /// Whether it counts towards the % (a regular class on a closed day,
    /// not excused).
    @Default(false) bool counted,
    @JsonKey(name: 'excused_by') ExcusedBy? excusedBy,
  }) = _SubjectClass;

  /// From JSON.
  factory SubjectClass.fromJson(Map<String, dynamic> json) =>
      _$SubjectClassFromJson(json);
}

/// The subject's % at the end of a week.
@freezed
abstract class WeekPoint with _$WeekPoint {
  /// Creates the point.
  const factory WeekPoint({
    @JsonKey(name: 'week_of') required String weekOf,
    required double percent,
    @Default(0) int delivered,
  }) = _WeekPoint;

  /// From JSON.
  factory WeekPoint.fromJson(Map<String, dynamic> json) =>
      _$WeekPointFromJson(json);
}

/// A ladder step or threshold flag reached in the subject.
@freezed
abstract class SubjectStep with _$SubjectStep {
  /// Creates the step.
  const factory SubjectStep({
    /// `ladder` or `threshold`.
    @Default('ladder') String type,
    @JsonKey(name: 'kind_label') @Default('') String kindLabel,
    @Default(0) int level,
    String? on,
    @Default('') String action,

    /// A threshold flag's `open` / `recovering` / `lifted`.
    String? status,
    @Default('') String rule,

    /// The notices emailed for this step (student and parents).
    @Default(<StepNotice>[]) List<StepNotice> emails,
  }) = _SubjectStep;

  /// From JSON.
  factory SubjectStep.fromJson(Map<String, dynamic> json) =>
      _$SubjectStepFromJson(json);
}

/// A notice emailed for a ladder step or threshold flag
/// (`standing._email`): to whom, its subject and body, and whether it went.
@freezed
abstract class StepNotice with _$StepNotice {
  /// Creates the notice.
  const factory StepNotice({
    /// `student` or `parent`.
    @Default('student') String audience,
    @JsonKey(name: 'recipient_name') @Default('') String recipientName,
    @Default('') String subject,
    @Default('') String body,

    /// `queued`, `sent`, `failed`, `no_address`.
    @Default('') String status,
    @JsonKey(name: 'sent_at') String? sentAt,
  }) = _StepNotice;

  /// From JSON.
  factory StepNotice.fromJson(Map<String, dynamic> json) =>
      _$StepNoticeFromJson(json);
}
