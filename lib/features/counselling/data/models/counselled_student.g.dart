// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counselled_student.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ThresholdFlag _$ThresholdFlagFromJson(Map<String, dynamic> json) =>
    _ThresholdFlag(
      level: (json['level'] as num?)?.toInt() ?? 0,
      course: json['course'] as String?,
      percent: (json['percent'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$ThresholdFlagToJson(_ThresholdFlag instance) =>
    <String, dynamic>{
      'level': instance.level,
      'course': instance.course,
      'percent': instance.percent,
    };

_CounsellingFlag _$CounsellingFlagFromJson(Map<String, dynamic> json) =>
    _CounsellingFlag(
      id: (json['id'] as num?)?.toInt() ?? 0,
      note: json['note'] as String? ?? '',
      since: json['since'] as String?,
    );

Map<String, dynamic> _$CounsellingFlagToJson(_CounsellingFlag instance) =>
    <String, dynamic>{
      'id': instance.id,
      'note': instance.note,
      'since': instance.since,
    };

_FreezeMark _$FreezeMarkFromJson(Map<String, dynamic> json) => _FreezeMark(
  id: (json['id'] as num).toInt(),
  reason: json['reason'] as String? ?? '',
  since: json['since'] as String?,
  reviewOn: json['review_on'] as String?,
);

Map<String, dynamic> _$FreezeMarkToJson(_FreezeMark instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reason': instance.reason,
      'since': instance.since,
      'review_on': instance.reviewOn,
    };

_RecommendationMark _$RecommendationMarkFromJson(Map<String, dynamic> json) =>
    _RecommendationMark(
      id: (json['id'] as num).toInt(),
      wants: json['wants'] as String? ?? '',
      since: json['since'] as String?,
    );

Map<String, dynamic> _$RecommendationMarkToJson(_RecommendationMark instance) =>
    <String, dynamic>{
      'id': instance.id,
      'wants': instance.wants,
      'since': instance.since,
    };

_CounselledStudent _$CounselledStudentFromJson(Map<String, dynamic> json) =>
    _CounselledStudent(
      student: (json['student'] as num).toInt(),
      name: json['name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
      counsellor: json['counsellor'] as String? ?? '',
      attendance: (json['attendance'] as num?)?.toDouble(),
      attended: (json['attended'] as num?)?.toInt() ?? 0,
      delivered: (json['delivered'] as num?)?.toInt() ?? 0,
      thresholdFlags:
          (json['threshold_flags'] as List<dynamic>?)
              ?.map((e) => ThresholdFlag.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ThresholdFlag>[],
      counsellingFlag: json['counselling_flag'] == null
          ? null
          : CounsellingFlag.fromJson(
              json['counselling_flag'] as Map<String, dynamic>,
            ),
      freeze: json['freeze'] == null
          ? null
          : FreezeMark.fromJson(json['freeze'] as Map<String, dynamic>),
      recommendation: json['recommendation'] == null
          ? null
          : RecommendationMark.fromJson(
              json['recommendation'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$CounselledStudentToJson(
  _CounselledStudent instance,
) => <String, dynamic>{
  'student': instance.student,
  'name': instance.name,
  'std_id': instance.stdId,
  'counsellor': instance.counsellor,
  'attendance': instance.attendance,
  'attended': instance.attended,
  'delivered': instance.delivered,
  'threshold_flags': instance.thresholdFlags.map((e) => e.toJson()).toList(),
  'counselling_flag': instance.counsellingFlag?.toJson(),
  'freeze': instance.freeze?.toJson(),
  'recommendation': instance.recommendation?.toJson(),
};

_MyStudents _$MyStudentsFromJson(Map<String, dynamic> json) => _MyStudents(
  head: json['head'] as bool? ?? false,
  canFlag: json['can_flag'] as bool? ?? false,
  students:
      (json['students'] as List<dynamic>?)
          ?.map((e) => CounselledStudent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CounselledStudent>[],
);

Map<String, dynamic> _$MyStudentsToJson(_MyStudents instance) =>
    <String, dynamic>{
      'head': instance.head,
      'can_flag': instance.canFlag,
      'students': instance.students.map((e) => e.toJson()).toList(),
    };
