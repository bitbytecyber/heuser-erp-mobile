import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sheet_labels.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Marks: the tests and quizzes of the sections the teacher teaches, what
/// still needs marks (returned sheets first), then those with the Head of
/// Academics and those approved. "Declare a quiz" is the page's action.
/// Reads `ReadCubit<MySittings>`.
class MarksListPage extends StatelessWidget {
  /// Creates the page.
  const MarksListPage({required this.onOpen, this.onDeclare, super.key});

  /// Opens a sitting's marks sheet.
  final void Function(MySitting s) onOpen;

  /// Opens "Declare a quiz" (`null` without `assess_quiz.declare`).
  final VoidCallback? onDeclare;

  static const _placeholder = MySittings(
    rows: [
      MySitting(
        id: 0,
        title: 'AS Subject — November test',
        date: '2026-11-23',
        subject: 'Subject',
        kind: 'Monthly Assessment',
        maxMarks: 50,
        students: 60,
        entered: 30,
        sections: [MySittingSection(id: 0, name: 'AS SUB')],
      ),
      MySitting(
        id: 1,
        title: 'A2 Subject — November test',
        date: '2026-11-23',
        subject: 'Subject',
        kind: 'Monthly Assessment',
        maxMarks: 50,
        students: 60,
        sections: [MySittingSection(id: 1, name: 'A2 SUB')],
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.marks;
    return ReadPage<MySittings>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: _placeholder,
      header: onDeclare == null
          ? null
          : CappedText(
              child: HButton.tonal(
                label: t.declare,
                icon: HIcons.add,
                onPressed: onDeclare,
              ),
            ),
      builder: (context, all) {
        final todo = {for (final s in sittingsToEnter(all)) s.id};
        final returned = [
          for (final s in all.rows)
            if (s.returned) s,
        ];
        final open = [
          for (final s in all.rows)
            if (todo.contains(s.id) && !s.returned) s,
        ];
        bool unsent(MySitting s) => s.sections.any((g) => g.sheet == null);
        final ready = [
          for (final s in all.rows)
            if (!todo.contains(s.id) && !s.returned && unsent(s)) s,
        ];
        final rest = [
          for (final s in all.rows)
            if (!todo.contains(s.id) && !s.returned && !unsent(s)) s,
        ];
        Widget row(MySitting s) =>
            _SittingRow(sitting: s, onTap: () => onOpen(s));
        return [
          if (all.rows.isEmpty)
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.studies,
                title: t.empty,
              ),
            ),
          if (returned.isNotEmpty) ...[
            SectionCard(
              title: t.returned,
              rows: [for (final s in returned) row(s)],
            ),
            HSpace.gap4,
          ],
          if (open.isNotEmpty) ...[
            SectionCard(title: t.toEnter, rows: [for (final s in open) row(s)]),
            HSpace.gap4,
          ],
          if (ready.isNotEmpty) ...[
            SectionCard(
              title: t.readyToSend,
              rows: [for (final s in ready) row(s)],
            ),
            HSpace.gap4,
          ],
          if (rest.isNotEmpty)
            SectionCard(title: t.withHoa, rows: [for (final s in rest) row(s)]),
        ];
      },
    );
  }
}

class _SittingRow extends StatelessWidget {
  const _SittingRow({required this.sitting, required this.onTap});

  final MySitting sitting;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.marks;
    final s = sitting;
    final sheets = {for (final g in s.sections) g.sheet};
    final sheet = sheets.contains('returned')
        ? 'returned'
        : (sheets.length == 1 ? sheets.single : null);
    final due = s.marksDueOn;
    return WorkRow(
      title: s.title.isEmpty ? s.subject : s.title,
      line: t.rowMeta(
        subject: s.subject,
        kind: s.kind,
        max: formatMarks(s.maxMarks),
      ),
      detail: [
        t.progress(entered: s.entered, total: s.students),
        if (due != null && s.left > 0)
          if (due.compareTo(isoDay(DateTime.now())) < 0)
            t.overdue(date: isoDateLabel(due, 'd MMM'))
          else
            t.dueOn(date: isoDateLabel(due, 'd MMM')),
      ].join(' · '),
      pill: sheetPill(context, sheet),
      onTap: onTap,
    );
  }
}
