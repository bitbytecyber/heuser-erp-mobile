import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// A flat hairline "batting card": a title, then rows separated by hairline
/// rules ([rows] empty shows [empty] instead).
class SectionCard extends StatelessWidget {
  /// Creates the card.
  const SectionCard({
    required this.title,
    required this.rows,
    this.empty,
    this.lead,
    super.key,
  });

  /// Section title.
  final String title;

  /// One widget per row (each pads itself).
  final List<Widget> rows;

  /// Shown when [rows] is empty.
  final String? empty;

  /// A line between the title and the rows (e.g. the download lock text).
  final Widget? lead;

  @override
  Widget build(BuildContext context) {
    final rule = BorderSide(color: context.h.colors.divider);
    return HCard(
      elevation: HCardElevation.flat,
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HSpace.x3,
              HSpace.x3,
              HSpace.x3,
              HSpace.x2,
            ),
            child: HText(title, style: HTextStyle.titleMd),
          ),
          if (lead != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HSpace.x3,
                0,
                HSpace.x3,
                HSpace.x3,
              ),
              child: lead,
            ),
          if (rows.isEmpty && empty != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HSpace.x3,
                0,
                HSpace.x3,
                HSpace.x3,
              ),
              child: HText(empty!, tone: HTextTone.secondary),
            ),
          for (final r in rows)
            DecoratedBox(
              decoration: BoxDecoration(border: Border(top: rule)),
              child: r,
            ),
        ],
      ),
    );
  }
}
