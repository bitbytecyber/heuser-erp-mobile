// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_complaint.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffPerson _$StaffPersonFromJson(Map<String, dynamic> json) => _StaffPerson(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
  code: json['code'] as String? ?? '',
  department: json['department'] as String? ?? '',
  designation: json['designation'] as String? ?? '',
);

Map<String, dynamic> _$StaffPersonToJson(_StaffPerson instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'department': instance.department,
      'designation': instance.designation,
    };

_HrHistoryLine _$HrHistoryLineFromJson(Map<String, dynamic> json) =>
    _HrHistoryLine(
      at: json['at'] as String?,
      by: json['by'] as String?,
      text: json['text'] as String? ?? '',
    );

Map<String, dynamic> _$HrHistoryLineToJson(_HrHistoryLine instance) =>
    <String, dynamic>{
      'at': instance.at,
      'by': instance.by,
      'text': instance.text,
    };

_StaffComplaint _$StaffComplaintFromJson(Map<String, dynamic> json) =>
    _StaffComplaint(
      id: (json['id'] as num).toInt(),
      complainant: StaffPerson.fromJson(
        json['complainant'] as Map<String, dynamic>,
      ),
      subjects:
          (json['subjects'] as List<dynamic>?)
              ?.map((e) => StaffPerson.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StaffPerson>[],
      category: json['category'] as String? ?? 'other',
      categoryLabel: json['category_label'] as String? ?? '',
      description: json['description'] as String? ?? '',
      incidentOn: json['incident_on'] as String?,
      status: json['status'] as String? ?? 'open',
      statusLabel: json['status_label'] as String? ?? '',
      outcome: json['outcome'] as String? ?? '',
      filedBy: json['filed_by'] as String?,
      filedAt: json['filed_at'] as String?,
      closedAt: json['closed_at'] as String?,
      history:
          (json['history'] as List<dynamic>?)
              ?.map((e) => HrHistoryLine.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HrHistoryLine>[],
    );

Map<String, dynamic> _$StaffComplaintToJson(_StaffComplaint instance) =>
    <String, dynamic>{
      'id': instance.id,
      'complainant': instance.complainant.toJson(),
      'subjects': instance.subjects.map((e) => e.toJson()).toList(),
      'category': instance.category,
      'category_label': instance.categoryLabel,
      'description': instance.description,
      'incident_on': instance.incidentOn,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'outcome': instance.outcome,
      'filed_by': instance.filedBy,
      'filed_at': instance.filedAt,
      'closed_at': instance.closedAt,
      'history': instance.history.map((e) => e.toJson()).toList(),
    };

_ComplaintList _$ComplaintListFromJson(Map<String, dynamic> json) =>
    _ComplaintList(
      complaints:
          (json['complaints'] as List<dynamic>?)
              ?.map((e) => StaffComplaint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StaffComplaint>[],
      canManage: json['can_manage'] as bool? ?? false,
    );

Map<String, dynamic> _$ComplaintListToJson(_ComplaintList instance) =>
    <String, dynamic>{
      'complaints': instance.complaints.map((e) => e.toJson()).toList(),
      'can_manage': instance.canManage,
    };

_HrChoice _$HrChoiceFromJson(Map<String, dynamic> json) => _HrChoice(
  value: json['value'] as String,
  label: json['label'] as String? ?? '',
);

Map<String, dynamic> _$HrChoiceToJson(_HrChoice instance) => <String, dynamic>{
  'value': instance.value,
  'label': instance.label,
};

_ComplaintOptions _$ComplaintOptionsFromJson(Map<String, dynamic> json) =>
    _ComplaintOptions(
      employees:
          (json['employees'] as List<dynamic>?)
              ?.map((e) => StaffPerson.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StaffPerson>[],
      complaintCategories:
          (json['complaint_categories'] as List<dynamic>?)
              ?.map((e) => HrChoice.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HrChoice>[],
    );

Map<String, dynamic> _$ComplaintOptionsToJson(_ComplaintOptions instance) =>
    <String, dynamic>{
      'employees': instance.employees.map((e) => e.toJson()).toList(),
      'complaint_categories': instance.complaintCategories
          .map((e) => e.toJson())
          .toList(),
    };
