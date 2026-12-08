import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// The scoreboard's 0–100 bar on a `brandFill` band: a solid `onBrandFill`
/// fill to [percent] over a `brandFillStrong` track, and an apricot tick with
/// a label at each of [marks] (the requirement and the ladder step below
/// it). Ticks are outlined in the band colour and overhang the bar, so they
/// read over the fill and the track alike.
class ThresholdBar extends StatelessWidget {
  /// Creates the bar.
  const ThresholdBar({required this.percent, required this.marks, super.key});

  /// 0–100, or `null` for an empty bar.
  final double? percent;

  /// Threshold percentages to mark.
  final List<int> marks;

  /// Tick: outline and core widths.
  static const _tick = 4.0;
  static const _core = 2.0;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        double x(int pct) => w * pct / 100;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: HSpace.x5,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  HProgressBar(
                    value: (percent ?? 0) / 100,
                    height: HSpace.x2,
                    color: c.onBrandFill,
                    trackColor: c.brandFillStrong,
                  ),
                  for (final m in marks)
                    Positioned(
                      left: x(m) - _tick / 2,
                      top: 0,
                      bottom: 0,
                      width: _tick,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: c.brandFill,
                          borderRadius: HRadius.pillAll,
                        ),
                        child: Center(
                          child: SizedBox(
                            width: _core,
                            height: double.infinity,
                            child: ColoredBox(color: c.onBrandAccent),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            HSpace.gap1,
            // An invisible label sets the row's height, so it grows with
            // the text size instead of clipping. Ticks can sit 10 points
            // apart, so their labels grow only so far before they touch.
            MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.5,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Visibility(
                    visible: false,
                    maintainSize: true,
                    maintainAnimation: true,
                    maintainState: true,
                    child: _label(c, marks.isEmpty ? 0 : marks.first),
                  ),
                  for (final m in marks)
                    Positioned(
                      left: x(m) - HSpace.x6,
                      width: HSpace.x12,
                      top: 0,
                      child: _label(c, m),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _label(HColorScheme c, int m) => HText(
    '$m',
    style: HTextStyle.labelMd,
    color: c.onBrandAccent,
    align: TextAlign.center,
    maxLines: 1,
    softWrap: false,
    tabular: true,
  );
}
