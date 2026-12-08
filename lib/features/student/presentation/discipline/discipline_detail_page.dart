import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/presentation/discipline/discipline_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// One discipline record in full: what happened, the action taken, who
/// reported and who resolved it, and the demerit points.
class DisciplineDetailPage extends StatelessWidget {
  /// Creates the page.
  const DisciplineDetailPage({required this.record, super.key});

  /// The record.
  final DisciplineRecord record;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.discipline;
    final r = record;
    final (sev, sevTone) = severityLook(r.severity, tr);
    final (st, stTone) = statusLook(tr, open: r.isOpen);
    Widget kv(String label, String value) => Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: HKeyValue(
        label: label,
        value: value,
        valueStyle: HTextStyle.bodyMd,
      ),
    );
    final resolvedOn = isoDateLabel(r.resolvedAt, 'd MMM yyyy');
    return HLargeTitleScaffold(
      title: categoryLabel(r.category, tr),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: HSpace.x2,
              runSpacing: HSpace.x1,
              children: [
                HStatusPill(st, tone: stTone),
                HStatusPill(sev, tone: sevTone),
              ],
            ),
            HSpace.gap4,
            SectionCard(
              title: t.whatHappened,
              rows: [
                Padding(
                  padding: const EdgeInsets.all(HSpace.x3),
                  child: HText(
                    r.description.isEmpty ? t.noDescription : r.description,
                  ),
                ),
              ],
            ),
            HSpace.gap4,
            SectionCard(
              title: t.actionTaken,
              rows: [
                Padding(
                  padding: const EdgeInsets.all(HSpace.x3),
                  child: HText(
                    r.actionTaken.isEmpty ? t.noAction : r.actionTaken,
                    tone: r.actionTaken.isEmpty
                        ? HTextTone.secondary
                        : HTextTone.primary,
                  ),
                ),
              ],
            ),
            HSpace.gap4,
            SectionCard(
              title: t.detailsTitle,
              rows: [
                kv(t.date, isoDateLabel(r.incidentDate, 'EEEE d MMMM yyyy')),
                kv(t.points, t.pointsValue(n: r.points)),
                if (r.reportedByName.isNotEmpty)
                  kv(t.reportedBy, r.reportedByName),
                if (!r.isOpen && r.resolvedByName.isNotEmpty)
                  kv(
                    t.resolvedBy,
                    resolvedOn.isEmpty
                        ? r.resolvedByName
                        : t.resolvedByOn(
                            name: r.resolvedByName,
                            date: resolvedOn,
                          ),
                  ),
              ],
            ),
            HSpace.gap2,
            HText(
              t.questionsNote,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          ],
        ),
      ],
    );
  }
}
