// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptm_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PtmRequest _$PtmRequestFromJson(Map<String, dynamic> json) => _PtmRequest(
  id: json['id'] as String,
  student: (json['student'] as num).toInt(),
  studentName: json['student_name'] as String? ?? '',
  studentStdId: json['student_std_id'] as String? ?? '',
  guardianName: json['guardian_name'] as String?,
  guardianNames:
      (json['guardian_names'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  requesterName: json['requester_name'] as String? ?? '',
  teacherName: json['teacher_name'] as String?,
  subject: json['subject'] as String? ?? '',
  message: json['message'] as String? ?? '',
  action: json['action'] as String? ?? 'general_update',
  actionDisplay: json['action_display'] as String? ?? '',
  ptmTime: json['ptm_time'] as String?,
  status: json['status'] as String? ?? 'pending',
  comment: json['admin_comment'] as String? ?? '',
  respondedByName: json['responded_by_name'] as String?,
  respondedAt: json['responded_at'] as String?,
  createdAt: json['created_at'] as String?,
);

Map<String, dynamic> _$PtmRequestToJson(_PtmRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'student_name': instance.studentName,
      'student_std_id': instance.studentStdId,
      'guardian_name': instance.guardianName,
      'guardian_names': instance.guardianNames,
      'requester_name': instance.requesterName,
      'teacher_name': instance.teacherName,
      'subject': instance.subject,
      'message': instance.message,
      'action': instance.action,
      'action_display': instance.actionDisplay,
      'ptm_time': instance.ptmTime,
      'status': instance.status,
      'admin_comment': instance.comment,
      'responded_by_name': instance.respondedByName,
      'responded_at': instance.respondedAt,
      'created_at': instance.createdAt,
    };

_PtmPage _$PtmPageFromJson(Map<String, dynamic> json) => _PtmPage(
  count: (json['count'] as num?)?.toInt() ?? 0,
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => PtmRequest.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PtmRequest>[],
);

Map<String, dynamic> _$PtmPageToJson(_PtmPage instance) => <String, dynamic>{
  'count': instance.count,
  'results': instance.results.map((e) => e.toJson()).toList(),
};

_GuardianContact _$GuardianContactFromJson(Map<String, dynamic> json) =>
    _GuardianContact(
      guardianId: (json['guardian_id'] as num).toInt(),
      fullName: json['full_name'] as String? ?? '',
      relationship: json['relationship_type'] as String? ?? '',
      isPrimary: json['is_primary_contact'] as bool? ?? false,
    );

Map<String, dynamic> _$GuardianContactToJson(_GuardianContact instance) =>
    <String, dynamic>{
      'guardian_id': instance.guardianId,
      'full_name': instance.fullName,
      'relationship_type': instance.relationship,
      'is_primary_contact': instance.isPrimary,
    };

_PtmSelf _$PtmSelfFromJson(Map<String, dynamic> json) => _PtmSelf(
  teacher: (json['teacher'] as num?)?.toInt(),
  teacherName: json['teacher_name'] as String? ?? '',
  email: json['email'] as String? ?? '',
);

Map<String, dynamic> _$PtmSelfToJson(_PtmSelf instance) => <String, dynamic>{
  'teacher': instance.teacher,
  'teacher_name': instance.teacherName,
  'email': instance.email,
};
