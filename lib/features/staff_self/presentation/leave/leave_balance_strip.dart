import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_leave.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_rules.dart';

/// What is left of each leave type: the remaining days large, "of 14" and
/// the type under it, two to a row (one per row at large text).
class LeaveBalanceStrip extends StatelessWidget {
  /// Creates the strip.
  const LeaveBalanceStrip({required this.balances, super.key});

  /// The balances.
  final List<LeaveBalance> balances;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.leave;
    if (balances.isEmpty) {
      return HCard(
        elevation: HCardElevation.flat,
        child: HText(t.noBalances, tone: HTextTone.secondary),
      );
    }
    final perRow = MediaQuery.textScalerOf(context).scale(1) > 1.3 ? 1 : 2;
    Widget cell(LeaveBalance b) {
      final left = num.tryParse(b.remaining) ?? 0;
      return HCard(
        elevation: HCardElevation.flat,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HText(
              daysFromString(b.remaining),
              style: HTextStyle.headlineMd,
              tabular: true,
              tone: left < 0 ? HTextTone.danger : HTextTone.primary,
            ),
            HText(
              b.deductsBalance
                  ? t.leftOf(total: daysFromString(b.opening))
                  : t.notCounted,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
            HSpace.gap1,
            HText(b.name, style: HTextStyle.titleSm),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < balances.length; i += perRow) ...[
          if (i > 0) HSpace.gap3,
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var j = i; j < i + perRow; j++) ...[
                  if (j > i) HSpace.hgap3,
                  Expanded(
                    child: j < balances.length
                        ? cell(balances[j])
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
