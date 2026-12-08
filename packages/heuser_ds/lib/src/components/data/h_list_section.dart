import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/components/data/h_list_tile.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// A group of rows (usually `HListTile`s) on one rounded card with hairline
/// separators, an optional uppercase header and a footer note: the iOS
/// Settings pattern, on `CupertinoListSection.insetGrouped`.
///
/// Put sections on a `surfaceAlt` page (`HLargeTitleScaffold(grouped: true)`)
/// so the `surfaceRaised` cards lift off it.
class HListSection extends StatelessWidget {
  /// Inset, rounded section (the default).
  const HListSection({
    required this.children,
    this.header,
    this.footer,
    this.hasLeading = true,
    super.key,
  }) : _inset = true;

  /// Edge-to-edge section on the page surface (feeds, notifications).
  const HListSection.plain({
    required this.children,
    this.header,
    this.footer,
    this.hasLeading = true,
    super.key,
  }) : _inset = false;

  /// Rows.
  final List<Widget> children;

  /// Small caps title above the card.
  final String? header;

  /// Explanatory note under the card.
  final String? footer;

  /// Whether rows have a leading tile (separators then start after it).
  final bool hasLeading;

  final bool _inset;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final head = header == null
        ? null
        : HText(
            header!.toUpperCase(),
            style: HTextStyle.labelSm,
            tone: HTextTone.secondary,
          );
    final foot = footer == null
        ? null
        : HText(footer!, style: HTextStyle.bodySm, tone: HTextTone.secondary);
    // Separators start where the row's text starts (after the icon tile).
    const lead = HListTile.leadingSize + HSpace.x3;
    if (!_inset) {
      return CupertinoListSection(
        header: head,
        footer: foot,
        hasLeading: hasLeading,
        dividerMargin: HSpace.x4,
        additionalDividerMargin: hasLeading ? lead : 0,
        backgroundColor: c.surface,
        separatorColor: c.divider,
        topMargin: HSpace.x2,
        decoration: BoxDecoration(color: c.surface),
        children: children,
      );
    }
    return CupertinoListSection.insetGrouped(
      header: head,
      footer: foot,
      hasLeading: hasLeading,
      dividerMargin: HSpace.x4,
      additionalDividerMargin: hasLeading ? lead : 0,
      backgroundColor: c.surfaceAlt,
      separatorColor: c.divider,
      margin: const EdgeInsetsDirectional.fromSTEB(
        HSpace.gutter,
        HSpace.x1,
        HSpace.gutter,
        HSpace.x3,
      ),
      decoration: BoxDecoration(
        color: c.surfaceRaised,
        borderRadius: HRadius.mdAll,
      ),
      children: children,
    );
  }
}

/// A free-form row inside an [HListSection] (a switch with its label, a
/// segmented control), padded like an `HListTile`.
class HListRow extends StatelessWidget {
  /// Wraps [child].
  const HListRow({required this.child, super.key});

  /// Row content.
  final Widget child;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 52),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HSpace.x4,
        vertical: HSpace.x2,
      ),
      child: Align(alignment: AlignmentDirectional.centerStart, child: child),
    ),
  );
}
