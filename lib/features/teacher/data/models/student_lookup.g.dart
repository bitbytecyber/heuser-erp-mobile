// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_lookup.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentHit _$StudentHitFromJson(Map<String, dynamic> json) => _StudentHit(
  student: (json['student'] as num).toInt(),
  stdId: json['std_id'] as String? ?? '',
  fullName: json['full_name'] as String? ?? '',
  program: json['program'] as String? ?? '',
);

Map<String, dynamic> _$StudentHitToJson(_StudentHit instance) =>
    <String, dynamic>{
      'student': instance.student,
      'std_id': instance.stdId,
      'full_name': instance.fullName,
      'program': instance.program,
    };
