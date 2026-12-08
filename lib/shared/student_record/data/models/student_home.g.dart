// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_home.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentHome _$StudentHomeFromJson(Map<String, dynamic> json) => _StudentHome(
  date: json['date'] as String,
  student: StudentInfo.fromJson(json['student'] as Map<String, dynamic>),
  restriction: json['restriction'] == null
      ? null
      : Restriction.fromJson(json['restriction'] as Map<String, dynamic>),
  standing: json['standing'] == null
      ? null
      : Standing.fromJson(json['standing'] as Map<String, dynamic>),
  gate: json['gate'] == null
      ? null
      : GateTimes.fromJson(json['gate'] as Map<String, dynamic>),
  classes: (json['classes'] as List<dynamic>?)
      ?.map((e) => TodayClass.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextClass: json['next_class'] == null
      ? null
      : TodayClass.fromJson(json['next_class'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StudentHomeToJson(_StudentHome instance) =>
    <String, dynamic>{
      'date': instance.date,
      'student': instance.student.toJson(),
      'restriction': instance.restriction?.toJson(),
      'standing': instance.standing?.toJson(),
      'gate': instance.gate?.toJson(),
      'classes': instance.classes?.map((e) => e.toJson()).toList(),
      'next_class': instance.nextClass?.toJson(),
    };

_StudentInfo _$StudentInfoFromJson(Map<String, dynamic> json) => _StudentInfo(
  name: json['name'] as String? ?? '',
  stdId: json['std_id'] as String? ?? '',
  program: json['program'] as String?,
  year: json['year'] as String?,
);

Map<String, dynamic> _$StudentInfoToJson(_StudentInfo instance) =>
    <String, dynamic>{
      'name': instance.name,
      'std_id': instance.stdId,
      'program': instance.program,
      'year': instance.year,
    };

_GateTimes _$GateTimesFromJson(Map<String, dynamic> json) =>
    _GateTimes(inAt: json['in'] as String?, outAt: json['out'] as String?);

Map<String, dynamic> _$GateTimesToJson(_GateTimes instance) =>
    <String, dynamic>{'in': instance.inAt, 'out': instance.outAt};
