import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/brand_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/score_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/threshold_bar.dart';

/// The Attendance and subject pages' scoreboard: a back control and the
/// caption, the figure, the threshold bar, and a deeper-brand strip with the
/// requirement lines (what is needed, what can still be missed or must be
/// attended). The same band as Today, one level down.
class StandingBand extends StatelessWidget {
  /// Creates the band.
  const StandingBand({
    required this.caption,
    required this.backLabel,
    this.figures,
    this.marks = const [],
    this.lines = const [],
    this.onBack,
    this.showBack = true,
    this.header,
    super.key,
  });

  /// Draws the back control (off on a tab's root).
  final bool showBack;

  /// Above the caption (the parent portal's child switcher).
  final Widget? header;

  /// "Overall attendance" or the subject's name.
  final String caption;

  /// The figures drawn; `null` shows the title alone (a failure, a
  /// Restriction).
  final AttendanceFigures? figures;

  /// Threshold ticks on the bar.
  final List<int> marks;

  /// The strip: the first line is its title, the rest follow muted. Empty
  /// hides the strip.
  final List<String> lines;

  /// Accessible label of the back control.
  final String backLabel;

  /// Back; defaults to popping the route.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final f = figures;
    return BrandBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header case final top?) ...[
            Align(alignment: Alignment.centerLeft, child: top),
            HSpace.gap3,
          ],
          Row(
            children: [
              if (showBack)
                HPressable(
                  onPressed: onBack ?? () => Navigator.of(context).maybePop(),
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
                    caption,
                    style: HTextStyle.titleMd,
                    color: c.onBrandFill,
                  ),
                ),
              ),
            ],
          ),
          if (f != null) ...[
            HSpace.gap2,
            ScoreFigure(
              percent: f.percent,
              attended: f.attended,
              delivered: f.delivered,
            ),
            HSpace.gap3,
            ThresholdBar(percent: f.percent, marks: marks),
          ],
          if (lines.isNotEmpty) ...[HSpace.gap3, _Strip(lines: lines)],
        ],
      ),
    );
  }
}

class _Strip extends StatelessWidget {
  const _Strip({required this.lines});
  final List<String> lines;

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
            HText(
              lines.first,
              style: HTextStyle.figure,
              color: c.onBrandFill,
              weight: FontWeight.w700,
            ),
            for (final l in lines.skip(1))
              Padding(
                padding: const EdgeInsets.only(top: HSpace.x1),
                child: HText(
                  l,
                  style: HTextStyle.bodySm,
                  color: c.onBrandFill.withValues(alpha: HOpacity.muted),
                  tabular: true,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
