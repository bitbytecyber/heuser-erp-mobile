import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/detail_cards.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/hand_in_card.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/hand_in_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_detail_band.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_detail_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_file_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/questions_card.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// One piece of homework: the band (title, mark, where it stands), the
/// feedback once there is some, the instructions and files, the student's
/// work with Hand in, and the questions. Reads [HomeworkDetailBloc],
/// [HandInCubit] and [HomeworkFileCubit] from the route.
class HomeworkDetailPage extends StatelessWidget {
  /// Creates the page; [caption] (the title from the list) heads it while
  /// it loads.
  const HomeworkDetailPage({
    required this.caption,
    required this.onQuestion,
    required this.onAsk,
    this.clock,
    super.key,
  });

  /// The title shown until the piece loads.
  final String caption;

  /// Opens a question; completes when the student comes back.
  final Future<void> Function(HomeworkQuestion q) onQuestion;

  /// Opens the ask form; completes with the question sent, if any.
  final Future<HomeworkQuestion?> Function() onAsk;

  /// The clock (tests).
  final DateTime Function()? clock;

  static const _placeholder = HomeworkItem(
    id: '',
    subject: 'Subject',
    teacher: 'Teacher name',
    title: 'Homework title',
    maxMarks: 20,
    assignedDate: '2026-01-01',
    description:
        'The instructions for this piece of homework, in a few lines '
        'of text written by the teacher.',
    submission: HomeworkSubmission(),
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.student.homework;
    final bloc = context.read<HomeworkDetailBloc>();
    final now = (clock ?? DateTime.now)();
    return MultiBlocListener(
      listeners: [
        BlocListener<HomeworkDetailBloc, HomeworkDetailState>(
          listenWhen: (a, b) => b is HomeworkDetailReady,
          listener: (context, s) {
            final ready = s as HomeworkDetailReady;
            context.read<HandInCubit>().seed(ready.item.submission?.text ?? '');
            if (ready.failure != null && !ready.refreshing) {
              HToast.error(context, h.refreshFailed);
            }
          },
        ),
        BlocListener<HandInCubit, HandInState>(
          listenWhen: (a, b) => a.sentSeq != b.sentSeq && b.sent != null,
          listener: (context, s) {
            unawaited(HHaptics.success());
            bloc.add(HomeworkDetailEvent.handedIn(s.sent!));
            HToast.success(
              context,
              s.sent!.status == HomeworkStatus.late
                  ? h.handedInLateToast
                  : h.handedInToast,
            );
          },
        ),
        BlocListener<HomeworkFileCubit, HomeworkFileState>(
          listenWhen: (a, b) => a.seq != b.seq && b.failure != null,
          listener: (context, s) => HToast.error(
            context,
            s.failure is Unknown ? h.openFailed : serverText(s.failure!, t),
          ),
        ),
      ],
      child: BlocBuilder<HomeworkDetailBloc, HomeworkDetailState>(
        builder: (context, state) => ColoredBox(
          color: context.h.colors.surface,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              HSliverRefresh(
                onRefresh: () async {
                  bloc.add(const HomeworkDetailEvent.refreshed());
                  await bloc.stream
                      .firstWhere(
                        (s) => s is! HomeworkDetailReady || !s.refreshing,
                      )
                      .timeout(
                        const Duration(seconds: 15),
                        onTimeout: () => bloc.state,
                      );
                },
                semanticsLabel: t.common.loading,
              ),
              ..._content(context, state, t, now),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.paddingOf(context).bottom + HSpace.x6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _content(
    BuildContext context,
    HomeworkDetailState state,
    Translations t,
    DateTime now,
  ) => switch (state) {
    HomeworkDetailLoading() => [
      SliverToBoxAdapter(
        child: HSkeleton(
          enabled: true,
          child: _body(context, _placeholder, now, questions: const []),
        ),
      ),
    ],
    HomeworkDetailFailed(:final failure) => [
      SliverToBoxAdapter(
        child: HomeworkDetailBand(caption: caption, now: now),
      ),
      _padded(
        HCard(
          elevation: HCardElevation.flat,
          child: HEmptyState(
            compact: true,
            icon: HIcons.warning,
            tone: HTone.warning,
            title: t.student.homework.loadFailedTitle,
            message: failureMessage(failure, t),
            actionLabel: t.common.retry,
            onAction: () => context.read<HomeworkDetailBloc>().add(
              const HomeworkDetailEvent.refreshed(),
            ),
          ),
        ),
      ),
    ],
    HomeworkDetailRestricted(:final restriction) => [
      SliverToBoxAdapter(
        child: HomeworkDetailBand(caption: caption, now: now),
      ),
      _padded(RestrictionView(restriction: restriction)),
    ],
    HomeworkDetailReady(
      :final item,
      :final questions,
      :final questionsFailure,
    ) =>
      [
        SliverToBoxAdapter(
          child: _body(
            context,
            item,
            now,
            questions: questions,
            questionsFailure: questionsFailure,
          ),
        ),
      ],
  };

  Widget _body(
    BuildContext context,
    HomeworkItem item,
    DateTime now, {
    List<HomeworkQuestion>? questions,
    Failure? questionsFailure,
  }) {
    final bloc = context.read<HomeworkDetailBloc>();
    final feedback = (item.submission?.feedback ?? '').trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HomeworkDetailBand(caption: caption, item: item, now: now),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.gutter,
            HSpace.x4,
            HSpace.gutter,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (feedback.isNotEmpty) ...[
                FeedbackCard(item: item),
                HSpace.gap4,
              ],
              InstructionsCard(item: item),
              HSpace.gap4,
              if (item.isDetail) ...[HandInCard(item: item), HSpace.gap4],
              QuestionsCard(
                questions: questions,
                failure: questionsFailure,
                teacher: item.teacher,
                onOpen: (q) async {
                  await onQuestion(q);
                  bloc.add(const HomeworkDetailEvent.questionsRefreshed());
                },
                onAsk: () async {
                  final q = await onAsk();
                  if (q == null) return;
                  bloc.add(const HomeworkDetailEvent.questionsRefreshed());
                },
                onRetry: () =>
                    bloc.add(const HomeworkDetailEvent.questionsRefreshed()),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _padded(Widget child) => SliverPadding(
    padding: const EdgeInsets.fromLTRB(
      HSpace.gutter,
      HSpace.x4,
      HSpace.gutter,
      0,
    ),
    sliver: SliverToBoxAdapter(child: child),
  );
}
