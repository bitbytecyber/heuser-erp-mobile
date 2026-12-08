// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_home.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeacherHome _$TeacherHomeFromJson(Map<String, dynamic> json) => _TeacherHome(
  day: json['day'] as String,
  context: TeachingContext.fromJson(json['context'] as Map<String, dynamic>),
  classes:
      (json['classes'] as List<dynamic>?)
          ?.map((e) => MyClass.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MyClass>[],
  nextClass: json['nextClass'] == null
      ? null
      : MyClass.fromJson(json['nextClass'] as Map<String, dynamic>),
  registers: json['registers'] == null
      ? null
      : SessionsDay.fromJson(json['registers'] as Map<String, dynamic>),
  homework: json['homework'] == null
      ? null
      : HomeworkBoard.fromJson(json['homework'] as Map<String, dynamic>),
  questions: json['questions'] == null
      ? null
      : QuestionSummary.fromJson(json['questions'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TeacherHomeToJson(_TeacherHome instance) =>
    <String, dynamic>{
      'day': instance.day,
      'context': instance.context.toJson(),
      'classes': instance.classes.map((e) => e.toJson()).toList(),
      'nextClass': instance.nextClass?.toJson(),
      'registers': instance.registers?.toJson(),
      'homework': instance.homework?.toJson(),
      'questions': instance.questions?.toJson(),
    };
