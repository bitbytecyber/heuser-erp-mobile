import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/question_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/ask_question_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_labels.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

/// "Ask about this homework" as a page sheet: what the problem is, the
/// question in one line and in full, and whether classmates may read it.
/// Closes with the question once sent. Reads [AskQuestionCubit].
class AskQuestionPage extends StatelessWidget {
  /// Creates the page.
  const AskQuestionPage({this.teacher, super.key});

  /// Who the question goes to.
  final String? teacher;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final q = t.student.question;
    final cubit = context.read<AskQuestionCubit>();
    final s = context.watch<AskQuestionCubit>().state;
    String? error(String field) {
      final p = s.problems[field];
      if (p != null) {
        return switch (p) {
          AskProblem.subjectRequired => q.subjectRequired,
          AskProblem.subjectTooShort => q.subjectTooShort,
          AskProblem.messageRequired => q.messageRequired,
          AskProblem.messageTooShort => q.messageTooShort,
        };
      }
      return fieldError(s.failure, field);
    }

    final f = s.failure;
    final general =
        f == null || error('subject') != null || error('message') != null
        ? null
        : failureMessage(f, t);
    return BlocListener<AskQuestionCubit, AskQuestionState>(
      listenWhen: (a, b) => a.sent == null && b.sent != null,
      listener: (context, s) {
        unawaited(HHaptics.success());
        HToast.success(context, q.askedToast);
        Navigator.of(context).pop(s.sent);
      },
      child: HScaffold(
        appBar: HAppBar(
          title: q.askTitle,
          showBack: false,
          leading: HIconButton(
            icon: HIcons.close,
            semanticsLabel: t.common.cancel,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        body: ListView(
          padding: HSpace.page,
          children: [
            HText(
              teacher == null ? q.askToTeacher : q.askTo(teacher: teacher!),
              tone: HTextTone.secondary,
            ),
            HSpace.gap4,
            HText(q.whatsWrong, style: HTextStyle.labelMd),
            HSpace.gap2,
            for (final c in QuestionCategory.values)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HSpace.x1),
                child: HRadio<QuestionCategory>(
                  value: c,
                  groupValue: s.category,
                  label: categoryLabel(c, t),
                  onChanged: s.sending ? null : cubit.categoryChanged,
                ),
              ),
            HSpace.gap4,
            HTextField(
              label: q.subjectLabel,
              hint: q.subjectHint,
              required: true,
              maxLength: questionSubjectMax,
              enabled: !s.sending,
              error: error('subject'),
              onChanged: cubit.subjectChanged,
            ),
            HSpace.gap3,
            HTextField(
              label: q.messageLabel,
              hint: q.messageHint,
              required: true,
              minLines: 3,
              maxLines: 8,
              enabled: !s.sending,
              error: error('message'),
              onChanged: cubit.messageChanged,
            ),
            HSpace.gap4,
            HSwitch(
              value: s.private,
              label: q.privateLabel,
              description: q.privateHint,
              onChanged: s.sending
                  ? null
                  : (v) => cubit.privateChanged(private: v),
            ),
            if (general != null && general.isNotEmpty) ...[
              HSpace.gap4,
              HText(general, tone: HTextTone.danger),
            ],
          ],
        ),
        bottomBar: Padding(
          padding: const EdgeInsets.all(HSpace.gutter),
          child: HButton.filled(
            label: q.sendQuestion,
            size: HButtonSize.lg,
            loading: s.sending,
            onPressed: s.sending ? null : () => unawaited(cubit.submit()),
          ),
        ),
      ),
    );
  }
}
