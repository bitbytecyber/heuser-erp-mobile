// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_leave.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaveBalance _$LeaveBalanceFromJson(Map<String, dynamic> json) =>
    _LeaveBalance(
      leaveType: json['leave_type'] as String,
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
      deductsBalance: json['deducts_balance'] as bool? ?? true,
      countsAsPaid: json['counts_as_paid'] as bool? ?? true,
      opening: json['opening'] as String? ?? '0',
      granted: json['granted'] as String? ?? '0',
      remaining: json['remaining'] as String? ?? '0',
      used: json['used'] as String? ?? '0',
    );

Map<String, dynamic> _$LeaveBalanceToJson(_LeaveBalance instance) =>
    <String, dynamic>{
      'leave_type': instance.leaveType,
      'code': instance.code,
      'name': instance.name,
      'deducts_balance': instance.deductsBalance,
      'counts_as_paid': instance.countsAsPaid,
      'opening': instance.opening,
      'granted': instance.granted,
      'remaining': instance.remaining,
      'used': instance.used,
    };

_PendingAdjustments _$PendingAdjustmentsFromJson(Map<String, dynamic> json) =>
    _PendingAdjustments(
      count: (json['count'] as num?)?.toInt() ?? 0,
      daysOwed: json['days_owed'] as String? ?? '0',
    );

Map<String, dynamic> _$PendingAdjustmentsToJson(_PendingAdjustments instance) =>
    <String, dynamic>{'count': instance.count, 'days_owed': instance.daysOwed};

_LeaveAttendance _$LeaveAttendanceFromJson(Map<String, dynamic> json) =>
    _LeaveAttendance(
      requireCheckout: json['require_checkout'] as bool? ?? false,
      pendingAdjustments: json['pending_adjustments'] == null
          ? const PendingAdjustments()
          : PendingAdjustments.fromJson(
              json['pending_adjustments'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$LeaveAttendanceToJson(_LeaveAttendance instance) =>
    <String, dynamic>{
      'require_checkout': instance.requireCheckout,
      'pending_adjustments': instance.pendingAdjustments.toJson(),
    };

_LeaveCycle _$LeaveCycleFromJson(Map<String, dynamic> json) => _LeaveCycle(
  start: json['start'] as String? ?? '',
  end: json['end'] as String? ?? '',
  label: json['label'] as String? ?? '',
);

Map<String, dynamic> _$LeaveCycleToJson(_LeaveCycle instance) =>
    <String, dynamic>{
      'start': instance.start,
      'end': instance.end,
      'label': instance.label,
    };

_LeaveBalances _$LeaveBalancesFromJson(Map<String, dynamic> json) =>
    _LeaveBalances(
      year: (json['year'] as num?)?.toInt() ?? 0,
      balances:
          (json['balances'] as List<dynamic>?)
              ?.map((e) => LeaveBalance.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <LeaveBalance>[],
      onRoster: json['on_roster'] as bool? ?? false,
      cycle: json['cycle'] == null
          ? null
          : LeaveCycle.fromJson(json['cycle'] as Map<String, dynamic>),
      attendance: json['attendance'] == null
          ? null
          : LeaveAttendance.fromJson(
              json['attendance'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$LeaveBalancesToJson(_LeaveBalances instance) =>
    <String, dynamic>{
      'year': instance.year,
      'balances': instance.balances.map((e) => e.toJson()).toList(),
      'on_roster': instance.onRoster,
      'cycle': instance.cycle?.toJson(),
      'attendance': instance.attendance?.toJson(),
    };

_StaffLeaveType _$StaffLeaveTypeFromJson(Map<String, dynamic> json) =>
    _StaffLeaveType(
      id: json['id'] as String,
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
      deductsBalance: json['deducts_balance'] as bool? ?? true,
    );

Map<String, dynamic> _$StaffLeaveTypeToJson(_StaffLeaveType instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'deducts_balance': instance.deductsBalance,
    };

_StaffLeaveRequest _$StaffLeaveRequestFromJson(Map<String, dynamic> json) =>
    _StaffLeaveRequest(
      id: json['id'] as String,
      leaveType: json['leave_type'] as String?,
      leaveTypeName: json['leave_type_name'] as String? ?? '',
      fromDate: json['from_date'] as String? ?? '',
      toDate: json['to_date'] as String? ?? '',
      days: json['days'] as num? ?? 0,
      halfDay: json['half_day'] as bool? ?? false,
      reason: json['reason'] as String? ?? '',
      status: json['status'] as String? ?? 'pending',
      statusLabel: json['status_label'] as String? ?? '',
      decisionNote: json['decision_note'] as String? ?? '',
      decidedAt: json['decided_at'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$StaffLeaveRequestToJson(_StaffLeaveRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'leave_type': instance.leaveType,
      'leave_type_name': instance.leaveTypeName,
      'from_date': instance.fromDate,
      'to_date': instance.toDate,
      'days': instance.days,
      'half_day': instance.halfDay,
      'reason': instance.reason,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'decision_note': instance.decisionNote,
      'decided_at': instance.decidedAt,
      'created_at': instance.createdAt,
    };

_MyLeave _$MyLeaveFromJson(Map<String, dynamic> json) => _MyLeave(
  balances: json['balances'] == null
      ? const LeaveBalances()
      : LeaveBalances.fromJson(json['balances'] as Map<String, dynamic>),
  requests:
      (json['requests'] as List<dynamic>?)
          ?.map((e) => StaffLeaveRequest.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StaffLeaveRequest>[],
  types:
      (json['types'] as List<dynamic>?)
          ?.map((e) => StaffLeaveType.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StaffLeaveType>[],
);

Map<String, dynamic> _$MyLeaveToJson(_MyLeave instance) => <String, dynamic>{
  'balances': instance.balances.toJson(),
  'requests': instance.requests.map((e) => e.toJson()).toList(),
  'types': instance.types.map((e) => e.toJson()).toList(),
};
