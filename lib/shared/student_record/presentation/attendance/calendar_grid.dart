import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/timetable_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/mark_style.dart';
import 'package:intl/intl.dart';

/// A Monday-first month of day cells: the date, and a dot in the colour of
/// the day's weakest mark (hollow while the register is still open). Today
/// is ringed; the selected day sits on the brand fill.
class CalendarGrid extends StatelessWidget {
  /// Creates the grid.
  const CalendarGrid({
    required this.month,
    required this.data,
    required this.today,
    required this.onDay,
    this.selected,
    super.key,
  });

  /// The month shown.
  final DateTime month;

  /// Its marks, `null` while loading (the cells still lay out).
  final AttendanceMonth? data;

  /// The campus day.
  final DateTime today;

  /// The selected day.
  final DateTime? selected;

  /// A day tapped.
  final ValueChanged<DateTime> onDay;

  @override
  Widget build(BuildContext context) {
    final weeks = monthGrid(month);
    // A Monday-first header from a known Monday (1 Jan 2024).
    final heads = [
      for (var i = 0; i < 7; i++)
        DateFormat('EEEEE').format(DateTime(2024, 1, 1 + i)),
    ];
    // Seven columns must fit a phone: digits grow with the text size, up to
    // a point.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.5,
      child: Column(
        children: [
          ExcludeSemantics(
            child: Row(
              children: [
                for (final h in heads)
                  Expanded(
                    child: HText(
                      h,
                      style: HTextStyle.labelSm,
                      tone: HTextTone.tertiary,
                      align: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
          HSpace.gap1,
          for (final w in weeks)
            Row(
              children: [
                for (final d in w)
                  Expanded(
                    child: d == null
                        ? const SizedBox.shrink()
                        : _Cell(
                            date: d,
                            day: data == null ? null : dayOf(data!, d),
                            today: dateOnly(today) == d,
                            selected: selected == d,
                            onTap: () => onDay(d),
                          ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({
    required this.date,
    required this.day,
    required this.today,
    required this.selected,
    required this.onTap,
  });
  final DateTime date;
  final CalendarDay? day;
  final bool today;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final c = context.h.colors;
    final worst = day?.worst;
    final kind = worst == null ? null : markKind(worst);
    final working = day?.working ?? true;
    final ink = selected
        ? c.onBrandFill
        : !working
        ? c.textTertiary
        : c.textPrimary;
    final name = DateFormat('EEEE d MMMM').format(date);
    return HPressable(
      onPressed: onTap,
      pressedScale: 0.94,
      semanticsLabel: kind == null
          ? tr.student.attendance.dayEmptySemantics(day: name)
          : tr.student.attendance.daySemantics(
              day: name,
              state: kind.label(tr),
            ),
      excludeChildSemantics: true,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(HSpace.x1 / 2),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: HSpace.x12),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: selected ? c.brandFill : null,
              borderRadius: HRadius.smAll,
              border: today && !selected
                  ? Border.all(color: c.brand, width: 1.5)
                  : null,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: HSpace.x1),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  HText(
                    '${date.day}',
                    style: HTextStyle.figure,
                    color: ink,
                    weight: today || selected ? FontWeight.w700 : null,
                    tabular: true,
                    maxLines: 1,
                  ),
                  HSpace.gap1,
                  _Dot(
                    color: kind == null
                        ? null
                        : selected
                        ? c.onBrandFill
                        : kind.dot(c),
                    hollow: day != null && !day!.closed,
                    shape: kind?.dotShape ?? BoxShape.circle,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The day's mark: a filled dot once the register is closed, a ring while
/// it is still open (marks may change); nothing on a day without marks.
class _Dot extends StatelessWidget {
  const _Dot({
    required this.color,
    required this.hollow,
    this.shape = BoxShape.circle,
  });
  final Color? color;
  final bool hollow;
  final BoxShape shape;

  static const _size = 6.0;

  @override
  Widget build(BuildContext context) {
    final c = color;
    return SizedBox.square(
      dimension: _size,
      child: c == null
          ? null
          : DecoratedBox(
              decoration: BoxDecoration(
                shape: shape,
                color: hollow ? null : c,
                border: hollow ? Border.all(color: c, width: 1.5) : null,
              ),
            ),
    );
  }
}
