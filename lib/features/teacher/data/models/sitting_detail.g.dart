// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sitting_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MarkSheetRow _$MarkSheetRowFromJson(Map<String, dynamic> json) =>
    _MarkSheetRow(
      status: json['status'] as String,
      statusLabel: json['status_label'] as String? ?? '',
      submittedBy: json['submitted_by'] as String?,
      submittedAt: json['submitted_at'] as String?,
      decidedBy: json['decided_by'] as String?,
      decidedAt: json['decided_at'] as String?,
      reason: json['reason'] as String? ?? '',
    );

Map<String, dynamic> _$MarkSheetRowToJson(_MarkSheetRow instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_label': instance.statusLabel,
      'submitted_by': instance.submittedBy,
      'submitted_at': instance.submittedAt,
      'decided_by': instance.decidedBy,
      'decided_at': instance.decidedAt,
      'reason': instance.reason,
    };

_SittingSection _$SittingSectionFromJson(Map<String, dynamic> json) =>
    _SittingSection(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      handedInOn: json['handed_in_on'] as String?,
      mine: json['mine'] as bool? ?? false,
      sheet: json['sheet'] == null
          ? null
          : MarkSheetRow.fromJson(json['sheet'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SittingSectionToJson(_SittingSection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'handed_in_on': instance.handedInOn,
      'mine': instance.mine,
      'sheet': instance.sheet?.toJson(),
    };

_Candidate _$CandidateFromJson(Map<String, dynamic> json) => _Candidate(
  student: (json['student'] as num).toInt(),
  groupId: (json['group_id'] as num).toInt(),
  stdId: json['std_id'] as String? ?? '',
  fullName: json['full_name'] as String? ?? '',
  group: json['group'] as String? ?? '',
  marks: (json['marks'] as num?)?.toDouble(),
  state: json['state'] as String?,
  note: json['note'] as String? ?? '',
  raisedBy: json['raised_by'] as String?,
);

Map<String, dynamic> _$CandidateToJson(_Candidate instance) =>
    <String, dynamic>{
      'student': instance.student,
      'group_id': instance.groupId,
      'std_id': instance.stdId,
      'full_name': instance.fullName,
      'group': instance.group,
      'marks': instance.marks,
      'state': instance.state,
      'note': instance.note,
      'raised_by': instance.raisedBy,
    };

_SittingDetail _$SittingDetailFromJson(Map<String, dynamic> json) =>
    _SittingDetail(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      date: json['date'] as String? ?? '',
      status: json['status'] as String? ?? '',
      maxMarks: (json['max_marks'] as num?)?.toDouble() ?? 0,
      instrumentName: json['instrument_name'] as String? ?? '',
      onCalendar: json['on_calendar'] as bool? ?? true,
      courseName: json['course_name'] as String? ?? '',
      cycleTitle: json['cycle_title'] as String? ?? '',
      marksDueOn: json['marks_due_on'] as String?,
      declaredBy: json['declared_by'] as String?,
      cancelReason: json['cancel_reason'] as String? ?? '',
      can:
          (json['can'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as bool),
          ) ??
          const <String, bool>{},
      sections:
          (json['sections'] as List<dynamic>?)
              ?.map((e) => SittingSection.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SittingSection>[],
      candidates:
          (json['candidates'] as List<dynamic>?)
              ?.map((e) => Candidate.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Candidate>[],
    );

Map<String, dynamic> _$SittingDetailToJson(_SittingDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'date': instance.date,
      'status': instance.status,
      'max_marks': instance.maxMarks,
      'instrument_name': instance.instrumentName,
      'on_calendar': instance.onCalendar,
      'course_name': instance.courseName,
      'cycle_title': instance.cycleTitle,
      'marks_due_on': instance.marksDueOn,
      'declared_by': instance.declaredBy,
      'cancel_reason': instance.cancelReason,
      'can': instance.can,
      'sections': instance.sections.map((e) => e.toJson()).toList(),
      'candidates': instance.candidates.map((e) => e.toJson()).toList(),
    };
