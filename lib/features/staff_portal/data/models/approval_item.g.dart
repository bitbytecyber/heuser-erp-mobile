// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approval_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApprovalItem _$ApprovalItemFromJson(Map<String, dynamic> json) =>
    _ApprovalItem(
      kind: $enumDecode(
        _$ApprovalKindEnumMap,
        json['kind'],
        unknownValue: ApprovalKind.unknown,
      ),
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      code: json['code'] as String? ?? '',
      filedAt: json['filed_at'] as String?,
      reason: json['reason'] as String? ?? '',
      student: (json['student'] as num?)?.toInt(),
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      days: (json['days'] as num?)?.toInt(),
      via: json['via'] as String?,
      coversAssessment: json['covers_assessment'] as bool? ?? false,
      receivedBeforeTheDay: json['received_before_the_day'] as bool?,
      documentUrl: json['document_url'] as String?,
      subject: json['subject'] as String?,
      route: json['route'] as String?,
      raisedBy: json['raised_by'] as String?,
      programme: json['programme'] as String?,
      group: json['group'] as String?,
      filedAs: json['filed_as'] as String?,
      withdrawalReason: json['withdrawal_reason'] as String?,
      withdrawnOn: json['withdrawn_on'] as String?,
      audience: json['audience'] as String?,
      leaveType: json['leave_type'] as String?,
      halfDay: json['half_day'] as bool? ?? false,
      application: (json['application'] as num?)?.toInt(),
      offer: (json['offer'] as num?)?.toInt(),
      version: (json['version'] as num?)?.toInt(),
      held: json['held'] as bool? ?? false,
      holdNote: json['hold_note'] as String? ?? '',
      heldAt: json['held_at'] as String?,
      deadline: json['deadline'] as String?,
      conditions: json['conditions'] as String? ?? '',
      scholarships:
          (json['scholarships'] as List<dynamic>?)
              ?.map((e) => OfferGrant.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <OfferGrant>[],
      scholarshipPercent: json['scholarship_percent'] as String?,
      dueNow: json['due_now'] as String?,
      monthly: json['monthly'] as String?,
      fees:
          (json['fees'] as List<dynamic>?)
              ?.map((e) => OfferFeeLine.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <OfferFeeLine>[],
      plan: json['plan'] as String?,
    );

Map<String, dynamic> _$ApprovalItemToJson(_ApprovalItem instance) =>
    <String, dynamic>{
      'kind': _$ApprovalKindEnumMap[instance.kind]!,
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'filed_at': instance.filedAt,
      'reason': instance.reason,
      'student': instance.student,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'days': instance.days,
      'via': instance.via,
      'covers_assessment': instance.coversAssessment,
      'received_before_the_day': instance.receivedBeforeTheDay,
      'document_url': instance.documentUrl,
      'subject': instance.subject,
      'route': instance.route,
      'raised_by': instance.raisedBy,
      'programme': instance.programme,
      'group': instance.group,
      'filed_as': instance.filedAs,
      'withdrawal_reason': instance.withdrawalReason,
      'withdrawn_on': instance.withdrawnOn,
      'audience': instance.audience,
      'leave_type': instance.leaveType,
      'half_day': instance.halfDay,
      'application': instance.application,
      'offer': instance.offer,
      'version': instance.version,
      'held': instance.held,
      'hold_note': instance.holdNote,
      'held_at': instance.heldAt,
      'deadline': instance.deadline,
      'conditions': instance.conditions,
      'scholarships': instance.scholarships.map((e) => e.toJson()).toList(),
      'scholarship_percent': instance.scholarshipPercent,
      'due_now': instance.dueNow,
      'monthly': instance.monthly,
      'fees': instance.fees.map((e) => e.toJson()).toList(),
      'plan': instance.plan,
    };

const _$ApprovalKindEnumMap = {
  ApprovalKind.leave: 'leave',
  ApprovalKind.tutor: 'tutor',
  ApprovalKind.crpAppeal: 'crp_appeal',
  ApprovalKind.staffLeave: 'staff_leave',
  ApprovalKind.admOffer: 'adm_offer',
  ApprovalKind.admPlan: 'adm_plan',
  ApprovalKind.admRejection: 'adm_rejection',
  ApprovalKind.admInterviewer: 'adm_interviewer',
  ApprovalKind.unknown: 'unknown',
};

_ApprovalsInbox _$ApprovalsInboxFromJson(Map<String, dynamic> json) =>
    _ApprovalsInbox(
      campus: CampusRef.fromJson(json['campus'] as Map<String, dynamic>),
      kinds:
          (json['kinds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ApprovalItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ApprovalItem>[],
    );

Map<String, dynamic> _$ApprovalsInboxToJson(_ApprovalsInbox instance) =>
    <String, dynamic>{
      'campus': instance.campus.toJson(),
      'kinds': instance.kinds,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_TutorFacts _$TutorFactsFromJson(Map<String, dynamic> json) => _TutorFacts(
  band: json['band'] as String?,
  average: (json['average'] as num?)?.toDouble(),
  attendance: (json['attendance'] as num?)?.toDouble(),
  blocks:
      (json['blocks'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$TutorFactsToJson(_TutorFacts instance) =>
    <String, dynamic>{
      'band': instance.band,
      'average': instance.average,
      'attendance': instance.attendance,
      'blocks': instance.blocks,
    };

_FoundStudent _$FoundStudentFromJson(Map<String, dynamic> json) =>
    _FoundStudent(
      id: (json['id'] as num).toInt(),
      fullName: json['full_name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
      avatar: json['avatar'] as String?,
      status: json['database_status_display'] as String? ?? '',
      frozen: json['frozen'] as bool? ?? false,
      flagged: json['flagged'] as bool? ?? false,
    );

Map<String, dynamic> _$FoundStudentToJson(_FoundStudent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'std_id': instance.stdId,
      'avatar': instance.avatar,
      'database_status_display': instance.status,
      'frozen': instance.frozen,
      'flagged': instance.flagged,
    };
