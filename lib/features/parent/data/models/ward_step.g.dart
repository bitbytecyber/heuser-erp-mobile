// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_step.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardSteps _$WardStepsFromJson(Map<String, dynamic> json) => _WardSteps(
  steps:
      (json['steps'] as List<dynamic>?)
          ?.map((e) => WardStep.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardStep>[],
);

Map<String, dynamic> _$WardStepsToJson(_WardSteps instance) =>
    <String, dynamic>{'steps': instance.steps.map((e) => e.toJson()).toList()};

_WardStep _$WardStepFromJson(Map<String, dynamic> json) => _WardStep(
  on: json['on'] as String,
  type: json['type'] as String? ?? 'ladder',
  kind: json['kind'] as String? ?? '',
  kindLabel: json['kind_label'] as String? ?? '',
  level: (json['level'] as num?)?.toInt() ?? 0,
  subject: json['subject'] as String?,
  action: json['action'] as String? ?? '',
  rule: json['rule'] as String? ?? '',
  status: json['status'] as String?,
);

Map<String, dynamic> _$WardStepToJson(_WardStep instance) => <String, dynamic>{
  'on': instance.on,
  'type': instance.type,
  'kind': instance.kind,
  'kind_label': instance.kindLabel,
  'level': instance.level,
  'subject': instance.subject,
  'action': instance.action,
  'rule': instance.rule,
  'status': instance.status,
};
