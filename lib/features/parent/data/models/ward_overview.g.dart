// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_overview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardOverview _$WardOverviewFromJson(Map<String, dynamic> json) =>
    _WardOverview(
      student: WardIdentity.fromJson(json['student'] as Map<String, dynamic>),
      access:
          $enumDecodeNullable(
            _$WardAccessEnumMap,
            json['access'],
            unknownValue: WardAccess.unknown,
          ) ??
          WardAccess.full,
      campus: json['campus'] as String? ?? '',
      year: json['year'] as String?,
      program: json['program'] as String?,
      subjects:
          (json['subjects'] as List<dynamic>?)
              ?.map((e) => WardSubject.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WardSubject>[],
      banner: json['banner'] == null
          ? const WardStatus()
          : WardStatus.fromJson(json['banner'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WardOverviewToJson(_WardOverview instance) =>
    <String, dynamic>{
      'student': instance.student.toJson(),
      'access': _$WardAccessEnumMap[instance.access]!,
      'campus': instance.campus,
      'year': instance.year,
      'program': instance.program,
      'subjects': instance.subjects.map((e) => e.toJson()).toList(),
      'banner': instance.banner.toJson(),
    };

const _$WardAccessEnumMap = {
  WardAccess.full: 'full',
  WardAccess.readOnly: 'read_only',
  WardAccess.unknown: 'unknown',
};

_WardIdentity _$WardIdentityFromJson(Map<String, dynamic> json) =>
    _WardIdentity(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
    );

Map<String, dynamic> _$WardIdentityToJson(_WardIdentity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'std_id': instance.stdId,
    };

_WardSubject _$WardSubjectFromJson(Map<String, dynamic> json) => _WardSubject(
  course: (json['course'] as num).toInt(),
  name: json['name'] as String? ?? '',
  section: json['section'] as String?,
);

Map<String, dynamic> _$WardSubjectToJson(_WardSubject instance) =>
    <String, dynamic>{
      'course': instance.course,
      'name': instance.name,
      'section': instance.section,
    };
