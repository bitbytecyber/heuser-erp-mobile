// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restriction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Restriction _$RestrictionFromJson(Map<String, dynamic> json) => _Restriction(
  code:
      $enumDecodeNullable(
        _$RestrictionCodeEnumMap,
        json['code'],
        unknownValue: RestrictionCode.unknown,
      ) ??
      RestrictionCode.unknown,
  detail: json['detail'] as String? ?? '',
  suspension: json['suspension'] as Map<String, dynamic>?,
  hold: json['hold'] as Map<String, dynamic>?,
  frozen: json['frozen'] as Map<String, dynamic>?,
  crpBlock: json['crp_block'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$RestrictionToJson(_Restriction instance) =>
    <String, dynamic>{
      'code': _$RestrictionCodeEnumMap[instance.code]!,
      'detail': instance.detail,
      'suspension': instance.suspension,
      'hold': instance.hold,
      'frozen': instance.frozen,
      'crp_block': instance.crpBlock,
    };

const _$RestrictionCodeEnumMap = {
  RestrictionCode.suspended: 'suspended',
  RestrictionCode.calledToOffice: 'called_to_office',
  RestrictionCode.portalFrozen: 'portal_frozen',
  RestrictionCode.crpBlocked: 'crp_blocked',
  RestrictionCode.unknown: 'unknown',
};
