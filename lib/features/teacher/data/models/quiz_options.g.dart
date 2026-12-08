// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AssessInstrument _$AssessInstrumentFromJson(Map<String, dynamic> json) =>
    _AssessInstrument(
      code: json['code'] as String,
      name: json['name'] as String? ?? '',
      onCalendar: json['on_calendar'] as bool? ?? true,
    );

Map<String, dynamic> _$AssessInstrumentToJson(_AssessInstrument instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'on_calendar': instance.onCalendar,
    };

_AssessCycle _$AssessCycleFromJson(Map<String, dynamic> json) => _AssessCycle(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String? ?? '',
  startsOn: json['starts_on'] as String?,
  endsOn: json['ends_on'] as String?,
);

Map<String, dynamic> _$AssessCycleToJson(_AssessCycle instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'starts_on': instance.startsOn,
      'ends_on': instance.endsOn,
    };

_AssessSection _$AssessSectionFromJson(Map<String, dynamic> json) =>
    _AssessSection(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      type: json['type'] as String? ?? '',
    );

Map<String, dynamic> _$AssessSectionToJson(_AssessSection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
    };

_AssessSubject _$AssessSubjectFromJson(Map<String, dynamic> json) =>
    _AssessSubject(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      sections:
          (json['sections'] as List<dynamic>?)
              ?.map((e) => AssessSection.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AssessSection>[],
    );

Map<String, dynamic> _$AssessSubjectToJson(_AssessSubject instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sections': instance.sections.map((e) => e.toJson()).toList(),
    };

_QuizOptions _$QuizOptionsFromJson(Map<String, dynamic> json) => _QuizOptions(
  academicYear: (json['academic_year'] as num?)?.toInt(),
  instruments:
      (json['instruments'] as List<dynamic>?)
          ?.map((e) => AssessInstrument.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AssessInstrument>[],
  cycles:
      (json['cycles'] as List<dynamic>?)
          ?.map((e) => AssessCycle.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AssessCycle>[],
  subjects:
      (json['subjects'] as List<dynamic>?)
          ?.map((e) => AssessSubject.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AssessSubject>[],
);

Map<String, dynamic> _$QuizOptionsToJson(_QuizOptions instance) =>
    <String, dynamic>{
      'academic_year': instance.academicYear,
      'instruments': instance.instruments.map((e) => e.toJson()).toList(),
      'cycles': instance.cycles.map((e) => e.toJson()).toList(),
      'subjects': instance.subjects.map((e) => e.toJson()).toList(),
    };
