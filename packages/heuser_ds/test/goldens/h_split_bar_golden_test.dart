import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

void main() {
  goldenPresetMatrix('h_split_bar', (context) {
    final c = context.h.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const HSplitBar(
          parts: [
            HSplitPart(value: 1204, tone: HTone.success),
            HSplitPart(value: 173, tone: HTone.info),
            HSplitPart(value: 12, tone: HTone.warning),
            HSplitPart(value: 26, tone: HTone.danger),
          ],
        ),
        HSpace.gap3,
        const HSplitBar(parts: [HSplitPart(value: 0)]),
        HSpace.gap3,
        const HSplitBar(
          total: 1415,
          parts: [
            HSplitPart(value: 142, tone: HTone.success),
            HSplitPart(value: 30, tone: HTone.info),
          ],
        ),
        HSpace.gap3,
        ColoredBox(
          color: c.brandFill,
          child: Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: HSplitBar(
              thick: true,
              total: 1600,
              trackColor: c.onBrandFill.withValues(alpha: HOpacity.wash),
              parts: [
                HSplitPart.colored(value: 900, color: c.onBrandFill),
                HSplitPart.colored(
                  value: 300,
                  color: c.onBrandFill.withValues(alpha: HOpacity.half),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  });
}
