import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/domain/discipline_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/discipline/discipline_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// The top of the page: records on file, how many are open and the
/// demerit points, as three figures.
class DisciplineSummaryCard extends StatelessWidget {
  /// Creates the card.
  const DisciplineSummaryCard({required this.summary, super.key});

  /// The figures.
  final DisciplineSummary summary;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.discipline;
    Widget figure(int n, String label) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HText('$n', style: HTextStyle.headlineMd, tabular: true),
          HText(label, style: HTextStyle.bodySm, tone: HTextTone.secondary),
        ],
      ),
    );
    return HCard(
      elevation: HCardElevation.flat,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          figure(summary.records, t.recordsLabel(n: summary.records)),
          HSpace.hgap3,
          figure(summary.open, t.openLabel),
          HSpace.hgap3,
          figure(summary.points, t.pointsLabel(n: summary.points)),
        ],
      ),
    );
  }
}

/// One record in the list: the date, category, severity and status, and
/// the first lines of what happened. Opens the record.
class DisciplineRowView extends StatelessWidget {
  /// Creates the row.
  const DisciplineRowView({required this.record, this.onOpen, super.key});

  /// The record.
  final DisciplineRecord record;

  /// Opens it.
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final r = record;
    final (sev, sevTone) = severityLook(r.severity, tr);
    final (st, stTone) = statusLook(tr, open: r.isOpen);
    final date = isoDateLabel(r.incidentDate, 'd MMM yyyy');
    final title = categoryLabel(r.category, tr);
    Widget body({bool pressed = false}) => DecoratedBox(
      decoration: BoxDecoration(
        color: pressed ? context.h.colors.surfaceAlt : null,
      ),
      child: Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(
                    date,
                    style: HTextStyle.labelMd,
                    tone: HTextTone.secondary,
                    tabular: true,
                  ),
                  HText(title, style: HTextStyle.titleSm),
                  if (r.description.isNotEmpty)
                    HText(
                      r.description,
                      tone: HTextTone.secondary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  HSpace.gap2,
                  Wrap(
                    spacing: HSpace.x2,
                    runSpacing: HSpace.x1,
                    children: [
                      HStatusPill(st, tone: stTone),
                      HStatusPill(sev, tone: sevTone),
                    ],
                  ),
                ],
              ),
            ),
            if (onOpen != null) ...[
              HSpace.hgap2,
              const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
            ],
          ],
        ),
      ),
    );
    if (onOpen == null) return body();
    return HPressable(
      onPressed: onOpen,
      pressedScale: 1,
      semanticsLabel: [date, title, st, sev].join(', '),
      excludeChildSemantics: true,
      builder: (context, state) => body(pressed: state.pressed),
    );
  }
}
