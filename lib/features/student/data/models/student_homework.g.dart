// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_homework.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeworkList _$HomeworkListFromJson(Map<String, dynamic> json) =>
    _HomeworkList(
      subjects:
          (json['subjects'] as List<dynamic>?)
              ?.map((e) => HomeworkSubject.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HomeworkSubject>[],
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => HomeworkItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HomeworkItem>[],
    );

Map<String, dynamic> _$HomeworkListToJson(_HomeworkList instance) =>
    <String, dynamic>{
      'subjects': instance.subjects.map((e) => e.toJson()).toList(),
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_HomeworkSubject _$HomeworkSubjectFromJson(Map<String, dynamic> json) =>
    _HomeworkSubject(
      course: (json['course'] as num).toInt(),
      name: json['name'] as String? ?? '',
      code: json['code'] as String? ?? '',
    );

Map<String, dynamic> _$HomeworkSubjectToJson(_HomeworkSubject instance) =>
    <String, dynamic>{
      'course': instance.course,
      'name': instance.name,
      'code': instance.code,
    };

_HomeworkItem _$HomeworkItemFromJson(Map<String, dynamic> json) =>
    _HomeworkItem(
      id: json['id'] as String,
      course: (json['course'] as num?)?.toInt(),
      subject: json['subject'] as String? ?? '',
      code: json['code'] as String? ?? '',
      teacher: json['teacher'] as String?,
      title: json['title'] as String? ?? '',
      type: json['assignment_type'] as String? ?? 'homework',
      assignedDate: json['assigned_date'] as String?,
      dueDate: json['due_date'] as String?,
      maxMarks: (json['max_marks'] as num?)?.toInt(),
      status:
          $enumDecodeNullable(
            _$HomeworkStatusEnumMap,
            json['status'],
            unknownValue: HomeworkStatus.unknown,
          ) ??
          HomeworkStatus.pending,
      submittedAt: json['submitted_at'] as String?,
      marksObtained: (json['marks_obtained'] as num?)?.toInt(),
      gradedAt: json['graded_at'] as String?,
      description: json['description'] as String?,
      attachments:
          (json['attachments'] as List<dynamic>?)
              ?.map((e) => HomeworkFile.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HomeworkFile>[],
      submission: json['submission'] == null
          ? null
          : HomeworkSubmission.fromJson(
              json['submission'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$HomeworkItemToJson(_HomeworkItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'course': instance.course,
      'subject': instance.subject,
      'code': instance.code,
      'teacher': instance.teacher,
      'title': instance.title,
      'assignment_type': instance.type,
      'assigned_date': instance.assignedDate,
      'due_date': instance.dueDate,
      'max_marks': instance.maxMarks,
      'status': _$HomeworkStatusEnumMap[instance.status]!,
      'submitted_at': instance.submittedAt,
      'marks_obtained': instance.marksObtained,
      'graded_at': instance.gradedAt,
      'description': instance.description,
      'attachments': instance.attachments.map((e) => e.toJson()).toList(),
      'submission': instance.submission?.toJson(),
    };

const _$HomeworkStatusEnumMap = {
  HomeworkStatus.pending: 'pending',
  HomeworkStatus.submitted: 'submitted',
  HomeworkStatus.late: 'late',
  HomeworkStatus.graded: 'graded',
  HomeworkStatus.unknown: 'unknown',
};

_HomeworkFile _$HomeworkFileFromJson(Map<String, dynamic> json) =>
    _HomeworkFile(
      id: (json['id'] as num).toInt(),
      filename: json['filename'] as String? ?? '',
      url: json['url'] as String? ?? '',
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HomeworkFileToJson(_HomeworkFile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'filename': instance.filename,
      'url': instance.url,
      'size': instance.size,
    };

_HomeworkSubmission _$HomeworkSubmissionFromJson(Map<String, dynamic> json) =>
    _HomeworkSubmission(
      id: json['id'] as String?,
      text: json['text'] as String? ?? '',
      attachments:
          (json['attachments'] as List<dynamic>?)
              ?.map((e) => HomeworkFile.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HomeworkFile>[],
      feedback: json['feedback'] as String? ?? '',
    );

Map<String, dynamic> _$HomeworkSubmissionToJson(_HomeworkSubmission instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'attachments': instance.attachments.map((e) => e.toJson()).toList(),
      'feedback': instance.feedback,
    };
