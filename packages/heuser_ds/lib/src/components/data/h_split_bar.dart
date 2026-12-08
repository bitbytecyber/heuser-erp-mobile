import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/components/feedback/h_status_pill.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// One part of an [HSplitBar].
@immutable
class HSplitPart {
  /// A part coloured by [tone]'s solid fill.
  const HSplitPart({required this.value, this.tone = HTone.neutral})
    : color = null;

  /// A part in an explicit theme colour (on a brand band, the band's own
  /// ink at different strengths).
  const HSplitPart.colored({required this.value, required Color this.color})
    : tone = HTone.neutral;

  /// Its size; parts share the bar in proportion.
  final num value;

  /// The tone when no [color] is given.
  final HTone tone;

  /// An explicit colour.
  final Color? color;
}

/// A whole split into parts on one rounded track: where a population stands
/// (in, left, not in), how a total is made up. Parts of size zero are left
/// out; a hairline gap separates the others. With [total] above their sum
/// the rest of the bar is the empty track (who is not in yet). An all-zero
/// bar draws the empty track. Screen readers hear [semanticsLabel] instead of the shape.
class HSplitBar extends StatelessWidget {
  /// Creates the bar.
  const HSplitBar({
    required this.parts,
    this.semanticsLabel,
    this.trackColor,
    this.thick = false,
    this.total,
    super.key,
  });

  /// The whole the parts are of; what the parts leave of it shows as the
  /// empty track (`null`: the parts fill the bar).
  final num? total;

  /// The parts, left to right.
  final List<HSplitPart> parts;

  /// What the bar says, in words.
  final String? semanticsLabel;

  /// The empty track (defaults to `surfaceAlt`).
  final Color? trackColor;

  /// The taller bar for a headline figure.
  final bool thick;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final shown = [
      for (final p in parts)
        if (p.value > 0) p,
    ];
    final height = thick ? HSpace.x3 : HSpace.x2;
    final sum = shown.fold<num>(0, (n, p) => n + p.value);
    final rest = (total ?? 0) - sum;
    final bar = ClipRRect(
      borderRadius: HRadius.pillAll,
      child: SizedBox(
        height: height,
        child: ColoredBox(
          color: trackColor ?? h.colors.surfaceAlt,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, p) in shown.indexed) ...[
                if (i > 0) const SizedBox(width: 2),
                Expanded(
                  flex: (p.value * 1000).round().clamp(1, 1 << 30),
                  child: ColoredBox(
                    color: p.color ?? p.tone.resolveSolid(h).$1,
                  ),
                ),
              ],
              if (rest > 0)
                Spacer(flex: (rest * 1000).round().clamp(1, 1 << 30)),
            ],
          ),
        ),
      ),
    );
    return Semantics(label: semanticsLabel, excludeSemantics: true, child: bar);
  }
}
