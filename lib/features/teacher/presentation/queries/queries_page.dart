import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/queries/query_labels.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Questions students (and parents) asked about the teacher's homework,
/// open ones first, newest activity next. Reads `ReadCubit<QuestionPage>`.
class QueriesPage extends StatelessWidget {
  /// Creates the page.
  const QueriesPage({required this.onOpen, super.key});

  /// Opens a question's thread.
  final void Function(HomeworkQuestion q) onOpen;

  static const _placeholder = QuestionPage(
    results: [
      HomeworkQuestion(id: '0', subject: 'A question about the homework'),
      HomeworkQuestion(id: '1', subject: 'Another question'),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.queries;
    return ReadPage<QuestionPage>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: _placeholder,
      builder: (context, page) {
        int rank(HomeworkQuestion q) => switch (q.status) {
          QuestionStatus.open => 0,
          QuestionStatus.answered => 1,
          _ => 2,
        };
        final list = [...page.results]
          ..sort((a, b) => rank(a).compareTo(rank(b)));
        return [
          SectionCard(
            title: t.listTitle,
            empty: t.none,
            rows: [for (final q in list) _Row(q: q, onTap: () => onOpen(q))],
          ),
        ];
      },
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.q, required this.onTap});
  final HomeworkQuestion q;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final (label, tone) = statusPill(tr, q.status);
    return HPressable(
      onPressed: onTap,
      pressedScale: 1,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: HSpace.x2,
                    runSpacing: HSpace.x1,
                    children: [
                      HStatusPill(label, tone: tone),
                      if (q.unread)
                        HStatusPill(
                          tr.teacher.queries.unread,
                          tone: HTone.danger,
                        ),
                    ],
                  ),
                  HSpace.gap1,
                  HText(q.subject, style: HTextStyle.titleSm),
                  HText(
                    askedBy(tr, q),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                ],
              ),
            ),
            const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
          ],
        ),
      ),
    );
  }
}
