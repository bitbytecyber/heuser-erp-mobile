import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';

part 'attendance_counters.freezed.dart';
part 'attendance_counters.g.dart';

/// `GET student-portal/attendance/` (`assessment_ops/api_student.py`): this
/// year's lates and bunks with the ladder step each reached. Lates count
/// across every subject (OQ-7); bunks per subject. The month's marks it also
/// carries are read from the calendar instead.
@freezed
abstract class AttendanceCounters with _$AttendanceCounters {
  /// Creates the payload.
  const factory AttendanceCounters({
    @Default(<SubjectCounters>[]) List<SubjectCounters> subjects,
    @JsonKey(name: 'lates_total') @Default(0) int latesTotal,
    @JsonKey(name: 'late_step') ConductStep? lateStep,
    @JsonKey(name: 'hla_step') ConductStep? hlaStep,
    @JsonKey(name: 'absence_step') ConductStep? absenceStep,
  }) = _AttendanceCounters;

  /// From JSON.
  factory AttendanceCounters.fromJson(Map<String, dynamic> json) =>
      _$AttendanceCountersFromJson(json);
}

/// One subject's lates and bunks.
@freezed
abstract class SubjectCounters with _$SubjectCounters {
  /// Creates the row.
  const factory SubjectCounters({
    required int course,
    @Default('') String name,
    @Default(0) int lates,
    @Default(0) int bunks,
    @JsonKey(name: 'bunk_step') ConductStep? bunkStep,
  }) = _SubjectCounters;

  /// From JSON.
  factory SubjectCounters.fromJson(Map<String, dynamic> json) =>
      _$SubjectCountersFromJson(json);
}

/// The latest ladder step reached: its level, the day, and the SOP's action.
@freezed
abstract class ConductStep with _$ConductStep {
  /// Creates the step.
  const factory ConductStep({
    @Default(0) int level,
    String? on,
    @Default('') String action,
  }) = _ConductStep;

  /// From JSON.
  factory ConductStep.fromJson(Map<String, dynamic> json) =>
      _$ConductStepFromJson(json);
}

/// What the Attendance page loads in one go: the full standing and the
/// counters, cached together.
@freezed
abstract class AttendanceOverview with _$AttendanceOverview {
  /// Creates the bundle.
  const factory AttendanceOverview({
    required AttendanceStanding standing,
    required AttendanceCounters counters,
  }) = _AttendanceOverview;

  /// From JSON (the cache).
  factory AttendanceOverview.fromJson(Map<String, dynamic> json) =>
      _$AttendanceOverviewFromJson(json);
}
