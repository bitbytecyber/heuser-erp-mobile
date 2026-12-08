// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_appeals.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentAppeals _$StudentAppealsFromJson(Map<String, dynamic> json) =>
    _StudentAppeals(
      appealable:
          (json['appealable'] as List<dynamic>?)
              ?.map((e) => Appealable.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Appealable>[],
      appeals:
          (json['appeals'] as List<dynamic>?)
              ?.map((e) => AppealRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AppealRow>[],
    );

Map<String, dynamic> _$StudentAppealsToJson(_StudentAppeals instance) =>
    <String, dynamic>{
      'appealable': instance.appealable.map((e) => e.toJson()).toList(),
      'appeals': instance.appeals.map((e) => e.toJson()).toList(),
    };

_Appealable _$AppealableFromJson(Map<String, dynamic> json) => _Appealable(
  kind: json['kind'] as String,
  id: (json['id'] as num).toInt(),
  label: json['label'] as String? ?? '',
  communicatedOn: json['communicated_on'] as String?,
  filingDeadline: json['filing_deadline'] as String?,
  inTime: json['in_time'] as bool? ?? true,
  authorityLabel: json['authority_label'] as String? ?? '',
);

Map<String, dynamic> _$AppealableToJson(_Appealable instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'id': instance.id,
      'label': instance.label,
      'communicated_on': instance.communicatedOn,
      'filing_deadline': instance.filingDeadline,
      'in_time': instance.inTime,
      'authority_label': instance.authorityLabel,
    };

_AppealRow _$AppealRowFromJson(Map<String, dynamic> json) => _AppealRow(
  id: (json['id'] as num).toInt(),
  kind: json['kind'] as String? ?? '',
  kindLabel: json['kind_label'] as String? ?? '',
  consequence: json['consequence'] as String? ?? '',
  authorityLabel: json['authority_label'] as String? ?? '',
  filedAt: json['filed_at'] as String?,
  filedVia: json['filed_via'] as String? ?? 'portal',
  grounds: json['grounds'] as String? ?? '',
  status:
      $enumDecodeNullable(
        _$AppealStatusEnumMap,
        json['status'],
        unknownValue: AppealStatus.unknown,
      ) ??
      AppealStatus.unknown,
  statusLabel: json['status_label'] as String? ?? '',
  decisionDue: json['decision_due'] as String?,
  decidedAt: json['decided_at'] as String?,
);

Map<String, dynamic> _$AppealRowToJson(_AppealRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'kind_label': instance.kindLabel,
      'consequence': instance.consequence,
      'authority_label': instance.authorityLabel,
      'filed_at': instance.filedAt,
      'filed_via': instance.filedVia,
      'grounds': instance.grounds,
      'status': _$AppealStatusEnumMap[instance.status]!,
      'status_label': instance.statusLabel,
      'decision_due': instance.decisionDue,
      'decided_at': instance.decidedAt,
    };

const _$AppealStatusEnumMap = {
  AppealStatus.open: 'open',
  AppealStatus.outOfTime: 'out_of_time',
  AppealStatus.allowed: 'allowed',
  AppealStatus.allowedInPart: 'allowed_in_part',
  AppealStatus.dismissed: 'dismissed',
  AppealStatus.unknown: 'unknown',
};
