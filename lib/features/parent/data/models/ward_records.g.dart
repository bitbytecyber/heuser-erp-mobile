// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_records.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardReports _$WardReportsFromJson(Map<String, dynamic> json) => _WardReports(
  downloads: json['downloads'] as bool? ?? true,
  message: json['message'] as String?,
  reports:
      (json['reports'] as List<dynamic>?)
          ?.map((e) => IssuedReport.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <IssuedReport>[],
);

Map<String, dynamic> _$WardReportsToJson(_WardReports instance) =>
    <String, dynamic>{
      'downloads': instance.downloads,
      'message': instance.message,
      'reports': instance.reports.map((e) => e.toJson()).toList(),
    };

_WardAppeals _$WardAppealsFromJson(Map<String, dynamic> json) => _WardAppeals(
  appeals:
      (json['appeals'] as List<dynamic>?)
          ?.map((e) => WardAppeal.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardAppeal>[],
);

Map<String, dynamic> _$WardAppealsToJson(_WardAppeals instance) =>
    <String, dynamic>{
      'appeals': instance.appeals.map((e) => e.toJson()).toList(),
    };

_WardAppeal _$WardAppealFromJson(Map<String, dynamic> json) => _WardAppeal(
  id: (json['id'] as num).toInt(),
  kindLabel: json['kind_label'] as String? ?? '',
  consequence: json['consequence'] as String? ?? '',
  authorityLabel: json['authority_label'] as String? ?? '',
  filedAt: json['filed_at'] as String?,
  status: json['status'] as String? ?? '',
  statusLabel: json['status_label'] as String? ?? '',
  decisionDue: json['decision_due'] as String?,
  decidedAt: json['decided_at'] as String?,
);

Map<String, dynamic> _$WardAppealToJson(_WardAppeal instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind_label': instance.kindLabel,
      'consequence': instance.consequence,
      'authority_label': instance.authorityLabel,
      'filed_at': instance.filedAt,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'decision_due': instance.decisionDue,
      'decided_at': instance.decidedAt,
    };

_WardSubjectChanges _$WardSubjectChangesFromJson(Map<String, dynamic> json) =>
    _WardSubjectChanges(
      requests:
          (json['requests'] as List<dynamic>?)
              ?.map(
                (e) => WardSubjectChange.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardSubjectChange>[],
    );

Map<String, dynamic> _$WardSubjectChangesToJson(_WardSubjectChanges instance) =>
    <String, dynamic>{
      'requests': instance.requests.map((e) => e.toJson()).toList(),
    };

_WardSubjectChange _$WardSubjectChangeFromJson(Map<String, dynamic> json) =>
    _WardSubjectChange(
      id: (json['id'] as num).toInt(),
      categoryLabel: json['category_label'] as String? ?? '',
      what: json['what'] as String? ?? '',
      submittedAt: json['submitted_at'] as String?,
      stageLabel: json['stage_label'] as String? ?? '',
      studentStatus: json['student_status'] as String? ?? '',
      outcome: json['outcome'] as String?,
      outcomeLabel: json['outcome_label'] as String?,
      rule: json['rule'] as String?,
      effectiveOn: json['effective_on'] as String?,
      issuedAt: json['issued_at'] as String?,
      withdrawnAt: json['withdrawn_at'] as String?,
      appealOutcome: json['appeal_outcome'] as String?,
    );

Map<String, dynamic> _$WardSubjectChangeToJson(_WardSubjectChange instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_label': instance.categoryLabel,
      'what': instance.what,
      'submitted_at': instance.submittedAt,
      'stage_label': instance.stageLabel,
      'student_status': instance.studentStatus,
      'outcome': instance.outcome,
      'outcome_label': instance.outcomeLabel,
      'rule': instance.rule,
      'effective_on': instance.effectiveOn,
      'issued_at': instance.issuedAt,
      'withdrawn_at': instance.withdrawnAt,
      'appeal_outcome': instance.appealOutcome,
    };
