// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counselling_lists.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PortalFreeze _$PortalFreezeFromJson(Map<String, dynamic> json) =>
    _PortalFreeze(
      id: (json['id'] as num).toInt(),
      student: (json['student'] as num?)?.toInt() ?? 0,
      studentName: json['student_name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
      reason: json['reason'] as String? ?? '',
      frozenBy: json['frozen_by'] as String?,
      since: json['since'] as String?,
      reviewOn: json['review_on'] as String?,
      liftedAt: json['lifted_at'] as String?,
      liftedBy: json['lifted_by'] as String?,
      liftNote: json['lift_note'] as String? ?? '',
    );

Map<String, dynamic> _$PortalFreezeToJson(_PortalFreeze instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'student_name': instance.studentName,
      'std_id': instance.stdId,
      'reason': instance.reason,
      'frozen_by': instance.frozenBy,
      'since': instance.since,
      'review_on': instance.reviewOn,
      'lifted_at': instance.liftedAt,
      'lifted_by': instance.liftedBy,
      'lift_note': instance.liftNote,
    };

_FreezeList _$FreezeListFromJson(Map<String, dynamic> json) => _FreezeList(
  freezes:
      (json['freezes'] as List<dynamic>?)
          ?.map((e) => PortalFreeze.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PortalFreeze>[],
);

Map<String, dynamic> _$FreezeListToJson(_FreezeList instance) =>
    <String, dynamic>{
      'freezes': instance.freezes.map((e) => e.toJson()).toList(),
    };

_Recommendation _$RecommendationFromJson(Map<String, dynamic> json) =>
    _Recommendation(
      id: (json['id'] as num).toInt(),
      student: (json['student'] as num?)?.toInt() ?? 0,
      studentName: json['student_name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
      wants: json['wants'] as String? ?? 'probation',
      wantsLabel: json['wants_label'] as String? ?? '',
      reason: json['reason'] as String? ?? '',
      by: json['by'] as String?,
      at: json['at'] as String?,
      outcome: json['outcome'] as String? ?? 'open',
      outcomeLabel: json['outcome_label'] as String? ?? '',
      declineNote: json['decline_note'] as String? ?? '',
      decidedBy: json['decided_by'] as String?,
      decidedAt: json['decided_at'] as String?,
    );

Map<String, dynamic> _$RecommendationToJson(_Recommendation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'student_name': instance.studentName,
      'std_id': instance.stdId,
      'wants': instance.wants,
      'wants_label': instance.wantsLabel,
      'reason': instance.reason,
      'by': instance.by,
      'at': instance.at,
      'outcome': instance.outcome,
      'outcome_label': instance.outcomeLabel,
      'decline_note': instance.declineNote,
      'decided_by': instance.decidedBy,
      'decided_at': instance.decidedAt,
    };

_RecommendationList _$RecommendationListFromJson(Map<String, dynamic> json) =>
    _RecommendationList(
      canDecide: json['can_decide'] as bool? ?? false,
      recommendations:
          (json['recommendations'] as List<dynamic>?)
              ?.map((e) => Recommendation.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Recommendation>[],
    );

Map<String, dynamic> _$RecommendationListToJson(
  _RecommendationList instance,
) => <String, dynamic>{
  'can_decide': instance.canDecide,
  'recommendations': instance.recommendations.map((e) => e.toJson()).toList(),
};

_SharedNote _$SharedNoteFromJson(Map<String, dynamic> json) => _SharedNote(
  id: (json['id'] as num).toInt(),
  student: (json['student'] as num?)?.toInt() ?? 0,
  studentName: json['student_name'] as String? ?? '',
  stdId: json['std_id'] as String? ?? '',
  kindLabel: json['kind_label'] as String? ?? '',
  topic: json['topic'] as String? ?? '',
  heldOn: json['held_on'] as String?,
  counsellor: json['counsellor'] as String?,
  privateNote: json['private_note'] as String? ?? '',
  studentNote: json['student_note'] as String? ?? '',
);

Map<String, dynamic> _$SharedNoteToJson(_SharedNote instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'student_name': instance.studentName,
      'std_id': instance.stdId,
      'kind_label': instance.kindLabel,
      'topic': instance.topic,
      'held_on': instance.heldOn,
      'counsellor': instance.counsellor,
      'private_note': instance.privateNote,
      'student_note': instance.studentNote,
    };

_SharedNotes _$SharedNotesFromJson(Map<String, dynamic> json) => _SharedNotes(
  sessions:
      (json['sessions'] as List<dynamic>?)
          ?.map((e) => SharedNote.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SharedNote>[],
);

Map<String, dynamic> _$SharedNotesToJson(_SharedNotes instance) =>
    <String, dynamic>{
      'sessions': instance.sessions.map((e) => e.toJson()).toList(),
    };

_ShareTarget _$ShareTargetFromJson(Map<String, dynamic> json) => _ShareTarget(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
  roles:
      (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$ShareTargetToJson(_ShareTarget instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'roles': instance.roles,
    };

_ShareOptions _$ShareOptionsFromJson(Map<String, dynamic> json) =>
    _ShareOptions(
      departments:
          (json['departments'] as List<dynamic>?)
              ?.map((e) => ShareTarget.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ShareTarget>[],
      staff:
          (json['staff'] as List<dynamic>?)
              ?.map((e) => ShareTarget.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ShareTarget>[],
    );

Map<String, dynamic> _$ShareOptionsToJson(_ShareOptions instance) =>
    <String, dynamic>{
      'departments': instance.departments.map((e) => e.toJson()).toList(),
      'staff': instance.staff.map((e) => e.toJson()).toList(),
    };
