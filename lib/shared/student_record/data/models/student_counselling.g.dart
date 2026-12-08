// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_counselling.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentCounselling _$StudentCounsellingFromJson(
  Map<String, dynamic> json,
) => _StudentCounselling(
  counsellor: json['counsellor'] as String?,
  upcoming:
      (json['upcoming'] as List<dynamic>?)
          ?.map((e) => CounsellingMeeting.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CounsellingMeeting>[],
  past:
      (json['past'] as List<dynamic>?)
          ?.map((e) => CounsellingMeeting.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CounsellingMeeting>[],
  commitments:
      (json['commitments'] as List<dynamic>?)
          ?.map((e) => Commitment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Commitment>[],
);

Map<String, dynamic> _$StudentCounsellingToJson(_StudentCounselling instance) =>
    <String, dynamic>{
      'counsellor': instance.counsellor,
      'upcoming': instance.upcoming.map((e) => e.toJson()).toList(),
      'past': instance.past.map((e) => e.toJson()).toList(),
      'commitments': instance.commitments.map((e) => e.toJson()).toList(),
    };

_CounsellingMeeting _$CounsellingMeetingFromJson(Map<String, dynamic> json) =>
    _CounsellingMeeting(
      id: (json['id'] as num).toInt(),
      sessionType: json['session_type'] as String? ?? '',
      typeLabel: json['type_label'] as String? ?? '',
      status: json['status'] as String? ?? '',
      statusLabel: json['status_label'] as String? ?? '',
      topic: json['topic'] as String? ?? '',
      scheduledAt: json['scheduled_at'] as String?,
      place: json['place'] as String? ?? '',
      heldOn: json['held_on'] as String?,
      counsellor: json['counsellor'] as String?,
      studentNote: json['student_note'] as String? ?? '',
    );

Map<String, dynamic> _$CounsellingMeetingToJson(_CounsellingMeeting instance) =>
    <String, dynamic>{
      'id': instance.id,
      'session_type': instance.sessionType,
      'type_label': instance.typeLabel,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'topic': instance.topic,
      'scheduled_at': instance.scheduledAt,
      'place': instance.place,
      'held_on': instance.heldOn,
      'counsellor': instance.counsellor,
      'student_note': instance.studentNote,
    };

_Commitment _$CommitmentFromJson(Map<String, dynamic> json) => _Commitment(
  id: (json['id'] as num).toInt(),
  session: (json['session'] as num?)?.toInt(),
  what: json['what'] as String? ?? '',
  dueOn: json['due_on'] as String?,
  consequence: json['consequence'] as String? ?? '',
  status:
      $enumDecodeNullable(
        _$CommitmentStatusEnumMap,
        json['status'],
        unknownValue: CommitmentStatus.unknown,
      ) ??
      CommitmentStatus.awaiting,
  statusLabel: json['status_label'] as String? ?? '',
  answerBy: json['answer_by'] as String?,
  respondedAt: json['responded_at'] as String?,
  rejectReason: json['reject_reason'] as String? ?? '',
  closedAt: json['closed_at'] as String?,
  closeNote: json['close_note'] as String? ?? '',
  revises: (json['revises'] as num?)?.toInt(),
  sessionInfo: json['session_info'] == null
      ? null
      : CommitmentSession.fromJson(
          json['session_info'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$CommitmentToJson(_Commitment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'session': instance.session,
      'what': instance.what,
      'due_on': instance.dueOn,
      'consequence': instance.consequence,
      'status': _$CommitmentStatusEnumMap[instance.status]!,
      'status_label': instance.statusLabel,
      'answer_by': instance.answerBy,
      'responded_at': instance.respondedAt,
      'reject_reason': instance.rejectReason,
      'closed_at': instance.closedAt,
      'close_note': instance.closeNote,
      'revises': instance.revises,
      'session_info': instance.sessionInfo?.toJson(),
    };

const _$CommitmentStatusEnumMap = {
  CommitmentStatus.awaiting: 'awaiting',
  CommitmentStatus.accepted: 'accepted',
  CommitmentStatus.rejected: 'rejected',
  CommitmentStatus.notAnswered: 'not_answered',
  CommitmentStatus.kept: 'kept',
  CommitmentStatus.broken: 'broken',
  CommitmentStatus.dropped: 'dropped',
  CommitmentStatus.unknown: 'unknown',
};

_CommitmentSession _$CommitmentSessionFromJson(Map<String, dynamic> json) =>
    _CommitmentSession(
      sessionType: json['session_type'] as String? ?? '',
      typeLabel: json['type_label'] as String? ?? '',
      topic: json['topic'] as String? ?? '',
      heldOn: json['held_on'] as String?,
      scheduledAt: json['scheduled_at'] as String?,
    );

Map<String, dynamic> _$CommitmentSessionToJson(_CommitmentSession instance) =>
    <String, dynamic>{
      'session_type': instance.sessionType,
      'type_label': instance.typeLabel,
      'topic': instance.topic,
      'held_on': instance.heldOn,
      'scheduled_at': instance.scheduledAt,
    };
