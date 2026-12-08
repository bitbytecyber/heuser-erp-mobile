// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_changes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubjectChanges _$SubjectChangesFromJson(Map<String, dynamic> json) =>
    _SubjectChanges(
      options: json['options'] == null
          ? const ChangeOptions()
          : ChangeOptions.fromJson(json['options'] as Map<String, dynamic>),
      requests:
          (json['requests'] as List<dynamic>?)
              ?.map((e) => ChangeRequestRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ChangeRequestRow>[],
    );

Map<String, dynamic> _$SubjectChangesToJson(_SubjectChanges instance) =>
    <String, dynamic>{
      'options': instance.options.toJson(),
      'requests': instance.requests.map((e) => e.toJson()).toList(),
    };

_ChangeOptions _$ChangeOptionsFromJson(Map<String, dynamic> json) =>
    _ChangeOptions(
      enrolled: json['enrolled'] as bool? ?? false,
      program: json['program'] as String?,
      count: (json['count'] as num?)?.toInt() ?? 0,
      held:
          (json['held'] as List<dynamic>?)
              ?.map((e) => HeldSubject.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HeldSubject>[],
      addable:
          (json['addable'] as List<dynamic>?)
              ?.map((e) => AddableSubject.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AddableSubject>[],
      window: json['window'] == null
          ? null
          : ChangeWindow.fromJson(json['window'] as Map<String, dynamic>),
      phase: json['phase'] as String?,
      openRequest: (json['open_request'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChangeOptionsToJson(_ChangeOptions instance) =>
    <String, dynamic>{
      'enrolled': instance.enrolled,
      'program': instance.program,
      'count': instance.count,
      'held': instance.held.map((e) => e.toJson()).toList(),
      'addable': instance.addable.map((e) => e.toJson()).toList(),
      'window': instance.window?.toJson(),
      'phase': instance.phase,
      'open_request': instance.openRequest,
    };

_HeldSubject _$HeldSubjectFromJson(Map<String, dynamic> json) => _HeldSubject(
  course: (json['course'] as num).toInt(),
  name: json['name'] as String? ?? '',
  section: json['section'] as String?,
  sections:
      (json['sections'] as List<dynamic>?)
          ?.map((e) => SectionChoice.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SectionChoice>[],
);

Map<String, dynamic> _$HeldSubjectToJson(_HeldSubject instance) =>
    <String, dynamic>{
      'course': instance.course,
      'name': instance.name,
      'section': instance.section,
      'sections': instance.sections.map((e) => e.toJson()).toList(),
    };

_SectionChoice _$SectionChoiceFromJson(Map<String, dynamic> json) =>
    _SectionChoice(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$SectionChoiceToJson(_SectionChoice instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_AddableSubject _$AddableSubjectFromJson(Map<String, dynamic> json) =>
    _AddableSubject(
      course: (json['course'] as num).toInt(),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$AddableSubjectToJson(_AddableSubject instance) =>
    <String, dynamic>{'course': instance.course, 'name': instance.name};

_ChangeWindow _$ChangeWindowFromJson(Map<String, dynamic> json) =>
    _ChangeWindow(
      opensAt: json['opens_at'] as String?,
      closesAt: json['closes_at'] as String?,
      decisionOn: json['decision_on'] as String?,
      effectiveOn: json['effective_on'] as String?,
      appealBy: json['appeal_by'] as String?,
    );

Map<String, dynamic> _$ChangeWindowToJson(_ChangeWindow instance) =>
    <String, dynamic>{
      'opens_at': instance.opensAt,
      'closes_at': instance.closesAt,
      'decision_on': instance.decisionOn,
      'effective_on': instance.effectiveOn,
      'appeal_by': instance.appealBy,
    };

_ChangeRequestRow _$ChangeRequestRowFromJson(Map<String, dynamic> json) =>
    _ChangeRequestRow(
      id: (json['id'] as num).toInt(),
      category: json['category'] as String? ?? '',
      categoryLabel: json['category_label'] as String? ?? '',
      what: json['what'] as String? ?? '',
      reason: json['reason'] as String? ?? '',
      raisedAs: json['raised_as'] as String? ?? 'student',
      raisedAsLabel: json['raised_as_label'] as String? ?? '',
      submittedAt: json['submitted_at'] as String?,
      late: json['late'] as bool? ?? false,
      stage: json['stage'] as String? ?? '',
      outcome: json['outcome'] as String? ?? '',
      rule: json['rule'] as String? ?? '',
      effectiveOn: json['effective_on'] as String?,
      placedGroup: json['placed_group'] as String?,
      studentStatus: json['student_status'] as String? ?? '',
      appeal: json['appeal'] == null
          ? null
          : ChangeAppealRow.fromJson(json['appeal'] as Map<String, dynamic>),
      canAppeal: json['can_appeal'] as bool? ?? false,
    );

Map<String, dynamic> _$ChangeRequestRowToJson(_ChangeRequestRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'category_label': instance.categoryLabel,
      'what': instance.what,
      'reason': instance.reason,
      'raised_as': instance.raisedAs,
      'raised_as_label': instance.raisedAsLabel,
      'submitted_at': instance.submittedAt,
      'late': instance.late,
      'stage': instance.stage,
      'outcome': instance.outcome,
      'rule': instance.rule,
      'effective_on': instance.effectiveOn,
      'placed_group': instance.placedGroup,
      'student_status': instance.studentStatus,
      'appeal': instance.appeal?.toJson(),
      'can_appeal': instance.canAppeal,
    };

_ChangeAppealRow _$ChangeAppealRowFromJson(Map<String, dynamic> json) =>
    _ChangeAppealRow(
      filedAt: json['filed_at'] as String?,
      outcome: json['outcome'] as String?,
      outcomeLabel: json['outcome_label'] as String? ?? '',
      placed: json['placed'] as bool?,
    );

Map<String, dynamic> _$ChangeAppealRowToJson(_ChangeAppealRow instance) =>
    <String, dynamic>{
      'filed_at': instance.filedAt,
      'outcome': instance.outcome,
      'outcome_label': instance.outcomeLabel,
      'placed': instance.placed,
    };
