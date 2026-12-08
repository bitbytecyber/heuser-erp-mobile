// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_scores.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PendingScore _$PendingScoreFromJson(Map<String, dynamic> json) =>
    _PendingScore(
      student: (json['student'] as num).toInt(),
      state: json['state'] as String,
      marks: (json['marks'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$PendingScoreToJson(_PendingScore instance) =>
    <String, dynamic>{
      'student': instance.student,
      'state': instance.state,
      'marks': instance.marks,
    };

_PendingScores _$PendingScoresFromJson(Map<String, dynamic> json) =>
    _PendingScores(
      assessment: (json['assessment'] as num).toInt(),
      label: json['label'] as String? ?? '',
      rows:
          (json['rows'] as List<dynamic>?)
              ?.map((e) => PendingScore.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PendingScore>[],
      queuedAt: json['queued_at'] as String?,
      refused: json['refused'] as String?,
    );

Map<String, dynamic> _$PendingScoresToJson(_PendingScores instance) =>
    <String, dynamic>{
      'assessment': instance.assessment,
      'label': instance.label,
      'rows': instance.rows.map((e) => e.toJson()).toList(),
      'queued_at': instance.queuedAt,
      'refused': instance.refused,
    };
