import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';

/// The figures the Fees band and the Me row show, in minor units.
typedef FeeSummary = ({int outstanding, int overdue, int paid, int billed});

/// The household totals as [FeeSummary].
FeeSummary feeSummary(StudentFees f) => (
  outstanding: parseMoney(f.household.outstanding),
  overdue: parseMoney(f.household.overdue),
  paid: parseMoney(f.household.paid),
  billed: parseMoney(f.household.billed),
);

/// Statuses of a bill that can never be paid from a voucher.
const _closed = {'draft', 'cancelled', 'void', 'paid', 'written_off'};

/// Whether a bill still has money to pay (so a bank challan makes sense).
/// The server has the last word: it refuses a voucher for anything else.
bool isUnpaid(Invoice i) =>
    parseMoney(i.outstandingAmount) > 0 && !_closed.contains(i.status);

/// Every bill, unpaid first (overdue, then by due date), then settled
/// ones newest first.
List<Invoice> invoicesInOrder(StudentFees f) {
  final all = [for (final c in f.children) ...c.invoices];
  final open = all.where(isUnpaid).toList()
    ..sort((a, b) {
      if (a.isOverdue != b.isOverdue) return a.isOverdue ? -1 : 1;
      return (a.dueDate ?? '9999').compareTo(b.dueDate ?? '9999');
    });
  final settled = all.where((i) => !isUnpaid(i)).toList()
    ..sort((a, b) => (b.issueDate ?? '').compareTo(a.issueDate ?? ''));
  return [...open, ...settled];
}
