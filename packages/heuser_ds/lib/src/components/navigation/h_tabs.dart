import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/components/feedback/h_status_pill.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// One tab.
class HTab {
  /// Creates a tab.
  const HTab(this.label, {this.badgeCount = 0});

  /// Label.
  final String label;

  /// Count badge (0 hides it).
  final int badgeCount;
}

/// Tabs on the iOS sliding segmented engine (2–4 tabs): the tracker's
/// To do / Documents / Application / History bar. The thumb follows a drag.
class HTabs extends StatelessWidget {
  /// Creates tabs.
  const HTabs({
    required this.tabs,
    required this.index,
    required this.onChanged,
    super.key,
  });

  /// Tabs.
  final List<HTab> tabs;

  /// Selected index.
  final int index;

  /// Selection handler.
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return CupertinoSlidingSegmentedControl<int>(
      groupValue: index,
      backgroundColor: c.surfaceAlt,
      thumbColor: c.surfaceRaised,
      padding: const EdgeInsets.all(3),
      onValueChanged: (i) {
        if (i == null || i == index) return;
        unawaited(HHaptics.selection());
        onChanged(i);
      },
      children: {
        for (var i = 0; i < tabs.length; i++)
          i: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 34),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HSpace.x1,
                vertical: HSpace.x1,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: HText(
                      tabs[i].label,
                      style: HTextStyle.labelMd,
                      tone: i == index
                          ? HTextTone.primary
                          : HTextTone.secondary,
                      maxLines: 1,
                    ),
                  ),
                  if (tabs[i].badgeCount > 0) ...[
                    HSpace.hgap1,
                    HBadge(
                      count: tabs[i].badgeCount,
                      tone: i == index ? HTone.brand : HTone.neutral,
                    ),
                  ],
                ],
              ),
            ),
          ),
      },
    );
  }
}
