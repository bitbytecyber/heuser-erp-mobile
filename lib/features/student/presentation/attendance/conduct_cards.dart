import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "Lates and bunks": lates across every subject with the step reached,
/// bunks per subject with theirs, and the uninformed-absence step.
class LatesCard extends StatelessWidget {
  /// Creates the card.
  const LatesCard({required this.counters, super.key});

  /// This year's counters.
  final AttendanceCounters counters;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final late = counters.hlaStep ?? counters.lateStep;
    final absence = counters.absenceStep;
    return SectionCard(
      title: t.latesTitle,
      lead: HText(
        t.latesNote,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      rows: [
        _CountRow(
          label: t.latesAll,
          count: counters.latesTotal,
          step: late,
          unit: t.colLates,
        ),
        for (final s in counters.subjects)
          if (s.bunks > 0)
            _CountRow(
              label: t.bunksIn(subject: s.name),
              count: s.bunks,
              step: s.bunkStep,
              unit: t.colBunks,
            ),
        Padding(
          padding: const EdgeInsets.all(HSpace.x3),
          child: HText(
            absence == null
                ? t.noAbsences
                : t.absenceStep(
                    level: '${absence.level}',
                    action: absence.action,
                  ),
            style: HTextStyle.bodySm,
            tone: absence == null ? HTextTone.secondary : HTextTone.warning,
          ),
        ),
      ],
    );
  }
}

/// "Lates, all subjects   5 lates" and the ladder step under it, if any.
class _CountRow extends StatelessWidget {
  const _CountRow({
    required this.label,
    required this.count,
    required this.unit,
    this.step,
  });
  final String label;
  final int count;
  final String unit;
  final ConductStep? step;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final s = step;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(child: HText(label, style: HTextStyle.titleSm)),
              HSpace.hgap3,
              HText(
                '$count',
                style: HTextStyle.figure,
                weight: FontWeight.w700,
                tabular: true,
                semanticsLabel: '$count $unit',
              ),
            ],
          ),
          if (s != null)
            Padding(
              padding: const EdgeInsets.only(top: HSpace.x1),
              // A ladder step: the one place the warning tone belongs.
              child: HText(
                t.step(
                  level: '${s.level}',
                  date: isoDateLabel(s.on, 'd MMM'),
                  action: s.action,
                ),
                style: HTextStyle.bodySm,
                tone: HTextTone.warning,
              ),
            ),
        ],
      ),
    );
  }
}
