// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_brief.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GuardianBrief _$GuardianBriefFromJson(Map<String, dynamic> json) =>
    _GuardianBrief(
      name: json['name'] as String? ?? '',
      relation: json['relation'] as String? ?? '',
      contacts:
          (json['contacts'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      primary: json['primary'] as bool? ?? false,
    );

Map<String, dynamic> _$GuardianBriefToJson(_GuardianBrief instance) =>
    <String, dynamic>{
      'name': instance.name,
      'relation': instance.relation,
      'contacts': instance.contacts,
      'primary': instance.primary,
    };

_DisciplineBrief _$DisciplineBriefFromJson(Map<String, dynamic> json) =>
    _DisciplineBrief(
      count: (json['count'] as num?)?.toInt() ?? 0,
      open: (json['open'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$DisciplineBriefToJson(_DisciplineBrief instance) =>
    <String, dynamic>{'count': instance.count, 'open': instance.open};

_FeesBrief _$FeesBriefFromJson(Map<String, dynamic> json) => _FeesBrief(
  currency: json['currency'] as String? ?? 'PKR',
  billed: json['billed'] as num? ?? 0,
  paid: json['paid'] as num? ?? 0,
  outstanding: json['outstanding'] as num? ?? 0,
);

Map<String, dynamic> _$FeesBriefToJson(_FeesBrief instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'billed': instance.billed,
      'paid': instance.paid,
      'outstanding': instance.outstanding,
    };

_StudentBrief _$StudentBriefFromJson(
  Map<String, dynamic> json,
) => _StudentBrief(
  id: (json['id'] as num).toInt(),
  stdId: json['std_id'] as String? ?? '',
  fullName: json['full_name'] as String? ?? '',
  avatar: json['avatar'] as String?,
  status: json['status'] as String? ?? '',
  gender: json['gender'] as String? ?? '',
  campusName: json['campus_name'] as String? ?? '',
  guardians:
      (json['guardians'] as List<dynamic>?)
          ?.map((e) => GuardianBrief.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <GuardianBrief>[],
  alerts:
      (json['alerts'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  attendance: json['attendance'] == null
      ? null
      : AttendanceStanding.fromJson(json['attendance'] as Map<String, dynamic>),
  contacts:
      (json['contacts'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  discipline: json['discipline'] == null
      ? null
      : DisciplineBrief.fromJson(json['discipline'] as Map<String, dynamic>),
  fees: json['fees'] == null
      ? null
      : FeesBrief.fromJson(json['fees'] as Map<String, dynamic>),
  frozen: json['frozen'] as bool? ?? false,
  flagged: json['flagged'] as bool? ?? false,
);

Map<String, dynamic> _$StudentBriefToJson(_StudentBrief instance) =>
    <String, dynamic>{
      'id': instance.id,
      'std_id': instance.stdId,
      'full_name': instance.fullName,
      'avatar': instance.avatar,
      'status': instance.status,
      'gender': instance.gender,
      'campus_name': instance.campusName,
      'guardians': instance.guardians.map((e) => e.toJson()).toList(),
      'alerts': instance.alerts,
      'attendance': instance.attendance?.toJson(),
      'contacts': instance.contacts,
      'discipline': instance.discipline?.toJson(),
      'fees': instance.fees?.toJson(),
      'frozen': instance.frozen,
      'flagged': instance.flagged,
    };
