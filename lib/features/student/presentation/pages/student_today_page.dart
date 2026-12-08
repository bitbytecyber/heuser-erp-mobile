import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/bloc/student_home_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/day_status.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/score_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/subjects_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/today_skeleton.dart';

/// The Student portal's Today tab (the Scorecard direction): a brand
/// scoreboard band, the by-subject table and today's gate entry; a
/// Restriction replaces both. Reads [StudentHomeBloc] from the route.
class StudentTodayPage extends StatefulWidget {
  /// Creates the page.
  const StudentTodayPage({
    this.clock,
    this.onAttendance,
    this.homework,
    this.appealReminder,
    this.onRefresh,
    this.onOverview,
    this.onAppeals,
    super.key,
  });

  /// Opens the overview (offered under a Restriction).
  final VoidCallback? onOverview;

  /// Opens Appeals (offered while suspended).
  final VoidCallback? onAppeals;

  /// The clock for the now / next strip (tests).
  final DateTime Function()? clock;

  /// Opens the Attendance page (from the figure and the subject table).
  final VoidCallback? onAttendance;

  /// The homework card, under the subject table.
  final Widget? homework;

  /// "You can still appeal …", under the scoreboard (renders nothing when
  /// there is nothing to appeal).
  final Widget? appealReminder;

  /// Also refresh what [homework] shows (pull to refresh, resume).
  final VoidCallback? onRefresh;

  @override
  State<StudentTodayPage> createState() => _StudentTodayPageState();
}

class _StudentTodayPageState extends State<StudentTodayPage> {
  // Coming back to the app re-reads the day (classes moved on, marks taken).
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onResume: () {
      context.read<StudentHomeBloc>().add(
        const StudentHomeEvent.refreshed(force: true),
      );
      widget.onRefresh?.call();
    },
  );

  @override
  void initState() {
    super.initState();
    _lifecycle; // ignore: unnecessary_statements, creates the listener
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    widget.onRefresh?.call();
    final bloc = context.read<StudentHomeBloc>()
      ..add(const StudentHomeEvent.refreshed(force: true));
    await bloc.stream
        .firstWhere(
          (s) => switch (s) {
            StudentHomeReady(:final refreshing) => !refreshing,
            StudentHomeLoading() => false,
            StudentHomeFailed() => true,
          },
        )
        .timeout(const Duration(seconds: 15), onTimeout: () => bloc.state);
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocListener<StudentHomeBloc, StudentHomeState>(
      // A refresh behind cached content failed: keep it, say so quietly.
      listenWhen: (a, b) =>
          a is StudentHomeReady &&
          a.refreshing &&
          b is StudentHomeReady &&
          b.failure != null,
      listener: (context, _) => HToast.error(context, t.student.refreshFailed),
      child: BlocBuilder<StudentHomeBloc, StudentHomeState>(
        builder: (context, state) => ColoredBox(
          color: context.h.colors.surface,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              HSliverRefresh(
                onRefresh: _refresh,
                semanticsLabel: t.common.loading,
              ),
              ..._content(context, state, t),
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
    StudentHomeState state,
    Translations t,
  ) => switch (state) {
    StudentHomeLoading() => const [SliverToBoxAdapter(child: TodaySkeleton())],
    StudentHomeFailed(:final failure) => [
      _padded(
        context,
        HCard(
          child: HEmptyState(
            compact: true,
            icon: HIcons.warning,
            tone: HTone.warning,
            title: t.student.loadFailedTitle,
            message: failureMessage(failure, t),
            actionLabel: t.common.retry,
            onAction: () => context.read<StudentHomeBloc>().add(
              const StudentHomeEvent.refreshed(force: true),
            ),
          ),
        ),
      ),
    ],
    StudentHomeReady(:final home) => _ready(context, home, t),
  };

  List<Widget> _ready(BuildContext context, StudentHome home, Translations t) {
    final restriction = home.restriction;
    if (restriction != null) {
      return [
        _padded(
          context,
          RestrictionView(
            restriction: restriction,
            onOverview: widget.onOverview,
            onAppeals: widget.onAppeals,
          ),
        ),
      ];
    }
    final standing = home.standing;
    final entered = home.gate?.entered;
    return [
      SliverToBoxAdapter(
        child: ScoreBand(
          home: home,
          clock: widget.clock,
          onOpen: widget.onAttendance,
        ),
      ),
      if (widget.appealReminder case final card?)
        SliverToBoxAdapter(child: card),
      if (standing != null && standing.subjects.isNotEmpty)
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.gutter,
            HSpace.x4,
            HSpace.gutter,
            0,
          ),
          sliver: SliverToBoxAdapter(
            child: SubjectsCard(
              standing: standing,
              onOpen: widget.onAttendance,
            ),
          ),
        ),
      if (widget.homework case final card?) SliverToBoxAdapter(child: card),
      if (entered != null)
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.gutter,
            HSpace.x4,
            HSpace.gutter,
            0,
          ),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                const HIcon(
                  HIcons.clock,
                  size: HIconSize.sm,
                  tone: HTextTone.secondary,
                ),
                HSpace.hgap2,
                HText(
                  t.student.gateIn(time: clockLabel(entered)),
                  tone: HTextTone.secondary,
                  tabular: true,
                ),
              ],
            ),
          ),
        ),
    ];
  }

  Widget _padded(BuildContext context, Widget child) => SliverPadding(
    padding: EdgeInsets.fromLTRB(
      HSpace.gutter,
      MediaQuery.paddingOf(context).top + HSpace.x8,
      HSpace.gutter,
      0,
    ),
    sliver: SliverToBoxAdapter(child: child),
  );
}
