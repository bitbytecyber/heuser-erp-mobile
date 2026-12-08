import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/grade_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/grade_sheet.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/submission_row.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/html_body.dart';
import 'package:intl/intl.dart';

/// One piece of homework: what was set (class, deadline, out of, the
/// instructions and files), then the hand-ins to mark, those marked and
/// those not in. A hand-in opens the grade sheet. Reads
/// `ReadCubit<HomeworkDetail>`.
class TeacherHomeworkDetailPage extends StatelessWidget {
  /// Creates the page; [summary] is the list's copy, drawn while loading.
  const TeacherHomeworkDetailPage({
    required this.newGrade,
    this.summary,
    super.key,
  });

  /// A cubit for one grade sheet (from the route).
  final GradeCubit Function() newGrade;

  /// The list's copy.
  final TeacherHomework? summary;

  Future<void> _grade(
    BuildContext context,
    HomeworkDetail d,
    Submission s,
  ) async {
    final read = context.read<ReadCubit<HomeworkDetail>>();
    final t = Translations.of(context).teacher.homework;
    final done = await HBottomSheet.show<GradeResult>(
      context,
      builder: (_) => BlocProvider(
        create: (_) => newGrade(),
        child: GradeSheet(submission: s, max: d.homework.maxMarks),
      ),
    );
    if (done == null || !context.mounted) return;
    HToast.success(context, t.gradeSaved);
    // The hand-in as marked, at once; the server's copy follows.
    read.replace(
      d.copyWith(
        submissions: [
          for (final x in d.submissions)
            if (x.id == done.id)
              x.copyWith(
                status: done.status,
                marksObtained: done.marksObtained,
                feedback: done.feedback,
              )
            else
              x,
        ],
      ),
    );
    unawaited(read.refresh());
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.homework;
    return ReadPage<HomeworkDetail>(
      title: t.detailTitle,
      failedTitle: t.detailFailed,
      placeholder: HomeworkDetail(
        homework:
            summary ??
            const TeacherHomework(id: '0', group: 0, title: 'Homework'),
        submissions: [
          for (var i = 0; i < 3; i++)
            Submission(id: '$i', student: i, name: 'Student name'),
        ],
      ),
      builder: (context, d) {
        final toMark = [
          for (final s in d.submissions)
            if (s.handedIn && !s.isGraded) s,
        ];
        final marked = [
          for (final s in d.submissions)
            if (s.isGraded || (!s.handedIn && s.feedback.isNotEmpty)) s,
        ];
        final missing = [
          for (final s in d.submissions)
            if (!s.handedIn && s.feedback.isEmpty) s,
        ];
        Widget rows(String title, List<Submission> list) => SectionCard(
          title: '$title · ${list.length}',
          rows: [
            for (final s in list)
              SubmissionRow(
                submission: s,
                max: d.homework.maxMarks,
                onTap: d.canSet ? () => unawaited(_grade(context, d, s)) : null,
              ),
          ],
        );
        return [
          _Header(d.homework),
          if (toMark.isNotEmpty) ...[HSpace.gap4, rows(t.subsToMark, toMark)],
          if (marked.isNotEmpty) ...[HSpace.gap4, rows(t.subsMarked, marked)],
          if (missing.isNotEmpty) ...[
            HSpace.gap4,
            rows(t.subsMissing, missing),
          ],
        ];
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.h);
  final TeacherHomework h;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.homework;
    final due = h.due?.toLocal();
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HText(h.title, style: HTextStyle.headlineSm),
          HSpace.gap1,
          HText(
            [
              classLabel(h.groupName),
              if (due != null)
                t.dueOn(date: DateFormat('EEE d MMM, HH:mm').format(due))
              else
                t.noDue,
              if (h.maxMarks != null) t.maxMarks(n: h.maxMarks!) else t.noMarks,
            ].join(' · '),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (h.description.trim().isNotEmpty) ...[
            HSpace.gap3,
            HtmlBody(h.description),
          ],
          if (h.attachments.isNotEmpty) ...[
            HSpace.gap3,
            HText(
              t.files,
              style: HTextStyle.labelMd,
              tone: HTextTone.secondary,
            ),
            for (final f in h.attachments)
              Padding(
                padding: const EdgeInsets.only(top: HSpace.x1),
                child: Row(
                  children: [
                    const HIcon(HIcons.attach, tone: HTextTone.secondary),
                    HSpace.hgap2,
                    Expanded(
                      child: HText(f.filename, style: HTextStyle.bodySm),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}
