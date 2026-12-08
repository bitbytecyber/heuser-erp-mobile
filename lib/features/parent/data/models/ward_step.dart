import 'package:freezed_annotation/freezed_annotation.dart';

part 'ward_step.freezed.dart';
part 'ward_step.g.dart';

/// `GET parent-portal/child/{id}/steps/`: every parent-level step this year
/// (ladder steps whose rule emails the parents, every threshold flag),
/// newest first.
@freezed
abstract class WardSteps with _$WardSteps {
  /// Creates the list.
  const factory WardSteps({@Default(<WardStep>[]) List<WardStep> steps}) =
      _WardSteps;

  /// From JSON.
  factory WardSteps.fromJson(Map<String, dynamic> json) =>
      _$WardStepsFromJson(json);
}

/// One step.
@freezed
abstract class WardStep with _$WardStep {
  /// Creates a step.
  const factory WardStep({
    required String on,

    /// `ladder` or `threshold`.
    @Default('ladder') String type,

    /// `late`, `bunk`, `absence`… or `threshold`.
    @Default('') String kind,
    @JsonKey(name: 'kind_label') @Default('') String kindLabel,
    @Default(0) int level,

    /// The subject, or `null` for the overall figure.
    String? subject,

    /// What the college did, in the SOP's words.
    @Default('') String action,
    @Default('') String rule,

    /// A threshold flag's `open` / `recovering` / `lifted`.
    String? status,
  }) = _WardStep;

  /// From JSON.
  factory WardStep.fromJson(Map<String, dynamic> json) =>
      _$WardStepFromJson(json);
}
