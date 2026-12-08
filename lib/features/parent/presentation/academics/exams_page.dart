import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/domain/day_rules.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/ward_read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Published exam timetables for the Ward's class: one card per schedule,
/// a row per exam (date, time, room), and the college's note. Reads
/// `ReadCubit<WardExams>`.
class ParentExamsPage extends StatelessWidget {
  /// Creates the page.
  const ParentExamsPage({super.key});

  static const _exam = ExamSitting(
    id: 0,
    date: '2026-01-01',
    subject: 'Subject',
    startTime: '09:00:00',
    endTime: '11:00:00',
    room: 'R1',
  );

  static const _placeholder = WardExams(
    items: [
      ExamSchedule(id: 0, name: 'Schedule name', exams: [_exam, _exam]),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    return WardReadPage<WardExams>(
      title: t.examsTitle,
      failedTitle: t.examsFailed,
      placeholder: _placeholder,
      builder: (context, e) => e.items.isEmpty
          ? [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.calendar,
                  title: t.examsNone,
                ),
              ),
            ]
          : [
              for (final (i, s) in e.items.indexed) ...[
                if (i > 0) HSpace.gap4,
                SectionCard(
                  title: s.name,
                  lead: s.note.trim().isEmpty
                      ? null
                      : HText(
                          s.note.trim(),
                          style: HTextStyle.bodySm,
                          tone: HTextTone.secondary,
                        ),
                  rows: [
                    for (final x in s.exams)
                      _ExamRow(x, timed: s.hasExplicitTimes),
                  ],
                ),
              ],
            ],
    );
  }
}

class _ExamRow extends StatelessWidget {
  const _ExamRow(this.x, {required this.timed});
  final ExamSitting x;
  final bool timed;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    final time = timed && x.startTime != null && x.endTime != null
        ? t.examTime(from: hhmmOf(x.startTime!), to: hhmmOf(x.endTime!))
        : t.examInLesson;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: HSpace.x16,
            child: HText(
              isoDateLabel(x.date, 'EEE\nd MMM'),
              style: HTextStyle.figure,
              weight: FontWeight.w700,
              tabular: true,
            ),
          ),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(x.subject, style: HTextStyle.titleSm),
                HText(
                  [
                    time,
                    if (x.room.isNotEmpty) t.examRoom(room: x.room),
                  ].join(' · '),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
