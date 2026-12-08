// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'peer_overview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PeerFacts _$PeerFactsFromJson(Map<String, dynamic> json) => _PeerFacts(
  band: json['band'] as String?,
  average: (json['average'] as num?)?.toDouble(),
  attendance: (json['attendance'] as num?)?.toDouble(),
  blocks:
      (json['blocks'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$PeerFactsToJson(_PeerFacts instance) =>
    <String, dynamic>{
      'band': instance.band,
      'average': instance.average,
      'attendance': instance.attendance,
      'blocks': instance.blocks,
    };

_PeerApproval _$PeerApprovalFromJson(Map<String, dynamic> json) =>
    _PeerApproval(
      id: (json['id'] as num).toInt(),
      student: (json['student'] as num).toInt(),
      studentName: json['student_name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
      subject: json['subject'] as String? ?? '',
      route: json['route'] as String? ?? '',
      routeLabel: json['route_label'] as String? ?? '',
      status: json['status'] as String? ?? '',
      statusLabel: json['status_label'] as String? ?? '',
      note: json['note'] as String? ?? '',
      raisedBy: json['raised_by'] as String?,
      decidedBy: json['decided_by'] as String?,
      decisionNote: json['decision_note'] as String? ?? '',
      endReason: json['end_reason'] as String? ?? '',
      noShows: (json['no_shows'] as num?)?.toInt() ?? 0,
      sessionsThisWeek: (json['sessions_this_week'] as num?)?.toInt(),
      canDecide: json['can_decide'] as bool? ?? false,
      facts: json['facts'] == null
          ? null
          : PeerFacts.fromJson(json['facts'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PeerApprovalToJson(_PeerApproval instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'student_name': instance.studentName,
      'std_id': instance.stdId,
      'subject': instance.subject,
      'route': instance.route,
      'route_label': instance.routeLabel,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'note': instance.note,
      'raised_by': instance.raisedBy,
      'decided_by': instance.decidedBy,
      'decision_note': instance.decisionNote,
      'end_reason': instance.endReason,
      'no_shows': instance.noShows,
      'sessions_this_week': instance.sessionsThisWeek,
      'can_decide': instance.canDecide,
      'facts': instance.facts?.toJson(),
    };

_PeerSession _$PeerSessionFromJson(Map<String, dynamic> json) => _PeerSession(
  id: (json['id'] as num).toInt(),
  date: json['date'] as String? ?? '',
  startsAt: json['starts_at'] as String? ?? '',
  endsAt: json['ends_at'] as String? ?? '',
  room: json['room'] as String?,
  cancelled: json['cancelled'] as bool? ?? false,
  noShow: json['no_show'] as bool? ?? false,
);

Map<String, dynamic> _$PeerSessionToJson(_PeerSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'room': instance.room,
      'cancelled': instance.cancelled,
      'no_show': instance.noShow,
    };

_PeerClass _$PeerClassFromJson(Map<String, dynamic> json) => _PeerClass(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String? ?? '',
  subject: json['subject'] as String? ?? '',
  tutor: json['tutor'] as String? ?? '',
  room: json['room'] as String?,
  startsAt: json['starts_at'] as String? ?? '',
  endsAt: json['ends_at'] as String? ?? '',
  weekday: (json['weekday'] as num?)?.toInt() ?? 0,
  series: json['series'] as bool? ?? false,
  capacity: (json['capacity'] as num?)?.toInt() ?? 0,
  joined: (json['joined'] as num?)?.toInt() ?? 0,
  next: json['next'] == null
      ? null
      : PeerSession.fromJson(json['next'] as Map<String, dynamic>),
  canCancel: json['can_cancel'] as bool? ?? false,
  today:
      (json['today'] as List<dynamic>?)
          ?.map((e) => PeerSession.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PeerSession>[],
);

Map<String, dynamic> _$PeerClassToJson(_PeerClass instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subject': instance.subject,
      'tutor': instance.tutor,
      'room': instance.room,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'weekday': instance.weekday,
      'series': instance.series,
      'capacity': instance.capacity,
      'joined': instance.joined,
      'next': instance.next?.toJson(),
      'can_cancel': instance.canCancel,
      'today': instance.today.map((e) => e.toJson()).toList(),
    };

_PeerOverview _$PeerOverviewFromJson(Map<String, dynamic> json) =>
    _PeerOverview(
      waiting:
          (json['waiting'] as List<dynamic>?)
              ?.map((e) => PeerApproval.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PeerApproval>[],
      tutors:
          (json['tutors'] as List<dynamic>?)
              ?.map((e) => PeerApproval.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PeerApproval>[],
      ended:
          (json['ended'] as List<dynamic>?)
              ?.map((e) => PeerApproval.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PeerApproval>[],
      classes:
          (json['classes'] as List<dynamic>?)
              ?.map((e) => PeerClass.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PeerClass>[],
    );

Map<String, dynamic> _$PeerOverviewToJson(_PeerOverview instance) =>
    <String, dynamic>{
      'waiting': instance.waiting.map((e) => e.toJson()).toList(),
      'tutors': instance.tutors.map((e) => e.toJson()).toList(),
      'ended': instance.ended.map((e) => e.toJson()).toList(),
      'classes': instance.classes.map((e) => e.toJson()).toList(),
    };
