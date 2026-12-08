import 'dart:ui' show ImageFilter;

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';

/// Frosted cover over live content: heavy blur plus a surface tint, so what
/// is behind is unreadable but the app still feels present. Used by the app
/// lock and while the app sits in the app switcher. Fades in and out.
class HPrivacyCover extends StatelessWidget {
  /// Covers when [visible]; [child] is drawn on top of the frost.
  const HPrivacyCover({required this.visible, this.child, super.key});

  /// Whether the cover shows.
  final bool visible;

  /// Content on the cover (lock UI), if any.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: h.motion.of(h.motion.standard),
        child: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
            child: ColoredBox(
              color: h.colors.surface.withValues(alpha: 0.72),
              child: SizedBox.expand(child: child),
            ),
          ),
        ),
      ),
    );
  }
}
