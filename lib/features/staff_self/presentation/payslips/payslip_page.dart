import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/payslip.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_rules.dart';
import 'package:heuser_erp_mobile/features/staff_self/presentation/staff_cubits.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// One payslip: the period and days paid, the gross, deductions and net
/// pay, then every printed line under its heading (earnings, deductions,
/// statutory, corrections, and what the college pays on your behalf), and
/// "Open as PDF" in the system viewer. Reads `ReadCubit<Payslip>` and
/// [PayslipPdfCubit].
class PayslipPage extends StatelessWidget {
  /// Creates the page; [summary] is the list's copy, drawn while loading.
  const PayslipPage({required this.summary, super.key});

  /// The payslip as listed (figures are frozen once released).
  final Payslip summary;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.staff.payslips;
    String money(num v) => formatMoney(paisa(v));
    // Label and amount side by side, stacked at large text so an amount
    // never breaks over two lines.
    final inline = MediaQuery.textScalerOf(context).scale(1) <= 1.3;
    return BlocListener<PayslipPdfCubit, PdfOpenState>(
      listenWhen: (a, b) => a.seq != b.seq,
      listener: (context, s) {
        if (s.failure case final f?) {
          HToast.error(context, failureMessage(f, tr));
        }
      },
      child: ReadPage<Payslip>(
        title: summary.periodLabel.isEmpty ? t.title : summary.periodLabel,
        failedTitle: t.loadFailed,
        placeholder: summary,
        builder: (context, p) => [
          HCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(
                  t.netPay,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
                HText(
                  money(p.netPayable),
                  style: HTextStyle.displaySm,
                  tabular: true,
                ),
                HSpace.gap2,
                HText(
                  '${dateRangeLabel(p.periodStart, p.periodEnd)} · ${t.paidDays(n: p.paidDays, shown: daysText(p.paidDays), of: p.calendarDays)}',
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
              ],
            ),
          ),
          HSpace.gap4,
          HKeyValueGroup(
            title: t.summary,
            children: [
              HKeyValue(label: t.gross, value: money(p.gross), inline: inline),
              HKeyValue(
                label: t.deductions,
                value: money(-p.totalDeductions),
                inline: inline,
              ),
              HKeyValue(
                label: t.netPay,
                value: money(p.netPayable),
                inline: inline,
              ),
            ],
          ),
          for (final (kind, lines) in groupLines(p.lines)) ...[
            HSpace.gap4,
            HKeyValueGroup(
              title: t.group[kind] ?? kind,
              children: [
                for (final l in lines)
                  HKeyValue(
                    label: l.label,
                    value: money(l.amount),
                    inline: inline,
                  ),
                if (kind == 'employer_contribution')
                  HText(
                    t.employerNote,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.tertiary,
                  ),
              ],
            ),
          ],
          HSpace.gap4,
          CappedText(
            child: BlocBuilder<PayslipPdfCubit, PdfOpenState>(
              builder: (context, s) => HButton.tonal(
                label: t.openPdf,
                icon: HIcons.pdf,
                loading: s.busy,
                onPressed: s.busy
                    ? null
                    : () => unawaited(
                        context.read<PayslipPdfCubit>().open(
                          p.id,
                          fileName: 'payslip-${p.periodStart}.pdf',
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
