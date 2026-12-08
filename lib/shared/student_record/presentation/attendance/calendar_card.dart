import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/calendar_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/calendar_grid.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/day_marks.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/mark_style.dart';
import 'package:intl/intl.dart';

/// "Calendar": the month's days coloured by their weakest mark, the month's
/// counts, and the selected day's classes. Reads [CalendarBloc].
class CalendarCard extends StatelessWidget {
  /// Creates the card.
  const CalendarCard({required this.today, required this.onLeave, super.key});

  /// The campus day (no months after it).
  final DateTime today;

  /// Opens the Leave page (from a mark excused by leave).
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final bloc = context.read<CalendarBloc>();
    return BlocBuilder<CalendarBloc, CalendarState>(
      builder: (context, state) {
        final data = switch (state) {
          CalendarReady(:final data) => data,
          _ => null,
        };
        final selected = switch (state) {
          CalendarReady(:final selected) => selected,
          _ => null,
        };
        final atLatest = !state.month.isBefore(firstOfMonth(today));
        return HCard(
          elevation: HCardElevation.flat,
          padding: const EdgeInsets.all(HSpace.x3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      liveRegion: true,
                      child: HText(
                        DateFormat('MMMM yyyy').format(state.month),
                        style: HTextStyle.titleMd,
                      ),
                    ),
                  ),
                  HIconButton(
                    icon: HIcons.back,
                    semanticsLabel: t.previousMonth,
                    onPressed: () =>
                        bloc.add(const CalendarEvent.monthShifted(-1)),
                  ),
                  HIconButton(
                    icon: HIcons.chevronRight,
                    semanticsLabel: t.nextMonth,
                    onPressed: atLatest
                        ? null
                        : () => bloc.add(const CalendarEvent.monthShifted(1)),
                  ),
                ],
              ),
              HSpace.gap2,
              HSkeleton(
                enabled: state is CalendarLoading,
                child: CalendarGrid(
                  month: state.month,
                  data: data,
                  today: today,
                  selected: selected,
                  onDay: (d) => bloc.add(CalendarEvent.daySelected(d)),
                ),
              ),
              if (state case CalendarFailed()) ...[
                HSpace.gap3,
                HText(t.loadMonthFailed, tone: HTextTone.secondary),
              ],
              if (data != null && data.counts.isNotEmpty) ...[
                HSpace.gap3,
                _Legend(data.counts),
              ],
              if (data != null && selected != null)
                if (dayOf(data, selected) case final day?) ...[
                  HSpace.gap3,
                  DayMarks(day: day, onLeave: onLeave),
                ],
            ],
          ),
        );
      },
    );
  }
}

/// The month's counts, in legend order: "● 64 Present  ● 4 Late …".
class _Legend extends StatelessWidget {
  const _Legend(this.counts);
  final Map<String, int> counts;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final c = context.h.colors;
    final items = [
      for (final k in legendOrder)
        if ((counts[k.key] ?? 0) > 0) (k, counts[k.key]!),
    ];
    return Wrap(
      spacing: HSpace.x4,
      runSpacing: HSpace.x1,
      children: [
        for (final (k, n) in items)
          MergeSemantics(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox.square(
                  dimension: HSpace.x2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: k.dot(c),
                      shape: k.dotShape,
                    ),
                  ),
                ),
                HSpace.hgap1,
                HText(
                  '$n ${k.label(tr)}',
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                  tabular: true,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
