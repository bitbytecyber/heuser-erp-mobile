// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exemption.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Named _$NamedFromJson(Map<String, dynamic> json) => _Named(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
  hidden: json['hidden_from_student'] as bool? ?? false,
);

Map<String, dynamic> _$NamedToJson(_Named instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'hidden_from_student': instance.hidden,
};

_ExemptStudent _$ExemptStudentFromJson(Map<String, dynamic> json) =>
    _ExemptStudent(
      student: (json['student'] as num).toInt(),
      name: json['name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
      releasedAt: json['released_at'] as String?,
    );

Map<String, dynamic> _$ExemptStudentToJson(_ExemptStudent instance) =>
    <String, dynamic>{
      'student': instance.student,
      'name': instance.name,
      'std_id': instance.stdId,
      'released_at': instance.releasedAt,
    };

_Exemption _$ExemptionFromJson(Map<String, dynamic> json) => _Exemption(
  id: (json['id'] as num).toInt(),
  date: json['date'] as String? ?? '',
  startsAt: json['starts_at'] as String? ?? '',
  endsAt: json['ends_at'] as String? ?? '',
  department: json['department'] == null
      ? null
      : Named.fromJson(json['department'] as Map<String, dynamic>),
  category: json['category'] == null
      ? null
      : Named.fromJson(json['category'] as Map<String, dynamic>),
  note: json['note'] as String? ?? '',
  label: json['label'] as String? ?? '',
  offCampus: json['off_campus'] as bool? ?? false,
  issuedBy: json['issued_by'] as String?,
  cancelledAt: json['cancelled_at'] as String?,
  status: json['status'] as String? ?? 'active',
  students:
      (json['students'] as List<dynamic>?)
          ?.map((e) => ExemptStudent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ExemptStudent>[],
  canManage: json['can_manage'] as bool? ?? false,
);

Map<String, dynamic> _$ExemptionToJson(_Exemption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'department': instance.department?.toJson(),
      'category': instance.category?.toJson(),
      'note': instance.note,
      'label': instance.label,
      'off_campus': instance.offCampus,
      'issued_by': instance.issuedBy,
      'cancelled_at': instance.cancelledAt,
      'status': instance.status,
      'students': instance.students.map((e) => e.toJson()).toList(),
      'can_manage': instance.canManage,
    };

_ExemptionList _$ExemptionListFromJson(Map<String, dynamic> json) =>
    _ExemptionList(
      exemptions:
          (json['exemptions'] as List<dynamic>?)
              ?.map((e) => Exemption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Exemption>[],
    );

Map<String, dynamic> _$ExemptionListToJson(_ExemptionList instance) =>
    <String, dynamic>{
      'exemptions': instance.exemptions.map((e) => e.toJson()).toList(),
    };

_IssuerDepartment _$IssuerDepartmentFromJson(Map<String, dynamic> json) =>
    _IssuerDepartment(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      categories:
          (json['categories'] as List<dynamic>?)
              ?.map((e) => Named.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Named>[],
    );

Map<String, dynamic> _$IssuerDepartmentToJson(_IssuerDepartment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'categories': instance.categories.map((e) => e.toJson()).toList(),
    };

_ExemptionOptions _$ExemptionOptionsFromJson(Map<String, dynamic> json) =>
    _ExemptionOptions(
      canIssue: json['can_issue'] as bool? ?? false,
      canOffCampus: json['can_off_campus'] as bool? ?? false,
      departments:
          (json['departments'] as List<dynamic>?)
              ?.map((e) => IssuerDepartment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <IssuerDepartment>[],
      today: json['today'] as String?,
    );

Map<String, dynamic> _$ExemptionOptionsToJson(_ExemptionOptions instance) =>
    <String, dynamic>{
      'can_issue': instance.canIssue,
      'can_off_campus': instance.canOffCampus,
      'departments': instance.departments.map((e) => e.toJson()).toList(),
      'today': instance.today,
    };

_ExemptGroup _$ExemptGroupFromJson(Map<String, dynamic> json) => _ExemptGroup(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
  subject: json['subject'] as String? ?? '',
  typeLabel: json['type_label'] as String? ?? '',
);

Map<String, dynamic> _$ExemptGroupToJson(_ExemptGroup instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'subject': instance.subject,
      'type_label': instance.typeLabel,
    };

_ExemptClash _$ExemptClashFromJson(Map<String, dynamic> json) => _ExemptClash(
  student: (json['student'] as num).toInt(),
  name: json['name'] as String? ?? '',
  subject: json['subject'] as String?,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$ExemptClashToJson(_ExemptClash instance) =>
    <String, dynamic>{
      'student': instance.student,
      'name': instance.name,
      'subject': instance.subject,
      'reason': instance.reason,
    };

_ExemptPreview _$ExemptPreviewFromJson(Map<String, dynamic> json) =>
    _ExemptPreview(
      blocked:
          (json['blocked'] as List<dynamic>?)
              ?.map((e) => ExemptClash.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ExemptClash>[],
      clashes:
          (json['clashes'] as List<dynamic>?)
              ?.map((e) => ExemptClash.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ExemptClash>[],
      classes: (json['classes'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ExemptPreviewToJson(_ExemptPreview instance) =>
    <String, dynamic>{
      'blocked': instance.blocked.map((e) => e.toJson()).toList(),
      'clashes': instance.clashes.map((e) => e.toJson()).toList(),
      'classes': instance.classes,
    };
