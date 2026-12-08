// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_homework.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeworkGroup _$HomeworkGroupFromJson(Map<String, dynamic> json) =>
    _HomeworkGroup(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      subject: json['subject'] as String? ?? '',
      code: json['code'] as String? ?? '',
      level: json['level'] as String? ?? '',
      kind: json['kind'] as String? ?? '',
      teacher: json['teacher'] as String?,
      students: (json['students'] as num?)?.toInt() ?? 0,
      canSet: json['can_set'] as bool? ?? false,
    );

Map<String, dynamic> _$HomeworkGroupToJson(_HomeworkGroup instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'subject': instance.subject,
      'code': instance.code,
      'level': instance.level,
      'kind': instance.kind,
      'teacher': instance.teacher,
      'students': instance.students,
      'can_set': instance.canSet,
    };

_HomeworkType _$HomeworkTypeFromJson(Map<String, dynamic> json) =>
    _HomeworkType(
      value: json['value'] as String,
      label: json['label'] as String? ?? '',
    );

Map<String, dynamic> _$HomeworkTypeToJson(_HomeworkType instance) =>
    <String, dynamic>{'value': instance.value, 'label': instance.label};

_TeacherFile _$TeacherFileFromJson(Map<String, dynamic> json) => _TeacherFile(
  id: (json['id'] as num).toInt(),
  filename: json['filename'] as String? ?? '',
  url: json['url'] as String?,
  size: (json['size'] as num?)?.toInt(),
);

Map<String, dynamic> _$TeacherFileToJson(_TeacherFile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'filename': instance.filename,
      'url': instance.url,
      'size': instance.size,
    };

_TeacherHomework _$TeacherHomeworkFromJson(Map<String, dynamic> json) =>
    _TeacherHomework(
      id: json['id'] as String,
      group: (json['group'] as num).toInt(),
      groupName: json['group_name'] as String? ?? '',
      subject: json['subject'] as String? ?? '',
      code: json['code'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      type: json['assignment_type'] as String? ?? 'homework',
      assignedDate: json['assigned_date'] as String?,
      dueDate: json['due_date'] as String?,
      maxMarks: (json['max_marks'] as num?)?.toInt(),
      setBy: json['set_by'] as String?,
      attachments:
          (json['attachments'] as List<dynamic>?)
              ?.map((e) => TeacherFile.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TeacherFile>[],
      students: (json['students'] as num?)?.toInt(),
      handedIn: (json['handed_in'] as num?)?.toInt(),
      graded: (json['graded'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TeacherHomeworkToJson(_TeacherHomework instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group': instance.group,
      'group_name': instance.groupName,
      'subject': instance.subject,
      'code': instance.code,
      'title': instance.title,
      'description': instance.description,
      'assignment_type': instance.type,
      'assigned_date': instance.assignedDate,
      'due_date': instance.dueDate,
      'max_marks': instance.maxMarks,
      'set_by': instance.setBy,
      'attachments': instance.attachments.map((e) => e.toJson()).toList(),
      'students': instance.students,
      'handed_in': instance.handedIn,
      'graded': instance.graded,
    };

_HomeworkBoard _$HomeworkBoardFromJson(Map<String, dynamic> json) =>
    _HomeworkBoard(
      groups:
          (json['groups'] as List<dynamic>?)
              ?.map((e) => HomeworkGroup.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HomeworkGroup>[],
      homework:
          (json['homework'] as List<dynamic>?)
              ?.map((e) => TeacherHomework.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TeacherHomework>[],
      types:
          (json['types'] as List<dynamic>?)
              ?.map((e) => HomeworkType.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HomeworkType>[],
    );

Map<String, dynamic> _$HomeworkBoardToJson(_HomeworkBoard instance) =>
    <String, dynamic>{
      'groups': instance.groups.map((e) => e.toJson()).toList(),
      'homework': instance.homework.map((e) => e.toJson()).toList(),
      'types': instance.types.map((e) => e.toJson()).toList(),
    };
