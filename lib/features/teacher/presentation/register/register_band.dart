import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/brand_band.dart';
import 'package:heuser_erp_mobile/shared/widgets/band_back_row.dart';
import 'package:intl/intl.dart';

/// The register's scoreboard: the class, its day, slot and room, the one big
/// figure (how many are present) and a deeper strip with the rest of the
/// count. Figures are tabular so nothing shifts as marks change.
class RegisterBand extends StatelessWidget {
  /// Creates the band.
  const RegisterBand({
    required this.register,
    required this.tally,
    required this.backLabel,
    super.key,
  });

  /// The register.
  final SessionRegister register;

  /// The draft's counts.
  final RegisterTally tally;

  /// Spoken label of the back control.
  final String backLabel;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.register;
    final c = context.h.colors;
    final muted = c.onBrandFill.withValues(alpha: HOpacity.muted);
    final s = register.session;
    final day = DateTime.tryParse(register.date);
    final slot =
        '${hhmm(minutesOf(s.startsAt) ?? 0)}–${hhmm(minutesOf(s.endsAt) ?? 0)}';
    final caption = [
      t.caption(
        date: day == null ? register.date : DateFormat('EEE d MMM').format(day),
        time: slot,
      ),
      if ((s.room ?? '').isNotEmpty) t.room(room: s.room!),
      if (s.kind.isNotEmpty) s.kind,
    ].join(' · ');
    final total = register.students.length;
    final lines = [
      if (tally.late > 0) t.tallyLate(n: tally.late),
      if (tally.bunk > 0) t.tallyBunk(n: tally.bunk),
      if (tally.absent > 0) t.tallyAbsent(n: tally.absent),
      if (tally.excused > 0) t.tallyExcused(n: tally.excused),
      if (tally.other > 0) t.tallyOther(n: tally.other),
    ];
    return BrandBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BandBackRow(title: classLabel(s.groupName), backLabel: backLabel),
          HSpace.gap1,
          HText(caption, style: HTextStyle.titleSm, color: muted),
          if (s.pool != 'regular')
            HText(t.pool, style: HTextStyle.bodySm, color: muted),
          HSpace.gap3,
          MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.3,
            child: Semantics(
              label: t.figureLabel(n: tally.present, total: total),
              excludeSemantics: true,
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.end,
                spacing: HSpace.x3,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: HText(
                      '${tally.present}',
                      style: HTextStyle.displayXl,
                      color: c.onBrandFill,
                      tabular: true,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: HSpace.x3),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        HText(
                          t.present,
                          style: HTextStyle.titleMd,
                          color: c.onBrandFill,
                        ),
                        HText(
                          t.ofStudents(n: total),
                          style: HTextStyle.bodySm,
                          color: muted,
                          tabular: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          HSpace.gap3,
          DecoratedBox(
            decoration: BoxDecoration(
              color: c.brandFillStrong,
              borderRadius: BorderRadius.circular(HRadius.md),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HSpace.x4,
                vertical: HSpace.x3,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // Always two lines, so the band keeps its height while marks
                // change.
                children: [
                  HText(
                    tally.toMark > 0 || tally.waiting > 0
                        ? [
                            if (tally.toMark > 0)
                              t.tallyToMark(n: tally.toMark),
                            if (tally.waiting > 0)
                              t.tallyWaiting(n: tally.waiting),
                          ].join(' · ')
                        : t.allMarked,
                    style: HTextStyle.figure,
                    weight: FontWeight.w700,
                    color: c.onBrandFill,
                    tabular: true,
                  ),
                  HText(
                    lines.isEmpty ? t.ofStudents(n: total) : lines.join(' · '),
                    color: muted,
                    tabular: true,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
