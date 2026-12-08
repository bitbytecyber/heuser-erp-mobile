import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_band.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_filters.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_sections.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';

/// Homework: the band (how much is left, what is overdue, what is next),
/// the status tabs and subject chips, then the pieces grouped by deadline.
/// Reads [HomeworkBloc] from the route.
class HomeworkPage extends StatelessWidget {
  /// Creates the page.
  const HomeworkPage({
    required this.onOpen,
    required this.onGuidedStudy,
    this.clock,
    super.key,
  });

  /// Opens a piece.
  final ValueChanged<HomeworkItem> onOpen;

  /// Opens Guided Study.
  final VoidCallback onGuidedStudy;

  /// The clock (tests).
  final DateTime Function()? clock;

  static final _placeholder = HomeworkList(
    subjects: const [
      HomeworkSubject(course: 1, name: 'Subject'),
      HomeworkSubject(course: 2, name: 'Subject'),
    ],
    items: [
      for (var i = 0; i < 4; i++)
        HomeworkItem(
          id: '$i',
          course: 1,
          subject: 'Subject name',
          code: 'SUB',
          teacher: 'Teacher name',
          title: 'Homework title here',
          dueDate: DateTime(2100).toIso8601String(),
        ),
    ],
  );

  Future<void> _refresh(BuildContext context) async {
    final bloc = context.read<HomeworkBloc>()
      ..add(const HomeworkEvent.refreshed());
    await bloc.stream
        .firstWhere((s) => s is! HomeworkReady || !s.refreshing)
        .timeout(const Duration(seconds: 15), onTimeout: () => bloc.state);
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocListener<HomeworkBloc, HomeworkState>(
      // A refresh behind cached content failed: keep it, say so quietly.
      listenWhen: (a, b) =>
          a is HomeworkReady &&
          a.refreshing &&
          b is HomeworkReady &&
          b.failure != null,
      listener: (context, _) =>
          HToast.error(context, t.student.homework.refreshFailed),
      child: BlocBuilder<HomeworkBloc, HomeworkState>(
        builder: (context, state) => ColoredBox(
          color: context.h.colors.surface,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              HSliverRefresh(
                onRefresh: () => _refresh(context),
                semanticsLabel: t.common.loading,
              ),
              ..._content(context, state, t, (clock ?? DateTime.now)()),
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
    HomeworkState state,
    Translations t,
    DateTime now,
  ) => switch (state) {
    HomeworkLoading() => [
      SliverToBoxAdapter(
        child: HSkeleton(
          enabled: true,
          child: _body(
            context,
            _placeholder,
            HomeworkFilter.toDo,
            null,
            DateTime(2099),
          ),
        ),
      ),
    ],
    HomeworkFailed(:final failure) => [
      SliverToBoxAdapter(child: HomeworkBand(now: now)),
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
            onAction: () => context.read<HomeworkBloc>().add(
              const HomeworkEvent.refreshed(),
            ),
          ),
        ),
      ),
    ],
    HomeworkRestricted(:final restriction) => [
      SliverToBoxAdapter(child: HomeworkBand(now: now)),
      _padded(RestrictionView(restriction: restriction)),
    ],
    HomeworkReady(:final list, :final tab, :final course) => [
      SliverToBoxAdapter(child: _body(context, list, tab, course, now)),
    ],
  };

  Widget _body(
    BuildContext context,
    HomeworkList list,
    HomeworkFilter tab,
    int? course,
    DateTime now,
  ) {
    final bloc = context.read<HomeworkBloc>();
    final t = Translations.of(context).student.homework;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HomeworkBand(now: now, summary: homeworkSummary(list.items, now)),
        HSpace.gap4,
        HomeworkFilters(
          list: list,
          tab: tab,
          course: course,
          onTab: (f) => bloc.add(HomeworkEvent.tabChanged(f)),
          onSubject: (c) => bloc.add(HomeworkEvent.subjectChanged(c)),
        ),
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
              HomeworkSections(
                list: list,
                tab: tab,
                course: course,
                now: now,
                onOpen: onOpen,
              ),
              HSpace.gap4,
              HCard(
                elevation: HCardElevation.flat,
                onTap: onGuidedStudy,
                semanticsLabel: t.guidedLink,
                child: Row(
                  children: [
                    const HIcon(HIcons.school, tone: HTextTone.secondary),
                    HSpace.hgap3,
                    Expanded(
                      child: HText(t.guidedLink, style: HTextStyle.titleSm),
                    ),
                    const HIcon(
                      HIcons.chevronRight,
                      size: HIconSize.sm,
                      tone: HTextTone.tertiary,
                    ),
                  ],
                ),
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
