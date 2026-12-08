// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parent_home.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParentHome _$ParentHomeFromJson(Map<String, dynamic> json) => _ParentHome(
  today: WardToday.fromJson(json['today'] as Map<String, dynamic>),
  status: json['status'] == null
      ? const WardStatus()
      : WardStatus.fromJson(json['status'] as Map<String, dynamic>),
  standing: json['standing'] == null
      ? null
      : AttendanceStanding.fromJson(json['standing'] as Map<String, dynamic>),
  steps:
      (json['steps'] as List<dynamic>?)
          ?.map((e) => WardStep.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardStep>[],
  meetings:
      (json['meetings'] as List<dynamic>?)
          ?.map((e) => WardMeeting.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardMeeting>[],
  leave: json['leave'] == null
      ? null
      : StudentLeave.fromJson(json['leave'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ParentHomeToJson(_ParentHome instance) =>
    <String, dynamic>{
      'today': instance.today.toJson(),
      'status': instance.status.toJson(),
      'standing': instance.standing?.toJson(),
      'steps': instance.steps.map((e) => e.toJson()).toList(),
      'meetings': instance.meetings.map((e) => e.toJson()).toList(),
      'leave': instance.leave?.toJson(),
    };
