import 'package:freezed_annotation/freezed_annotation.dart';

part 'payslip.freezed.dart';
part 'payslip.g.dart';

/// A printed line of a payslip (amounts in rupees; deductions negative).
@freezed
abstract class PayslipLine with _$PayslipLine {
  /// Creates the line.
  const factory PayslipLine({
    @Default('') String id,
    @Default('earning') String kind,
    @Default('') String code,
    @Default('') String label,
    @Default(0) num amount,
    @Default(100) int sequence,
  }) = _PayslipLine;

  /// From JSON.
  factory PayslipLine.fromJson(Map<String, dynamic> json) =>
      _$PayslipLineFromJson(json);
}

/// Your own released payslip (`payroll/me/payslips/`,
/// `MyPayslipSerializer`): frozen figures for one period, never recomputed.
@freezed
abstract class Payslip with _$Payslip {
  /// Creates the payslip.
  const factory Payslip({
    required String id,
    @JsonKey(name: 'period_label') @Default('') String periodLabel,
    @JsonKey(name: 'period_start') @Default('') String periodStart,
    @JsonKey(name: 'period_end') @Default('') String periodEnd,
    @JsonKey(name: 'employee_name') @Default('') String employeeName,
    @Default('') String designation,
    @Default('') String department,
    @JsonKey(name: 'calendar_days') @Default(0) int calendarDays,
    @JsonKey(name: 'paid_days') @Default(0) num paidDays,
    @JsonKey(name: 'unpaid_days') @Default(0) num unpaidDays,
    @Default(0) num gross,
    @JsonKey(name: 'attendance_deduction') @Default(0) num attendanceDeduction,
    @JsonKey(name: 'total_deductions') @Default(0) num totalDeductions,
    @JsonKey(name: 'net_payable') @Default(0) num netPayable,
    @JsonKey(name: 'corrections_total') @Default(0) num correctionsTotal,
    @Default(<PayslipLine>[]) List<PayslipLine> lines,
  }) = _Payslip;

  /// From JSON.
  factory Payslip.fromJson(Map<String, dynamic> json) =>
      _$PayslipFromJson(json);
}

/// `GET payroll/me/payslips/`: newest first (`{count, results}`).
@freezed
abstract class Payslips with _$Payslips {
  /// Creates the page.
  const factory Payslips({
    @Default(0) int count,
    @Default(<Payslip>[]) List<Payslip> results,
  }) = _Payslips;

  /// From JSON.
  factory Payslips.fromJson(Map<String, dynamic> json) =>
      _$PayslipsFromJson(json);
}
