// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_meeting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardMeetings _$WardMeetingsFromJson(Map<String, dynamic> json) =>
    _WardMeetings(
      meetings:
          (json['meetings'] as List<dynamic>?)
              ?.map((e) => WardMeeting.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WardMeeting>[],
    );

Map<String, dynamic> _$WardMeetingsToJson(_WardMeetings instance) =>
    <String, dynamic>{
      'meetings': instance.meetings.map((e) => e.toJson()).toList(),
    };

_WardMeeting _$WardMeetingFromJson(Map<String, dynamic> json) => _WardMeeting(
  id: (json['id'] as num).toInt(),
  kind: json['kind'] as String? ?? '',
  kindLabel: json['kind_label'] as String? ?? '',
  purpose: json['purpose'] as String? ?? '',
  rule: json['rule'] as String? ?? '',
  status: json['status'] as String? ?? '',
  statusLabel: json['status_label'] as String? ?? '',
  scheduledFor: json['scheduled_for'] as String?,
  heldAt: json['held_at'] as String?,
  undertakingRequired: json['undertaking_required'] as bool? ?? false,
  undertakingSigned: json['undertaking_signed'] as bool? ?? false,
  upcoming: json['upcoming'] as bool? ?? false,
);

Map<String, dynamic> _$WardMeetingToJson(_WardMeeting instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'kind_label': instance.kindLabel,
      'purpose': instance.purpose,
      'rule': instance.rule,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'scheduled_for': instance.scheduledFor,
      'held_at': instance.heldAt,
      'undertaking_required': instance.undertakingRequired,
      'undertaking_signed': instance.undertakingSigned,
      'upcoming': instance.upcoming,
    };
