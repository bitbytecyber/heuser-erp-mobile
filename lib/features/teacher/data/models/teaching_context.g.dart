// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teaching_context.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeachingContext _$TeachingContextFromJson(Map<String, dynamic> json) =>
    _TeachingContext(
      campusId: (json['campus_id'] as num).toInt(),
      campusName: json['campus_name'] as String? ?? '',
      yearId: (json['year_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TeachingContextToJson(_TeachingContext instance) =>
    <String, dynamic>{
      'campus_id': instance.campusId,
      'campus_name': instance.campusName,
      'year_id': instance.yearId,
    };
