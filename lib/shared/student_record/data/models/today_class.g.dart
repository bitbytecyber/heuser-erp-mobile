// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_class.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TodayClass _$TodayClassFromJson(Map<String, dynamic> json) => _TodayClass(
  date: json['date'] as String,
  startsAt: json['starts_at'] as String,
  endsAt: json['ends_at'] as String,
  subject: json['subject'] as String? ?? '',
  period: json['period'] as String?,
  group: json['group'] as String?,
  pool: json['pool'] as String?,
  room: json['room'] as String?,
  teacher: json['teacher'] as String?,
  kind: json['kind'] as String?,
  cancelled: json['cancelled'] as bool? ?? false,
  online: json['online'] as bool? ?? false,
  extra: json['extra'] as bool? ?? false,
  changed: json['changed'] as bool? ?? false,
  crp: json['crp'],
  peerLearning: json['peer_learning'],
  guidedStudy: json['guided_study'] as bool? ?? false,
  sessionId: (json['session_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$TodayClassToJson(_TodayClass instance) =>
    <String, dynamic>{
      'date': instance.date,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'subject': instance.subject,
      'period': instance.period,
      'group': instance.group,
      'pool': instance.pool,
      'room': instance.room,
      'teacher': instance.teacher,
      'kind': instance.kind,
      'cancelled': instance.cancelled,
      'online': instance.online,
      'extra': instance.extra,
      'changed': instance.changed,
      'crp': instance.crp,
      'peer_learning': instance.peerLearning,
      'guided_study': instance.guidedStudy,
      'session_id': instance.sessionId,
    };
