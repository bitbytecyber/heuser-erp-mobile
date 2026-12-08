// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardList _$WardListFromJson(Map<String, dynamic> json) => _WardList(
  children:
      (json['children'] as List<dynamic>?)
          ?.map((e) => Ward.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Ward>[],
);

Map<String, dynamic> _$WardListToJson(_WardList instance) => <String, dynamic>{
  'children': instance.children.map((e) => e.toJson()).toList(),
};

_Ward _$WardFromJson(Map<String, dynamic> json) => _Ward(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
  stdId: json['std_id'] as String? ?? '',
  access:
      $enumDecodeNullable(
        _$WardAccessEnumMap,
        json['access'],
        unknownValue: WardAccess.unknown,
      ) ??
      WardAccess.full,
  year: json['year'] as String?,
  program: json['program'] as String?,
  campusId: (json['campus_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$WardToJson(_Ward instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'std_id': instance.stdId,
  'access': _$WardAccessEnumMap[instance.access]!,
  'year': instance.year,
  'program': instance.program,
  'campus_id': instance.campusId,
};

const _$WardAccessEnumMap = {
  WardAccess.full: 'full',
  WardAccess.readOnly: 'read_only',
  WardAccess.unknown: 'unknown',
};
