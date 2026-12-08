// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_fees.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentFees _$StudentFeesFromJson(Map<String, dynamic> json) => _StudentFees(
  enabled: json['enabled'] as bool? ?? true,
  reason: json['reason'] as String? ?? '',
  currency: json['currency'] as String? ?? 'PKR',
  household: json['household'] == null
      ? const FeeTotals()
      : FeeTotals.fromJson(json['household'] as Map<String, dynamic>),
  children:
      (json['children'] as List<dynamic>?)
          ?.map((e) => FeeChild.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FeeChild>[],
);

Map<String, dynamic> _$StudentFeesToJson(_StudentFees instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'reason': instance.reason,
      'currency': instance.currency,
      'household': instance.household.toJson(),
      'children': instance.children.map((e) => e.toJson()).toList(),
    };

_FeeTotals _$FeeTotalsFromJson(Map<String, dynamic> json) => _FeeTotals(
  invoices: (json['invoices'] as num?)?.toInt() ?? 0,
  billed: json['billed'] as String? ?? '0.00',
  concessions: json['concessions'] as String? ?? '0.00',
  paid: json['paid'] as String? ?? '0.00',
  outstanding: json['outstanding'] as String? ?? '0.00',
  overdue: json['overdue'] as String? ?? '0.00',
  credit: json['credit'] as String? ?? '0.00',
);

Map<String, dynamic> _$FeeTotalsToJson(_FeeTotals instance) =>
    <String, dynamic>{
      'invoices': instance.invoices,
      'billed': instance.billed,
      'concessions': instance.concessions,
      'paid': instance.paid,
      'outstanding': instance.outstanding,
      'overdue': instance.overdue,
      'credit': instance.credit,
    };

_FeeChild _$FeeChildFromJson(Map<String, dynamic> json) => _FeeChild(
  studentId: (json['student_id'] as num?)?.toInt(),
  name: json['name'] as String? ?? '',
  stdId: json['std_id'] as String? ?? '',
  accountNumber: json['account_number'] as String? ?? '',
  totals: json['totals'] == null
      ? const FeeTotals()
      : FeeTotals.fromJson(json['totals'] as Map<String, dynamic>),
  invoices:
      (json['invoices'] as List<dynamic>?)
          ?.map((e) => Invoice.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Invoice>[],
);

Map<String, dynamic> _$FeeChildToJson(_FeeChild instance) => <String, dynamic>{
  'student_id': instance.studentId,
  'name': instance.name,
  'std_id': instance.stdId,
  'account_number': instance.accountNumber,
  'totals': instance.totals.toJson(),
  'invoices': instance.invoices.map((e) => e.toJson()).toList(),
};

_Invoice _$InvoiceFromJson(Map<String, dynamic> json) => _Invoice(
  id: (json['id'] as num).toInt(),
  invoiceNumber: json['invoice_number'] as String? ?? '',
  periodLabel: json['period_label'] as String? ?? '',
  issueDate: json['issue_date'] as String?,
  dueDate: json['due_date'] as String?,
  status: json['status'] as String? ?? '',
  isOverdue: json['is_overdue'] as bool? ?? false,
  grossAmount: json['gross_amount'] as String? ?? '0.00',
  concessionAmount: json['concession_amount'] as String? ?? '0.00',
  netAmount: json['net_amount'] as String? ?? '0.00',
  paidAmount: json['paid_amount'] as String? ?? '0.00',
  outstandingAmount: json['outstanding_amount'] as String? ?? '0.00',
  lines:
      (json['lines'] as List<dynamic>?)
          ?.map((e) => InvoiceLine.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <InvoiceLine>[],
  payments:
      (json['payments'] as List<dynamic>?)
          ?.map((e) => FeePayment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FeePayment>[],
);

Map<String, dynamic> _$InvoiceToJson(_Invoice instance) => <String, dynamic>{
  'id': instance.id,
  'invoice_number': instance.invoiceNumber,
  'period_label': instance.periodLabel,
  'issue_date': instance.issueDate,
  'due_date': instance.dueDate,
  'status': instance.status,
  'is_overdue': instance.isOverdue,
  'gross_amount': instance.grossAmount,
  'concession_amount': instance.concessionAmount,
  'net_amount': instance.netAmount,
  'paid_amount': instance.paidAmount,
  'outstanding_amount': instance.outstandingAmount,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'payments': instance.payments.map((e) => e.toJson()).toList(),
};

_InvoiceLine _$InvoiceLineFromJson(Map<String, dynamic> json) => _InvoiceLine(
  feeHead: json['fee_head'] as String? ?? '',
  description: json['description'] as String? ?? '',
  grossAmount: json['gross_amount'] as String? ?? '0.00',
  concessionAmount: json['concession_amount'] as String? ?? '0.00',
  netAmount: json['net_amount'] as String? ?? '0.00',
);

Map<String, dynamic> _$InvoiceLineToJson(_InvoiceLine instance) =>
    <String, dynamic>{
      'fee_head': instance.feeHead,
      'description': instance.description,
      'gross_amount': instance.grossAmount,
      'concession_amount': instance.concessionAmount,
      'net_amount': instance.netAmount,
    };

_FeePayment _$FeePaymentFromJson(Map<String, dynamic> json) => _FeePayment(
  paymentNumber: json['payment_number'] as String? ?? '',
  receiptNumber: json['receipt_number'] as String? ?? '',
  method: json['method'] as String? ?? '',
  amount: json['amount'] as String? ?? '0.00',
  receivedDate: json['received_date'] as String?,
);

Map<String, dynamic> _$FeePaymentToJson(_FeePayment instance) =>
    <String, dynamic>{
      'payment_number': instance.paymentNumber,
      'receipt_number': instance.receiptNumber,
      'method': instance.method,
      'amount': instance.amount,
      'received_date': instance.receivedDate,
    };
