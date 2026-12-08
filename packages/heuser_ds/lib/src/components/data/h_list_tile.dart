import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/components/feedback/h_status_pill.dart';
import 'package:heuser_ds/src/foundation/h_icon.dart';
import 'package:heuser_ds/src/foundation/h_icons.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// Row with a leading glyph in a tinted rounded tile, title, subtitle, an
/// optional value ([additionalInfo]) and a trailing widget (chevron by
/// default when tappable). Used for settings, task lists and document rows;
/// group rows with `HListSection`.
///
/// `CupertinoListTile` is the engine (iOS row metrics and press highlight);
/// the tint, type and colours come from the H theme.
class HListTile extends StatelessWidget {
  /// Creates a tile.
  const HListTile({
    required this.title,
    this.subtitle,
    this.icon,
    this.leading,
    this.trailing,
    this.additionalInfo,
    this.onTap,
    this.tone = HTone.brand,
    this.showChevron = true,
    this.padding = const EdgeInsetsDirectional.fromSTEB(
      HSpace.x4,
      HSpace.x3,
      HSpace.x3,
      HSpace.x3,
    ),
    this.enabled = true,
    this.destructive = false,
    super.key,
  });

  /// Title.
  final String title;

  /// Subtitle.
  final String? subtitle;

  /// Leading glyph (in a tinted tile).
  final IconData? icon;

  /// Custom leading (overrides [icon]).
  final Widget? leading;

  /// Trailing widget (pill, switch, text).
  final Widget? trailing;

  /// A value shown before the chevron (iOS Settings style), e.g. "System".
  final String? additionalInfo;

  /// Tap handler.
  final VoidCallback? onTap;

  /// Tone of the icon tile.
  final HTone tone;

  /// Show a chevron when tappable and no [trailing] is given.
  final bool showChevron;

  /// Padding.
  final EdgeInsetsGeometry padding;

  /// Enabled.
  final bool enabled;

  /// Draws the title in the danger colour (sign out, delete).
  final bool destructive;

  /// Size of the leading tile.
  static const double leadingSize = 32;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final c = h.colors;
    final (bg, fg) = tone.resolve(h);
    final lead =
        leading ??
        (icon == null
            ? null
            : Container(
                width: leadingSize,
                height: leadingSize,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: const BorderRadius.all(Radius.circular(9)),
                ),
                child: Center(child: HIcon(icon!, color: fg)),
              ));
    final tappable = onTap != null && enabled;
    final trail =
        trailing ??
        (onTap != null && showChevron
            ? const HIcon(
                HIcons.chevronRight,
                size: HIconSize.sm,
                tone: HTextTone.tertiary,
              )
            : null);
    // At the accessibility text sizes a title wraps as far as it needs
    // (as iOS's own lists do): two lines cut "Leave and meetings" short.
    // (A number, not null: CupertinoListTile's default style caps a title
    // that sets no limit at one line.)
    final big = MediaQuery.textScalerOf(context).scale(1) > 1.5;
    final lines = big ? 8 : 2;
    // And a value beside the title moves under it, as in iOS Settings, so
    // the title isn't broken mid-word ("Appeara / nce").
    final below = subtitle ?? (big ? additionalInfo : null);
    final beside = big ? null : additionalInfo;
    final tile = CupertinoListTile(
      padding: padding,
      leading: lead,
      leadingSize: leadingSize,
      leadingToTitle: HSpace.x3,
      backgroundColor: const Color(0x00000000),
      backgroundColorActivated: c.surfaceAlt,
      title: HText(
        title,
        style: HTextStyle.titleMd,
        maxLines: lines,
        tone: !enabled
            ? HTextTone.tertiary
            : destructive
            ? HTextTone.danger
            : HTextTone.primary,
      ),
      subtitle: below == null
          ? null
          : HText(
              below,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
              maxLines: lines,
            ),
      additionalInfo: beside == null
          ? null
          : HText(beside, tone: HTextTone.secondary, maxLines: 1),
      trailing: trail,
      onTap: tappable ? onTap : null,
    );
    if (onTap == null) return tile;
    // One button node whose label is the row's own text (title, subtitle,
    // value), so it is announced once.
    return MergeSemantics(
      child: Semantics(button: true, enabled: tappable, child: tile),
    );
  }
}

/// Hairline separator (use between [HListTile]s).
class HDivider extends StatelessWidget {
  /// Creates a divider.
  const HDivider({this.indent = 0, super.key});

  /// Left inset.
  final double indent;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(left: indent),
    child: SizedBox(
      height: 1,
      child: ColoredBox(color: context.h.colors.divider),
    ),
  );
}
