import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/domain/library_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/loan_rows.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "My loans": a summary (on loan, overdue, fines owed), the books out
/// (past due first) and the last few returned.
class LoansSection extends StatelessWidget {
  /// Creates the section.
  const LoansSection({required this.loans, required this.today, super.key});

  /// The loans.
  final LibraryLoans loans;

  /// Today (local).
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.library;
    final out = loansInOrder(loans.items, today);
    final overdue = out.where((l) => isLoanOverdue(l, today)).length;
    final fines = parseMoney(loans.unpaidFines);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (overdue > 0) ...[
          HCard(
            elevation: HCardElevation.flat,
            color: context.h.colors.dangerSoft,
            borderColor: context.h.colors.dangerSoft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HIcon(HIcons.clock, tone: HTextTone.danger),
                HSpace.hgap2,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HText(
                        t.overdueTitle(n: overdue),
                        style: HTextStyle.titleSm,
                        tone: HTextTone.danger,
                      ),
                      HText(
                        t.overdueHint(n: overdue),
                        style: HTextStyle.bodySm,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          HSpace.gap3,
        ],
        if (fines > 0) ...[
          HCard(
            elevation: HCardElevation.flat,
            child: HKeyValue(
              label: t.finesOwed,
              value: formatMoney(fines),
              valueStyle: HTextStyle.titleMd,
            ),
          ),
          HSpace.gap3,
        ],
        SectionCard(
          title: t.onLoanTitle,
          empty: t.noLoans,
          lead: out.isEmpty
              ? null
              : HText(
                  t.onLoanCount(n: loans.count),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
          rows: [for (final l in out) LoanRowView(loan: l, today: today)],
        ),
        if (loans.history.isNotEmpty) ...[
          HSpace.gap4,
          SectionCard(
            title: t.returnedTitle,
            rows: [for (final l in loans.history) ReturnedRowView(loan: l)],
          ),
        ],
        HSpace.gap2,
        HText(t.loansNote, style: HTextStyle.bodySm, tone: HTextTone.secondary),
      ],
    );
  }
}
