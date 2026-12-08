// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ops_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OpsSession _$OpsSessionFromJson(Map<String, dynamic> json) => _OpsSession(
  id: (json['id'] as num).toInt(),
  startsAt: json['starts_at'] as String,
  endsAt: json['ends_at'] as String,
  groupName: json['group_name'] as String? ?? '',
  courseName: json['course_name'] as String?,
  kind: json['kind'] as String? ?? '',
  pool: json['pool'] as String? ?? 'regular',
  period: json['period'] as String? ?? '',
  room: json['room'] as String?,
  teacher: json['teacher'] as String?,
  isOnline: json['is_online'] as bool? ?? false,
  marker: json['marker'] as String?,
  yourRole: json['your_role'] as String?,
  state: json['state'] as String? ?? 'unmarked',
  rosterSize: (json['roster_size'] as num?)?.toInt() ?? 0,
  tally:
      (json['tally'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const <String, int>{},
  actualStart: json['actual_start'] as String?,
  actualEnd: json['actual_end'] as String?,
  cancellationReason: json['cancellation_reason'] as String? ?? '',
);

Map<String, dynamic> _$OpsSessionToJson(_OpsSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'group_name': instance.groupName,
      'course_name': instance.courseName,
      'kind': instance.kind,
      'pool': instance.pool,
      'period': instance.period,
      'room': instance.room,
      'teacher': instance.teacher,
      'is_online': instance.isOnline,
      'marker': instance.marker,
      'your_role': instance.yourRole,
      'state': instance.state,
      'roster_size': instance.rosterSize,
      'tally': instance.tally,
      'actual_start': instance.actualStart,
      'actual_end': instance.actualEnd,
      'cancellation_reason': instance.cancellationReason,
    };

_SessionsDay _$SessionsDayFromJson(Map<String, dynamic> json) => _SessionsDay(
  date: json['date'] as String,
  dayStatus: json['day_status'] as String? ?? 'open',
  sessions:
      (json['sessions'] as List<dynamic>?)
          ?.map((e) => OpsSession.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OpsSession>[],
);

Map<String, dynamic> _$SessionsDayToJson(_SessionsDay instance) =>
    <String, dynamic>{
      'date': instance.date,
      'day_status': instance.dayStatus,
      'sessions': instance.sessions.map((e) => e.toJson()).toList(),
    };
