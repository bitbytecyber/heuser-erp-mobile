// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChangeAppeal _$ChangeAppealFromJson(Map<String, dynamic> json) =>
    _ChangeAppeal(
      filedAt: json['filed_at'] as String?,
      outcome: json['outcome'] as String? ?? '',
      outcomeLabel: json['outcome_label'] as String? ?? '',
    );

Map<String, dynamic> _$ChangeAppealToJson(_ChangeAppeal instance) =>
    <String, dynamic>{
      'filed_at': instance.filedAt,
      'outcome': instance.outcome,
      'outcome_label': instance.outcomeLabel,
    };

_ChangeRequest _$ChangeRequestFromJson(Map<String, dynamic> json) =>
    _ChangeRequest(
      id: (json['id'] as num).toInt(),
      student: (json['student'] as num).toInt(),
      studentName: json['student_name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
      category: json['category'] as String? ?? '',
      categoryLabel: json['category_label'] as String? ?? '',
      what: json['what'] as String? ?? '',
      reason: json['reason'] as String? ?? '',
      raisedBy: json['raised_by'] as String? ?? '',
      submittedAt: json['submitted_at'] as String?,
      late: json['late'] as bool? ?? false,
      stage: json['stage'] as String? ?? '',
      stageLabel: json['stage_label'] as String? ?? '',
      outcome: json['outcome'] as String? ?? '',
      outcomeLabel: json['outcome_label'] as String? ?? '',
      rule: json['rule'] as String? ?? '',
      effectiveOn: json['effective_on'] as String?,
      issuedAt: json['issued_at'] as String?,
      placedGroup: json['placed_group'] as String?,
      fromGroup: json['from_group'] as String?,
      toGroup: json['to_group'] as String?,
      subject: json['subject'] as String?,
      withdrawnAt: json['withdrawn_at'] as String?,
      gate1Due: json['gate1_due'] as String?,
      appeal: json['appeal'] == null
          ? null
          : ChangeAppeal.fromJson(json['appeal'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChangeRequestToJson(_ChangeRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'student_name': instance.studentName,
      'std_id': instance.stdId,
      'category': instance.category,
      'category_label': instance.categoryLabel,
      'what': instance.what,
      'reason': instance.reason,
      'raised_by': instance.raisedBy,
      'submitted_at': instance.submittedAt,
      'late': instance.late,
      'stage': instance.stage,
      'stage_label': instance.stageLabel,
      'outcome': instance.outcome,
      'outcome_label': instance.outcomeLabel,
      'rule': instance.rule,
      'effective_on': instance.effectiveOn,
      'issued_at': instance.issuedAt,
      'placed_group': instance.placedGroup,
      'from_group': instance.fromGroup,
      'to_group': instance.toGroup,
      'subject': instance.subject,
      'withdrawn_at': instance.withdrawnAt,
      'gate1_due': instance.gate1Due,
      'appeal': instance.appeal?.toJson(),
    };

_ChangeList _$ChangeListFromJson(Map<String, dynamic> json) => _ChangeList(
  requests:
      (json['requests'] as List<dynamic>?)
          ?.map((e) => ChangeRequest.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ChangeRequest>[],
);

Map<String, dynamic> _$ChangeListToJson(_ChangeList instance) =>
    <String, dynamic>{
      'requests': instance.requests.map((e) => e.toJson()).toList(),
    };

_ChangeSection _$ChangeSectionFromJson(Map<String, dynamic> json) =>
    _ChangeSection(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$ChangeSectionToJson(_ChangeSection instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_HeldSubject _$HeldSubjectFromJson(Map<String, dynamic> json) => _HeldSubject(
  course: (json['course'] as num).toInt(),
  name: json['name'] as String? ?? '',
  section: json['section'] as String?,
  sections:
      (json['sections'] as List<dynamic>?)
          ?.map((e) => ChangeSection.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ChangeSection>[],
);

Map<String, dynamic> _$HeldSubjectToJson(_HeldSubject instance) =>
    <String, dynamic>{
      'course': instance.course,
      'name': instance.name,
      'section': instance.section,
      'sections': instance.sections.map((e) => e.toJson()).toList(),
    };

_RaiseOptions _$RaiseOptionsFromJson(Map<String, dynamic> json) =>
    _RaiseOptions(
      enrolled: json['enrolled'] as bool? ?? false,
      program: json['program'] as String? ?? '',
      count: (json['count'] as num?)?.toInt() ?? 0,
      held:
          (json['held'] as List<dynamic>?)
              ?.map((e) => HeldSubject.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HeldSubject>[],
      phase: json['phase'] as String?,
      openRequest: (json['open_request'] as num?)?.toInt(),
    );

Map<String, dynamic> _$RaiseOptionsToJson(_RaiseOptions instance) =>
    <String, dynamic>{
      'enrolled': instance.enrolled,
      'program': instance.program,
      'count': instance.count,
      'held': instance.held.map((e) => e.toJson()).toList(),
      'phase': instance.phase,
      'open_request': instance.openRequest,
    };
