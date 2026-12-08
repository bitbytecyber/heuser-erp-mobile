// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_counters.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceCounters _$AttendanceCountersFromJson(Map<String, dynamic> json) =>
    _AttendanceCounters(
      subjects:
          (json['subjects'] as List<dynamic>?)
              ?.map((e) => SubjectCounters.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SubjectCounters>[],
      latesTotal: (json['lates_total'] as num?)?.toInt() ?? 0,
      lateStep: json['late_step'] == null
          ? null
          : ConductStep.fromJson(json['late_step'] as Map<String, dynamic>),
      hlaStep: json['hla_step'] == null
          ? null
          : ConductStep.fromJson(json['hla_step'] as Map<String, dynamic>),
      absenceStep: json['absence_step'] == null
          ? null
          : ConductStep.fromJson(json['absence_step'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AttendanceCountersToJson(_AttendanceCounters instance) =>
    <String, dynamic>{
      'subjects': instance.subjects.map((e) => e.toJson()).toList(),
      'lates_total': instance.latesTotal,
      'late_step': instance.lateStep?.toJson(),
      'hla_step': instance.hlaStep?.toJson(),
      'absence_step': instance.absenceStep?.toJson(),
    };

_SubjectCounters _$SubjectCountersFromJson(Map<String, dynamic> json) =>
    _SubjectCounters(
      course: (json['course'] as num).toInt(),
      name: json['name'] as String? ?? '',
      lates: (json['lates'] as num?)?.toInt() ?? 0,
      bunks: (json['bunks'] as num?)?.toInt() ?? 0,
      bunkStep: json['bunk_step'] == null
          ? null
          : ConductStep.fromJson(json['bunk_step'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubjectCountersToJson(_SubjectCounters instance) =>
    <String, dynamic>{
      'course': instance.course,
      'name': instance.name,
      'lates': instance.lates,
      'bunks': instance.bunks,
      'bunk_step': instance.bunkStep?.toJson(),
    };

_ConductStep _$ConductStepFromJson(Map<String, dynamic> json) => _ConductStep(
  level: (json['level'] as num?)?.toInt() ?? 0,
  on: json['on'] as String?,
  action: json['action'] as String? ?? '',
);

Map<String, dynamic> _$ConductStepToJson(_ConductStep instance) =>
    <String, dynamic>{
      'level': instance.level,
      'on': instance.on,
      'action': instance.action,
    };

_AttendanceOverview _$AttendanceOverviewFromJson(Map<String, dynamic> json) =>
    _AttendanceOverview(
      standing: AttendanceStanding.fromJson(
        json['standing'] as Map<String, dynamic>,
      ),
      counters: AttendanceCounters.fromJson(
        json['counters'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$AttendanceOverviewToJson(_AttendanceOverview instance) =>
    <String, dynamic>{
      'standing': instance.standing.toJson(),
      'counters': instance.counters.toJson(),
    };
