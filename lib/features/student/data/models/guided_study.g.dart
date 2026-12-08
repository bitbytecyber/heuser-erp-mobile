// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guided_study.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GuidedStudy _$GuidedStudyFromJson(Map<String, dynamic> json) => _GuidedStudy(
  guided:
      (json['guided_study'] as List<dynamic>?)
          ?.map((e) => GuidedPlacement.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <GuidedPlacement>[],
  distinction:
      (json['distinction'] as List<dynamic>?)
          ?.map((e) => DistinctionPlacement.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <DistinctionPlacement>[],
);

Map<String, dynamic> _$GuidedStudyToJson(_GuidedStudy instance) =>
    <String, dynamic>{
      'guided_study': instance.guided.map((e) => e.toJson()).toList(),
      'distinction': instance.distinction.map((e) => e.toJson()).toList(),
    };

_GuidedPlacement _$GuidedPlacementFromJson(Map<String, dynamic> json) =>
    _GuidedPlacement(
      subject: json['subject'] as String? ?? '',
      since: json['since'] as String?,
      stream: json['stream'] == null
          ? null
          : GuidedStream.fromJson(json['stream'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GuidedPlacementToJson(_GuidedPlacement instance) =>
    <String, dynamic>{
      'subject': instance.subject,
      'since': instance.since,
      'stream': instance.stream?.toJson(),
    };

_GuidedStream _$GuidedStreamFromJson(Map<String, dynamic> json) =>
    _GuidedStream(
      name: json['name'] as String? ?? '',
      delivery: json['delivery'] as String? ?? 'ta',
      weekday: json['weekday'] as String?,
      period: json['period'] as String?,
      startsAt: json['starts_at'] as String?,
      endsAt: json['ends_at'] as String?,
      room: json['room'] as String?,
      takenBy: json['taken_by'] as String?,
    );

Map<String, dynamic> _$GuidedStreamToJson(_GuidedStream instance) =>
    <String, dynamic>{
      'name': instance.name,
      'delivery': instance.delivery,
      'weekday': instance.weekday,
      'period': instance.period,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'room': instance.room,
      'taken_by': instance.takenBy,
    };

_DistinctionPlacement _$DistinctionPlacementFromJson(
  Map<String, dynamic> json,
) => _DistinctionPlacement(
  subject: json['subject'] as String? ?? '',
  since: json['since'] as String?,
  extensionWork: json['extension_work'] as String? ?? '',
);

Map<String, dynamic> _$DistinctionPlacementToJson(
  _DistinctionPlacement instance,
) => <String, dynamic>{
  'subject': instance.subject,
  'since': instance.since,
  'extension_work': instance.extensionWork,
};
