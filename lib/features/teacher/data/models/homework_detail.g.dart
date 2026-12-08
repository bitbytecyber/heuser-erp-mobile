// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homework_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Submission _$SubmissionFromJson(Map<String, dynamic> json) => _Submission(
  id: json['id'] as String,
  student: (json['student'] as num).toInt(),
  name: json['name'] as String? ?? '',
  stdId: json['std_id'] as String? ?? '',
  status: json['status'] as String? ?? 'pending',
  submittedAt: json['submitted_at'] as String?,
  text: json['text'] as String? ?? '',
  attachments:
      (json['attachments'] as List<dynamic>?)
          ?.map((e) => TeacherFile.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TeacherFile>[],
  marksObtained: (json['marks_obtained'] as num?)?.toInt(),
  feedback: json['feedback'] as String? ?? '',
  gradedAt: json['graded_at'] as String?,
);

Map<String, dynamic> _$SubmissionToJson(_Submission instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'name': instance.name,
      'std_id': instance.stdId,
      'status': instance.status,
      'submitted_at': instance.submittedAt,
      'text': instance.text,
      'attachments': instance.attachments.map((e) => e.toJson()).toList(),
      'marks_obtained': instance.marksObtained,
      'feedback': instance.feedback,
      'graded_at': instance.gradedAt,
    };

_HomeworkDetail _$HomeworkDetailFromJson(Map<String, dynamic> json) =>
    _HomeworkDetail(
      homework: TeacherHomework.fromJson(
        json['homework'] as Map<String, dynamic>,
      ),
      canSet: json['can_set'] as bool? ?? false,
      submissions:
          (json['submissions'] as List<dynamic>?)
              ?.map((e) => Submission.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Submission>[],
    );

Map<String, dynamic> _$HomeworkDetailToJson(_HomeworkDetail instance) =>
    <String, dynamic>{
      'homework': instance.homework.toJson(),
      'can_set': instance.canSet,
      'submissions': instance.submissions.map((e) => e.toJson()).toList(),
    };

_GradeResult _$GradeResultFromJson(Map<String, dynamic> json) => _GradeResult(
  id: json['id'] as String,
  status: json['status'] as String? ?? 'graded',
  marksObtained: (json['marks_obtained'] as num?)?.toInt(),
  feedback: json['feedback'] as String? ?? '',
);

Map<String, dynamic> _$GradeResultToJson(_GradeResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'marks_obtained': instance.marksObtained,
      'feedback': instance.feedback,
    };
