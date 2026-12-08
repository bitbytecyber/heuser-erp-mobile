import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/components/buttons/h_pressable.dart';
import 'package:heuser_ds/src/components/data/h_avatar.dart';
import 'package:heuser_ds/src/foundation/h_icon.dart';
import 'package:heuser_ds/src/foundation/h_icons.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_opacity.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// Where an [HContextSwitch] sits.
enum HContextSwitchTone {
  /// On the page (`surface_raised`, a hairline `outline_soft` edge).
  surface,

  /// On a `brand_fill` band (`brand_fill_strong`, band ink).
  band,
}

/// "Whose screen is this": an initials avatar, a [title] (the person or the
/// portal) and a [caption], with a chevron when [onPressed] opens a chooser
/// (another Ward, another portal). Without [onPressed] it is a plain label,
/// so a single choice never looks tappable. Text wraps at any size; the
/// pill grows with it.
class HContextSwitch extends StatelessWidget {
  /// Creates the switch.
  const HContextSwitch({
    required this.title,
    this.caption,
    this.avatarName,
    this.onPressed,
    this.tone = HContextSwitchTone.surface,
    this.semanticsHint,
    super.key,
  });

  /// The current choice ("Minahil Rizvi").
  final String title;

  /// A second line ("AS Level · 2026-27").
  final String? caption;

  /// The name the avatar's initials come from; no avatar when `null`.
  final String? avatarName;

  /// Opens the chooser; `null` when there is nothing to switch to.
  final VoidCallback? onPressed;

  /// Page or band.
  final HContextSwitchTone tone;

  /// Spoken after the label when it can be pressed ("Switch child").
  final String? semanticsHint;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final onBand = tone == HContextSwitchTone.band;
    final ink = onBand ? c.onBrandFill : c.textPrimary;
    final muted = onBand
        ? c.onBrandFill.withValues(alpha: HOpacity.muted)
        : c.textSecondary;
    final canSwitch = onPressed != null;
    final body = DecoratedBox(
      decoration: BoxDecoration(
        color: onBand ? c.brandFillStrong : c.surfaceRaised,
        // A pill on one line; a soft rectangle once large text wraps it.
        borderRadius: BorderRadius.circular(HRadius.xl),
        border: onBand ? null : Border.all(color: c.outlineSoft),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          avatarName == null ? HSpace.x4 : HSpace.x1,
          HSpace.x1,
          canSwitch ? HSpace.x3 : HSpace.x4,
          HSpace.x1,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (avatarName case final name?) ...[
              // The initials sit in a fixed circle: they grow a little with
              // the text size, never past it.
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.3,
                child: HAvatar(name: name, size: HAvatarSize.sm),
              ),
              HSpace.hgap2,
            ],
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: HSpace.x1),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(title, style: HTextStyle.titleSm, color: ink),
                    if (caption case final line? when line.isNotEmpty)
                      HText(line, style: HTextStyle.bodySm, color: muted),
                  ],
                ),
              ),
            ),
            if (canSwitch) ...[
              HSpace.hgap2,
              HIcon(HIcons.chevronDown, size: HIconSize.sm, color: muted),
            ],
          ],
        ),
      ),
    );
    final label = [title, ?caption].join(', ');
    if (!canSwitch) {
      return Semantics(label: label, excludeSemantics: true, child: body);
    }
    return Semantics(
      hint: semanticsHint,
      child: HPressable(
        onPressed: onPressed,
        semanticsLabel: label,
        excludeChildSemantics: true,
        builder: (context, _) => body,
      ),
    );
  }
}
