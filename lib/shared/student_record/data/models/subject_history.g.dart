// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubjectHistory _$SubjectHistoryFromJson(Map<String, dynamic> json) =>
    _SubjectHistory(
      course: (json['course'] as num).toInt(),
      classes:
          (json['classes'] as List<dynamic>?)
              ?.map((e) => SubjectClass.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SubjectClass>[],
      series:
          (json['series'] as List<dynamic>?)
              ?.map((e) => WeekPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WeekPoint>[],
      steps:
          (json['steps'] as List<dynamic>?)
              ?.map((e) => SubjectStep.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SubjectStep>[],
    );

Map<String, dynamic> _$SubjectHistoryToJson(_SubjectHistory instance) =>
    <String, dynamic>{
      'course': instance.course,
      'classes': instance.classes.map((e) => e.toJson()).toList(),
      'series': instance.series.map((e) => e.toJson()).toList(),
      'steps': instance.steps.map((e) => e.toJson()).toList(),
    };

_SubjectClass _$SubjectClassFromJson(Map<String, dynamic> json) =>
    _SubjectClass(
      date: json['date'] as String,
      period: json['period'] as String? ?? '',
      startsAt: json['starts_at'] as String? ?? '',
      kind: json['kind'] as String? ?? '',
      pool: json['pool'] as String? ?? 'regular',
      group: json['group'] as String? ?? '',
      state: json['state'] as String? ?? '',
      counted: json['counted'] as bool? ?? false,
      excusedBy: json['excused_by'] == null
          ? null
          : ExcusedBy.fromJson(json['excused_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubjectClassToJson(_SubjectClass instance) =>
    <String, dynamic>{
      'date': instance.date,
      'period': instance.period,
      'starts_at': instance.startsAt,
      'kind': instance.kind,
      'pool': instance.pool,
      'group': instance.group,
      'state': instance.state,
      'counted': instance.counted,
      'excused_by': instance.excusedBy?.toJson(),
    };

_WeekPoint _$WeekPointFromJson(Map<String, dynamic> json) => _WeekPoint(
  weekOf: json['week_of'] as String,
  percent: (json['percent'] as num).toDouble(),
  delivered: (json['delivered'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$WeekPointToJson(_WeekPoint instance) =>
    <String, dynamic>{
      'week_of': instance.weekOf,
      'percent': instance.percent,
      'delivered': instance.delivered,
    };

_SubjectStep _$SubjectStepFromJson(Map<String, dynamic> json) => _SubjectStep(
  type: json['type'] as String? ?? 'ladder',
  kindLabel: json['kind_label'] as String? ?? '',
  level: (json['level'] as num?)?.toInt() ?? 0,
  on: json['on'] as String?,
  action: json['action'] as String? ?? '',
  status: json['status'] as String?,
  rule: json['rule'] as String? ?? '',
  emails:
      (json['emails'] as List<dynamic>?)
          ?.map((e) => StepNotice.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StepNotice>[],
);

Map<String, dynamic> _$SubjectStepToJson(_SubjectStep instance) =>
    <String, dynamic>{
      'type': instance.type,
      'kind_label': instance.kindLabel,
      'level': instance.level,
      'on': instance.on,
      'action': instance.action,
      'status': instance.status,
      'rule': instance.rule,
      'emails': instance.emails.map((e) => e.toJson()).toList(),
    };

_StepNotice _$StepNoticeFromJson(Map<String, dynamic> json) => _StepNotice(
  audience: json['audience'] as String? ?? 'student',
  recipientName: json['recipient_name'] as String? ?? '',
  subject: json['subject'] as String? ?? '',
  body: json['body'] as String? ?? '',
  status: json['status'] as String? ?? '',
  sentAt: json['sent_at'] as String?,
);

Map<String, dynamic> _$StepNoticeToJson(_StepNotice instance) =>
    <String, dynamic>{
      'audience': instance.audience,
      'recipient_name': instance.recipientName,
      'subject': instance.subject,
      'body': instance.body,
      'status': instance.status,
      'sent_at': instance.sentAt,
    };
