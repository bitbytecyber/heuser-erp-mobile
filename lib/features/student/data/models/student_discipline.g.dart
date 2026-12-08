// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_discipline.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentDiscipline _$StudentDisciplineFromJson(Map<String, dynamic> json) =>
    _StudentDiscipline(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => DisciplineRecord.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <DisciplineRecord>[],
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$StudentDisciplineToJson(_StudentDiscipline instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'count': instance.count,
    };

_DisciplineRecord _$DisciplineRecordFromJson(Map<String, dynamic> json) =>
    _DisciplineRecord(
      id: json['id'] as String,
      incidentDate: json['incident_date'] as String,
      category: json['category'] as String? ?? 'other',
      severity: json['severity'] as String? ?? 'minor',
      status: json['status'] as String? ?? 'open',
      points: (json['points'] as num?)?.toInt() ?? 0,
      description: json['description'] as String? ?? '',
      actionTaken: json['action_taken'] as String? ?? '',
      reportedByName: json['reported_by_name'] as String? ?? '',
      resolvedByName: json['resolved_by_name'] as String? ?? '',
      resolvedAt: json['resolved_at'] as String?,
      sectionName: json['section_name'] as String?,
      attachments:
          (json['attachments'] as List<dynamic>?)
              ?.map(
                (e) => DisciplineAttachment.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <DisciplineAttachment>[],
    );

Map<String, dynamic> _$DisciplineRecordToJson(_DisciplineRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'incident_date': instance.incidentDate,
      'category': instance.category,
      'severity': instance.severity,
      'status': instance.status,
      'points': instance.points,
      'description': instance.description,
      'action_taken': instance.actionTaken,
      'reported_by_name': instance.reportedByName,
      'resolved_by_name': instance.resolvedByName,
      'resolved_at': instance.resolvedAt,
      'section_name': instance.sectionName,
      'attachments': instance.attachments.map((e) => e.toJson()).toList(),
    };

_DisciplineAttachment _$DisciplineAttachmentFromJson(
  Map<String, dynamic> json,
) => _DisciplineAttachment(
  id: (json['id'] as num?)?.toInt(),
  filename: json['filename'] as String? ?? '',
  url: json['url'] as String?,
  size: (json['size'] as num?)?.toInt(),
);

Map<String, dynamic> _$DisciplineAttachmentToJson(
  _DisciplineAttachment instance,
) => <String, dynamic>{
  'id': instance.id,
  'filename': instance.filename,
  'url': instance.url,
  'size': instance.size,
};
