// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_hr.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GateDay _$GateDayFromJson(Map<String, dynamic> json) => _GateDay(
  date: json['date'] as String,
  status: json['status'] as String? ?? 'present',
  statusLabel: json['status_label'] as String? ?? '',
  timeInAt: json['time_in_at'] as String?,
  timeOutAt: json['time_out_at'] as String?,
  lateMinutes: (json['late_minutes'] as num?)?.toInt(),
  missingCheckout: json['missing_checkout'] as bool? ?? false,
);

Map<String, dynamic> _$GateDayToJson(_GateDay instance) => <String, dynamic>{
  'date': instance.date,
  'status': instance.status,
  'status_label': instance.statusLabel,
  'time_in_at': instance.timeInAt,
  'time_out_at': instance.timeOutAt,
  'late_minutes': instance.lateMinutes,
  'missing_checkout': instance.missingCheckout,
};

_HrMeeting _$HrMeetingFromJson(Map<String, dynamic> json) => _HrMeeting(
  id: (json['id'] as num).toInt(),
  kind: json['kind'] as String? ?? 'general',
  kindLabel: json['kind_label'] as String? ?? '',
  purpose: json['purpose'] as String? ?? '',
  scheduledAt: json['scheduled_at'] as String?,
  durationMinutes: (json['duration_minutes'] as num?)?.toInt() ?? 30,
  place: json['place'] as String? ?? '',
  participantNote: json['participant_note'] as String? ?? '',
  myRole: json['my_role'] as String?,
);

Map<String, dynamic> _$HrMeetingToJson(_HrMeeting instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'kind_label': instance.kindLabel,
      'purpose': instance.purpose,
      'scheduled_at': instance.scheduledAt,
      'duration_minutes': instance.durationMinutes,
      'place': instance.place,
      'participant_note': instance.participantNote,
      'my_role': instance.myRole,
    };

_HrNotice _$HrNoticeFromJson(Map<String, dynamic> json) => _HrNotice(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String? ?? '',
  body: json['body'] as String? ?? '',
  sentAt: json['sent_at'] as String?,
  read: json['read'] as bool? ?? false,
);

Map<String, dynamic> _$HrNoticeToJson(_HrNotice instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'body': instance.body,
  'sent_at': instance.sentAt,
  'read': instance.read,
};

_MyHr _$MyHrFromJson(Map<String, dynamic> json) => _MyHr(
  employee: json['employee'] as bool? ?? false,
  from: json['from'] as String? ?? '',
  to: json['to'] as String? ?? '',
  missingCheckouts: (json['missing_checkouts'] as num?)?.toInt() ?? 0,
  days:
      (json['days'] as List<dynamic>?)
          ?.map((e) => GateDay.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <GateDay>[],
  meetings:
      (json['meetings'] as List<dynamic>?)
          ?.map((e) => HrMeeting.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <HrMeeting>[],
  notices:
      (json['notices'] as List<dynamic>?)
          ?.map((e) => HrNotice.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <HrNotice>[],
);

Map<String, dynamic> _$MyHrToJson(_MyHr instance) => <String, dynamic>{
  'employee': instance.employee,
  'from': instance.from,
  'to': instance.to,
  'missing_checkouts': instance.missingCheckouts,
  'days': instance.days.map((e) => e.toJson()).toList(),
  'meetings': instance.meetings.map((e) => e.toJson()).toList(),
  'notices': instance.notices.map((e) => e.toJson()).toList(),
};
