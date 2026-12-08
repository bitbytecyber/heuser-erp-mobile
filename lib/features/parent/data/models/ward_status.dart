import 'package:freezed_annotation/freezed_annotation.dart';

part 'ward_status.freezed.dart';
part 'ward_status.g.dart';

/// `GET parent-portal/child/{id}/status/` (`status_banner.banner`): a
/// suspension or probation in force, in the college's fixed wording per
/// ground. Never the internal reason.
@freezed
abstract class WardStatus with _$WardStatus {
  /// Creates the status.
  const factory WardStatus({
    StatusSuspension? suspension,
    StatusProbation? probation,
  }) = _WardStatus;
  const WardStatus._();

  /// From JSON.
  factory WardStatus.fromJson(Map<String, dynamic> json) =>
      _$WardStatusFromJson(json);

  /// Nothing in force.
  bool get isClear => suspension == null && probation == null;
}

/// A suspension in force.
@freezed
abstract class StatusSuspension with _$StatusSuspension {
  /// Creates the block.
  const factory StatusSuspension({
    required int id,

    /// The ground ("Suspended: attendance in Computer Science fell …").
    @Default('') String outcome,
    @Default('') String rule,
    @JsonKey(name: 'starts_on') String? startsOn,

    /// How it ends ("It is lifted only by the Dean's written decision.").
    @JsonKey(name: 'lift_condition') @Default('') String liftCondition,

    /// What it means for the day.
    @Default('') String means,
  }) = _StatusSuspension;

  /// From JSON.
  factory StatusSuspension.fromJson(Map<String, dynamic> json) =>
      _$StatusSuspensionFromJson(json);
}

/// A probation in force.
@freezed
abstract class StatusProbation with _$StatusProbation {
  /// Creates the block.
  const factory StatusProbation({
    required int id,
    @Default('') String outcome,
    @Default('') String rule,
    @JsonKey(name: 'starts_on') String? startsOn,
    @JsonKey(name: 'ends_on') String? endsOn,
    @Default(false) bool referred,
    @Default(<StatusCondition>[]) List<StatusCondition> conditions,

    /// What lifts it.
    @JsonKey(name: 'exit_conditions') @Default('') String exitConditions,
  }) = _StatusProbation;

  /// From JSON.
  factory StatusProbation.fromJson(Map<String, dynamic> json) =>
      _$StatusProbationFromJson(json);
}

/// One probation condition.
@freezed
abstract class StatusCondition with _$StatusCondition {
  /// Creates a condition.
  const factory StatusCondition({
    @Default('') String category,
    @Default('') String text,
  }) = _StatusCondition;

  /// From JSON.
  factory StatusCondition.fromJson(Map<String, dynamic> json) =>
      _$StatusConditionFromJson(json);
}
