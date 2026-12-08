import 'package:freezed_annotation/freezed_annotation.dart';

part 'standing.freezed.dart';
part 'standing.g.dart';

/// Attendance standing (`academic_ops/services/standing.py`, trimmed by the
/// home endpoint): the requirement, the threshold ladder, overall and per
/// subject figures.
@freezed
abstract class Standing with _$Standing {
  /// Creates the block.
  const factory Standing({
    required int requirement,
    required AttendanceFigures overall,
    @Default(<int>[]) List<int> thresholds,
    @Default(<AttendanceFigures>[]) List<AttendanceFigures> subjects,

    /// Every active threshold rule, highest first, in the college's own SOP
    /// wording. Absent from older payloads.
    List<LadderStep>? ladder,
  }) = _Standing;

  /// From JSON.
  factory Standing.fromJson(Map<String, dynamic> json) =>
      _$StandingFromJson(json);
}

/// One threshold rule: its level and the SOP's action, verbatim.
@freezed
abstract class LadderStep with _$LadderStep {
  /// Creates a step.
  const factory LadderStep({required int level, @Default('') String action}) =
      _LadderStep;

  /// From JSON.
  factory LadderStep.fromJson(Map<String, dynamic> json) =>
      _$LadderStepFromJson(json);
}

/// One subject's (or the overall) figures.
@freezed
abstract class AttendanceFigures with _$AttendanceFigures {
  /// Creates the block.
  const factory AttendanceFigures({
    int? course,
    @Default('') String name,

    /// `null` until the subject has had enough classes to count.
    double? percent,

    /// Classes still to be held before [percent] counts (0 = active).
    @JsonKey(name: 'activates_in') int? activatesIn,
    @Default(0) int delivered,
    @Default(0) int attended,
    @Default(0) int excluded,
    int? remaining,
    @JsonKey(name: 'below_requirement') @Default(false) bool belowRequirement,

    /// The highest threshold the % is at or above (the next one to fall
    /// below), or `null`.
    @JsonKey(name: 'next_threshold') int? nextThreshold,

    /// Classes that can still be missed in a row before falling below
    /// [nextThreshold].
    @JsonKey(name: 'can_miss') int? canMiss,

    /// Open threshold flags; opaque rows (only their count is shown).
    @JsonKey(name: 'open_flags') @Default(<Object?>[]) List<Object?> openFlags,

    /// The best % still reachable this year (§8.3). Only the full
    /// `attendance/standing/` payload carries it.
    @JsonKey(name: 'best_possible') double? bestPossible,

    /// Support classes: a count of their own, never part of the %.
    @JsonKey(name: 'support_attended') @Default(0) int supportAttended,
    @JsonKey(name: 'support_delivered') @Default(0) int supportDelivered,

    /// Peer Learning classes, counted apart likewise.
    @JsonKey(name: 'peer_attended') @Default(0) int peerAttended,
    @JsonKey(name: 'peer_delivered') @Default(0) int peerDelivered,
  }) = _AttendanceFigures;
  const AttendanceFigures._();

  /// From JSON.
  factory AttendanceFigures.fromJson(Map<String, dynamic> json) =>
      _$AttendanceFiguresFromJson(json);

  /// Not yet counting: show "counts after N more classes".
  bool get pending => percent == null && (activatesIn ?? 0) > 0;
}
