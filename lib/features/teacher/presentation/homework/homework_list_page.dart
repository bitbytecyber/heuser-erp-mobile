import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/today_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/homework_row.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// The Homework tab: the questions from students, what is waiting to be
/// marked, then all homework newest first. "Set homework" is the bar's
/// action. Reads `ReadCubit<HomeworkBoard>`.
class HomeworkListPage extends StatelessWidget {
  /// Creates the page.
  const HomeworkListPage({
    required this.onOpen,
    required this.onSet,
    required this.onQuestions,
    super.key,
  });

  /// Opens a piece of homework.
  final void Function(TeacherHomework h) onOpen;

  /// Opens "Set homework".
  final VoidCallback onSet;

  /// Opens the questions.
  final VoidCallback onQuestions;

  static const _placeholder = HomeworkBoard(
    homework: [
      TeacherHomework(
        id: '0',
        group: 0,
        groupName: 'AS SUB · G1',
        code: 'SUB',
        title: 'A piece of homework',
        students: 60,
        handedIn: 40,
        graded: 20,
      ),
      TeacherHomework(
        id: '1',
        group: 0,
        groupName: 'A2 SUB · G1',
        code: 'SUB',
        title: 'Another piece',
        students: 60,
        handedIn: 10,
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.homework;
    return ReadPage<HomeworkBoard>(
      title: t.title,
      failedTitle: t.loadFailed,
      showBack: false,
      placeholder: _placeholder,
      header: _Actions(
        questions: HButton.tonal(
          label: t.questionsRow,
          icon: HIcons.help,
          size: HButtonSize.sm,
          onPressed: onQuestions,
        ),
        set: HButton.filled(
          label: t.setHomework,
          icon: HIcons.add,
          size: HButtonSize.sm,
          onPressed: onSet,
        ),
      ),
      builder: (context, board) {
        final waiting = homeworkToMark(board);
        return [
          if (waiting.isNotEmpty) ...[
            SectionCard(
              title: t.toMarkSection,
              rows: [
                for (final h in waiting)
                  HomeworkRow(homework: h, onTap: () => onOpen(h)),
              ],
            ),
            HSpace.gap4,
          ],
          SectionCard(
            title: t.allSection,
            empty: t.none,
            rows: [
              for (final h in board.homework)
                HomeworkRow(homework: h, onTap: () => onOpen(h)),
            ],
          ),
        ];
      },
    );
  }
}

/// The two actions side by side, stacked above 1.3× text.
class _Actions extends StatelessWidget {
  const _Actions({required this.questions, required this.set});
  final Widget questions;
  final Widget set;

  @override
  Widget build(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(1) > 1.3
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [set, HSpace.gap2, questions],
        )
      : Row(
          children: [
            Expanded(child: questions),
            HSpace.hgap3,
            Expanded(child: set),
          ],
        );
}
