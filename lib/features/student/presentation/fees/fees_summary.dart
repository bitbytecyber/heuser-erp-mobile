import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/fees_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';

/// The Fees band: outstanding large in the display face, the overdue amount
/// (warning ink on its soft tint) when there is any, paid and billed as
/// secondary figures.
class FeesSummary extends StatelessWidget {
  /// Creates the band.
  const FeesSummary({required this.fees, super.key});

  /// The payload.
  final StudentFees fees;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.fees;
    final c = context.h.colors;
    final s = feeSummary(fees);
    String money(int v) => formatMoney(v, currency: fees.currency);
    final muted = c.onBrandFill.withValues(alpha: HOpacity.muted);
    Widget figure(String label, int v) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HText(label, style: HTextStyle.labelSm, color: muted),
        HText(
          money(v),
          style: HTextStyle.figure,
          color: c.onBrandFill,
          tabular: true,
        ),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.brandFill,
        borderRadius: HRadius.lgAll,
      ),
      child: Padding(
        padding: const EdgeInsets.all(HSpace.x5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HText(t.outstanding, style: HTextStyle.titleSm, color: muted),
            MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.3,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: HText(
                  money(s.outstanding),
                  style: HTextStyle.displayMd,
                  color: c.onBrandFill,
                  weight: FontWeight.w700,
                  tabular: true,
                ),
              ),
            ),
            if (s.overdue > 0) ...[
              HSpace.gap2,
              HStatusPill(
                t.overdue(amount: money(s.overdue)),
                tone: HTone.warning,
                icon: HIcons.warning,
              ),
            ],
            HSpace.gap4,
            Wrap(
              spacing: HSpace.x8,
              runSpacing: HSpace.x2,
              children: [figure(t.paid, s.paid), figure(t.billed, s.billed)],
            ),
          ],
        ),
      ),
    );
  }
}
