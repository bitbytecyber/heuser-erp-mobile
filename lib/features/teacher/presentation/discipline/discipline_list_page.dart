import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_labels.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Discipline: the records the teacher reported and the public ones at the
/// campus, open first. "New record" is the page's action. Reads
/// `ReadCubit<DisciplineCases>`.
class DisciplineListPage extends StatelessWidget {
  /// Creates the page.
  const DisciplineListPage({required this.onOpen, this.onNew, super.key});

  /// Opens a record.
  final void Function(DisciplineCase r) onOpen;

  /// Opens "New record" (`null` without `discipline_record.add`).
  final VoidCallback? onNew;

  static const _placeholder = DisciplineCases(
    results: [
      DisciplineCase(
        id: '0',
        student: 0,
        studentName: 'Student name',
        incidentDate: '2026-11-28',
        description: 'What happened',
      ),
      DisciplineCase(
        id: '1',
        student: 1,
        studentName: 'Student name',
        incidentDate: '2026-11-20',
        description: 'What happened',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.discipline;
    return ReadPage<DisciplineCases>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: _placeholder,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(t.scope, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          if (onNew != null) ...[
            HSpace.gap3,
            CappedText(
              child: HButton.tonal(
                label: t.newRecord,
                icon: HIcons.add,
                onPressed: onNew,
              ),
            ),
          ],
        ],
      ),
      builder: (context, page) {
        final open = [
          for (final r in page.results)
            if (r.isOpen) r,
        ];
        final done = [
          for (final r in page.results)
            if (!r.isOpen) r,
        ];
        Widget row(DisciplineCase r) => WorkRow(
          title: r.studentName,
          line: categoryLabel(context, r.category),
          detail: [
            isoDateLabel(r.incidentDate, 'd MMM'),
            if (r.isPublic) t.public else t.internal,
            if (r.points > 0) t.points(n: r.points),
          ].join(' · '),
          pill: (
            label: severityLabel(context, r.severity),
            tone: severityTone(r.severity),
          ),
          onTap: () => onOpen(r),
        );
        return [
          if (page.results.isEmpty)
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.conduct,
                title: t.empty,
              ),
            ),
          if (open.isNotEmpty) ...[
            SectionCard(title: t.open, rows: [for (final r in open) row(r)]),
            HSpace.gap4,
          ],
          if (done.isNotEmpty)
            SectionCard(
              title: t.resolved,
              rows: [for (final r in done) row(r)],
            ),
        ];
      },
    );
  }
}
