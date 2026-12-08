// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_pick.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentPick _$StudentPickFromJson(Map<String, dynamic> json) => _StudentPick(
  id: (json['id'] as num).toInt(),
  fullName: json['full_name'] as String? ?? '',
  stdId: json['std_id'] as String? ?? '',
);

Map<String, dynamic> _$StudentPickToJson(_StudentPick instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'std_id': instance.stdId,
    };
