import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// A row's title with its status pill on the right; above 1.35× text the
/// pill moves under the title so the title keeps the full width.
class TitlePill extends StatelessWidget {
  /// Creates the row.
  const TitlePill({required this.title, required this.pill, super.key});

  /// The title (Title Sm).
  final String title;

  /// The status.
  final HStatusPill pill;

  @override
  Widget build(BuildContext context) {
    final text = HText(title, style: HTextStyle.titleSm);
    if (MediaQuery.textScalerOf(context).scale(1) > 1.35) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [text, HSpace.gap1, pill],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: text),
        HSpace.hgap2,
        pill,
      ],
    );
  }
}
