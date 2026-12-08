import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/timetable_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/brand_band.dart';
import 'package:intl/intl.dart';

/// The Timetable's band: the week range between previous / next week
/// controls, then Monday–Saturday with the selected day on the deeper brand
/// step and an apricot dot under days that have classes.
class WeekBand extends StatelessWidget {
  /// Creates the band.
  const WeekBand({
    required this.monday,
    required this.day,
    required this.busyDays,
    required this.onWeek,
    required this.onDay,
    this.header,
    super.key,
  });

  /// Above the week (a back row, the parent portal's child switcher).
  final Widget? header;

  /// The week shown.
  final DateTime monday;

  /// The selected day.
  final DateTime day;

  /// Days with at least one class (dots).
  final Set<DateTime> busyDays;

  /// Previous (`-1`) / next (`1`) week.
  final ValueChanged<int> onWeek;

  /// A day tapped.
  final ValueChanged<DateTime> onDay;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.timetable;
    final c = context.h.colors;
    final days = teachingDays(monday);
    final last = days.last;
    final from = DateFormat(last.month == monday.month ? 'd' : 'd MMM')
        .format(monday);
    return BrandBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header case final top?) ...[top, HSpace.gap3],
          Row(
            children: [
              _Arrow(
                icon: HIcons.back,
                label: t.previousWeek,
                onTap: () => onWeek(-1),
              ),
              Expanded(
                child: HText(
                  t.weekRange(from: from, to: DateFormat('d MMM').format(last)),
                  style: HTextStyle.figure,
                  color: c.onBrandFill,
                  weight: FontWeight.w700,
                  align: TextAlign.center,
                  tabular: true,
                ),
              ),
              _Arrow(
                icon: HIcons.chevronRight,
                label: t.nextWeek,
                onTap: () => onWeek(1),
              ),
            ],
          ),
          HSpace.gap3,
          Row(
            children: [
              for (final d in days)
                Expanded(
                  child: _Day(
                    day: d,
                    selected: d == dateOnly(day),
                    busy: busyDays.contains(d),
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

/// A 48 pt week control in the band's ink.
class _Arrow extends StatelessWidget {
  const _Arrow({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => HPressable(
    onPressed: onTap,
    semanticsLabel: label,
    excludeChildSemantics: true,
    builder: (context, _) => SizedBox.square(
      dimension: HSpace.x12,
      child: Center(child: HIcon(icon, color: context.h.colors.onBrandFill)),
    ),
  );
}

class _Day extends StatelessWidget {
  const _Day({
    required this.day,
    required this.selected,
    required this.busy,
    required this.onTap,
  });
  final DateTime day;
  final bool selected;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.timetable;
    final c = context.h.colors;
    final name = DateFormat('EEEE d MMMM').format(day);
    return Semantics(
      selected: selected,
      child: HPressable(
        onPressed: onTap,
        semanticsLabel: busy
            ? t.daySemanticsClasses(day: name)
            : t.daySemantics(day: name),
        excludeChildSemantics: true,
        builder: (context, _) => DecoratedBox(
          decoration: BoxDecoration(
            color: selected ? c.brandFillStrong : null,
            borderRadius: HRadius.mdAll,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: HSpace.x12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: HSpace.x2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Scaled down, not cut: at the largest text sizes a
                  // seventh of the band can't hold "Wed", and an ellipsis
                  // left "T…" for both Tuesday and Thursday.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: HText(
                      DateFormat('EEE').format(day),
                      style: HTextStyle.labelSm,
                      color: c.onBrandFill.withValues(alpha: HOpacity.muted),
                      maxLines: 1,
                    ),
                  ),
                  HText(
                    '${day.day}',
                    style: HTextStyle.figure,
                    color: c.onBrandFill,
                    weight: FontWeight.w700,
                    tabular: true,
                  ),
                  HSpace.gap1,
                  SizedBox.square(
                    dimension: HSpace.x1 + 2,
                    child: busy
                        ? DecoratedBox(
                            decoration: BoxDecoration(
                              color: c.onBrandAccent,
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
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
