import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/brand_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/day_strip.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/threshold_bar.dart';
import 'package:intl/intl.dart';

/// The scoreboard: a `brandFill` band under the status bar with the date and
/// programme, the overall % in the display face, the threshold bar and the
/// now / next strip.
class ScoreBand extends StatelessWidget {
  /// Creates the band.
  const ScoreBand({
    required this.home,
    this.clock,
    this.onOpen,
    this.header,
    super.key,
  });

  /// Above the date line (the parent portal's child switcher).
  final Widget? header;

  /// Today's payload.
  final StudentHome home;

  /// Clock for the strip (tests).
  final DateTime Function()? clock;

  /// Opens the Attendance page (the figure and its caption are its link).
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    final c = context.h.colors;
    final day = home.day;
    final program = home.student.program?.trim() ?? '';
    final dateLine = [
      if (day != null) DateFormat('EEEE d MMM').format(day),
      if (program.isNotEmpty) program,
    ].join(' · ');
    final standing = home.standing;
    final overall = standing?.overall;
    final pct = overall?.percent;
    // Secondary lines step back so the figure gets the stage.
    final muted = c.onBrandFill.withValues(alpha: HOpacity.muted);
    return BrandBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header case final top?) ...[
            Align(alignment: Alignment.centerLeft, child: top),
            HSpace.gap3,
          ],
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: HSpace.x3,
            children: [
              HText(dateLine, style: HTextStyle.titleSm, color: muted),
              _Caption(label: t.overall, onOpen: onOpen),
            ],
          ),
          HSpace.gap3,
          if (standing == null)
            HText(t.noStanding, color: c.onBrandFill)
          else ...[
            _Link(
              onOpen: onOpen,
              label: t.openAttendance,
              child: ScoreFigure(
                percent: pct,
                attended: overall!.attended,
                delivered: overall.delivered,
              ),
            ),
            HSpace.gap3,
            ThresholdBar(
              percent: pct,
              marks: thresholdMarks(standing.requirement, standing.thresholds),
            ),
          ],
          HSpace.gap3,
          DayStrip(
            classes: home.classes,
            nextClass: home.nextClass,
            clock: clock,
          ),
        ],
      ),
    );
  }
}

/// "Overall attendance", with a chevron when it opens the Attendance page.
class _Caption extends StatelessWidget {
  const _Caption({required this.label, this.onOpen});
  final String label;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final muted = context.h.colors.onBrandFill.withValues(
      alpha: HOpacity.muted,
    );
    final text = HText(label, style: HTextStyle.titleSm, color: muted);
    if (onOpen == null) return text;
    return HPressable(
      onPressed: onOpen,
      semanticsLabel: Translations.of(context).student.openAttendance,
      excludeChildSemantics: true,
      builder: (context, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(child: text),
          HSpace.hgap1,
          HIcon(HIcons.chevronRight, size: HIconSize.sm, color: muted),
        ],
      ),
    );
  }
}

/// [child] as a press target for [onOpen] (or as is without one).
class _Link extends StatelessWidget {
  const _Link({required this.child, required this.label, this.onOpen});
  final Widget child;
  final String label;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) => onOpen == null
      ? child
      : HPressable(
          onPressed: onOpen,
          semanticsLabel: label,
          builder: (context, _) => child,
        );
}

/// "89 %" big, with "164 of 184 classes" beside it: the band's one figure.
class ScoreFigure extends StatelessWidget {
  /// Creates the figure.
  const ScoreFigure({
    required this.percent,
    required this.attended,
    required this.delivered,
    super.key,
  });

  /// The %, `null` while it does not count yet.
  final double? percent;

  /// Classes attended.
  final int attended;

  /// Classes held.
  final int delivered;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    final c = context.h.colors;
    final figure = percent == null ? t.noFigure : percentLabel(percent!);
    // The figure is already 84 pt: grow it a little with the user's text
    // size, not without bound.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.end,
        spacing: HSpace.x4,
        children: [
          Semantics(
            label: percent == null ? null : t.percentSemantics(percent: figure),
            excludeSemantics: percent != null,
            // Never wider than the band, whatever the face and text size.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  HText(
                    figure,
                    style: HTextStyle.displayXl,
                    color: c.onBrandFill,
                  ),
                  if (percent != null)
                    HText(
                      t.colPercent,
                      style: HTextStyle.displayMd,
                      color: c.onBrandFill,
                      // The figure's own weight, smaller.
                      weight: FontWeight.w700,
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: HSpace.x3),
            child: HText(
              t.ofClasses(n: delivered, attended: '$attended'),
              style: HTextStyle.titleSm,
              color: c.onBrandFill.withValues(alpha: HOpacity.muted),
              tabular: true,
            ),
          ),
        ],
      ),
    );
  }
}
