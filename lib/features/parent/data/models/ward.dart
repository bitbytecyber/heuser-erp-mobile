import 'package:freezed_annotation/freezed_annotation.dart';

part 'ward.freezed.dart';
part 'ward.g.dart';

/// How far a Guardian may act for a Ward (`guardian.services.wards`).
enum WardAccess {
  /// Still at college: everything, including leave and documents.
  @JsonValue('full')
  full,

  /// Left (withdrawn, transferred or finished): records stay readable for
  /// 90 days, nothing new can be asked.
  @JsonValue('read_only')
  readOnly,

  /// A value this build does not know: treated as read-only.
  unknown,
}

/// `GET parent-portal/children/`: the Guardian's Wards with custody rights,
/// closed ones (90 days after leaving) already left out by the server.
@freezed
abstract class WardList with _$WardList {
  /// Creates the list.
  const factory WardList({@Default(<Ward>[]) List<Ward> children}) = _WardList;

  /// From JSON.
  factory WardList.fromJson(Map<String, dynamic> json) =>
      _$WardListFromJson(json);
}

/// One Ward.
@freezed
abstract class Ward with _$Ward {
  /// Creates a ward.
  const factory Ward({
    required int id,
    @Default('') String name,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @JsonKey(unknownEnumValue: WardAccess.unknown)
    @Default(WardAccess.full)
    WardAccess access,
    String? year,
    String? program,
    @JsonKey(name: 'campus_id') int? campusId,
  }) = _Ward;
  const Ward._();

  /// From JSON.
  factory Ward.fromJson(Map<String, dynamic> json) => _$WardFromJson(json);

  /// Leave can be asked and documents sent.
  bool get canAct => access == WardAccess.full;

  /// The first name, for the switcher and short labels.
  String get firstName {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.first.isEmpty ? stdId : parts.first;
  }
}
