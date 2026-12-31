import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/day_status.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/timetable_rules.dart';
import 'package:intl/intl.dart';

/// One day's classes on a flat hairline card: start time in the display
/// face with the end muted, subject, room and teacher, status labels. An
/// empty day says so and names the next day this week with classes.
class DayClasses extends StatelessWidget {
  /// Creates the card.
  const DayClasses({
    required this.classes,
    required this.day,
    required this.week,
    this.onClass,
    super.key,
  });

  /// Opens a class; asked per class, `null` for one that does not open.
  final VoidCallback? Function(TodayClass k)? onClass;

  /// The day's classes, in start order.
  final List<TodayClass> classes;

  /// The day.
  final DateTime day;

  /// The whole week's classes (for "next classes").
  final List<TodayClass> week;

  Widget _tap(TodayClass k, Widget cell) {
    final open = onClass?.call(k);
    return open == null
        ? cell
        : HPressable(onPressed: open, builder: (_, _) => cell);
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.timetable;
    final rule = BorderSide(color: context.h.colors.divider);
    if (classes.isEmpty) {
      final next = nextDayWithClasses(week, day);
      return HCard(
        elevation: HCardElevation.flat,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HText(
              t.noClasses(day: DateFormat('EEEE').format(day)),
              style: HTextStyle.titleMd,
            ),
            HSpace.gap1,
            HText(
              next == null
                  ? t.noMoreThisWeek
                  : t.nextDay(day: DateFormat('EEEE d MMM').format(next)),
              tone: HTextTone.secondary,
            ),
          ],
        ),
      );
    }
    return HCard(
      elevation: HCardElevation.flat,
      padding: EdgeInsets.zero,
      clip: true,
      // At the accessibility text sizes the time goes above the class: a
      // time column that wide left "Chemistr / y" broken mid-word.
      child: MediaQuery.textScalerOf(context).scale(1) > 1.5
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, k) in classes.indexed)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      border: i == 0 ? null : Border(top: rule),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _tap(k, _Time(k, stacked: true)),
                        _tap(k, _Details(k)),
                      ],
                    ),
                  ),
              ],
            )
          : Table(
              columnWidths: const {
                0: IntrinsicColumnWidth(),
                1: FlexColumnWidth(),
              },
              children: [
                for (final (i, k) in classes.indexed)
                  TableRow(
                    decoration: BoxDecoration(
                      border: i == 0 ? null : Border(top: rule),
                    ),
                    children: [_tap(k, _Time(k)), _tap(k, _Details(k))],
                  ),
              ],
            ),
    );
  }
}

const _cell = EdgeInsets.all(HSpace.x3);

class _Time extends StatelessWidget {
  const _Time(this.k, {this.stacked = false});
  final TodayClass k;

  /// Above the details (large text): start-aligned, no bottom padding.
  final bool stacked;

  @override
  Widget build(BuildContext context) => Padding(
    padding: stacked ? _cell.copyWith(bottom: 0) : _cell,
    child: Column(
      crossAxisAlignment: stacked
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        HText(
          k.start == null ? k.startsAt : clockLabel(k.start!),
          style: HTextStyle.figure,
          weight: FontWeight.w700,
          tone: k.cancelled ? HTextTone.tertiary : HTextTone.primary,
          tabular: true,
        ),
        if (k.end != null)
          HText(
            clockLabel(k.end!),
            style: HTextStyle.bodySm,
            tone: HTextTone.tertiary,
            tabular: true,
          ),
      ],
    ),
  );
}

class _Details extends StatelessWidget {
  const _Details(this.k);
  final TodayClass k;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.timetable;
    final room = k.room?.trim() ?? '';
    final teacher = k.teacher?.trim() ?? '';
    final where = room.isNotEmpty && teacher.isNotEmpty
        ? t.roomTeacher(room: room, teacher: teacher)
        : (room.isNotEmpty ? room : teacher);
    final labels = classLabels(k);
    return Padding(
      padding: _cell,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HText(
            k.subject,
            style: HTextStyle.titleSm,
            tone: k.cancelled ? HTextTone.secondary : HTextTone.primary,
            strike: k.cancelled,
          ),
          if (where.isNotEmpty)
            HText(where, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          if (labels.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: HSpace.x1),
              child: Wrap(
                spacing: HSpace.x3,
                children: [
                  for (final l in labels)
                    HText(
                      _label(t, l),
                      style: HTextStyle.labelSm,
                      tone: l.attention
                          ? HTextTone.warning
                          : HTextTone.secondary,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  static String _label(Translations$student$timetable$en t, ClassLabel l) =>
      switch (l) {
        ClassLabel.cancelled => t.cancelled,
        ClassLabel.changed => t.changed,
        ClassLabel.extra => t.extra,
        ClassLabel.online => t.online,
        ClassLabel.crp => t.crp,
        ClassLabel.peerLearning => t.peerLearning,
        ClassLabel.guidedStudy => t.guidedStudy,
      };
}
