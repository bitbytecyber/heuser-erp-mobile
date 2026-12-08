import 'package:flutter/physics.dart';
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_motion.dart';

/// Animates a `double` toward [value] on a spring, the way iOS moves things.
///
/// Unlike an implicit tween, a change of [value] mid-flight keeps the current
/// velocity, so rapid toggles and interrupted presses never jump or restart.
/// When the theme's motion is disabled the value snaps.
///
/// This is the design system's one sanctioned `AnimationController`: build
/// interruptible motion on it instead of hand-rolling controllers.
///
/// ```dart
/// HSpringBuilder(
///   value: selected ? 1 : 0,
///   builder: (context, t, child) => Transform.scale(scale: 1 + .1 * t, child: child),
///   child: icon,
/// )
/// ```
class HSpringBuilder extends StatefulWidget {
  /// Springs to [value].
  const HSpringBuilder({
    required this.value,
    required this.builder,
    this.spring,
    this.child,
    super.key,
  });

  /// The target. The first build starts here without animating.
  final double value;

  /// The spring; defaults to [HSprings.snappy].
  final SpringDescription? spring;

  /// Builds with the current (possibly overshooting) value.
  final ValueWidgetBuilder<double> builder;

  /// Passed through to [builder] untouched.
  final Widget? child;

  @override
  State<HSpringBuilder> createState() => _HSpringBuilderState();
}

class _HSpringBuilderState extends State<HSpringBuilder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: widget.value,
  );

  @override
  void didUpdateWidget(HSpringBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value == oldWidget.value) return;
    if (!context.h.motion.enabled) {
      _controller.value = widget.value;
      return;
    }
    _controller.animateWith(
      SpringSimulation(
        widget.spring ?? HSprings.snappy,
        _controller.value,
        widget.value,
        _controller.velocity,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    builder: (context, child) =>
        widget.builder(context, _controller.value, child),
    child: widget.child,
  );
}
