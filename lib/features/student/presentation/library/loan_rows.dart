import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/domain/library_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';

/// A book on loan: title, author, when it is due (in words and as a
/// date), and a fine when one is owed.
class LoanRowView extends StatelessWidget {
  /// Creates the row.
  const LoanRowView({required this.loan, required this.today, super.key});

  /// The loan.
  final LibraryLoan loan;

  /// Today (local).
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.library;
    final l = loan;
    final days = daysUntilDue(l.dueDate, today) ?? 0;
    final overdue = isLoanOverdue(l, today);
    final (dueText, tone) = overdue
        ? (t.overdueBy(n: days.abs() == 0 ? 1 : days.abs()), HTone.danger)
        : days == 0
        ? (t.dueToday, HTone.info)
        : days == 1
        ? (t.dueTomorrow, HTone.info)
        : (t.dueIn(n: days), HTone.neutral);
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HText(l.title, style: HTextStyle.titleSm),
          if (l.author.isNotEmpty)
            HText(
              l.author,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          HSpace.gap2,
          Wrap(
            spacing: HSpace.x2,
            runSpacing: HSpace.x1,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              HStatusPill(dueText, tone: tone, solid: overdue),
              HText(
                t.dueOn(date: isoDateLabel(l.dueDate, 'EEE d MMM')),
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
            ],
          ),
          if (owesFine(l)) ...[
            HSpace.gap1,
            HText(
              t.fine(amount: formatMoneyString(l.fineAmount)),
              style: HTextStyle.bodySm,
              tone: HTextTone.danger,
            ),
          ],
        ],
      ),
    );
  }
}

/// A returned book: title, when it came back (and whether late), and its
/// fine with whether it is paid.
class ReturnedRowView extends StatelessWidget {
  /// Creates the row.
  const ReturnedRowView({required this.loan, super.key});

  /// The returned loan.
  final LibraryLoan loan;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.library;
    final l = loan;
    final back = isoDateLabel(l.returnDate, 'd MMM yyyy');
    final fine = parseMoney(l.fineAmount);
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HText(l.title, style: HTextStyle.titleSm),
          HText(
            l.returnedLate
                ? t.returnedLate(date: back)
                : t.returnedOn(date: back),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (fine > 0)
            HText(
              l.finePaid
                  ? t.finePaid(amount: formatMoney(fine))
                  : t.fine(amount: formatMoney(fine)),
              style: HTextStyle.bodySm,
              tone: l.finePaid ? HTextTone.secondary : HTextTone.danger,
            ),
        ],
      ),
    );
  }
}
