// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'standing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Standing _$StandingFromJson(Map<String, dynamic> json) => _Standing(
  requirement: (json['requirement'] as num).toInt(),
  overall: AttendanceFigures.fromJson(json['overall'] as Map<String, dynamic>),
  thresholds:
      (json['thresholds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[],
  subjects:
      (json['subjects'] as List<dynamic>?)
          ?.map((e) => AttendanceFigures.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AttendanceFigures>[],
  ladder: (json['ladder'] as List<dynamic>?)
      ?.map((e) => LadderStep.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StandingToJson(_Standing instance) => <String, dynamic>{
  'requirement': instance.requirement,
  'overall': instance.overall.toJson(),
  'thresholds': instance.thresholds,
  'subjects': instance.subjects.map((e) => e.toJson()).toList(),
  'ladder': instance.ladder?.map((e) => e.toJson()).toList(),
};

_LadderStep _$LadderStepFromJson(Map<String, dynamic> json) => _LadderStep(
  level: (json['level'] as num).toInt(),
  action: json['action'] as String? ?? '',
);

Map<String, dynamic> _$LadderStepToJson(_LadderStep instance) =>
    <String, dynamic>{'level': instance.level, 'action': instance.action};

_AttendanceFigures _$AttendanceFiguresFromJson(Map<String, dynamic> json) =>
    _AttendanceFigures(
      course: (json['course'] as num?)?.toInt(),
      name: json['name'] as String? ?? '',
      percent: (json['percent'] as num?)?.toDouble(),
      activatesIn: (json['activates_in'] as num?)?.toInt(),
      delivered: (json['delivered'] as num?)?.toInt() ?? 0,
      attended: (json['attended'] as num?)?.toInt() ?? 0,
      excluded: (json['excluded'] as num?)?.toInt() ?? 0,
      remaining: (json['remaining'] as num?)?.toInt(),
      belowRequirement: json['below_requirement'] as bool? ?? false,
      nextThreshold: (json['next_threshold'] as num?)?.toInt(),
      canMiss: (json['can_miss'] as num?)?.toInt(),
      openFlags: json['open_flags'] as List<dynamic>? ?? const <Object?>[],
      bestPossible: (json['best_possible'] as num?)?.toDouble(),
      supportAttended: (json['support_attended'] as num?)?.toInt() ?? 0,
      supportDelivered: (json['support_delivered'] as num?)?.toInt() ?? 0,
      peerAttended: (json['peer_attended'] as num?)?.toInt() ?? 0,
      peerDelivered: (json['peer_delivered'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AttendanceFiguresToJson(_AttendanceFigures instance) =>
    <String, dynamic>{
      'course': instance.course,
      'name': instance.name,
      'percent': instance.percent,
      'activates_in': instance.activatesIn,
      'delivered': instance.delivered,
      'attended': instance.attended,
      'excluded': instance.excluded,
      'remaining': instance.remaining,
      'below_requirement': instance.belowRequirement,
      'next_threshold': instance.nextThreshold,
      'can_miss': instance.canMiss,
      'open_flags': instance.openFlags,
      'best_possible': instance.bestPossible,
      'support_attended': instance.supportAttended,
      'support_delivered': instance.supportDelivered,
      'peer_attended': instance.peerAttended,
      'peer_delivered': instance.peerDelivered,
    };
