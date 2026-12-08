import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/brand_band.dart';
import 'package:heuser_erp_mobile/shared/widgets/band_back_row.dart';

/// The sheet's scoreboard: the sitting, its subject, kind and date, and the
/// one big figure (how many of the caller's students have a mark, as on the
/// phone) out of the maximum.
class SittingBand extends StatelessWidget {
  /// Creates the band.
  const SittingBand({
    required this.sitting,
    required this.marked,
    required this.total,
    required this.backLabel,
    super.key,
  });

  /// The sitting.
  final SittingDetail sitting;

  /// Students with a mark (typed here or on the server).
  final int marked;

  /// The caller's students.
  final int total;

  /// Spoken label of the back control.
  final String backLabel;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.marks;
    final c = context.h.colors;
    final muted = c.onBrandFill.withValues(alpha: HOpacity.muted);
    final s = sitting;
    return BrandBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BandBackRow(title: s.title, backLabel: backLabel),
          HSpace.gap1,
          HText(
            t.bandLine(
              subject: s.courseName,
              kind: s.instrumentName,
              date: isoDateLabel(s.date, 'EEE d MMM'),
            ),
            style: HTextStyle.bodySm,
            color: muted,
          ),
          HSpace.gap3,
          Semantics(
            label: t.enteredFigure(n: marked, total: total),
            excludeSemantics: true,
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.end,
              spacing: HSpace.x2,
              children: [
                HText(
                  '$marked',
                  style: HTextStyle.displayLg,
                  tabular: true,
                  color: c.onBrandFill,
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: HSpace.x2),
                  child: HText(
                    t.ofMarked(total: total),
                    style: HTextStyle.titleSm,
                    color: c.onBrandFill,
                  ),
                ),
              ],
            ),
          ),
          HText(
            t.outOf(max: formatMarks(s.maxMarks)),
            style: HTextStyle.bodySm,
            color: muted,
          ),
        ],
      ),
    );
  }
}
