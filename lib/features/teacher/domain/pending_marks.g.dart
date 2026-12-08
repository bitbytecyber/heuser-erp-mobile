// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_marks.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PendingMark _$PendingMarkFromJson(Map<String, dynamic> json) => _PendingMark(
  student: (json['student'] as num).toInt(),
  state: $enumDecode(_$MarkStateEnumMap, json['state']),
);

Map<String, dynamic> _$PendingMarkToJson(_PendingMark instance) =>
    <String, dynamic>{
      'student': instance.student,
      'state': _$MarkStateEnumMap[instance.state]!,
    };

const _$MarkStateEnumMap = {
  MarkState.present: 'present',
  MarkState.late: 'late',
  MarkState.bunk: 'bunk',
  MarkState.absent: 'absent',
  MarkState.excused: 'excused',
  MarkState.suspended: 'suspended',
  MarkState.held: 'held',
  MarkState.unknown: 'unknown',
};

_PendingMarks _$PendingMarksFromJson(Map<String, dynamic> json) =>
    _PendingMarks(
      session: (json['session'] as num).toInt(),
      label: json['label'] as String? ?? '',
      date: json['date'] as String? ?? '',
      marks:
          (json['marks'] as List<dynamic>?)
              ?.map((e) => PendingMark.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PendingMark>[],
      actualStart: json['actual_start'] as String?,
      actualEnd: json['actual_end'] as String?,
      queuedAt: json['queued_at'] as String?,
      refused: json['refused'] as String?,
    );

Map<String, dynamic> _$PendingMarksToJson(_PendingMarks instance) =>
    <String, dynamic>{
      'session': instance.session,
      'label': instance.label,
      'date': instance.date,
      'marks': instance.marks.map((e) => e.toJson()).toList(),
      'actual_start': instance.actualStart,
      'actual_end': instance.actualEnd,
      'queued_at': instance.queuedAt,
      'refused': instance.refused,
    };
