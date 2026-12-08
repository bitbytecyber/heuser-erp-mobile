import 'package:freezed_annotation/freezed_annotation.dart';

part 'restriction.freezed.dart';
part 'restriction.g.dart';

/// Why the portal is closed (`assessment_ops/api_student.py` `_restriction`).
enum RestrictionCode {
  /// Suspended from classes.
  @JsonValue('suspended')
  suspended,

  /// Called to an office (a hold).
  @JsonValue('called_to_office')
  calledToOffice,

  /// A counsellor froze the portal.
  @JsonValue('portal_frozen')
  portalFrozen,

  /// The CRP Head blocked the portal.
  @JsonValue('crp_blocked')
  crpBlocked,

  /// A code this build does not know: shown generically with its `detail`.
  unknown,
}

/// A Restriction in force. The detail blocks are kept as maps because only a
/// few of their fields are shown and their shape differs per code.
@freezed
abstract class Restriction with _$Restriction {
  /// Creates the block.
  const factory Restriction({
    @JsonKey(unknownEnumValue: RestrictionCode.unknown)
    @Default(RestrictionCode.unknown)
    RestrictionCode code,
    @Default('') String detail,
    Map<String, dynamic>? suspension,
    Map<String, dynamic>? hold,
    Map<String, dynamic>? frozen,
    @JsonKey(name: 'crp_block') Map<String, dynamic>? crpBlock,
  }) = _Restriction;
  const Restriction._();

  /// From JSON.
  factory Restriction.fromJson(Map<String, dynamic> json) =>
      _$RestrictionFromJson(json);

  Map<String, dynamic>? get _block => switch (code) {
    RestrictionCode.suspended => suspension,
    RestrictionCode.calledToOffice => hold,
    RestrictionCode.portalFrozen => frozen,
    RestrictionCode.crpBlocked => crpBlock,
    RestrictionCode.unknown => null,
  };

  String? _text(String key) {
    final v = _block?[key];
    return v is String && v.trim().isNotEmpty ? v.trim() : null;
  }

  /// The office to report to (a hold).
  String? get office => _text('office');

  /// The reason given, when the block carries one.
  String? get reason => _text('reason');

  /// Whether [since] carries a time (a hold, a freeze) or is a bare date
  /// (a suspension "since" a day).
  bool get sinceHasTime => _text('since')?.contains('T') ?? false;

  /// When it was placed, device-local.
  DateTime? get since {
    final s = _text('since');
    return s == null ? null : DateTime.tryParse(s)?.toLocal();
  }
}
