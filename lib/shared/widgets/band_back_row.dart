import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// A back control and a title in a band's own ink, for a band page pushed
/// one level down (a Ward's week, a class's register).
class BandBackRow extends StatelessWidget {
  /// Creates the row.
  const BandBackRow({required this.title, required this.backLabel, super.key});

  /// The page's title.
  final String title;

  /// Spoken label of the back control.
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
