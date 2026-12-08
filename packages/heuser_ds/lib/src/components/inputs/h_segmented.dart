import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/foundation/h_icon.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// One segment.
class HSegment<T> {
  /// Creates a segment.
  const HSegment({required this.value, required this.label, this.icon});

  /// Value.
  final T value;

  /// Label.
  final String label;

  /// Optional glyph.
  final IconData? icon;
}

/// Segmented control (AS / A2, online / bank) on the iOS sliding engine:
/// the thumb follows a drag and shrinks while pressed; colours are the H
/// theme's.
class HSegmented<T> extends StatelessWidget {
  /// Creates a segmented control (two or more segments).
  const HSegmented({
    required this.segments,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    super.key,
  });

  /// Segments.
  final List<HSegment<T>> segments;

  /// Selected value; `null` shows no indicator (nothing chosen yet).
  final T? value;

  /// Change handler.
  final ValueChanged<T>? onChanged;

  /// Enabled.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final c = h.colors;
    final active = enabled && onChanged != null;
    final selectedIndex = segments.indexWhere((s) => s.value == value);
    // The engine is keyed by index so `T` can stay unconstrained (nullable
    // choices). It brings the iOS thumb: drag to slide, press to shrink.
    return CupertinoSlidingSegmentedControl<int>(
      groupValue: selectedIndex < 0 ? null : selectedIndex,
      backgroundColor: c.surfaceAlt,
      thumbColor: active ? c.surfaceRaised : c.outlineSoft,
      padding: const EdgeInsets.all(3),
      disabledChildren: active
          ? const <int>{}
          : {for (var i = 0; i < segments.length; i++) i},
      onValueChanged: (i) {
        if (!active || i == null || i == selectedIndex) return;
        unawaited(HHaptics.selection());
        onChanged!(segments[i].value);
      },
      children: {
        for (var i = 0; i < segments.length; i++)
          i: _SegmentLabel(
            segment: segments[i],
            selected: i == selectedIndex,
            active: active,
          ),
      },
    );
  }
}

class _SegmentLabel<T> extends StatelessWidget {
  const _SegmentLabel({
    required this.segment,
    required this.selected,
    required this.active,
  });

  final HSegment<T> segment;
  final bool selected;
  final bool active;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    // Grows with the text scale; 38 + padding = 44 at 1.0.
    constraints: const BoxConstraints(minHeight: 38),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HSpace.x2,
        vertical: HSpace.x1,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (segment.icon != null) ...[
            HIcon(
              segment.icon!,
              size: HIconSize.sm,
              tone: selected && active ? HTextTone.brand : HTextTone.secondary,
            ),
            HSpace.hgap1,
          ],
          Flexible(
            child: HText(
              segment.label,
              style: HTextStyle.labelLg,
              tone: !active
                  ? HTextTone.tertiary
                  : selected
                  ? HTextTone.primary
                  : HTextTone.secondary,
              maxLines: 1,
            ),
          ),
        ],
      ),
    ),
  );
}
