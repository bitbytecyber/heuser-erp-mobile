// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_check.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClashClass _$ClashClassFromJson(Map<String, dynamic> json) => _ClashClass(
  subject: json['subject'] as String? ?? '',
  period: json['period'] as String? ?? '',
  startsAt: json['starts_at'] as String? ?? '',
  endsAt: json['ends_at'] as String? ?? '',
  assessment: json['assessment'] as bool? ?? false,
);

Map<String, dynamic> _$ClashClassToJson(_ClashClass instance) =>
    <String, dynamic>{
      'subject': instance.subject,
      'period': instance.period,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'assessment': instance.assessment,
    };

_SessionCheck _$SessionCheckFromJson(Map<String, dynamic> json) =>
    _SessionCheck(
      classes:
          (json['classes'] as List<dynamic>?)
              ?.map((e) => ClashClass.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ClashClass>[],
      thresholdFlags:
          (json['threshold_flags'] as List<dynamic>?)
              ?.map((e) => ThresholdFlag.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ThresholdFlag>[],
      counsellingFlag: json['counselling_flag'] == null
          ? null
          : CounsellingFlag.fromJson(
              json['counselling_flag'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SessionCheckToJson(
  _SessionCheck instance,
) => <String, dynamic>{
  'classes': instance.classes.map((e) => e.toJson()).toList(),
  'threshold_flags': instance.thresholdFlags.map((e) => e.toJson()).toList(),
  'counselling_flag': instance.counsellingFlag?.toJson(),
};
