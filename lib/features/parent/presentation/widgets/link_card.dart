import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// Rows that open other pages, on a flat hairline card (for pages on the
/// plain surface; the Me tab uses grouped list sections instead).
class LinkCard extends StatelessWidget {
  /// Creates the card.
  const LinkCard({required this.tiles, this.title, super.key});

  /// An optional heading.
  final String? title;

  /// [HListTile]s, separated by hairlines.
  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) => HCard(
    elevation: HCardElevation.flat,
    padding: EdgeInsets.zero,
    clip: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title case final heading?)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HSpace.x3,
              HSpace.x3,
              HSpace.x3,
              HSpace.x1,
            ),
            child: HText(heading, style: HTextStyle.titleMd),
          ),
        for (final (i, tile) in tiles.indexed) ...[
          if (i > 0) const HDivider(),
          tile,
        ],
      ],
    ),
  );
}
