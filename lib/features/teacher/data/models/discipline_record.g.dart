// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discipline_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DisciplineCase _$DisciplineCaseFromJson(Map<String, dynamic> json) =>
    _DisciplineCase(
      id: json['id'] as String,
      student: (json['student'] as num).toInt(),
      studentStdId: json['student_std_id'] as String? ?? '',
      studentName: json['student_name'] as String? ?? '',
      sectionName: json['section_name'] as String?,
      incidentDate: json['incident_date'] as String? ?? '',
      category: json['category'] as String? ?? 'other',
      severity: json['severity'] as String? ?? 'minor',
      status: json['status'] as String? ?? 'open',
      visibility: json['visibility'] as String? ?? 'internal',
      points: (json['points'] as num?)?.toInt() ?? 0,
      description: json['description'] as String? ?? '',
      actionTaken: json['action_taken'] as String? ?? '',
      reportedBy: (json['reported_by'] as num?)?.toInt(),
      reportedByName: json['reported_by_name'] as String? ?? '',
      resolvedByName: json['resolved_by_name'] as String?,
      resolvedAt: json['resolved_at'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$DisciplineCaseToJson(_DisciplineCase instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'student_std_id': instance.studentStdId,
      'student_name': instance.studentName,
      'section_name': instance.sectionName,
      'incident_date': instance.incidentDate,
      'category': instance.category,
      'severity': instance.severity,
      'status': instance.status,
      'visibility': instance.visibility,
      'points': instance.points,
      'description': instance.description,
      'action_taken': instance.actionTaken,
      'reported_by': instance.reportedBy,
      'reported_by_name': instance.reportedByName,
      'resolved_by_name': instance.resolvedByName,
      'resolved_at': instance.resolvedAt,
      'created_at': instance.createdAt,
    };

_DisciplineCases _$DisciplineCasesFromJson(Map<String, dynamic> json) =>
    _DisciplineCases(
      count: (json['count'] as num?)?.toInt() ?? 0,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => DisciplineCase.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <DisciplineCase>[],
    );

Map<String, dynamic> _$DisciplineCasesToJson(_DisciplineCases instance) =>
    <String, dynamic>{
      'count': instance.count,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };
