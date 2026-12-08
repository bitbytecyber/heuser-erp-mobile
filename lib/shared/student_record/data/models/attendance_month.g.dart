// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_month.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceMonth _$AttendanceMonthFromJson(Map<String, dynamic> json) =>
    _AttendanceMonth(
      month: json['month'] as String,
      days:
          (json['days'] as List<dynamic>?)
              ?.map((e) => CalendarDay.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CalendarDay>[],
      counts:
          (json['counts'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
    );

Map<String, dynamic> _$AttendanceMonthToJson(_AttendanceMonth instance) =>
    <String, dynamic>{
      'month': instance.month,
      'days': instance.days.map((e) => e.toJson()).toList(),
      'counts': instance.counts,
    };

_CalendarDay _$CalendarDayFromJson(Map<String, dynamic> json) => _CalendarDay(
  date: json['date'] as String,
  working: json['working'] as bool? ?? false,
  holiday: json['holiday'] as bool? ?? false,
  closed: json['closed'] as bool? ?? false,
  worst: json['worst'] as String?,
  classes:
      (json['classes'] as List<dynamic>?)
          ?.map((e) => MarkedClass.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MarkedClass>[],
);

Map<String, dynamic> _$CalendarDayToJson(_CalendarDay instance) =>
    <String, dynamic>{
      'date': instance.date,
      'working': instance.working,
      'holiday': instance.holiday,
      'closed': instance.closed,
      'worst': instance.worst,
      'classes': instance.classes.map((e) => e.toJson()).toList(),
    };

_MarkedClass _$MarkedClassFromJson(Map<String, dynamic> json) => _MarkedClass(
  period: json['period'] as String? ?? '',
  startsAt: json['starts_at'] as String? ?? '',
  endsAt: json['ends_at'] as String?,
  subject: json['subject'] as String? ?? '',
  course: (json['course'] as num?)?.toInt(),
  group: json['group'] as String? ?? '',
  kind: json['kind'] as String? ?? '',
  pool: json['pool'] as String? ?? 'regular',
  state: json['state'] as String? ?? '',
  peerLearning: json['peer_learning'] as bool? ?? false,
  crp: json['crp'] as bool? ?? false,
  excusedBy: json['excused_by'] == null
      ? null
      : ExcusedBy.fromJson(json['excused_by'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MarkedClassToJson(_MarkedClass instance) =>
    <String, dynamic>{
      'period': instance.period,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'subject': instance.subject,
      'course': instance.course,
      'group': instance.group,
      'kind': instance.kind,
      'pool': instance.pool,
      'state': instance.state,
      'peer_learning': instance.peerLearning,
      'crp': instance.crp,
      'excused_by': instance.excusedBy?.toJson(),
    };

_ExcusedBy _$ExcusedByFromJson(Map<String, dynamic> json) => _ExcusedBy(
  kind: json['kind'] as String,
  department: json['department'] as String?,
  reason: json['reason'] as String?,
  offCampus: json['off_campus'] as bool? ?? false,
  leave: (json['leave'] as num?)?.toInt(),
  startDate: json['start_date'] as String?,
  endDate: json['end_date'] as String?,
  label: json['label'] as String?,
);

Map<String, dynamic> _$ExcusedByToJson(_ExcusedBy instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'department': instance.department,
      'reason': instance.reason,
      'off_campus': instance.offCampus,
      'leave': instance.leave,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'label': instance.label,
    };
