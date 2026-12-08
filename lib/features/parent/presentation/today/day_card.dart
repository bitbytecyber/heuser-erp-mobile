import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_today.dart';
import 'package:heuser_erp_mobile/features/parent/domain/day_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/day_status.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "The day": a college trip today (an off-campus Exemption), the gate's
/// first entry and last exit as two figures, trips coming up, and the way
/// to the week's timetable.
class DayCard extends StatelessWidget {
  /// Creates the card.
  const DayCard({required this.today, required this.onWeek, super.key});

  /// Today's payload.
  final WardToday today;

  /// Opens the week's timetable.
  final VoidCallback onWeek;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.today;
    final (now, later) = splitTrips(today);
    final inAt = today.gate.entered;
    final outAt = gateExit(today.gate);
    return SectionCard(
      title: t.dayTitle,
      rows: [
        for (final trip in now) _TripRow(trip: trip, today: true),
        MergeSemantics(
          child: Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: inAt == null
                ? HText(t.gateNone, tone: HTextTone.secondary)
                : Row(
                    children: [
                      Expanded(child: _Figure(t.gateIn, clockLabel(inAt))),
                      Expanded(
                        child: _Figure(
                          t.gateOut,
                          outAt == null ? '—' : clockLabel(outAt),
                          note: outAt == null ? t.gateNoneOut : null,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        for (final trip in later) _TripRow(trip: trip, today: false),
        HListTile(icon: HIcons.calendar, title: t.weekLink, onTap: onWeek),
      ],
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure(this.label, this.value, {this.note});
  final String label;
  final String value;
  final String? note;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      HText(label, style: HTextStyle.labelSm, tone: HTextTone.secondary),
      HText(
        value,
        style: HTextStyle.figure,
        weight: FontWeight.w700,
        tabular: true,
      ),
      if (note case final n?)
        HText(n, style: HTextStyle.bodySm, tone: HTextTone.secondary),
    ],
  );
}

class _TripRow extends StatelessWidget {
  const _TripRow({required this.trip, required this.today});
  final CollegeTrip trip;
  final bool today;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.today;
    final times = trip.startsAt != null && trip.endsAt != null
        ? t.tripTimes(from: hhmmOf(trip.startsAt!), to: hhmmOf(trip.endsAt!))
        : '';
    final back = trip.releasedAt == null
        ? null
        : DateTime.tryParse(trip.releasedAt!)?.toLocal();
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: HSpace.x2,
            runSpacing: HSpace.x1,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              HStatusPill(
                today ? t.onTrip : isoDateLabel(trip.date, 'EEE d MMM'),
                tone: HTone.info,
              ),
              if (times.isNotEmpty)
                HText(times, style: HTextStyle.figure, tabular: true),
            ],
          ),
          HSpace.gap1,
          HText(
            trip.category.isEmpty
                ? trip.department
                : t.tripLine(
                    department: trip.department,
                    category: trip.category,
                  ),
            tone: HTextTone.secondary,
          ),
          if (back != null)
            HText(
              t.tripReleased(time: clockLabel(back)),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
        ],
      ),
    );
  }
}
