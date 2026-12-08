// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_results.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentResults _$StudentResultsFromJson(Map<String, dynamic> json) =>
    _StudentResults(
      marks:
          (json['marks'] as List<dynamic>?)
              ?.map((e) => MarkRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MarkRow>[],
      upcoming:
          (json['upcoming'] as List<dynamic>?)
              ?.map(
                (e) => UpcomingAssessment.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <UpcomingAssessment>[],
      promotion: json['promotion'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$StudentResultsToJson(_StudentResults instance) =>
    <String, dynamic>{
      'marks': instance.marks.map((e) => e.toJson()).toList(),
      'upcoming': instance.upcoming.map((e) => e.toJson()).toList(),
      'promotion': instance.promotion,
    };

_MarkRow _$MarkRowFromJson(Map<String, dynamic> json) => _MarkRow(
  title: json['title'] as String? ?? '',
  subject: json['subject'] as String? ?? '',
  date: json['date'] as String? ?? '',
  kind: json['kind'] as String? ?? '',
  cycle: json['cycle'] as String?,
  state:
      $enumDecodeNullable(
        _$MarkStateEnumMap,
        json['state'],
        unknownValue: MarkState.unknown,
      ) ??
      MarkState.sat,
  marks: (json['marks'] as num?)?.toDouble(),
  maxMarks: (json['max_marks'] as num?)?.toDouble(),
  percent: (json['percent'] as num?)?.toDouble(),
  raised: json['raised'] as bool? ?? false,
);

Map<String, dynamic> _$MarkRowToJson(_MarkRow instance) => <String, dynamic>{
  'title': instance.title,
  'subject': instance.subject,
  'date': instance.date,
  'kind': instance.kind,
  'cycle': instance.cycle,
  'state': _$MarkStateEnumMap[instance.state]!,
  'marks': instance.marks,
  'max_marks': instance.maxMarks,
  'percent': instance.percent,
  'raised': instance.raised,
};

const _$MarkStateEnumMap = {
  MarkState.sat: 'sat',
  MarkState.excused: 'excused',
  MarkState.zero: 'zero',
  MarkState.unknown: 'unknown',
};

_UpcomingAssessment _$UpcomingAssessmentFromJson(Map<String, dynamic> json) =>
    _UpcomingAssessment(
      title: json['title'] as String? ?? '',
      subject: json['subject'] as String? ?? '',
      date: json['date'] as String? ?? '',
      startsAt: json['starts_at'] as String?,
      endsAt: json['ends_at'] as String?,
      kind: json['kind'] as String? ?? '',
      seat: json['seat'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$UpcomingAssessmentToJson(_UpcomingAssessment instance) =>
    <String, dynamic>{
      'title': instance.title,
      'subject': instance.subject,
      'date': instance.date,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'kind': instance.kind,
      'seat': instance.seat,
    };
