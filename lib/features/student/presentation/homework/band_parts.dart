import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// A band's first row: a back control and the caption, in the band's ink.
class BandTitleRow extends StatelessWidget {
  /// Creates the row.
  const BandTitleRow({required this.title, required this.backLabel, super.key});

  /// The caption.
  final String title;

  /// Accessible label of the back control.
  final String backLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return Row(
      children: [
        HPressable(
          onPressed: () => Navigator.of(context).maybePop(),
          semanticsLabel: backLabel,
          excludeChildSemantics: true,
          builder: (context, _) => SizedBox.square(
            dimension: HSpace.x10,
            child: Align(
              alignment: Alignment.centerLeft,
              child: HIcon(HIcons.back, color: c.onBrandFill),
            ),
          ),
        ),
        Expanded(
          child: Semantics(
            header: true,
            child: HText(
              title,
              style: HTextStyle.titleMd,
              color: c.onBrandFill,
            ),
          ),
        ),
      ],
    );
  }
}

/// The deeper-brand strip under a band's figure: (text, emphasised) lines,
/// the emphasised ones in the figure face.
class BandStrip extends StatelessWidget {
  /// Creates the strip.
  const BandStrip({required this.lines, super.key});

  /// The lines.
  final List<(String, bool)> lines;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.brandFillStrong,
        borderRadius: HRadius.mdAll,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HSpace.x4,
          vertical: HSpace.x3,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, (text, strong)) in lines.indexed)
              Padding(
                padding: EdgeInsets.only(top: i == 0 ? 0 : HSpace.x1),
                child: HText(
                  text,
                  style: strong ? HTextStyle.figure : HTextStyle.bodySm,
                  weight: strong ? FontWeight.w700 : null,
                  color: strong
                      ? c.onBrandFill
                      : c.onBrandFill.withValues(alpha: HOpacity.muted),
                  tabular: true,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
