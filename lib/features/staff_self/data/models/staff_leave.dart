import 'package:freezed_annotation/freezed_annotation.dart';

part 'staff_leave.freezed.dart';
part 'staff_leave.g.dart';

/// One leave type's balance this year (`me/leave-balances/`, decimal
/// strings in days).
@freezed
abstract class LeaveBalance with _$LeaveBalance {
  /// Creates the balance.
  const factory LeaveBalance({
    @JsonKey(name: 'leave_type') required String leaveType,
    @Default('') String code,
    @Default('') String name,
    @JsonKey(name: 'deducts_balance') @Default(true) bool deductsBalance,
    @JsonKey(name: 'counts_as_paid') @Default(true) bool countsAsPaid,
    @Default('0') String opening,
    @Default('0') String granted,
    @Default('0') String remaining,
    @Default('0') String used,
  }) = _LeaveBalance;

  /// From JSON.
  factory LeaveBalance.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceFromJson(json);
}

/// What the attendance rules say this person owes but nobody has settled.
@freezed
abstract class PendingAdjustments with _$PendingAdjustments {
  /// Creates the figures.
  const factory PendingAdjustments({
    @Default(0) int count,
    @JsonKey(name: 'days_owed') @Default('0') String daysOwed,
  }) = _PendingAdjustments;

  /// From JSON.
  factory PendingAdjustments.fromJson(Map<String, dynamic> json) =>
      _$PendingAdjustmentsFromJson(json);
}

/// The attendance facts riding with the balances.
@freezed
abstract class LeaveAttendance with _$LeaveAttendance {
  /// Creates the facts.
  const factory LeaveAttendance({
    @JsonKey(name: 'require_checkout') @Default(false) bool requireCheckout,
    @JsonKey(name: 'pending_adjustments')
    @Default(PendingAdjustments())
    PendingAdjustments pendingAdjustments,
  }) = _LeaveAttendance;

  /// From JSON.
  factory LeaveAttendance.fromJson(Map<String, dynamic> json) =>
      _$LeaveAttendanceFromJson(json);
}

/// The current penalty cycle.
@freezed
abstract class LeaveCycle with _$LeaveCycle {
  /// Creates the cycle.
  const factory LeaveCycle({
    @Default('') String start,
    @Default('') String end,
    @Default('') String label,
  }) = _LeaveCycle;

  /// From JSON.
  factory LeaveCycle.fromJson(Map<String, dynamic> json) =>
      _$LeaveCycleFromJson(json);
}

/// `GET me/leave-balances/?campus=`: your own balances, or `onRoster:
/// false` when you are not on this campus's attendance roster.
@freezed
abstract class LeaveBalances with _$LeaveBalances {
  /// Creates the balances.
  const factory LeaveBalances({
    @Default(0) int year,
    @Default(<LeaveBalance>[]) List<LeaveBalance> balances,
    @JsonKey(name: 'on_roster') @Default(false) bool onRoster,
    LeaveCycle? cycle,
    LeaveAttendance? attendance,
  }) = _LeaveBalances;

  /// From JSON.
  factory LeaveBalances.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalancesFromJson(json);
}

/// An active leave type at the campus (`me/leave-types/`).
@freezed
abstract class StaffLeaveType with _$StaffLeaveType {
  /// Creates the type.
  const factory StaffLeaveType({
    required String id,
    @Default('') String code,
    @Default('') String name,
    @JsonKey(name: 'deducts_balance') @Default(true) bool deductsBalance,
  }) = _StaffLeaveType;

  /// From JSON.
  factory StaffLeaveType.fromJson(Map<String, dynamic> json) =>
      _$StaffLeaveTypeFromJson(json);
}

/// A leave request you made (`staff_leave` `LeaveRequestSerializer`).
@freezed
abstract class StaffLeaveRequest with _$StaffLeaveRequest {
  /// Creates the request.
  const factory StaffLeaveRequest({
    required String id,
    @JsonKey(name: 'leave_type') String? leaveType,
    @JsonKey(name: 'leave_type_name') @Default('') String leaveTypeName,
    @JsonKey(name: 'from_date') @Default('') String fromDate,
    @JsonKey(name: 'to_date') @Default('') String toDate,
    @Default(0) num days,
    @JsonKey(name: 'half_day') @Default(false) bool halfDay,
    @Default('') String reason,
    @Default('pending') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'decision_note') @Default('') String decisionNote,
    @JsonKey(name: 'decided_at') String? decidedAt,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _StaffLeaveRequest;
  const StaffLeaveRequest._();

  /// From JSON.
  factory StaffLeaveRequest.fromJson(Map<String, dynamic> json) =>
      _$StaffLeaveRequestFromJson(json);

  /// Still waiting for a decision (the only state you can withdraw).
  bool get isPending => status == 'pending';
}

/// Your leave: the balances, the requests (newest first) and the types the
/// form offers. One cached read for the page.
@freezed
abstract class MyLeave with _$MyLeave {
  /// Creates the bundle.
  const factory MyLeave({
    @Default(LeaveBalances()) LeaveBalances balances,
    @Default(<StaffLeaveRequest>[]) List<StaffLeaveRequest> requests,
    @Default(<StaffLeaveType>[]) List<StaffLeaveType> types,
  }) = _MyLeave;

  /// From JSON (the cache).
  factory MyLeave.fromJson(Map<String, dynamic> json) =>
      _$MyLeaveFromJson(json);
}
