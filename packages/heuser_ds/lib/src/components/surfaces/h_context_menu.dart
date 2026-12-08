import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/components/surfaces/h_action_sheet.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/foundation/h_spring.dart';
import 'package:heuser_ds/src/tokens/h_motion.dart';

/// One action of an [HContextMenu].
class HMenuAction {
  /// Creates an action.
  const HMenuAction({
    required this.label,
    required this.onPressed,
    this.icon,
    this.destructive = false,
  });

  /// Label.
  final String label;

  /// Called after the menu closes.
  final VoidCallback onPressed;

  /// Trailing glyph.
  final IconData? icon;

  /// Drawn in the danger colour.
  final bool destructive;
}

/// Long-press actions for a card: holding the [child] dips it (spring) with
/// a haptic, then the [actions] rise in an `HActionSheet` (the iOS pattern
/// for "more" on a row). With no actions it renders [child] unchanged.
///
/// `CupertinoContextMenu`'s peek route rendered blank on device under the
/// app's root overlays, so the menu uses the action-sheet engine instead.
class HContextMenu extends StatefulWidget {
  /// Wraps [child].
  const HContextMenu({
    required this.actions,
    required this.child,
    this.title,
    this.cancelLabel = 'Cancel',
    super.key,
  });

  /// Menu actions.
  final List<HMenuAction> actions;

  /// The pressable content (typically an `HCard`).
  final Widget child;

  /// Optional title over the actions.
  final String? title;

  /// Label of the cancel card.
  final String cancelLabel;

  @override
  State<HContextMenu> createState() => _HContextMenuState();
}

class _HContextMenuState extends State<HContextMenu> {
  bool _holding = false;

  Future<void> _open() async {
    setState(() => _holding = false);
    unawaited(HHaptics.success());
    final i = await HActionSheet.show<int>(
      context,
      title: widget.title,
      cancelLabel: widget.cancelLabel,
      actions: [
        for (var i = 0; i < widget.actions.length; i++)
          HSheetAction(
            label: widget.actions[i].label,
            value: i,
            icon: widget.actions[i].icon,
            destructive: widget.actions[i].destructive,
          ),
      ],
    );
    if (i != null) widget.actions[i].onPressed();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.actions.isEmpty) return widget.child;
    return GestureDetector(
      behavior: HitTestBehavior.deferToChild,
      onLongPressDown: (_) => setState(() => _holding = true),
      onLongPressCancel: () => setState(() => _holding = false),
      onLongPress: _open,
      child: HSpringBuilder(
        value: _holding ? 1 : 0,
        spring: _holding ? HSprings.gentle : HSprings.bouncy,
        builder: (context, t, child) =>
            Transform.scale(scale: 1 - 0.04 * t, child: child),
        child: widget.child,
      ),
    );
  }
}
