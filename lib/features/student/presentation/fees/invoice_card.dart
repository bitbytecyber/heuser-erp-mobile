import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/fees_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';
import 'package:intl/intl.dart';

String _date(String? iso) {
  final d = iso == null ? null : DateTime.tryParse(iso);
  return d == null ? (iso ?? '') : DateFormat('d MMM yyyy').format(d);
}

/// One bill on a flat hairline card: number, period or issue date, due date
/// (Overdue in the warning tone), lines, totals, payments, and the bank
/// challan for an unpaid bill.
class InvoiceCard extends StatelessWidget {
  /// Creates the card.
  const InvoiceCard({required this.invoice, required this.currency, super.key});

  /// The bill.
  final Invoice invoice;

  /// Currency code.
  final String currency;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.fees;
    final rule = BorderSide(color: context.h.colors.divider);
    final i = invoice;
    String money(String v) => formatMoneyString(v, currency: currency);
    final concession = parseMoney(i.concessionAmount);
    final busy = context.select<StudentPdfCubit, bool>(
      (c) => c.state.busy.contains(StudentPdfCubit.challanKey(i.id)),
    );
    Widget amount(String label, String v, {bool strong = false}) => Padding(
      padding: const EdgeInsets.only(top: HSpace.x1),
      child: Row(
        children: [
          Expanded(child: HText(label, tone: HTextTone.secondary)),
          HText(
            money(v),
            style: HTextStyle.figure,
            weight: strong ? FontWeight.w700 : null,
            tone: strong && i.isOverdue ? HTextTone.warning : HTextTone.primary,
            tabular: true,
          ),
        ],
      ),
    );
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: HSpace.x2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              HText(i.invoiceNumber, style: HTextStyle.titleMd),
              if (i.isOverdue)
                HText(
                  t.overdueLabel,
                  style: HTextStyle.labelSm,
                  tone: HTextTone.warning,
                ),
            ],
          ),
          HText(
            [
              if (i.periodLabel.isNotEmpty)
                i.periodLabel
              else if (i.issueDate != null)
                t.issued(date: _date(i.issueDate)),
              if (i.dueDate != null) t.due(date: _date(i.dueDate)),
            ].join(' · '),
            style: HTextStyle.bodySm,
            tone: i.isOverdue ? HTextTone.warning : HTextTone.secondary,
          ),
          HSpace.gap3,
          for (final l in i.lines)
            DecoratedBox(
              decoration: BoxDecoration(border: Border(top: rule)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: HSpace.x2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HText(l.feeHead, style: HTextStyle.titleSm),
                          if (l.description.isNotEmpty)
                            HText(
                              l.description,
                              style: HTextStyle.bodySm,
                              tone: HTextTone.secondary,
                            ),
                        ],
                      ),
                    ),
                    HSpace.hgap3,
                    HText(
                      money(l.netAmount),
                      style: HTextStyle.figure,
                      tabular: true,
                    ),
                  ],
                ),
              ),
            ),
          DecoratedBox(
            decoration: BoxDecoration(border: Border(top: rule)),
            child: Padding(
              padding: const EdgeInsets.only(top: HSpace.x1),
              child: Column(
                children: [
                  if (concession > 0) amount(t.concession, i.concessionAmount),
                  amount(t.net, i.netAmount),
                  amount(t.paidLine, i.paidAmount),
                  amount(t.outstandingLine, i.outstandingAmount, strong: true),
                ],
              ),
            ),
          ),
          if (i.payments.isNotEmpty) ...[
            HSpace.gap3,
            HText(
              t.payments,
              style: HTextStyle.labelMd,
              tone: HTextTone.secondary,
            ),
            for (final p in i.payments)
              Padding(
                padding: const EdgeInsets.only(top: HSpace.x1),
                child: Row(
                  children: [
                    Expanded(
                      child: HText(
                        [
                          t.paymentLine(
                            date: _date(p.receivedDate),
                            method: p.method,
                          ),
                          if (p.receiptNumber.isNotEmpty)
                            t.receipt(number: p.receiptNumber),
                        ].join(' · '),
                        style: HTextStyle.bodySm,
                        tone: HTextTone.secondary,
                      ),
                    ),
                    HText(
                      money(p.amount),
                      style: HTextStyle.figure,
                      tabular: true,
                    ),
                  ],
                ),
              ),
          ],
          if (isUnpaid(i)) ...[
            HSpace.gap4,
            HButton.tonal(
              label: t.challan,
              icon: HIcons.pdf,
              loading: busy,
              onPressed: busy
                  ? null
                  : () => context.read<StudentPdfCubit>().openChallan(
                      i.id,
                      fileName: 'challan-${i.invoiceNumber}.pdf',
                    ),
            ),
          ],
        ],
      ),
    );
  }
}
