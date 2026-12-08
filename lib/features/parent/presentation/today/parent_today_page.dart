import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/domain/attention.dart';
import 'package:heuser_erp_mobile/features/parent/domain/parent_home.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/today/attention_card.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/today/day_card.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/today/status_banner.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/today/steps_card.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_notices.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_switch.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/score_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/subjects_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/today_skeleton.dart';

/// The parent's Today for one Ward (the Scorecard direction): the band with
/// the child switcher, overall attendance and the now/next strip; then the
/// status banner, what needs the Guardian, the day (gate, college trips),
/// the subject table and the steps the college has taken. Cache first.
/// Reads `ReadCubit<ParentHome>` from the route.
class ParentTodayPage extends StatefulWidget {
  /// Creates the page.
  const ParentTodayPage({
    required this.ward,
    required this.onAttendance,
    required this.onLeave,
    required this.onMeetings,
    required this.onWeek,
    required this.onSteps,
    this.clock,
    super.key,
  });

  /// The Ward on screen.
  final Ward ward;

  /// Opens the Attendance tab.
  final VoidCallback onAttendance;

  /// Opens Leave & absences.
  final VoidCallback onLeave;

  /// Opens Meetings.
  final VoidCallback onMeetings;

  /// Opens the week's timetable.
  final VoidCallback onWeek;

  /// Opens every step.
  final VoidCallback onSteps;

  /// The clock for the now/next strip (tests).
  final DateTime Function()? clock;

  @override
  State<ParentTodayPage> createState() => _ParentTodayPageState();
}

class _ParentTodayPageState extends State<ParentTodayPage> {
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onResume: () => unawaited(context.read<ReadCubit<ParentHome>>().refresh()),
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

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final cubit = context.read<ReadCubit<ParentHome>>();
    return BlocListener<ReadCubit<ParentHome>, ReadState<ParentHome>>(
      listenWhen: (a, b) =>
          a is ReadReady<ParentHome> &&
          a.refreshing &&
          b is ReadReady<ParentHome> &&
          b.failure != null,
      listener: (context, _) =>
          HToast.error(context, t.parent.today.refreshFailed),
      child: BlocBuilder<ReadCubit<ParentHome>, ReadState<ParentHome>>(
        builder: (context, state) => ColoredBox(
          color: context.h.colors.surface,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              HSliverRefresh(
                onRefresh: cubit.refresh,
                semanticsLabel: t.common.loading,
              ),
              ...switch (state) {
                ReadLoading() => const [
                  SliverToBoxAdapter(child: TodaySkeleton()),
                ],
                ReadFailed(:final failure) => [
                  SliverToBoxAdapter(child: _band(context, null)),
                  _padded(
                    WardFailureView(
                      failure: failure,
                      title: t.parent.today.loadFailedTitle,
                      onRetry: cubit.refresh,
                    ),
                  ),
                ],
                ReadReady(:final value) => _ready(context, value, t),
              },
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

  Widget _band(BuildContext context, ParentHome? home) {
    final w = widget.ward;
    final standing = home?.standing?.toStanding();
    return ScoreBand(
      header: const WardSwitch(tone: HContextSwitchTone.band),
      clock: widget.clock,
      onOpen: standing == null ? null : widget.onAttendance,
      home: StudentHome(
        date: home?.today.date ?? '',
        // The switcher above already names the programme.
        student: StudentInfo(name: w.name, stdId: w.stdId),
        standing: standing,
        gate: home?.today.gate,
        classes: home?.today.classes,
      ),
    );
  }

  List<Widget> _ready(BuildContext context, ParentHome home, Translations t) {
    final standing = home.standing?.toStanding();
    final attention = attentionFor(home, canAct: widget.ward.canAct);
    return [
      SliverToBoxAdapter(child: _band(context, home)),
      _padded(
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!widget.ward.canAct) ...[
              ReadOnlyNotice(widget.ward),
              HSpace.gap4,
            ],
            if (!home.status.isClear) ...[
              StatusBanner(home.status),
              HSpace.gap4,
            ],
            if (attention.isNotEmpty) ...[
              AttentionCard(
                items: attention,
                onLeave: widget.onLeave,
                onMeetings: widget.onMeetings,
              ),
              HSpace.gap4,
            ],
            DayCard(today: home.today, onWeek: widget.onWeek),
            HSpace.gap4,
            if (standing != null && standing.subjects.isNotEmpty) ...[
              SubjectsCard(
                standing: standing,
                onOpen: widget.onAttendance,
                wardName: widget.ward.firstName,
              ),
              HSpace.gap4,
            ],
            StepsTimeline(steps: home.steps, limit: 3, onAll: widget.onSteps),
          ],
        ),
      ),
    ];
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
