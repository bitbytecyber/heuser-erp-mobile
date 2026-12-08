import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/components/feedback/h_status_pill.dart';
import 'package:heuser_ds/src/components/navigation/h_nav_large_content.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/foundation/h_icon.dart';
import 'package:heuser_ds/src/foundation/h_spring.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/bridge/cupertino_bridge.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_motion.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

part 'nav_bar_large_content_viewer.dart';

/// One destination of [HNavBar].
class HNavItem {
  /// Creates an item.
  const HNavItem({
    required this.icon,
    required this.label,
    this.activeIcon,
    this.badgeCount = 0,
  });

  /// Glyph.
  final IconData icon;

  /// Glyph while selected (iOS swaps outline for fill); defaults to [icon].
  final IconData? activeIcon;

  /// Label.
  final String label;

  /// Unread count shown as a badge (0 hides it).
  final int badgeCount;
}

/// Bottom navigation on a translucent, blurred bar (content scrolls beneath
/// it, as on iOS). The active item gets the brand pill, which springs open,
/// and its glyph swaps to the filled variant.
class HNavBar extends StatelessWidget {
  /// Creates a nav bar.
  const HNavBar({
    required this.items,
    required this.index,
    required this.onChanged,
    this.onReselect,
    this.maxLabelScale,
    super.key,
  }) : assert(items.length >= 2 && items.length <= 5, '2–5 items');

  /// Destinations.
  final List<HNavItem> items;

  /// Selected index.
  final int index;

  /// Selection handler.
  final ValueChanged<int> onChanged;

  /// Tapping the already-selected item (pop to root / scroll to top).
  final ValueChanged<int>? onReselect;

  /// The largest text scale the labels follow (five labels truncate past
  /// about 1.3). When the user's scale is above it, long-pressing a tab shows
  /// its icon and label at full size ([HNavLargeContent], the iOS large
  /// content viewer) until the finger lifts. `null` = labels follow the
  /// text scale without a cap.
  final double? maxLabelScale;

  /// Minimum bar height excluding the safe area; the bar grows with the
  /// text scale.
  static const double height = 64;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final c = h.colors;
    final cap = maxLabelScale;
    final viewer =
        cap != null && MediaQuery.textScalerOf(context).scale(1) > cap;
    void select(int i) {
      if (i == index) {
        onReselect?.call(i);
        return;
      }
      unawaited(HHaptics.selection());
      onChanged(i);
    }

    final bar = DecoratedBox(
      decoration: BoxDecoration(
        color: c.surfaceRaised.withValues(alpha: kHBarOpacity),
        border: Border(top: BorderSide(color: c.divider, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: height),
          // Every item takes the tallest item's height (full-height targets).
          child: IntrinsicHeight(
            child: _LargeContentViewer(
              enabled: viewer,
              items: items,
              onSelect: select,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < items.length; i++)
                    Expanded(
                      child: _NavButton(
                        item: items[i],
                        selected: i == index,
                        onTap: () => select(i),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    final blurred = ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: bar,
      ),
    );
    return cap == null
        ? blurred
        : MediaQuery.withClampedTextScaling(
            maxScaleFactor: cap,
            child: blurred,
          );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });
  final HNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final c = h.colors;
    return Semantics(
      button: true,
      selected: selected,
      label: item.badgeCount > 0
          ? '${item.label}, ${item.badgeCount}'
          : item.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: HSpace.x1),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              HSpringBuilder(
                value: selected ? 1 : 0,
                spring: HSprings.bouncy,
                builder: (context, t, child) => Container(
                  width: 40 + 16 * t,
                  height: 32,
                  decoration: BoxDecoration(
                    color: c.brandSoft.withValues(
                      alpha: c.brandSoft.a * t.clamp(0, 1),
                    ),
                    borderRadius: HRadius.pillAll,
                  ),
                  child: child,
                ),
                child: Center(
                  child: HBadge(
                    count: item.badgeCount,
                    child: HIcon(
                      selected ? (item.activeIcon ?? item.icon) : item.icon,
                      size: HIconSize.lg,
                      color: selected ? c.navIndicator : c.textSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HSpace.x1),
              HText(
                item.label,
                style: HTextStyle.labelMd,
                color: selected ? c.navIndicator : c.textSecondary,
                maxLines: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
