// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_home.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CampusRef _$CampusRefFromJson(Map<String, dynamic> json) => _CampusRef(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
);

Map<String, dynamic> _$CampusRefToJson(_CampusRef instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_BoardTally _$BoardTallyFromJson(Map<String, dynamic> json) => _BoardTally(
  key: json['key'] as String?,
  label: json['label'] as String? ?? '',
  strength: (json['strength'] as num?)?.toInt() ?? 0,
  inNow: (json['in'] as num?)?.toInt() ?? 0,
  out: (json['out'] as num?)?.toInt() ?? 0,
  late: (json['late'] as num?)?.toInt() ?? 0,
  absent: (json['absent'] as num?)?.toInt() ?? 0,
  leave: (json['leave'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$BoardTallyToJson(_BoardTally instance) =>
    <String, dynamic>{
      'key': instance.key,
      'label': instance.label,
      'strength': instance.strength,
      'in': instance.inNow,
      'out': instance.out,
      'late': instance.late,
      'absent': instance.absent,
      'leave': instance.leave,
    };

_LiveBoard _$LiveBoardFromJson(Map<String, dynamic> json) => _LiveBoard(
  asOf: json['as_of'] as String,
  totals: BoardTally.fromJson(json['totals'] as Map<String, dynamic>),
  groups:
      (json['groups'] as List<dynamic>?)
          ?.map((e) => BoardTally.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BoardTally>[],
);

Map<String, dynamic> _$LiveBoardToJson(_LiveBoard instance) =>
    <String, dynamic>{
      'as_of': instance.asOf,
      'totals': instance.totals.toJson(),
      'groups': instance.groups.map((e) => e.toJson()).toList(),
    };

_RegisterToday _$RegisterTodayFromJson(Map<String, dynamic> json) =>
    _RegisterToday(
      percent: (json['percent'] as num?)?.toDouble(),
      classes: (json['classes'] as num?)?.toInt() ?? 0,
      classesMarked: (json['classes_marked'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$RegisterTodayToJson(_RegisterToday instance) =>
    <String, dynamic>{
      'percent': instance.percent,
      'classes': instance.classes,
      'classes_marked': instance.classesMarked,
    };

_ApprovalCounts _$ApprovalCountsFromJson(Map<String, dynamic> json) =>
    _ApprovalCounts(
      kinds:
          (json['kinds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      counts:
          (json['counts'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      total: (json['total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ApprovalCountsToJson(_ApprovalCounts instance) =>
    <String, dynamic>{
      'kinds': instance.kinds,
      'counts': instance.counts,
      'total': instance.total,
    };

_AdmissionsToday _$AdmissionsTodayFromJson(Map<String, dynamic> json) =>
    _AdmissionsToday(
      pipeline: (json['pipeline'] as num?)?.toInt() ?? 0,
      interviewsToday: (json['interviews_today'] as num?)?.toInt() ?? 0,
      offersToApprove: (json['offers_to_approve'] as num?)?.toInt() ?? 0,
      toEnrol: (json['to_enrol'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AdmissionsTodayToJson(_AdmissionsToday instance) =>
    <String, dynamic>{
      'pipeline': instance.pipeline,
      'interviews_today': instance.interviewsToday,
      'offers_to_approve': instance.offersToApprove,
      'to_enrol': instance.toEnrol,
    };

_HelpdeskToday _$HelpdeskTodayFromJson(Map<String, dynamic> json) =>
    _HelpdeskToday(queue: json['queue'] as bool? ?? false);

Map<String, dynamic> _$HelpdeskTodayToJson(_HelpdeskToday instance) =>
    <String, dynamic>{'queue': instance.queue};

_StaffHome _$StaffHomeFromJson(Map<String, dynamic> json) => _StaffHome(
  date: json['date'] as String,
  campus: CampusRef.fromJson(json['campus'] as Map<String, dynamic>),
  board: json['board'] == null
      ? null
      : LiveBoard.fromJson(json['board'] as Map<String, dynamic>),
  register: json['register'] == null
      ? null
      : RegisterToday.fromJson(json['register'] as Map<String, dynamic>),
  approvals: json['approvals'] == null
      ? const ApprovalCounts()
      : ApprovalCounts.fromJson(json['approvals'] as Map<String, dynamic>),
  admissions: json['admissions'] == null
      ? null
      : AdmissionsToday.fromJson(json['admissions'] as Map<String, dynamic>),
  helpdesk: json['helpdesk'] == null
      ? null
      : HelpdeskToday.fromJson(json['helpdesk'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StaffHomeToJson(_StaffHome instance) =>
    <String, dynamic>{
      'date': instance.date,
      'campus': instance.campus.toJson(),
      'board': instance.board?.toJson(),
      'register': instance.register?.toJson(),
      'approvals': instance.approvals.toJson(),
      'admissions': instance.admissions?.toJson(),
      'helpdesk': instance.helpdesk?.toJson(),
    };

_BoardStudent _$BoardStudentFromJson(Map<String, dynamic> json) =>
    _BoardStudent(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
      group: json['group'] as String? ?? '',
      at: json['at'] as String?,
    );

Map<String, dynamic> _$BoardStudentToJson(_BoardStudent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'std_id': instance.stdId,
      'group': instance.group,
      'at': instance.at,
    };
