import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_labels.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/question_parts.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "Questions" on a piece of homework: the student's own and classmates'
/// class-visible ones (the answer archive), and Ask a question. [questions]
/// `null` shows a placeholder row while they load.
class QuestionsCard extends StatelessWidget {
  /// Creates the card.
  const QuestionsCard({
    required this.questions,
    required this.onOpen,
    required this.onAsk,
    required this.onRetry,
    this.teacher,
    this.failure,
    super.key,
  });

  /// The questions, or `null` while loading.
  final List<HomeworkQuestion>? questions;

  /// Why they did not load.
  final Failure? failure;

  /// The teacher who set the homework.
  final String? teacher;

  /// Opens a question.
  final ValueChanged<HomeworkQuestion> onOpen;

  /// Opens the ask form.
  final VoidCallback onAsk;

  /// Loads them again.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.student.homework;
    final list = questions;
    final empty = teacher == null
        ? h.questionsEmptyNoTeacher
        : h.questionsEmpty(teacher: teacher!);
    final failed = failure != null && list == null;
    return SectionCard(
      title: h.questions,
      lead: failed
          ? Row(
              children: [
                Expanded(
                  child: HText(h.questionsFailed, tone: HTextTone.secondary),
                ),
                HButton.ghost(
                  label: t.common.retry,
                  size: HButtonSize.sm,
                  onPressed: onRetry,
                ),
              ],
            )
          : list != null && list.isEmpty
          ? HText(empty, tone: HTextTone.secondary)
          : null,
      rows: [
        if (list == null && failure == null)
          const HSkeleton(
            enabled: true,
            child: _Row(
              q: HomeworkQuestion(id: '', subject: 'A question loading'),
            ),
          ),
        for (final q in list ?? const <HomeworkQuestion>[])
          _Row(q: q, onTap: () => onOpen(q)),
        Padding(
          padding: const EdgeInsets.all(HSpace.x3),
          child: HButton.tonal(
            label: h.ask,
            icon: HIcons.help,
            onPressed: onAsk,
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.q, this.onTap});
  final HomeworkQuestion q;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.student.homework;
    final c = context.h.colors;
    final (status, tone) = questionPill(q.status, t);
    final meta = [
      if (q.isMine) h.yours,
      if (q.isPrivate) h.private,
      h.replies(n: q.replies),
    ].join(' · ');
    return HPressable(
      onPressed: onTap,
      pressedScale: 1,
      semanticsLabel: [
        q.subject,
        status,
        meta,
        if (q.unread) h.unread,
      ].join(', '),
      excludeChildSemantics: true,
      builder: (context, state) => DecoratedBox(
        decoration: BoxDecoration(color: state.pressed ? c.surfaceAlt : null),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.x3,
            HSpace.x3,
            HSpace.x2,
            HSpace.x3,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (q.unread) ...[
                          const HBadge(tone: HTone.brand),
                          HSpace.hgap2,
                        ],
                        Expanded(
                          child: HText(q.subject, style: HTextStyle.titleSm),
                        ),
                      ],
                    ),
                    HSpace.gap1,
                    Wrap(
                      spacing: HSpace.x2,
                      runSpacing: HSpace.x1,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        StatusMark(status, tone: tone),
                        HText(
                          meta,
                          style: HTextStyle.bodySm,
                          tone: HTextTone.secondary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              HSpace.hgap1,
              const HIcon(
                HIcons.chevronRight,
                size: HIconSize.sm,
                tone: HTextTone.tertiary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
