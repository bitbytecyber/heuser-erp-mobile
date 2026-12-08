import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/foundation/h_spring.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_motion.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';

/// Small indeterminate spinner (buttons, inline loading): the iOS activity
/// indicator in a theme colour. Static when motion is reduced.
class HSpinner extends StatelessWidget {
  /// Creates a spinner.
  const HSpinner({
    this.size = 18,
    this.color,
    this.strokeWidth = 2.2,
    super.key,
  });

  /// Diameter.
  final double size;

  /// Colour; defaults to `brand`.
  final Color? color;

  /// Kept for API compatibility (the activity indicator has no stroke).
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    return SizedBox.square(
      dimension: size,
      child: CupertinoActivityIndicator(
        radius: size / 2,
        animating: h.motion.enabled,
        color: color ?? h.colors.textSecondary,
      ),
    );
  }
}

/// Determinate progress bar with animated value (step progress, uploads).
class HProgressBar extends StatelessWidget {
  /// Creates a bar; [value] is 0..1.
  const HProgressBar({
    required this.value,
    this.height = 6,
    this.color,
    this.trackColor,
    this.semanticsLabel,
    super.key,
  });

  /// 0..1.
  final double value;

  /// Thickness.
  final double height;

  /// Fill colour; defaults to `brand`.
  final Color? color;

  /// Track colour; defaults to `brandSoft`.
  final Color? trackColor;

  /// Semantics label.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final clamped = value.clamp(0.0, 1.0);
    return Semantics(
      label: semanticsLabel,
      value: '${(clamped * 100).round()}%',
      child: ClipRRect(
        borderRadius: HRadius.pillAll,
        child: SizedBox(
          height: height,
          child: Stack(
            children: [
              Positioned.fill(
                child: ColoredBox(color: trackColor ?? h.colors.brandSoft),
              ),
              // Positioned too: a non-positioned fill would size the Stack,
              // so under loose constraints (inside another Stack, a Row)
              // the track shrank to the fill and every value read 100 %.
              Positioned.fill(
                child: HSpringBuilder(
                  value: clamped,
                  spring: HSprings.smooth,
                  builder: (context, v, child) => FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: v.clamp(0.0, 1.0),
                    heightFactor: 1,
                    child: child,
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: color ?? h.colors.brand,
                      borderRadius: HRadius.pillAll,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
