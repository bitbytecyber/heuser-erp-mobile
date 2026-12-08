import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';

part 'session_check.freezed.dart';
part 'session_check.g.dart';

/// A class the proposed time falls in.
@freezed
abstract class ClashClass with _$ClashClass {
  /// Creates the row.
  const factory ClashClass({
    @Default('') String subject,
    @Default('') String period,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @JsonKey(name: 'ends_at') @Default('') String endsAt,
    @Default(false) bool assessment,
  }) = _ClashClass;

  /// From JSON.
  factory ClashClass.fromJson(Map<String, dynamic> json) =>
      _$ClashClassFromJson(json);
}

/// `GET counselling/check/`: before proposing a time, the classes it falls
/// in (going ahead excuses them) and the student's open flags. Writes
/// nothing.
@freezed
abstract class SessionCheck with _$SessionCheck {
  /// Creates the check.
  const factory SessionCheck({
    @Default(<ClashClass>[]) List<ClashClass> classes,
    @JsonKey(name: 'threshold_flags')
    @Default(<ThresholdFlag>[])
    List<ThresholdFlag> thresholdFlags,
    @JsonKey(name: 'counselling_flag') CounsellingFlag? counsellingFlag,
  }) = _SessionCheck;

  /// From JSON.
  factory SessionCheck.fromJson(Map<String, dynamic> json) =>
      _$SessionCheckFromJson(json);
}
