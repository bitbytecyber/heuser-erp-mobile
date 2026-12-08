// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_peer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentPeer _$StudentPeerFromJson(Map<String, dynamic> json) => _StudentPeer(
  approvals:
      (json['approvals'] as List<dynamic>?)
          ?.map((e) => TutorApprovalRow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TutorApprovalRow>[],
  canApply:
      (json['can_apply'] as List<dynamic>?)
          ?.map((e) => NamedRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <NamedRef>[],
  blocks:
      (json['blocks'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  toJoin:
      (json['to_join'] as List<dynamic>?)
          ?.map((e) => PeerClassRow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PeerClassRow>[],
  teaching:
      (json['teaching'] as List<dynamic>?)
          ?.map((e) => PeerClassRow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PeerClassRow>[],
  periods:
      (json['periods'] as List<dynamic>?)
          ?.map((e) => PeriodOption.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PeriodOption>[],
  rooms:
      (json['rooms'] as List<dynamic>?)
          ?.map((e) => RoomOption.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <RoomOption>[],
  lastDay: json['last_day'] as String?,
);

Map<String, dynamic> _$StudentPeerToJson(_StudentPeer instance) =>
    <String, dynamic>{
      'approvals': instance.approvals.map((e) => e.toJson()).toList(),
      'can_apply': instance.canApply.map((e) => e.toJson()).toList(),
      'blocks': instance.blocks,
      'to_join': instance.toJoin.map((e) => e.toJson()).toList(),
      'teaching': instance.teaching.map((e) => e.toJson()).toList(),
      'periods': instance.periods.map((e) => e.toJson()).toList(),
      'rooms': instance.rooms.map((e) => e.toJson()).toList(),
      'last_day': instance.lastDay,
    };

_TutorApprovalRow _$TutorApprovalRowFromJson(Map<String, dynamic> json) =>
    _TutorApprovalRow(
      id: (json['id'] as num).toInt(),
      course: (json['course'] as num?)?.toInt() ?? 0,
      subject: json['subject'] as String? ?? '',
      route: json['route'] as String? ?? '',
      status:
          $enumDecodeNullable(
            _$ApprovalStatusEnumMap,
            json['status'],
            unknownValue: ApprovalStatus.unknown,
          ) ??
          ApprovalStatus.applied,
      statusLabel: json['status_label'] as String? ?? '',
      note: json['note'] as String? ?? '',
      decisionNote: json['decision_note'] as String? ?? '',
      endReason: json['end_reason'] as String? ?? '',
    );

Map<String, dynamic> _$TutorApprovalRowToJson(_TutorApprovalRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'course': instance.course,
      'subject': instance.subject,
      'route': instance.route,
      'status': _$ApprovalStatusEnumMap[instance.status]!,
      'status_label': instance.statusLabel,
      'note': instance.note,
      'decision_note': instance.decisionNote,
      'end_reason': instance.endReason,
    };

const _$ApprovalStatusEnumMap = {
  ApprovalStatus.applied: 'applied',
  ApprovalStatus.offered: 'offered',
  ApprovalStatus.approved: 'approved',
  ApprovalStatus.rejected: 'rejected',
  ApprovalStatus.declined: 'declined',
  ApprovalStatus.withdrawn: 'withdrawn',
  ApprovalStatus.revoked: 'revoked',
  ApprovalStatus.stoodDown: 'stood_down',
  ApprovalStatus.unknown: 'unknown',
};

_PeerClassRow _$PeerClassRowFromJson(Map<String, dynamic> json) =>
    _PeerClassRow(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      subject: json['subject'] as String? ?? '',
      tutor: json['tutor'] as String? ?? '',
      approval: (json['approval'] as num?)?.toInt() ?? 0,
      room: json['room'] as String? ?? '',
      roomId: (json['room_id'] as num?)?.toInt(),
      startsAt: json['starts_at'] as String? ?? '',
      endsAt: json['ends_at'] as String? ?? '',
      weekday: (json['weekday'] as num?)?.toInt() ?? 0,
      startsOn: json['starts_on'] as String?,
      until: json['until'] as String?,
      series: json['series'] as bool? ?? false,
      capacity: (json['capacity'] as num?)?.toInt() ?? 0,
      joined: (json['joined'] as num?)?.toInt() ?? 0,
      cancelled: json['cancelled'] as bool? ?? false,
      cancelReason: json['cancel_reason'] as String? ?? '',
      next: json['next'] == null
          ? null
          : PeerSessionRow.fromJson(json['next'] as Map<String, dynamic>),
      upcoming:
          (json['upcoming'] as List<dynamic>?)
              ?.map((e) => PeerSessionRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PeerSessionRow>[],
      cancelledSessions:
          (json['cancelled_sessions'] as List<dynamic>?)
              ?.map((e) => PeerSessionRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PeerSessionRow>[],
      roster: (json['roster'] as List<dynamic>?)
          ?.map((e) => RosterRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      isJoined: json['is_joined'] as bool? ?? false,
    );

Map<String, dynamic> _$PeerClassRowToJson(_PeerClassRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subject': instance.subject,
      'tutor': instance.tutor,
      'approval': instance.approval,
      'room': instance.room,
      'room_id': instance.roomId,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'weekday': instance.weekday,
      'starts_on': instance.startsOn,
      'until': instance.until,
      'series': instance.series,
      'capacity': instance.capacity,
      'joined': instance.joined,
      'cancelled': instance.cancelled,
      'cancel_reason': instance.cancelReason,
      'next': instance.next?.toJson(),
      'upcoming': instance.upcoming.map((e) => e.toJson()).toList(),
      'cancelled_sessions': instance.cancelledSessions
          .map((e) => e.toJson())
          .toList(),
      'roster': instance.roster?.map((e) => e.toJson()).toList(),
      'is_joined': instance.isJoined,
    };

_PeerSessionRow _$PeerSessionRowFromJson(Map<String, dynamic> json) =>
    _PeerSessionRow(
      id: (json['id'] as num).toInt(),
      date: json['date'] as String,
      startsAt: json['starts_at'] as String? ?? '',
      endsAt: json['ends_at'] as String? ?? '',
      room: json['room'] as String?,
      cancelled: json['cancelled'] as bool? ?? false,
      cancelNote: json['cancel_note'] as String? ?? '',
    );

Map<String, dynamic> _$PeerSessionRowToJson(_PeerSessionRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'room': instance.room,
      'cancelled': instance.cancelled,
      'cancel_note': instance.cancelNote,
    };

_RosterRow _$RosterRowFromJson(Map<String, dynamic> json) => _RosterRow(
  student: (json['student'] as num).toInt(),
  name: json['name'] as String? ?? '',
  joinedOn: json['joined_on'] as String?,
);

Map<String, dynamic> _$RosterRowToJson(_RosterRow instance) =>
    <String, dynamic>{
      'student': instance.student,
      'name': instance.name,
      'joined_on': instance.joinedOn,
    };

_PeriodOption _$PeriodOptionFromJson(Map<String, dynamic> json) =>
    _PeriodOption(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      startsAt: json['starts_at'] as String? ?? '',
      endsAt: json['ends_at'] as String? ?? '',
    );

Map<String, dynamic> _$PeriodOptionToJson(_PeriodOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
    };

_RoomOption _$RoomOptionFromJson(Map<String, dynamic> json) => _RoomOption(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
  capacity: (json['capacity'] as num?)?.toInt(),
);

Map<String, dynamic> _$RoomOptionToJson(_RoomOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'capacity': instance.capacity,
    };

_PeerCheck _$PeerCheckFromJson(Map<String, dynamic> json) => _PeerCheck(
  blocks:
      (json['blocks'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  warnings:
      (json['warnings'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$PeerCheckToJson(_PeerCheck instance) =>
    <String, dynamic>{'blocks': instance.blocks, 'warnings': instance.warnings};
