// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'office_rows.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OfficeSession _$OfficeSessionFromJson(Map<String, dynamic> json) =>
    _OfficeSession(
      application: (json['application'] as num).toInt(),
      kind: json['kind'] as String? ?? 'interview',
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String? ?? '',
      reference: json['reference'] as String? ?? '',
      level: json['level'] as String? ?? '',
      at: json['at'] as String?,
      minutes: (json['minutes'] as num?)?.toInt() ?? 30,
      state: json['state'] as String? ?? '',
      who: json['who'] == null
          ? null
          : SessionWho.fromJson(json['who'] as Map<String, dynamic>),
      bucket: json['bucket'] as String? ?? '',
      outcome: json['outcome'] as String? ?? '',
      locked: json['locked'] as bool? ?? false,
      sport: json['sport'] as String?,
    );

Map<String, dynamic> _$OfficeSessionToJson(_OfficeSession instance) =>
    <String, dynamic>{
      'application': instance.application,
      'kind': instance.kind,
      'id': instance.id,
      'name': instance.name,
      'reference': instance.reference,
      'level': instance.level,
      'at': instance.at,
      'minutes': instance.minutes,
      'state': instance.state,
      'who': instance.who?.toJson(),
      'bucket': instance.bucket,
      'outcome': instance.outcome,
      'locked': instance.locked,
      'sport': instance.sport,
    };

_SessionWho _$SessionWhoFromJson(Map<String, dynamic> json) => _SessionWho(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String? ?? '',
);

Map<String, dynamic> _$SessionWhoToJson(_SessionWho instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_ApplicationRow _$ApplicationRowFromJson(Map<String, dynamic> json) =>
    _ApplicationRow(
      id: (json['id'] as num).toInt(),
      reference: json['reference'] as String? ?? '',
      fullName: json['full_name'] as String? ?? '',
      level: json['level'] as String? ?? '',
      status: json['status'] as String? ?? '',
      statusLabel: json['status_label'] as String? ?? '',
      round: json['round'] as String?,
      school: json['school'] as String?,
      officerName: json['officer_name'] as String?,
      submittedAt: json['submitted_at'] as String?,
    );

Map<String, dynamic> _$ApplicationRowToJson(_ApplicationRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'full_name': instance.fullName,
      'level': instance.level,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'round': instance.round,
      'school': instance.school,
      'officer_name': instance.officerName,
      'submitted_at': instance.submittedAt,
    };

_ApplicationRowsPage _$ApplicationRowsPageFromJson(Map<String, dynamic> json) =>
    _ApplicationRowsPage(
      count: (json['count'] as num?)?.toInt() ?? 0,
      next: json['next'] as String?,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => ApplicationRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ApplicationRow>[],
    );

Map<String, dynamic> _$ApplicationRowsPageToJson(
  _ApplicationRowsPage instance,
) => <String, dynamic>{
  'count': instance.count,
  'next': instance.next,
  'results': instance.results.map((e) => e.toJson()).toList(),
};

_AdmissionsApprovals _$AdmissionsApprovalsFromJson(Map<String, dynamic> json) =>
    _AdmissionsApprovals(
      offers:
          (json['offers'] as List<dynamic>?)
              ?.map((e) => WaitingOffer.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WaitingOffer>[],
      rejections:
          (json['rejections'] as List<dynamic>?)
              ?.map(
                (e) => ProposedRejection.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ProposedRejection>[],
    );

Map<String, dynamic> _$AdmissionsApprovalsToJson(
  _AdmissionsApprovals instance,
) => <String, dynamic>{
  'offers': instance.offers.map((e) => e.toJson()).toList(),
  'rejections': instance.rejections.map((e) => e.toJson()).toList(),
};

_WaitingOffer _$WaitingOfferFromJson(Map<String, dynamic> json) =>
    _WaitingOffer(
      id: (json['id'] as num).toInt(),
      application: (json['application'] as num).toInt(),
      candidate: json['candidate'] as String? ?? '',
      reference: json['reference'] as String? ?? '',
      version: (json['version'] as num?)?.toInt() ?? 1,
      submittedAt: json['submitted_at'] as String?,
      held: json['held'] as bool? ?? false,
    );

Map<String, dynamic> _$WaitingOfferToJson(_WaitingOffer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'application': instance.application,
      'candidate': instance.candidate,
      'reference': instance.reference,
      'version': instance.version,
      'submitted_at': instance.submittedAt,
      'held': instance.held,
    };

_ProposedRejection _$ProposedRejectionFromJson(Map<String, dynamic> json) =>
    _ProposedRejection(
      application: (json['application'] as num).toInt(),
      candidate: json['candidate'] as String? ?? '',
      reference: json['reference'] as String? ?? '',
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$ProposedRejectionToJson(_ProposedRejection instance) =>
    <String, dynamic>{
      'application': instance.application,
      'candidate': instance.candidate,
      'reference': instance.reference,
      'reason': instance.reason,
    };
