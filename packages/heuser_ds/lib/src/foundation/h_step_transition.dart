import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_motion.dart';

/// Switches between the steps of a flow with the iOS push feel: the new step
/// slides in from the side it lies on, the old one drifts a third of the way
/// out (parallax) and fades. Direction follows [index]; reduced motion swaps
/// in place.
class HStepTransition extends StatefulWidget {
  /// Shows [child] for step [index].
  const HStepTransition({required this.index, required this.child, super.key});

  /// Current step; a higher index slides in from the trailing edge.
  final int index;

  /// The step's content.
  final Widget child;

  @override
  State<HStepTransition> createState() => _HStepTransitionState();
}

class _HStepTransitionState extends State<HStepTransition> {
  bool _forward = true;

  @override
  void didUpdateWidget(HStepTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index != oldWidget.index) {
      _forward = widget.index > oldWidget.index;
    }
  }

  @override
  Widget build(BuildContext context) {
    final m = context.h.motion;
    final current = ValueKey<int>(widget.index);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final dir = (_forward ? 1.0 : -1.0) * (rtl ? -1 : 1);
    return AnimatedSwitcher(
      duration: m.of(m.slow),
      switchInCurve: HMotion.iosEase,
      switchOutCurve: HMotion.iosEase,
      layoutBuilder: (currentChild, previous) =>
          Stack(fit: StackFit.expand, children: [...previous, ?currentChild]),
      transitionBuilder: (child, animation) {
        final incoming = child.key == current;
        // The outgoing child runs this animation in reverse (1 → 0).
        final slide = Tween<Offset>(
          begin: incoming ? Offset(dir, 0) : Offset(-dir / 3, 0),
          end: Offset.zero,
        ).animate(animation);
        // The arriving step is opaque (like a pushed page) so the one
        // leaving never shows through it.
        return ClipRect(
          child: SlideTransition(
            position: slide,
            child: incoming
                ? ColoredBox(color: context.h.colors.surface, child: child)
                : FadeTransition(opacity: animation, child: child),
          ),
        );
      },
      child: KeyedSubtree(key: current, child: widget.child),
    );
  }
}
