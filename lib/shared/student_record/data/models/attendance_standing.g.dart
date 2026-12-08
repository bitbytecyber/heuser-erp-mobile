// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_standing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceStanding _$AttendanceStandingFromJson(
  Map<String, dynamic> json,
) => _AttendanceStanding(
  requirement: (json['requirement'] as num).toInt(),
  overall: AttendanceFigures.fromJson(json['overall'] as Map<String, dynamic>),
  thresholds:
      (json['thresholds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[],
  activationClasses: (json['activation_classes'] as num?)?.toInt() ?? 15,
  subjects:
      (json['subjects'] as List<dynamic>?)
          ?.map((e) => AttendanceFigures.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AttendanceFigures>[],
  suspensions:
      (json['suspensions'] as List<dynamic>?)
          ?.map((e) => SuspensionRecord.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SuspensionRecord>[],
  probations:
      (json['probations'] as List<dynamic>?)
          ?.map((e) => ProbationRecord.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ProbationRecord>[],
);

Map<String, dynamic> _$AttendanceStandingToJson(_AttendanceStanding instance) =>
    <String, dynamic>{
      'requirement': instance.requirement,
      'overall': instance.overall.toJson(),
      'thresholds': instance.thresholds,
      'activation_classes': instance.activationClasses,
      'subjects': instance.subjects.map((e) => e.toJson()).toList(),
      'suspensions': instance.suspensions.map((e) => e.toJson()).toList(),
      'probations': instance.probations.map((e) => e.toJson()).toList(),
    };

_SuspensionRecord _$SuspensionRecordFromJson(Map<String, dynamic> json) =>
    _SuspensionRecord(
      ground: json['ground'] as String? ?? '',
      subject: json['subject'] as String?,
      startsOn: json['starts_on'] as String?,
      liftedOn: json['lifted_on'] as String?,
      inForce: json['in_force'] as bool? ?? false,
      liftedBy: json['lifted_by'] as String? ?? '',
    );

Map<String, dynamic> _$SuspensionRecordToJson(_SuspensionRecord instance) =>
    <String, dynamic>{
      'ground': instance.ground,
      'subject': instance.subject,
      'starts_on': instance.startsOn,
      'lifted_on': instance.liftedOn,
      'in_force': instance.inForce,
      'lifted_by': instance.liftedBy,
    };

_ProbationRecord _$ProbationRecordFromJson(Map<String, dynamic> json) =>
    _ProbationRecord(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String? ?? '',
      statusLabel: json['status_label'] as String? ?? '',
      ground: json['ground'] as String? ?? '',
      subject: json['subject'] as String?,
      weeks: (json['weeks'] as num?)?.toInt() ?? 0,
      startsOn: json['starts_on'] as String?,
      endsOn: json['ends_on'] as String?,
      releasedOn: json['released_on'] as String?,
      conditions:
          (json['conditions'] as List<dynamic>?)
              ?.map(
                (e) => ProbationCondition.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ProbationCondition>[],
      exitConditions: json['exit_conditions'] as String? ?? '',
    );

Map<String, dynamic> _$ProbationRecordToJson(_ProbationRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'ground': instance.ground,
      'subject': instance.subject,
      'weeks': instance.weeks,
      'starts_on': instance.startsOn,
      'ends_on': instance.endsOn,
      'released_on': instance.releasedOn,
      'conditions': instance.conditions.map((e) => e.toJson()).toList(),
      'exit_conditions': instance.exitConditions,
    };

_ProbationCondition _$ProbationConditionFromJson(Map<String, dynamic> json) =>
    _ProbationCondition(
      category: json['category'] as String? ?? '',
      text: json['text'] as String? ?? '',
    );

Map<String, dynamic> _$ProbationConditionToJson(_ProbationCondition instance) =>
    <String, dynamic>{'category': instance.category, 'text': instance.text};
