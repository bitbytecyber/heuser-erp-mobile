import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/question_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/question_parts.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/question_thread_bloc.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// One question about homework: the thread, the student's reply box (their
/// own only), resolve / reopen, and "I have the same question" on a
/// classmate's. Reads [QuestionThreadBloc].
class QuestionThreadPage extends StatefulWidget {
  /// Creates the page; [subject] (from the list) titles it while loading.
  const QuestionThreadPage({required this.subject, super.key});

  /// The question's subject line.
  final String subject;

  @override
  State<QuestionThreadPage> createState() => _QuestionThreadPageState();
}

class _QuestionThreadPageState extends State<QuestionThreadPage> {
  final _reply = TextEditingController();

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final q = t.student.question;
    final bloc = context.read<QuestionThreadBloc>();
    return BlocConsumer<QuestionThreadBloc, QuestionThreadState>(
      listenWhen: (a, b) =>
          b is QuestionThreadReady &&
          (a is! QuestionThreadReady || a.seq != b.seq),
      listener: (context, s) {
        final ready = s as QuestionThreadReady;
        if (ready.failure case final f?) {
          HToast.error(context, serverText(f, t));
          return;
        }
        switch (ready.notice) {
          case QuestionNotice.replied:
            _reply.clear();
            unawaited(HHaptics.success());
          case QuestionNotice.resolved:
            HToast.success(context, q.resolvedToast);
          case QuestionNotice.reopened:
            HToast.success(context, q.reopenedToast);
          case null:
            break;
        }
      },
      builder: (context, state) {
        final ready = state is QuestionThreadReady ? state : null;
        final question = ready?.question;
        return HScaffold(
          appBar: HAppBar(title: q.title, backLabel: t.common.back),
          bottomBar: question != null && canReply(question)
              ? ReplyBar(
                  controller: _reply,
                  busy: ready!.busy,
                  onSend: (body) => bloc.add(QuestionThreadEvent.replied(body)),
                )
              : null,
          body: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              HSliverRefresh(
                onRefresh: () async {
                  bloc.add(const QuestionThreadEvent.refreshed());
                  await bloc.stream
                      .firstWhere(
                        (s) => s is! QuestionThreadReady || !s.refreshing,
                      )
                      .timeout(
                        const Duration(seconds: 15),
                        onTimeout: () => bloc.state,
                      );
                },
                semanticsLabel: t.common.loading,
              ),
              SliverPadding(
                padding: HSpace.page,
                sliver: SliverToBoxAdapter(
                  child: switch (state) {
                    QuestionThreadLoading() => HSkeleton(
                      enabled: true,
                      child: QuestionThreadBody(
                        question: HomeworkQuestion(
                          id: '',
                          subject: widget.subject,
                          messages: const [
                            QuestionMessage(id: '0', body: 'The question.'),
                            QuestionMessage(
                              id: '1',
                              authorRole: 'teacher',
                              authorName: 'Teacher name',
                              body: 'The answer from the teacher.',
                            ),
                          ],
                        ),
                      ),
                    ),
                    QuestionThreadFailed(:final failure) => HCard(
                      elevation: HCardElevation.flat,
                      child: HEmptyState(
                        compact: true,
                        icon: HIcons.warning,
                        tone: HTone.warning,
                        title: q.failedTitle,
                        message: failureMessage(failure, t),
                        actionLabel: t.common.retry,
                        onAction: () =>
                            bloc.add(const QuestionThreadEvent.refreshed()),
                      ),
                    ),
                    QuestionThreadReady(:final question, :final busy) =>
                      QuestionThreadBody(
                        question: question,
                        busy: busy,
                        onFollow: () =>
                            bloc.add(const QuestionThreadEvent.followToggled()),
                        onResolve: (on) => bloc.add(
                          QuestionThreadEvent.resolveToggled(on: on),
                        ),
                      ),
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
