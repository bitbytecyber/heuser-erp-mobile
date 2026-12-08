// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_leave.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentLeave _$StudentLeaveFromJson(Map<String, dynamic> json) =>
    _StudentLeave(
      leave:
          (json['leave'] as List<dynamic>?)
              ?.map((e) => LeaveRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <LeaveRow>[],
      absences:
          (json['absences'] as List<dynamic>?)
              ?.map((e) => AbsenceRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AbsenceRow>[],
      access: json['access'] as String?,
    );

Map<String, dynamic> _$StudentLeaveToJson(_StudentLeave instance) =>
    <String, dynamic>{
      'leave': instance.leave.map((e) => e.toJson()).toList(),
      'absences': instance.absences.map((e) => e.toJson()).toList(),
      'access': instance.access,
    };

_LeaveRow _$LeaveRowFromJson(Map<String, dynamic> json) => _LeaveRow(
  id: (json['id'] as num).toInt(),
  startDate: json['start_date'] as String,
  endDate: json['end_date'] as String,
  days: (json['days'] as num?)?.toInt() ?? 1,
  reason: json['reason'] as String? ?? '',
  status:
      $enumDecodeNullable(
        _$LeaveStatusEnumMap,
        json['status'],
        unknownValue: LeaveStatus.unknown,
      ) ??
      LeaveStatus.pending,
  receivedAt: json['received_at'] as String?,
  via: json['via'] as String? ?? '',
  askedBy: json['asked_by'] as String? ?? '',
  afterAbsence: json['after_absence'] as bool? ?? false,
  hasDocument: json['has_document'] as bool? ?? false,
  coversAssessment: json['covers_assessment'] as bool? ?? false,
  canWithdraw: json['can_withdraw'] as bool? ?? false,
);

Map<String, dynamic> _$LeaveRowToJson(_LeaveRow instance) => <String, dynamic>{
  'id': instance.id,
  'start_date': instance.startDate,
  'end_date': instance.endDate,
  'days': instance.days,
  'reason': instance.reason,
  'status': _$LeaveStatusEnumMap[instance.status]!,
  'received_at': instance.receivedAt,
  'via': instance.via,
  'asked_by': instance.askedBy,
  'after_absence': instance.afterAbsence,
  'has_document': instance.hasDocument,
  'covers_assessment': instance.coversAssessment,
  'can_withdraw': instance.canWithdraw,
};

const _$LeaveStatusEnumMap = {
  LeaveStatus.pending: 'pending',
  LeaveStatus.approved: 'approved',
  LeaveStatus.declined: 'declined',
  LeaveStatus.withdrawn: 'withdrawn',
  LeaveStatus.unknown: 'unknown',
};

_AbsenceRow _$AbsenceRowFromJson(Map<String, dynamic> json) => _AbsenceRow(
  date: json['date'] as String,
  id: (json['id'] as num?)?.toInt(),
  status: json['status'] as String? ?? '',
  documentsReceivedOn: json['documents_received_on'] as String?,
  decision: json['decision'] as String? ?? '',
  counts: json['counts'] as bool?,
  runningCount: (json['running_count'] as num?)?.toInt(),
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map((e) => AbsenceDocument.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsenceDocument>[],
  documentsDueBy: json['documents_due_by'] as String?,
  canSendDocuments: json['can_send_documents'] as bool? ?? false,
);

Map<String, dynamic> _$AbsenceRowToJson(_AbsenceRow instance) =>
    <String, dynamic>{
      'date': instance.date,
      'id': instance.id,
      'status': instance.status,
      'documents_received_on': instance.documentsReceivedOn,
      'decision': instance.decision,
      'counts': instance.counts,
      'running_count': instance.runningCount,
      'documents': instance.documents.map((e) => e.toJson()).toList(),
      'documents_due_by': instance.documentsDueBy,
      'can_send_documents': instance.canSendDocuments,
    };

_AbsenceDocument _$AbsenceDocumentFromJson(Map<String, dynamic> json) =>
    _AbsenceDocument(
      name: json['name'] as String? ?? '',
      uploadedAt: json['uploaded_at'] as String?,
    );

Map<String, dynamic> _$AbsenceDocumentToJson(_AbsenceDocument instance) =>
    <String, dynamic>{
      'name': instance.name,
      'uploaded_at': instance.uploadedAt,
    };
