// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counselling_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionCan _$SessionCanFromJson(Map<String, dynamic> json) => _SessionCan(
  act: json['act'] as bool? ?? false,
  editNotes: json['edit_notes'] as bool? ?? false,
  repeat: json['repeat'] as bool? ?? false,
  share: json['share'] as bool? ?? false,
  commit: json['commit'] as bool? ?? false,
);

Map<String, dynamic> _$SessionCanToJson(_SessionCan instance) =>
    <String, dynamic>{
      'act': instance.act,
      'edit_notes': instance.editNotes,
      'repeat': instance.repeat,
      'share': instance.share,
      'commit': instance.commit,
    };

_SessionLogEntry _$SessionLogEntryFromJson(Map<String, dynamic> json) =>
    _SessionLogEntry(
      action: json['action'] as String? ?? '',
      by: json['by'] as String?,
      at: json['at'] as String?,
    );

Map<String, dynamic> _$SessionLogEntryToJson(_SessionLogEntry instance) =>
    <String, dynamic>{
      'action': instance.action,
      'by': instance.by,
      'at': instance.at,
    };

_Commitment _$CommitmentFromJson(Map<String, dynamic> json) => _Commitment(
  id: (json['id'] as num).toInt(),
  what: json['what'] as String? ?? '',
  dueOn: json['due_on'] as String?,
  consequence: json['consequence'] as String? ?? '',
  status: json['status'] as String? ?? 'awaiting',
  statusLabel: json['status_label'] as String? ?? '',
  answerBy: json['answer_by'] as String?,
  rejectReason: json['reject_reason'] as String? ?? '',
  closeNote: json['close_note'] as String? ?? '',
);

Map<String, dynamic> _$CommitmentToJson(_Commitment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'what': instance.what,
      'due_on': instance.dueOn,
      'consequence': instance.consequence,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'answer_by': instance.answerBy,
      'reject_reason': instance.rejectReason,
      'close_note': instance.closeNote,
    };

_NoteShareRow _$NoteShareRowFromJson(Map<String, dynamic> json) =>
    _NoteShareRow(
      id: (json['id'] as num).toInt(),
      kind: json['kind'] as String? ?? 'person',
      target: json['target'] as String? ?? '',
      active: json['active'] as bool? ?? true,
    );

Map<String, dynamic> _$NoteShareRowToJson(_NoteShareRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'target': instance.target,
      'active': instance.active,
    };

_CounsellingSession _$CounsellingSessionFromJson(Map<String, dynamic> json) =>
    _CounsellingSession(
      id: (json['id'] as num).toInt(),
      student: (json['student'] as num?)?.toInt() ?? 0,
      studentName: json['student_name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
      kind: json['kind'] as String? ?? 'academic',
      kindLabel: json['kind_label'] as String? ?? '',
      status: json['status'] as String? ?? 'proposed',
      statusLabel: json['status_label'] as String? ?? '',
      topic: json['topic'] as String? ?? '',
      scheduledAt: json['scheduled_at'] as String?,
      place: json['place'] as String? ?? '',
      heldOn: json['held_on'] as String?,
      counsellor: json['counsellor'] as String?,
      studentNote: json['student_note'] as String? ?? '',
      privateNote: json['private_note'] as String?,
      privateHidden: json['private_hidden'] as bool? ?? false,
      followUpOn: json['follow_up_on'] as String?,
      cancelReason: json['cancel_reason'] as String? ?? '',
      durationMinutes: (json['duration_minutes'] as num?)?.toInt() ?? 30,
      excuseProblem: json['excuse_problem'] as String?,
      can: json['can'] == null
          ? const SessionCan()
          : SessionCan.fromJson(json['can'] as Map<String, dynamic>),
      editableUntil: json['editable_until'] as String?,
      excusedClasses:
          (json['excused_classes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      log:
          (json['log'] as List<dynamic>?)
              ?.map((e) => SessionLogEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SessionLogEntry>[],
      shares:
          (json['shares'] as List<dynamic>?)
              ?.map((e) => NoteShareRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <NoteShareRow>[],
      commitments:
          (json['commitments'] as List<dynamic>?)
              ?.map((e) => Commitment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Commitment>[],
    );

Map<String, dynamic> _$CounsellingSessionToJson(_CounsellingSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'student_name': instance.studentName,
      'std_id': instance.stdId,
      'kind': instance.kind,
      'kind_label': instance.kindLabel,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'topic': instance.topic,
      'scheduled_at': instance.scheduledAt,
      'place': instance.place,
      'held_on': instance.heldOn,
      'counsellor': instance.counsellor,
      'student_note': instance.studentNote,
      'private_note': instance.privateNote,
      'private_hidden': instance.privateHidden,
      'follow_up_on': instance.followUpOn,
      'cancel_reason': instance.cancelReason,
      'duration_minutes': instance.durationMinutes,
      'excuse_problem': instance.excuseProblem,
      'can': instance.can.toJson(),
      'editable_until': instance.editableUntil,
      'excused_classes': instance.excusedClasses,
      'log': instance.log.map((e) => e.toJson()).toList(),
      'shares': instance.shares.map((e) => e.toJson()).toList(),
      'commitments': instance.commitments.map((e) => e.toJson()).toList(),
    };

_SessionList _$SessionListFromJson(Map<String, dynamic> json) => _SessionList(
  sessions:
      (json['sessions'] as List<dynamic>?)
          ?.map((e) => CounsellingSession.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CounsellingSession>[],
  canLog: json['can_log'] as bool? ?? false,
);

Map<String, dynamic> _$SessionListToJson(_SessionList instance) =>
    <String, dynamic>{
      'sessions': instance.sessions.map((e) => e.toJson()).toList(),
      'can_log': instance.canLog,
    };
