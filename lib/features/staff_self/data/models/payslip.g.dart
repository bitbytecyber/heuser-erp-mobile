// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payslip.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayslipLine _$PayslipLineFromJson(Map<String, dynamic> json) => _PayslipLine(
  id: json['id'] as String? ?? '',
  kind: json['kind'] as String? ?? 'earning',
  code: json['code'] as String? ?? '',
  label: json['label'] as String? ?? '',
  amount: json['amount'] as num? ?? 0,
  sequence: (json['sequence'] as num?)?.toInt() ?? 100,
);

Map<String, dynamic> _$PayslipLineToJson(_PayslipLine instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'code': instance.code,
      'label': instance.label,
      'amount': instance.amount,
      'sequence': instance.sequence,
    };

_Payslip _$PayslipFromJson(Map<String, dynamic> json) => _Payslip(
  id: json['id'] as String,
  periodLabel: json['period_label'] as String? ?? '',
  periodStart: json['period_start'] as String? ?? '',
  periodEnd: json['period_end'] as String? ?? '',
  employeeName: json['employee_name'] as String? ?? '',
  designation: json['designation'] as String? ?? '',
  department: json['department'] as String? ?? '',
  calendarDays: (json['calendar_days'] as num?)?.toInt() ?? 0,
  paidDays: json['paid_days'] as num? ?? 0,
  unpaidDays: json['unpaid_days'] as num? ?? 0,
  gross: json['gross'] as num? ?? 0,
  attendanceDeduction: json['attendance_deduction'] as num? ?? 0,
  totalDeductions: json['total_deductions'] as num? ?? 0,
  netPayable: json['net_payable'] as num? ?? 0,
  correctionsTotal: json['corrections_total'] as num? ?? 0,
  lines:
      (json['lines'] as List<dynamic>?)
          ?.map((e) => PayslipLine.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PayslipLine>[],
);

Map<String, dynamic> _$PayslipToJson(_Payslip instance) => <String, dynamic>{
  'id': instance.id,
  'period_label': instance.periodLabel,
  'period_start': instance.periodStart,
  'period_end': instance.periodEnd,
  'employee_name': instance.employeeName,
  'designation': instance.designation,
  'department': instance.department,
  'calendar_days': instance.calendarDays,
  'paid_days': instance.paidDays,
  'unpaid_days': instance.unpaidDays,
  'gross': instance.gross,
  'attendance_deduction': instance.attendanceDeduction,
  'total_deductions': instance.totalDeductions,
  'net_payable': instance.netPayable,
  'corrections_total': instance.correctionsTotal,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};

_Payslips _$PayslipsFromJson(Map<String, dynamic> json) => _Payslips(
  count: (json['count'] as num?)?.toInt() ?? 0,
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => Payslip.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Payslip>[],
);

Map<String, dynamic> _$PayslipsToJson(_Payslips instance) => <String, dynamic>{
  'count': instance.count,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
