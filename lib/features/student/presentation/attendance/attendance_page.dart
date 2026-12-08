import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/attendance_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/conduct_cards.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/conduct_section.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/gate_crp_cards.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/attendance_skeleton.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/band_lines.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/calendar_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/calendar_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/standing_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/subject_list.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';

/// The student's Attendance: the overall band with the requirement lines,
/// gate today, every subject (each opens its own page), CRP kept apart, the
/// month calendar, lates and bunks, conduct records and the Leave link.
/// Reads [AttendanceBloc] and [CalendarBloc] from the route.
class AttendancePage extends StatelessWidget {
  /// Creates the page.
  const AttendancePage({
    required this.onSubject,
    required this.onLeave,
    required this.today,
    this.clock,
    this.onAppeals,
    super.key,
  });

  /// Opens Appeals from the conduct card (where the route offers it).
  final VoidCallback? onAppeals;

  /// Opens a subject.
  final ValueChanged<AttendanceFigures> onSubject;

  /// Opens Leave.
  final VoidCallback onLeave;

  /// The campus day (the calendar opens on its month).
  final DateTime today;

  /// The clock for "gate today" (tests).
  final DateTime Function()? clock;

  Future<void> _refresh(BuildContext context) async {
    final bloc = context.read<AttendanceBloc>()
      ..add(const AttendanceEvent.refreshed());
    context.read<CalendarBloc>().add(const CalendarEvent.refreshed());
    await bloc.stream
        .firstWhere((s) => s is! AttendanceReady || !s.refreshing)
        .timeout(const Duration(seconds: 15), onTimeout: () => bloc.state);
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocListener<AttendanceBloc, AttendanceState>(
      // A refresh behind cached content failed: keep it, say so quietly.
      listenWhen: (a, b) =>
          a is AttendanceReady &&
          a.refreshing &&
          b is AttendanceReady &&
          b.failure != null,
      listener: (context, _) =>
          HToast.error(context, t.student.attendance.refreshFailed),
      child: BlocBuilder<AttendanceBloc, AttendanceState>(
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
    AttendanceState state,
    Translations t,
  ) => switch (state) {
    AttendanceLoading() => const [
      SliverToBoxAdapter(child: AttendanceSkeleton()),
    ],
    AttendanceFailed(:final failure) => [
      _plainBand(context, t),
      _padded(
        HCard(
          elevation: HCardElevation.flat,
          child: HEmptyState(
            compact: true,
            icon: HIcons.warning,
            tone: HTone.warning,
            title: t.student.attendance.loadFailedTitle,
            message: failureMessage(failure, t),
            actionLabel: t.common.retry,
            onAction: () => context.read<AttendanceBloc>().add(
              const AttendanceEvent.refreshed(),
            ),
          ),
        ),
      ),
    ],
    AttendanceRestricted(:final restriction) => [
      _plainBand(context, t),
      _padded(RestrictionView(restriction: restriction)),
    ],
    AttendanceReady() => _ready(context, state, t),
  };

  List<Widget> _ready(
    BuildContext context,
    AttendanceReady state,
    Translations t,
  ) {
    final full = state.overview.standing;
    final standing = full.toStanding(ladder: state.home?.standing?.ladder);
    final gate = gateToday(state.home, (clock ?? DateTime.now)());
    final crp = crpPlaces(state.crp);
    final hasConduct =
        full.suspensions.isNotEmpty || full.probations.isNotEmpty;
    return [
      SliverToBoxAdapter(
        child: StandingBand(
          caption: t.student.overall,
          figures: standing.overall,
          marks: thresholdMarks(standing.requirement, standing.thresholds),
          lines: overallLines(standing, t),
          backLabel: t.student.attendance.back,
        ),
      ),
      _padded(
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (hasConduct) ...[
              ConductSection(standing: full, onAppeals: onAppeals),
              HSpace.gap4,
            ],
            if (gate != null) ...[GateTodayCard(gate: gate), HSpace.gap4],
            if (standing.subjects.isNotEmpty) ...[
              SubjectList(standing: standing, onOpen: onSubject),
              HSpace.gap4,
            ],
            if (crp.isNotEmpty) ...[
              CrpAttendanceCard(places: crp),
              HSpace.gap4,
            ],
            CalendarCard(today: today, onLeave: onLeave),
            HSpace.gap4,
            LatesCard(counters: state.overview.counters),
            HSpace.gap4,
            LeaveLinkCard(onOpen: onLeave),
          ],
        ),
      ),
    ];
  }

  /// The band without figures, so a failure or a Restriction still has the
  /// title and the way back.
  Widget _plainBand(BuildContext context, Translations t) => SliverToBoxAdapter(
    child: StandingBand(
      caption: t.student.attendance.title,
      backLabel: t.student.attendance.back,
    ),
  );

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
