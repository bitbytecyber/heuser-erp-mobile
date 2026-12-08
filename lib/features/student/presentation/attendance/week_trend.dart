import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "Week by week": the subject's % at the end of each week as a line over
/// the requirement, with the first and last weeks named under it.
class WeekTrend extends StatelessWidget {
  /// Creates the card.
  const WeekTrend({required this.series, required this.requirement, super.key});

  /// The weekly points, oldest first (at least two).
  final List<WeekPoint> series;

  /// The requirement % (a dashed line).
  final int requirement;

  static const _height = 120.0;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final c = context.h.colors;
    final first = series.first;
    final last = series.last;
    String week(String iso) => isoDateLabel(iso, 'd MMM');
    return SectionCard(
      title: t.trendTitle,
      rows: const [],
      lead: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            label: t.trendSemantics(
              first: percentLabel(first.percent),
              from: week(first.weekOf),
              last: percentLabel(last.percent),
              to: week(last.weekOf),
            ),
            child: SizedBox(
              height: _height,
              child: CustomPaint(
                painter: _TrendPainter(
                  points: [for (final p in series) p.percent],
                  requirement: requirement,
                  line: c.brand,
                  rule: c.outline,
                  label: c.textTertiary,
                  labelStyle: context.h.type.labelSm,
                  scaler: MediaQuery.textScalerOf(context),
                ),
              ),
            ),
          ),
          HSpace.gap2,
          ExcludeSemantics(
            child: Row(
              children: [
                Expanded(
                  child: HText(
                    week(first.weekOf),
                    style: HTextStyle.labelSm,
                    tone: HTextTone.tertiary,
                  ),
                ),
                HText(
                  week(last.weekOf),
                  style: HTextStyle.labelSm,
                  tone: HTextTone.tertiary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendPainter extends CustomPainter {
  _TrendPainter({
    required this.points,
    required this.requirement,
    required this.line,
    required this.rule,
    required this.label,
    required this.labelStyle,
    required this.scaler,
  });

  final List<double> points;
  final int requirement;
  final Color line;
  final Color rule;
  final Color label;
  final TextStyle labelStyle;
  final TextScaler scaler;

  @override
  void paint(Canvas canvas, Size size) {
    // The axis runs from a little under the lowest of the line and the
    // requirement up to 100, so the requirement always shows.
    final low = math.max(
      0,
      ((math.min(points.reduce(math.min), requirement.toDouble()) - 5) / 5)
              .floor() *
          5.0,
    );
    double y(double pct) =>
        size.height - (pct - low) / (100 - low) * size.height;

    // The requirement: a dashed hairline with its figure at the end.
    final ry = y(requirement.toDouble());
    final tp = TextPainter(
      text: TextSpan(
        text: '$requirement',
        style: labelStyle.copyWith(color: label),
      ),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout();
    final dash = Paint()
      ..color = rule
      ..strokeWidth = 1;
    for (var x = 0.0; x < size.width - tp.width - 6; x += 6) {
      canvas.drawLine(Offset(x, ry), Offset(x + 3, ry), dash);
    }
    tp.paint(canvas, Offset(size.width - tp.width, ry - tp.height / 2));
    // The line stops short of the label column.
    final plot = size.width - tp.width - 10;
    final step = points.length > 1 ? plot / (points.length - 1) : 0.0;

    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final o = Offset(i * step, y(points[i]));
      i == 0 ? path.moveTo(o.dx, o.dy) : path.lineTo(o.dx, o.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
    final end = Offset((points.length - 1) * step, y(points.last));
    canvas.drawCircle(end, 4, Paint()..color = line);
  }

  @override
  bool shouldRepaint(_TrendPainter old) =>
      old.points != points ||
      old.requirement != requirement ||
      old.line != line ||
      old.rule != rule;
}
