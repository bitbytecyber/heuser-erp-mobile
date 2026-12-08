import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// One figure on a [TallyStrip].
typedef Tally = ({String figure, String label});

/// A row of big figures with their labels on a flat card (the counsellor's
/// students, a payslip's month). Above 1.3× text the figures stack so no
/// label truncates.
class TallyStrip extends StatelessWidget {
  /// Creates the strip.
  const TallyStrip({required this.items, super.key});

  /// The figures, left to right.
  final List<Tally> items;

  @override
  Widget build(BuildContext context) {
    final big = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    Widget cell(Tally x) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HText(x.figure, style: HTextStyle.headlineMd, tabular: true),
        HText(x.label, style: HTextStyle.bodySm, tone: HTextTone.secondary),
      ],
    );
    return HCard(
      elevation: HCardElevation.flat,
      child: big
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, x) in items.indexed) ...[
                  if (i > 0) HSpace.gap3,
                  cell(x),
                ],
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (i, x) in items.indexed) ...[
                  if (i > 0) HSpace.hgap3,
                  Expanded(child: cell(x)),
                ],
              ],
            ),
    );
  }
}
