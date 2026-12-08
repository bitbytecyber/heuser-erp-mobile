// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_sitting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MySittingSection _$MySittingSectionFromJson(Map<String, dynamic> json) =>
    _MySittingSection(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      sheet: json['sheet'] as String?,
    );

Map<String, dynamic> _$MySittingSectionToJson(_MySittingSection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sheet': instance.sheet,
    };

_MySitting _$MySittingFromJson(Map<String, dynamic> json) => _MySitting(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String? ?? '',
  date: json['date'] as String? ?? '',
  subject: json['subject'] as String? ?? '',
  kind: json['kind'] as String? ?? '',
  maxMarks: (json['max_marks'] as num?)?.toDouble() ?? 0,
  marksDueOn: json['marks_due_on'] as String?,
  students: (json['students'] as num?)?.toInt() ?? 0,
  entered: (json['entered'] as num?)?.toInt() ?? 0,
  sections:
      (json['sections'] as List<dynamic>?)
          ?.map((e) => MySittingSection.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MySittingSection>[],
);

Map<String, dynamic> _$MySittingToJson(_MySitting instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'date': instance.date,
      'subject': instance.subject,
      'kind': instance.kind,
      'max_marks': instance.maxMarks,
      'marks_due_on': instance.marksDueOn,
      'students': instance.students,
      'entered': instance.entered,
      'sections': instance.sections.map((e) => e.toJson()).toList(),
    };

_MySittings _$MySittingsFromJson(Map<String, dynamic> json) => _MySittings(
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map((e) => MySitting.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MySitting>[],
);

Map<String, dynamic> _$MySittingsToJson(_MySittings instance) =>
    <String, dynamic>{'rows': instance.rows.map((e) => e.toJson()).toList()};
