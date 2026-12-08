// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_extras.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardHomework _$WardHomeworkFromJson(Map<String, dynamic> json) =>
    _WardHomework(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => WardAssignment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WardAssignment>[],
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$WardHomeworkToJson(_WardHomework instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'count': instance.count,
    };

_WardAssignment _$WardAssignmentFromJson(Map<String, dynamic> json) =>
    _WardAssignment(
      id: json['id'] as String,
      subject: json['subject'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      assignmentType: json['assignment_type'] as String? ?? '',
      teacherName: json['teacher_name'] as String? ?? '',
      assignedDate: json['assigned_date'] as String?,
      dueDate: json['due_date'] as String?,
      dueDateEnabled: json['due_date_enabled'] as bool? ?? true,
      status: json['status'] as String? ?? 'pending',
      maxMarks: json['max_marks'] as num?,
      marksObtained: json['marks_obtained'] as num?,
    );

Map<String, dynamic> _$WardAssignmentToJson(_WardAssignment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'subject': instance.subject,
      'title': instance.title,
      'description': instance.description,
      'assignment_type': instance.assignmentType,
      'teacher_name': instance.teacherName,
      'assigned_date': instance.assignedDate,
      'due_date': instance.dueDate,
      'due_date_enabled': instance.dueDateEnabled,
      'status': instance.status,
      'max_marks': instance.maxMarks,
      'marks_obtained': instance.marksObtained,
    };

_WardExams _$WardExamsFromJson(Map<String, dynamic> json) => _WardExams(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ExamSchedule.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ExamSchedule>[],
);

Map<String, dynamic> _$WardExamsToJson(_WardExams instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

_ExamSchedule _$ExamScheduleFromJson(Map<String, dynamic> json) =>
    _ExamSchedule(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      assessmentGroup: json['assessment_group'] as String? ?? '',
      academicTerm: json['academic_term'] as String? ?? '',
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      hasExplicitTimes: json['has_explicit_times'] as bool? ?? true,
      note: json['note'] as String? ?? '',
      exams:
          (json['exams'] as List<dynamic>?)
              ?.map((e) => ExamSitting.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ExamSitting>[],
    );

Map<String, dynamic> _$ExamScheduleToJson(_ExamSchedule instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'assessment_group': instance.assessmentGroup,
      'academic_term': instance.academicTerm,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'has_explicit_times': instance.hasExplicitTimes,
      'note': instance.note,
      'exams': instance.exams.map((e) => e.toJson()).toList(),
    };

_ExamSitting _$ExamSittingFromJson(Map<String, dynamic> json) => _ExamSitting(
  id: (json['id'] as num).toInt(),
  date: json['date'] as String,
  subject: json['subject'] as String? ?? '',
  startTime: json['start_time'] as String?,
  endTime: json['end_time'] as String?,
  durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
  room: json['room'] as String? ?? '',
);

Map<String, dynamic> _$ExamSittingToJson(_ExamSitting instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'subject': instance.subject,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'duration_minutes': instance.durationMinutes,
      'room': instance.room,
    };

_WardChallans _$WardChallansFromJson(Map<String, dynamic> json) =>
    _WardChallans(
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => ChildChallan.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ChildChallan>[],
    );

Map<String, dynamic> _$WardChallansToJson(_WardChallans instance) =>
    <String, dynamic>{
      'results': instance.results.map((e) => e.toJson()).toList(),
    };

_ChildChallan _$ChildChallanFromJson(Map<String, dynamic> json) =>
    _ChildChallan(
      id: (json['id'] as num).toInt(),
      voucherNo: json['voucher_no'] as String? ?? '',
      feeTitle: json['fee_title'] as String? ?? '',
      issueDate: json['issue_date'] as String?,
      dueDate: json['due_date'] as String?,
      expiryDate: json['expiry_date'] as String?,
      bankName: json['bank_name'] as String? ?? '',
      totalFee: json['total_fee'] as num? ?? 0,
      hasPdf: json['has_pdf'] as bool? ?? false,
    );

Map<String, dynamic> _$ChildChallanToJson(_ChildChallan instance) =>
    <String, dynamic>{
      'id': instance.id,
      'voucher_no': instance.voucherNo,
      'fee_title': instance.feeTitle,
      'issue_date': instance.issueDate,
      'due_date': instance.dueDate,
      'expiry_date': instance.expiryDate,
      'bank_name': instance.bankName,
      'total_fee': instance.totalFee,
      'has_pdf': instance.hasPdf,
    };

_WardCrp _$WardCrpFromJson(Map<String, dynamic> json) => _WardCrp(
  places:
      (json['places'] as List<dynamic>?)
          ?.map((e) => CrpPlace.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CrpPlace>[],
  blocked: json['blocked'] as bool? ?? false,
);

Map<String, dynamic> _$WardCrpToJson(_WardCrp instance) => <String, dynamic>{
  'places': instance.places.map((e) => e.toJson()).toList(),
  'blocked': instance.blocked,
};
