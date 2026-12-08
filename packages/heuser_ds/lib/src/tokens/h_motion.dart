import 'package:flutter/animation.dart' show Cubic, Curve, Curves;
import 'package:flutter/physics.dart' show SpringDescription;

/// Durations and curves. Fast and smooth: nothing in the app waits on an
/// animation longer than [emphasized].
class HMotion {
  /// Default motion tokens.
  const HMotion({
    this.fast = const Duration(milliseconds: 120),
    this.standard = const Duration(milliseconds: 220),
    this.slow = const Duration(milliseconds: 360),
    this.emphasized = const Duration(milliseconds: 480),
    this.page = const Duration(milliseconds: 500),
    this.sheet = const Duration(milliseconds: 450),
    this.enabled = true,
  });

  /// Press feedback, hover, focus ring.
  final Duration fast;

  /// State changes, switches, chips, fades.
  final Duration standard;

  /// Page/step transitions, sheets.
  final Duration slow;

  /// Hero reveals, splash hand-off.
  final Duration emphasized;

  /// Push/pop of a full page (the Cupertino route timing).
  final Duration page;

  /// Page-sheet and modal-popup presentation.
  final Duration sheet;

  /// `false` when the OS asks to reduce motion; durations collapse to zero.
  final bool enabled;

  /// Standard easing (Material emphasized-decelerate feel).
  static const Curve easeOut = Cubic(0.2, 0, 0, 1);

  /// Enter curve for things appearing.
  static const Curve enter = Cubic(0.05, 0.7, 0.1, 1);

  /// Exit curve for things leaving.
  static const Curve exit = Cubic(0.3, 0, 0.8, 0.15);

  /// Gentle overshoot for playful confirmations (checkmarks, success).
  static const Curve spring = Curves.easeOutBack;

  /// iOS standard ease: fast start, long soft landing. Default for layout
  /// changes and anything that moves across the screen.
  static const Curve iosEase = Curves.fastEaseInToSlowEaseOut;

  /// iOS page push (linear-to-ease-out), for things arriving.
  static const Curve decelerate = Curves.linearToEaseOut;

  /// iOS page pop (ease-in-to-linear), for things leaving.
  static const Curve accelerate = Curves.easeInToLinear;

  /// iOS sheet presentation curve.
  static const Curve iosSheet = Cubic(0.32, 0.72, 0, 1);

  /// Returns [d] or zero when motion is disabled.
  Duration of(Duration d) => enabled ? d : Duration.zero;

  /// Copy with motion toggled.
  HMotion copyWith({bool? enabled}) => HMotion(
    fast: fast,
    standard: standard,
    slow: slow,
    emphasized: emphasized,
    page: page,
    sheet: sheet,
    enabled: enabled ?? this.enabled,
  );
}

/// Spring tokens for interruptible, velocity-preserving motion (see
/// `HSpringBuilder`). Springs are what make movement feel native on iOS: a
/// gesture that is interrupted mid-flight continues from its current speed
/// instead of restarting a fixed-duration tween.
abstract final class HSprings {
  /// Presses, toggles, thumbs: quick and critically damped.
  static final SpringDescription snappy =
      SpringDescription.withDurationAndBounce(
        duration: const Duration(milliseconds: 300),
      );

  /// Sheets, layout, progress: smooth with no overshoot.
  static final SpringDescription smooth =
      SpringDescription.withDurationAndBounce(
        duration: const Duration(milliseconds: 450),
      );

  /// Success marks, badges, toasts: a small, friendly overshoot.
  static final SpringDescription bouncy =
      SpringDescription.withDurationAndBounce(bounce: 0.2);

  /// Hero settle and large reveals.
  static final SpringDescription gentle =
      SpringDescription.withDurationAndBounce(
        duration: const Duration(milliseconds: 600),
        bounce: 0.1,
      );
}
