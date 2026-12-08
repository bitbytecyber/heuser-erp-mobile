import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// A status pill on a [WorkRow].
typedef RowPill = ({String label, HTone tone});

/// One item on a teacher's work list (a sitting, a record, a request): the
/// title, up to two quiet lines, a status pill and, when it opens, a
/// chevron. Above 1.3× text the figure and the pill drop under the lines
/// so nothing truncates.
class WorkRow extends StatelessWidget {
  /// Creates the row.
  const WorkRow({
    required this.title,
    this.line,
    this.detail,
    this.pill,
    this.figure,
    this.onTap,
    super.key,
  });

  /// The main text.
  final String title;

  /// A quiet line under the title.
  final String? line;

  /// A second quiet line (a date, who).
  final String? detail;

  /// Where it stands.
  final RowPill? pill;

  /// A short figure on the right in the figure face ("61/71").
  final String? figure;

  /// Opens it.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final big = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final badge = pill == null
        ? null
        : HStatusPill(pill!.label, tone: pill!.tone);
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HText(title, style: HTextStyle.titleSm),
        if (line != null && line!.isNotEmpty)
          HText(line!, style: HTextStyle.bodySm, tone: HTextTone.secondary),
        if (detail != null && detail!.isNotEmpty)
          HText(detail!, style: HTextStyle.bodySm, tone: HTextTone.tertiary),
        if (big && figure != null) HText(figure!, style: HTextStyle.figure),
        if (big && badge != null) ...[HSpace.gap1, badge],
      ],
    );
    final row = Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        children: [
          Expanded(child: text),
          if (!big && figure != null) ...[
            HSpace.hgap2,
            HText(figure!, style: HTextStyle.figure),
          ],
          if (!big && badge != null) ...[HSpace.hgap2, badge],
          if (onTap != null) ...[
            HSpace.hgap1,
            const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
          ],
        ],
      ),
    );
    if (onTap == null) return row;
    return HPressable(
      onPressed: onTap,
      pressedScale: 1,
      builder: (context, _) => row,
    );
  }
}
