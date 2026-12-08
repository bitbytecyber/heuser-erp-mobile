import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/timetable_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/mark_row.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/mark_style.dart';
import 'package:intl/intl.dart';

/// The selected day under the calendar: its title, whether the register is
/// still open (or why there are no classes), and each class with its mark.
class DayMarks extends StatelessWidget {
  /// Creates the panel.
  const DayMarks({required this.day, required this.onLeave, super.key});

  /// The day.
  final CalendarDay day;

  /// Opens Leave.
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final rule = BorderSide(color: context.h.colors.divider);
    final note = day.classes.isEmpty
        ? (day.holiday
              ? t.dayHoliday
              : !day.working
              ? t.dayOff
              : t.dayNone)
        : !day.closed
        ? t.dayOpen
        : null;
    // A day wholly excused by one source (a leave day, a trip) says so
    // once, not under every class.
    final first = day.classes.firstOrNull?.excusedBy;
    final shared =
        first != null && day.classes.every((k) => k.excusedBy == first)
        ? excuseOf(first)
        : null;
    return DecoratedBox(
      decoration: BoxDecoration(border: Border(top: rule)),
      child: Padding(
        padding: const EdgeInsets.only(top: HSpace.x3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: HText(dayTitle(day), style: HTextStyle.titleMd),
            ),
            if (note != null)
              HText(note, style: HTextStyle.bodySm, tone: HTextTone.secondary),
            if (shared != null) ExcuseLine(shared, onLeave: onLeave),
            for (final k in day.classes)
              MarkRow(
                title: '${hhmm(k.startsAt)} · ${k.subject}',
                subtitle: k.kind,
                state: k.state,
                excusedBy: shared == null ? k.excusedBy : null,
                onLeave: onLeave,
              ),
          ],
        ),
      ),
    );
  }
}

/// [d] as the calendar's selected-day title ("Monday 30 November").
String dayTitle(CalendarDay d) {
  final day = d.day;
  return day == null ? d.date : DateFormat('EEEE d MMMM').format(dateOnly(day));
}
