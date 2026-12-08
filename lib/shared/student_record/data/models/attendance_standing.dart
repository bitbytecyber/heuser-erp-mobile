import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';

part 'attendance_standing.freezed.dart';
part 'attendance_standing.g.dart';

/// `GET student-portal/attendance/standing/` (`academic_ops/services/
/// standing.py`): the full standing, beside the trimmed copy on `home/`. It
/// adds the best % still possible, the activation rule and the conduct
/// records (suspensions and probations as communicated).
@freezed
abstract class AttendanceStanding with _$AttendanceStanding {
  /// Creates the payload.
  const factory AttendanceStanding({
    required int requirement,
    required AttendanceFigures overall,
    @Default(<int>[]) List<int> thresholds,

    /// Classes a subject needs before its % counts (§8.2).
    @JsonKey(name: 'activation_classes') @Default(15) int activationClasses,
    @Default(<AttendanceFigures>[]) List<AttendanceFigures> subjects,
    @Default(<SuspensionRecord>[]) List<SuspensionRecord> suspensions,
    @Default(<ProbationRecord>[]) List<ProbationRecord> probations,
  }) = _AttendanceStanding;
  const AttendanceStanding._();

  /// From JSON.
  factory AttendanceStanding.fromJson(Map<String, dynamic> json) =>
      _$AttendanceStandingFromJson(json);

  /// The block the shared Scorecard widgets draw, with the SOP [ladder]
  /// (from `home/`) when it is known.
  Standing toStanding({List<LadderStep>? ladder}) => Standing(
    requirement: requirement,
    overall: overall,
    thresholds: thresholds,
    subjects: subjects,
    ladder: ladder,
  );
}

/// A suspension this year (§9), in force first.
@freezed
abstract class SuspensionRecord with _$SuspensionRecord {
  /// Creates the row.
  const factory SuspensionRecord({
    @Default('') String ground,
    String? subject,
    @JsonKey(name: 'starts_on') String? startsOn,
    @JsonKey(name: 'lifted_on') String? liftedOn,
    @JsonKey(name: 'in_force') @Default(false) bool inForce,

    /// Who lifts it ("Head of Academics", "Dean only").
    @JsonKey(name: 'lifted_by') @Default('') String liftedBy,
  }) = _SuspensionRecord;

  /// From JSON.
  factory SuspensionRecord.fromJson(Map<String, dynamic> json) =>
      _$SuspensionRecordFromJson(json);
}

/// A probation as the letter communicated it (§10).
@freezed
abstract class ProbationRecord with _$ProbationRecord {
  /// Creates the row.
  const factory ProbationRecord({
    required int id,

    /// `active`, `release_rec`, `cleared` or `referred`.
    @Default('') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @Default('') String ground,
    String? subject,
    @Default(0) int weeks,
    @JsonKey(name: 'starts_on') String? startsOn,
    @JsonKey(name: 'ends_on') String? endsOn,
    @JsonKey(name: 'released_on') String? releasedOn,
    @Default(<ProbationCondition>[]) List<ProbationCondition> conditions,
    @JsonKey(name: 'exit_conditions') @Default('') String exitConditions,
  }) = _ProbationRecord;

  /// From JSON.
  factory ProbationRecord.fromJson(Map<String, dynamic> json) =>
      _$ProbationRecordFromJson(json);
}

/// One condition of a probation, as the letter lists it.
@freezed
abstract class ProbationCondition with _$ProbationCondition {
  /// Creates the condition.
  const factory ProbationCondition({
    @Default('') String category,
    @Default('') String text,
  }) = _ProbationCondition;

  /// From JSON.
  factory ProbationCondition.fromJson(Map<String, dynamic> json) =>
      _$ProbationConditionFromJson(json);
}
