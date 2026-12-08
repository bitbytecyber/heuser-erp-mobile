import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

void main() {
  // The bubble shown while a capped tab is long-pressed, at the
  // accessibility size it exists for.
  goldenPresetMatrix(
    'h_nav_large_content',
    (_) => const Center(
      child: HNavLargeContent(icon: HIcons.calendar, label: 'Timetable'),
    ),
    textScale: 2,
  );
}
