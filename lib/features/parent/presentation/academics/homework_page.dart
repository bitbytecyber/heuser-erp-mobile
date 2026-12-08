import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/ward_read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:intl/intl.dart';

/// The Ward's homework: what is still to hand in (soonest first, overdue in
/// danger) and what is handed in or marked, with the mark. Reads
/// `ReadCubit<WardHomework>`.
class ParentHomeworkPage extends StatelessWidget {
  /// Creates the page.
  const ParentHomeworkPage({this.clock, super.key});

  /// The clock for "overdue" (tests).
  final DateTime Function()? clock;

  static const _row = WardAssignment(
    id: '0',
    title: 'Homework title',
    subject: 'Subject',
    dueDate: '2026-01-01T12:00:00Z',
  );

  static const _placeholder = WardHomework(items: [_row, _row, _row]);

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    final now = (clock ?? DateTime.now)();
    return WardReadPage<WardHomework>(
      title: t.homeworkTitle,
      failedTitle: t.homeworkFailed,
      placeholder: _placeholder,
      builder: (context, h) {
        final (todo, done) = splitHomework(h);
        if (h.items.isEmpty) {
          return [
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.studies,
                title: t.homeworkNone,
              ),
            ),
          ];
        }
        return [
          SectionCard(
            title: t.homeworkComing,
            empty: t.homeworkNone,
            rows: [for (final a in todo) _Row(a, now: now)],
          ),
          if (done.isNotEmpty) ...[
            HSpace.gap4,
            SectionCard(
              title: t.homeworkDone,
              rows: [for (final a in done) _Row(a, now: now)],
            ),
          ],
        ];
      },
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.a, {required this.now});
  final WardAssignment a;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    final overdue = isOverdue(a, now);
    final (label, tone) = switch (a.status) {
      _ when overdue => (t.homeworkOverdue, HTone.danger),
      'submitted' => (t.homeworkSubmitted, HTone.success),
      'late' => (t.homeworkLate, HTone.neutral),
      'graded' => (t.homeworkGraded, HTone.success),
      'returned' => (t.homeworkReturned, HTone.info),
      _ => (t.homeworkPending, HTone.neutral),
    };
    final due = a.due;
    final got = a.marksObtained;
    final max = a.maxMarks;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(a.title, style: HTextStyle.titleSm),
                if (a.subject.isNotEmpty)
                  HText(
                    a.subject,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                HText(
                  due == null
                      ? t.homeworkNoDue
                      : t.homeworkDue(
                          date: DateFormat('EEE d MMM, h:mm a').format(due),
                        ),
                  style: HTextStyle.bodySm,
                  tone: overdue ? HTextTone.danger : HTextTone.secondary,
                ),
                // Overdue already reads in danger on the deadline line.
                if (!overdue) ...[HSpace.gap1, HStatusPill(label, tone: tone)],
              ],
            ),
          ),
          if (got != null && max != null) ...[
            HSpace.hgap3,
            HText(
              t.homeworkMarks(got: _n(got), max: _n(max)),
              style: HTextStyle.figure,
              weight: FontWeight.w700,
              tabular: true,
            ),
          ],
        ],
      ),
    );
  }

  static String _n(num v) => v == v.roundToDouble() ? '${v.toInt()}' : '$v';
}
