// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_week.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MyClass _$MyClassFromJson(Map<String, dynamic> json) => _MyClass(
  id: (json['id'] as num).toInt(),
  date: json['date'] as String,
  startsAt: json['starts_at'] as String,
  endsAt: json['ends_at'] as String,
  period: json['period'] as String? ?? '',
  section: json['class'] as String? ?? '',
  group: json['group'] as String? ?? '',
  subject: json['subject'] as String? ?? '',
  kind: json['kind'] as String? ?? '',
  room: json['room'] as String?,
  online: json['online'] as bool? ?? false,
  cancelled: json['cancelled'] as bool? ?? false,
  students: (json['students'] as num?)?.toInt() ?? 0,
  substitute: json['substitute'] as bool? ?? false,
);

Map<String, dynamic> _$MyClassToJson(_MyClass instance) => <String, dynamic>{
  'id': instance.id,
  'date': instance.date,
  'starts_at': instance.startsAt,
  'ends_at': instance.endsAt,
  'period': instance.period,
  'class': instance.section,
  'group': instance.group,
  'subject': instance.subject,
  'kind': instance.kind,
  'room': instance.room,
  'online': instance.online,
  'cancelled': instance.cancelled,
  'students': instance.students,
  'substitute': instance.substitute,
};

_MyWeek _$MyWeekFromJson(Map<String, dynamic> json) => _MyWeek(
  weekOf: json['week_of'] as String,
  classes:
      (json['classes'] as List<dynamic>?)
          ?.map((e) => MyClass.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MyClass>[],
);

Map<String, dynamic> _$MyWeekToJson(_MyWeek instance) => <String, dynamic>{
  'week_of': instance.weekOf,
  'classes': instance.classes.map((e) => e.toJson()).toList(),
};
