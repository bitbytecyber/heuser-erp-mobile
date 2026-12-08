import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/payslip.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_rules.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// My payslips: the latest month's net pay large, then every released
/// month with its net pay. Only released months appear (the school
/// releases them; an approved month stays hidden until then). Reads
/// `ReadCubit<Payslips>`.
class PayslipsPage extends StatelessWidget {
  /// Creates the page.
  const PayslipsPage({required this.onOpen, super.key});

  /// Opens a payslip.
  final void Function(Payslip p) onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.payslips;
    return ReadPage<Payslips>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: const Payslips(
        results: [
          Payslip(id: '0', periodLabel: 'November 2026', netPayable: 100000),
        ],
      ),
      builder: (context, list) {
        if (list.results.isEmpty) {
          return [
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.payment,
                title: t.empty,
                message: t.emptyBody,
              ),
            ),
          ];
        }
        final latest = list.results.first;
        return [
          LatestPayslipCard(payslip: latest, onTap: () => onOpen(latest)),
          HSpace.gap4,
          SectionCard(
            title: t.months,
            rows: [
              for (final p in list.results)
                WorkRow(
                  title: p.periodLabel,
                  line: p.unpaidDays > 0
                      ? t.unpaidDays(
                          n: p.unpaidDays,
                          shown: daysText(p.unpaidDays),
                        )
                      : t.fullMonth,
                  figure: formatMoney(paisa(p.netPayable)),
                  onTap: () => onOpen(p),
                ),
            ],
          ),
        ];
      },
    );
  }
}

/// The latest payslip as a tappable card: the month, "Net pay" and the
/// figure large.
class LatestPayslipCard extends StatelessWidget {
  /// Creates the card.
  const LatestPayslipCard({
    required this.payslip,
    required this.onTap,
    super.key,
  });

  /// The payslip.
  final Payslip payslip;

  /// Opens it.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.payslips;
    return HPressable(
      onPressed: onTap,
      pressedScale: 0.98,
      semanticsLabel: t.open,
      builder: (context, _) {
        final c = context.h.colors;
        final muted = c.onBrandFill.withValues(alpha: HOpacity.muted);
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
                HText(
                  t.latest(period: payslip.periodLabel),
                  style: HTextStyle.bodySm,
                  color: muted,
                ),
                HSpace.gap1,
                HText(
                  formatMoney(paisa(payslip.netPayable)),
                  style: HTextStyle.displaySm,
                  tabular: true,
                  color: c.onBrandFill,
                ),
                HText(
                  t.netPay,
                  style: HTextStyle.titleSm,
                  color: c.onBrandFill,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
