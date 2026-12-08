import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';

part 'ward_extras.freezed.dart';
part 'ward_extras.g.dart';

/// `GET me/child-assignments/?student_id=` (`portal/views.py`): the Ward's
/// homework, as the web's parent Homework page lists it.
@freezed
abstract class WardHomework with _$WardHomework {
  /// Creates the list.
  const factory WardHomework({
    @Default(<WardAssignment>[]) List<WardAssignment> items,
    @Default(0) int count,
  }) = _WardHomework;

  /// From JSON.
  factory WardHomework.fromJson(Map<String, dynamic> json) =>
      _$WardHomeworkFromJson(json);
}

/// One piece of homework and where the Ward's submission stands.
@freezed
abstract class WardAssignment with _$WardAssignment {
  /// Creates a row.
  const factory WardAssignment({
    required String id,
    @Default('') String subject,
    @Default('') String title,
    @Default('') String description,
    @JsonKey(name: 'assignment_type') @Default('') String assignmentType,
    @JsonKey(name: 'teacher_name') @Default('') String teacherName,
    @JsonKey(name: 'assigned_date') String? assignedDate,
    @JsonKey(name: 'due_date') String? dueDate,
    @JsonKey(name: 'due_date_enabled') @Default(true) bool dueDateEnabled,

    /// `pending`, `submitted`, `late`, `graded`, `returned`…
    @Default('pending') String status,
    @JsonKey(name: 'max_marks') num? maxMarks,
    @JsonKey(name: 'marks_obtained') num? marksObtained,
  }) = _WardAssignment;
  const WardAssignment._();

  /// From JSON.
  factory WardAssignment.fromJson(Map<String, dynamic> json) =>
      _$WardAssignmentFromJson(json);

  /// The deadline, device-local, when it has one.
  DateTime? get due => !dueDateEnabled || dueDate == null
      ? null
      : DateTime.tryParse(dueDate!)?.toLocal();
}

/// `GET me/child-exam-schedules/?student_id=`: published exam timetables for
/// the Ward's class. Drafts never appear.
@freezed
abstract class WardExams with _$WardExams {
  /// Creates the list.
  const factory WardExams({
    @Default(<ExamSchedule>[]) List<ExamSchedule> items,
  }) = _WardExams;

  /// From JSON.
  factory WardExams.fromJson(Map<String, dynamic> json) =>
      _$WardExamsFromJson(json);
}

/// One published schedule.
@freezed
abstract class ExamSchedule with _$ExamSchedule {
  /// Creates a schedule.
  const factory ExamSchedule({
    required int id,
    @Default('') String name,
    @JsonKey(name: 'assessment_group') @Default('') String assessmentGroup,
    @JsonKey(name: 'academic_term') @Default('') String academicTerm,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,

    /// False for a class assessment sat in a normal lesson (no time to give).
    @JsonKey(name: 'has_explicit_times') @Default(true) bool hasExplicitTimes,

    /// The college's note, one point per line.
    @Default('') String note,
    @Default(<ExamSitting>[]) List<ExamSitting> exams,
  }) = _ExamSchedule;

  /// From JSON.
  factory ExamSchedule.fromJson(Map<String, dynamic> json) =>
      _$ExamScheduleFromJson(json);
}

/// One exam on a schedule.
@freezed
abstract class ExamSitting with _$ExamSitting {
  /// Creates a sitting.
  const factory ExamSitting({
    required int id,
    required String date,
    @Default('') String subject,
    @JsonKey(name: 'start_time') String? startTime,
    @JsonKey(name: 'end_time') String? endTime,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
    @Default('') String room,
  }) = _ExamSitting;

  /// From JSON.
  factory ExamSitting.fromJson(Map<String, dynamic> json) =>
      _$ExamSittingFromJson(json);
}

/// `GET me/child-challans/?student_id=`: the bank's printed fee challans for
/// the Ward. The PDF is fetched through the download endpoint only.
@freezed
abstract class WardChallans with _$WardChallans {
  /// Creates the list.
  const factory WardChallans({
    @Default(<ChildChallan>[]) List<ChildChallan> results,
  }) = _WardChallans;

  /// From JSON.
  factory WardChallans.fromJson(Map<String, dynamic> json) =>
      _$WardChallansFromJson(json);
}

/// One challan.
@freezed
abstract class ChildChallan with _$ChildChallan {
  /// Creates a challan.
  const factory ChildChallan({
    required int id,
    @JsonKey(name: 'voucher_no') @Default('') String voucherNo,
    @JsonKey(name: 'fee_title') @Default('') String feeTitle,
    @JsonKey(name: 'issue_date') String? issueDate,
    @JsonKey(name: 'due_date') String? dueDate,
    @JsonKey(name: 'expiry_date') String? expiryDate,
    @JsonKey(name: 'bank_name') @Default('') String bankName,
    @JsonKey(name: 'total_fee') @Default(0) num totalFee,
    @JsonKey(name: 'has_pdf') @Default(false) bool hasPdf,
  }) = _ChildChallan;

  /// From JSON.
  factory ChildChallan.fromJson(Map<String, dynamic> json) =>
      _$ChildChallanFromJson(json);
}

/// `GET crp/parent/?ward=`: the Ward's Career Readiness places (the
/// student's own `mine` rows) and whether a CRP block is in force.
@freezed
abstract class WardCrp with _$WardCrp {
  /// Creates the payload.
  const factory WardCrp({
    @Default(<CrpPlace>[]) List<CrpPlace> places,
    @Default(false) bool blocked,
  }) = _WardCrp;

  /// From JSON.
  factory WardCrp.fromJson(Map<String, dynamic> json) =>
      _$WardCrpFromJson(json);
}
