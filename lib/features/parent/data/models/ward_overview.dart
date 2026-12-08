import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_status.dart';

part 'ward_overview.freezed.dart';
part 'ward_overview.g.dart';

/// `GET parent-portal/child/{id}/overview/`: who the Ward is, this year's
/// programme and subjects, and the status banner.
@freezed
abstract class WardOverview with _$WardOverview {
  /// Creates the payload.
  const factory WardOverview({
    required WardIdentity student,
    @JsonKey(unknownEnumValue: WardAccess.unknown)
    @Default(WardAccess.full)
    WardAccess access,
    @Default('') String campus,
    String? year,
    String? program,
    @Default(<WardSubject>[]) List<WardSubject> subjects,
    @Default(WardStatus()) WardStatus banner,
  }) = _WardOverview;

  /// From JSON.
  factory WardOverview.fromJson(Map<String, dynamic> json) =>
      _$WardOverviewFromJson(json);
}

/// The Ward's name and student id.
@freezed
abstract class WardIdentity with _$WardIdentity {
  /// Creates the block.
  const factory WardIdentity({
    required int id,
    @Default('') String name,
    @JsonKey(name: 'std_id') @Default('') String stdId,
  }) = _WardIdentity;

  /// From JSON.
  factory WardIdentity.fromJson(Map<String, dynamic> json) =>
      _$WardIdentityFromJson(json);
}

/// One subject this year and its teaching group.
@freezed
abstract class WardSubject with _$WardSubject {
  /// Creates a subject.
  const factory WardSubject({
    required int course,
    @Default('') String name,
    String? section,
  }) = _WardSubject;

  /// From JSON.
  factory WardSubject.fromJson(Map<String, dynamic> json) =>
      _$WardSubjectFromJson(json);
}
