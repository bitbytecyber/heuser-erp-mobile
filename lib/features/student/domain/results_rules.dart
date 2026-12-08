import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';

/// Upcoming assessments soonest first (date, then start time; untimed last
/// within a day).
List<UpcomingAssessment> soonestFirst(List<UpcomingAssessment> list) =>
    [...list]..sort((a, b) {
      final byDate = a.date.compareTo(b.date);
      if (byDate != 0) return byDate;
      return (a.startsAt ?? '99').compareTo(b.startsAt ?? '99');
    });

/// A mark as shown: whole numbers without decimals (47, not 47.0), halves
/// kept (47.5).
String markLabel(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toString();

/// What a mark row shows on its right.
sealed class MarkFigure {
  const MarkFigure();
}

/// "47 / 50" and "94%".
final class Scored extends MarkFigure {
  /// Creates the figure.
  const Scored(this.marks, this.max, this.percent);

  /// Marks, as shown.
  final String marks;

  /// Out of, as shown (`null` if unknown).
  final String? max;

  /// Percent, as shown (`null` if unknown).
  final String? percent;
}

/// No figure: the mark was excused, or its state is unknown to this build.
final class NotScored extends MarkFigure {
  /// Creates the figure.
  const NotScored(this.state);

  /// Why.
  final MarkState state;
}

/// The right-hand side of [m]. A `zero` mark shows its 0 (and its state as
/// a label); an excused one shows no figure.
MarkFigure markFigure(MarkRow m) {
  final value = m.state == MarkState.zero ? 0.0 : m.marks;
  if (m.state == MarkState.excused ||
      m.state == MarkState.unknown ||
      value == null) {
    return NotScored(m.state);
  }
  final pct = m.state == MarkState.zero ? 0.0 : m.percent;
  return Scored(
    markLabel(value),
    m.maxMarks == null ? null : markLabel(m.maxMarks!),
    pct?.floor().toString(),
  );
}
