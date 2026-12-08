import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// Toggle switch (settings rows, "I am a private candidate"): native drag
/// and thumb physics from `CupertinoSwitch`, brand colours from the theme.
class HSwitch extends StatelessWidget {
  /// Creates a switch.
  const HSwitch({
    required this.value,
    required this.onChanged,
    this.label,
    this.description,
    this.enabled = true,
    super.key,
  });

  /// On.
  final bool value;

  /// Change handler; `null` disables.
  final ValueChanged<bool>? onChanged;

  /// Label (left of the switch).
  final String? label;

  /// Secondary text under the label.
  final String? description;

  /// Enabled.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final c = h.colors;
    final active = enabled && onChanged != null;
    // CupertinoSwitch is the engine (drag, spring and thumb physics); the
    // H theme paints it.
    final track = CupertinoSwitch(
      value: value,
      onChanged: active
          ? (v) {
              unawaited(HHaptics.selection());
              onChanged!(v);
            }
          : null,
      activeTrackColor: c.brand,
      inactiveTrackColor: c.outline,
      thumbColor: c.surfaceRaised,
      focusColor: c.focusRing,
    );
    if (label == null) return track;
    return MergeSemantics(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(
                  label!,
                  style: HTextStyle.bodyLg,
                  tone: active ? HTextTone.primary : HTextTone.tertiary,
                ),
                if (description != null) ...[
                  const SizedBox(height: 2),
                  HText(
                    description!,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                ],
              ],
            ),
          ),
          HSpace.hgap3,
          track,
        ],
      ),
    );
  }
}
