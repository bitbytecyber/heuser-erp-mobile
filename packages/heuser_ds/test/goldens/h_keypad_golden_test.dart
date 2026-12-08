import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

void main() {
  for (final scale in const [1.0, 1.3, 2.0]) {
    goldenPresetMatrix('h_keypad', _build, textScale: scale);
  }
}

Widget _build(BuildContext context) => SizedBox(
  width: 320,
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      HKeypad(onKey: (_) {}),
      HSpace.gap4,
      HKeypad(onKey: (_) {}, decimal: false, enabled: false),
    ],
  ),
);
