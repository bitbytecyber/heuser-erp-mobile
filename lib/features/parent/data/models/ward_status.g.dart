// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardStatus _$WardStatusFromJson(Map<String, dynamic> json) => _WardStatus(
  suspension: json['suspension'] == null
      ? null
      : StatusSuspension.fromJson(json['suspension'] as Map<String, dynamic>),
  probation: json['probation'] == null
      ? null
      : StatusProbation.fromJson(json['probation'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WardStatusToJson(_WardStatus instance) =>
    <String, dynamic>{
      'suspension': instance.suspension?.toJson(),
      'probation': instance.probation?.toJson(),
    };

_StatusSuspension _$StatusSuspensionFromJson(Map<String, dynamic> json) =>
    _StatusSuspension(
      id: (json['id'] as num).toInt(),
      outcome: json['outcome'] as String? ?? '',
      rule: json['rule'] as String? ?? '',
      startsOn: json['starts_on'] as String?,
      liftCondition: json['lift_condition'] as String? ?? '',
      means: json['means'] as String? ?? '',
    );

Map<String, dynamic> _$StatusSuspensionToJson(_StatusSuspension instance) =>
    <String, dynamic>{
      'id': instance.id,
      'outcome': instance.outcome,
      'rule': instance.rule,
      'starts_on': instance.startsOn,
      'lift_condition': instance.liftCondition,
      'means': instance.means,
    };

_StatusProbation _$StatusProbationFromJson(Map<String, dynamic> json) =>
    _StatusProbation(
      id: (json['id'] as num).toInt(),
      outcome: json['outcome'] as String? ?? '',
      rule: json['rule'] as String? ?? '',
      startsOn: json['starts_on'] as String?,
      endsOn: json['ends_on'] as String?,
      referred: json['referred'] as bool? ?? false,
      conditions:
          (json['conditions'] as List<dynamic>?)
              ?.map((e) => StatusCondition.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StatusCondition>[],
      exitConditions: json['exit_conditions'] as String? ?? '',
    );

Map<String, dynamic> _$StatusProbationToJson(_StatusProbation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'outcome': instance.outcome,
      'rule': instance.rule,
      'starts_on': instance.startsOn,
      'ends_on': instance.endsOn,
      'referred': instance.referred,
      'conditions': instance.conditions.map((e) => e.toJson()).toList(),
      'exit_conditions': instance.exitConditions,
    };

_StatusCondition _$StatusConditionFromJson(Map<String, dynamic> json) =>
    _StatusCondition(
      category: json['category'] as String? ?? '',
      text: json['text'] as String? ?? '',
    );

Map<String, dynamic> _$StatusConditionToJson(_StatusCondition instance) =>
    <String, dynamic>{'category': instance.category, 'text': instance.text};
