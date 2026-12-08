import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';

/// Pull to refresh as a sliver (first sliver after the nav bar), on
/// `CupertinoSliverRefreshControl`: the activity indicator reveals its ticks
/// as you pull, a light haptic marks the trigger point, and it spins until
/// [onRefresh] completes. Painted in the theme's colour.
class HSliverRefresh extends StatelessWidget {
  /// Creates the control.
  const HSliverRefresh({
    required this.onRefresh,
    this.semanticsLabel,
    super.key,
  });

  /// Called when released past the trigger point.
  final Future<void> Function() onRefresh;

  /// Screen-reader label while refreshing.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final color = context.h.colors.textSecondary;
    return CupertinoSliverRefreshControl(
      onRefresh: onRefresh,
      builder: (context, mode, pulled, trigger, extent) {
        final t = (pulled / trigger).clamp(0.0, 1.0);
        final indicator = switch (mode) {
          RefreshIndicatorMode.inactive => const SizedBox.shrink(),
          RefreshIndicatorMode.drag =>
            CupertinoActivityIndicator.partiallyRevealed(
              progress: t,
              color: color,
              radius: 12,
            ),
          RefreshIndicatorMode.armed ||
          RefreshIndicatorMode.refresh => Semantics(
            label: semanticsLabel,
            liveRegion: true,
            child: CupertinoActivityIndicator(color: color, radius: 12),
          ),
          RefreshIndicatorMode.done => CupertinoActivityIndicator(
            color: color,
            radius: 12 * (1 - 0.3),
          ),
        };
        return Center(
          child: _Armed(
            armed: mode == RefreshIndicatorMode.armed,
            child: indicator,
          ),
        );
      },
    );
  }
}

/// Fires one tap haptic when the pull crosses the trigger point.
class _Armed extends StatefulWidget {
  const _Armed({required this.armed, required this.child});
  final bool armed;
  final Widget child;

  @override
  State<_Armed> createState() => _ArmedState();
}

class _ArmedState extends State<_Armed> {
  @override
  void didUpdateWidget(_Armed oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.armed && !oldWidget.armed) unawaited(HHaptics.tap());
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
