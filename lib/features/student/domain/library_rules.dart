import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';

/// Whole days from [today] to the day [dueIso] falls due (local dates):
/// 0 today, negative once past; `null` when it does not parse.
int? daysUntilDue(String dueIso, DateTime today) {
  final due = DateTime.tryParse(dueIso);
  if (due == null) return null;
  final d = due.isUtc ? due.toLocal() : due;
  final a = DateTime(today.year, today.month, today.day);
  final b = DateTime(d.year, d.month, d.day);
  return b.difference(a).inDays;
}

/// Past due: the server says so, the nightly sweep flagged it, or the due
/// day has gone by on this device.
bool isLoanOverdue(LibraryLoan l, DateTime today) =>
    l.isOverdue ||
    l.status == 'overdue' ||
    (daysUntilDue(l.dueDate, today) ?? 0) < 0;

/// Loans past due first (longest overdue first), then by due date.
List<LibraryLoan> loansInOrder(List<LibraryLoan> items, DateTime today) {
  final out = [...items];
  int key(LibraryLoan l) => daysUntilDue(l.dueDate, today) ?? 1 << 30;
  out.sort((a, b) {
    final oa = isLoanOverdue(a, today) ? 0 : 1;
    final ob = isLoanOverdue(b, today) ? 0 : 1;
    return oa != ob ? oa - ob : key(a).compareTo(key(b));
  });
  return out;
}

/// A fine still owed on [l].
bool owesFine(LibraryLoan l) => parseMoney(l.fineAmount) > 0 && !l.finePaid;
