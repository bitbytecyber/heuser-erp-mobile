import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_fees.freezed.dart';
part 'student_fees.g.dart';

/// `GET student-portal/fees/` (`portal/services/fees.py` `student_fees`):
/// the guardian fee payload scoped to this student. Money is decimal
/// strings. `enabled: false` with a `reason` is configuration (finance or
/// the campus switched off), not an error.
@freezed
abstract class StudentFees with _$StudentFees {
  /// Creates the payload.
  const factory StudentFees({
    @Default(true) bool enabled,
    @Default('') String reason,
    @Default('PKR') String currency,
    @Default(FeeTotals()) FeeTotals household,
    @Default(<FeeChild>[]) List<FeeChild> children,
  }) = _StudentFees;

  /// From JSON.
  factory StudentFees.fromJson(Map<String, dynamic> json) =>
      _$StudentFeesFromJson(json);
}

/// Totals across invoices (decimal strings).
@freezed
abstract class FeeTotals with _$FeeTotals {
  /// Creates the totals.
  const factory FeeTotals({
    @Default(0) int invoices,
    @Default('0.00') String billed,
    @Default('0.00') String concessions,
    @Default('0.00') String paid,
    @Default('0.00') String outstanding,
    @Default('0.00') String overdue,
    @Default('0.00') String credit,
  }) = _FeeTotals;

  /// From JSON.
  factory FeeTotals.fromJson(Map<String, dynamic> json) =>
      _$FeeTotalsFromJson(json);
}

/// One student's account (the student portal returns only their own).
@freezed
abstract class FeeChild with _$FeeChild {
  /// Creates the account.
  const factory FeeChild({
    @JsonKey(name: 'student_id') int? studentId,
    @Default('') String name,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @JsonKey(name: 'account_number') @Default('') String accountNumber,
    @Default(FeeTotals()) FeeTotals totals,
    @Default(<Invoice>[]) List<Invoice> invoices,
  }) = _FeeChild;

  /// From JSON.
  factory FeeChild.fromJson(Map<String, dynamic> json) =>
      _$FeeChildFromJson(json);
}

/// One bill.
@freezed
abstract class Invoice with _$Invoice {
  /// Creates a bill.
  const factory Invoice({
    required int id,
    @JsonKey(name: 'invoice_number') @Default('') String invoiceNumber,
    @JsonKey(name: 'period_label') @Default('') String periodLabel,
    @JsonKey(name: 'issue_date') String? issueDate,
    @JsonKey(name: 'due_date') String? dueDate,
    @Default('') String status,
    @JsonKey(name: 'is_overdue') @Default(false) bool isOverdue,
    @JsonKey(name: 'gross_amount') @Default('0.00') String grossAmount,
    @JsonKey(name: 'concession_amount')
    @Default('0.00')
    String concessionAmount,
    @JsonKey(name: 'net_amount') @Default('0.00') String netAmount,
    @JsonKey(name: 'paid_amount') @Default('0.00') String paidAmount,
    @JsonKey(name: 'outstanding_amount')
    @Default('0.00')
    String outstandingAmount,
    @Default(<InvoiceLine>[]) List<InvoiceLine> lines,
    @Default(<FeePayment>[]) List<FeePayment> payments,
  }) = _Invoice;

  /// From JSON.
  factory Invoice.fromJson(Map<String, dynamic> json) =>
      _$InvoiceFromJson(json);
}

/// One line of a bill.
@freezed
abstract class InvoiceLine with _$InvoiceLine {
  /// Creates a line.
  const factory InvoiceLine({
    @JsonKey(name: 'fee_head') @Default('') String feeHead,
    @Default('') String description,
    @JsonKey(name: 'gross_amount') @Default('0.00') String grossAmount,
    @JsonKey(name: 'concession_amount')
    @Default('0.00')
    String concessionAmount,
    @JsonKey(name: 'net_amount') @Default('0.00') String netAmount,
  }) = _InvoiceLine;

  /// From JSON.
  factory InvoiceLine.fromJson(Map<String, dynamic> json) =>
      _$InvoiceLineFromJson(json);
}

/// A payment allocated to a bill.
@freezed
abstract class FeePayment with _$FeePayment {
  /// Creates a payment.
  const factory FeePayment({
    @JsonKey(name: 'payment_number') @Default('') String paymentNumber,
    @JsonKey(name: 'receipt_number') @Default('') String receiptNumber,
    @Default('') String method,
    @Default('0.00') String amount,
    @JsonKey(name: 'received_date') String? receivedDate,
  }) = _FeePayment;

  /// From JSON.
  factory FeePayment.fromJson(Map<String, dynamic> json) =>
      _$FeePaymentFromJson(json);
}
