import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

Widget _matrix(BuildContext context) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    HContextSwitch(
      title: 'Minahil Rizvi',
      caption: 'AS Level · 2026-27',
      avatarName: 'Minahil Rizvi',
      onPressed: () {},
    ),
    HSpace.gap3,
    const HContextSwitch(title: 'Zain Chaudhry', avatarName: 'Zain Chaudhry'),
    HSpace.gap3,
    ColoredBox(
      color: context.h.colors.brandFill,
      child: Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: HContextSwitch(
          title: 'Minahil Rizvi',
          caption: 'Left college · records until 1 Mar',
          avatarName: 'Minahil Rizvi',
          tone: HContextSwitchTone.band,
          onPressed: () {},
        ),
      ),
    ),
    HSpace.gap3,
    HContextSwitch(title: 'Parent portal', onPressed: () {}),
  ],
);

void main() {
  goldenPresetMatrix('h_context_switch', _matrix);
  goldenPresetMatrix('h_context_switch', _matrix, textScale: 2);
}
