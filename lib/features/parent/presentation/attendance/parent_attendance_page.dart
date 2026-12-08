import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/attendance/parent_band_lines.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_notices.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_switch.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/link_card.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/attendance_skeleton.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/calendar_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/calendar_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/conduct_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/standing_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/subject_list.dart';

/// The Attendance tab for one Ward: the overall band (with the child
/// switcher), suspensions and probations, every subject (each opens its
/// year), the month calendar with Excused marks naming their source, and
/// the way to Leave & absences. The student's own widgets, fed the Ward's
/// parent-level data. Reads `ReadCubit<AttendanceOverview>` and
/// [CalendarBloc].
class ParentAttendancePage extends StatelessWidget {
  /// Creates the page.
  const ParentAttendancePage({
    required this.ward,
    required this.today,
    required this.onSubject,
    required this.onLeave,
    required this.onAppeals,
    super.key,
  });

  /// The Ward.
  final Ward ward;

  /// The campus day (the calendar opens on its month).
  final DateTime today;

  /// Opens a subject.
  final ValueChanged<AttendanceFigures> onSubject;

  /// Opens Leave & absences.
  final VoidCallback onLeave;

  /// Opens Appeals (read-only).
  final VoidCallback onAppeals;

  Future<void> _refresh(BuildContext context) async {
    context.read<CalendarBloc>().add(const CalendarEvent.refreshed());
    await context.read<ReadCubit<AttendanceOverview>>().refresh();
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocListener<
      ReadCubit<AttendanceOverview>,
      ReadState<AttendanceOverview>
    >(
      listenWhen: (a, b) =>
          a is ReadReady<AttendanceOverview> &&
          a.refreshing &&
          b is ReadReady<AttendanceOverview> &&
          b.failure != null,
      listener: (context, _) =>
          HToast.error(context, t.parent.attendance.refreshFailed),
      child:
          BlocBuilder<
            ReadCubit<AttendanceOverview>,
            ReadState<AttendanceOverview>
          >(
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
                  ...switch (state) {
                    ReadLoading() => const [
                      SliverToBoxAdapter(child: AttendanceSkeleton()),
                    ],
                    ReadFailed(:final failure) => [
                      SliverToBoxAdapter(child: _band(t, null)),
                      _padded(
                        WardFailureView(
                          failure: failure,
                          title: t.parent.attendance.loadFailedTitle,
                          onRetry: () => unawaited(_refresh(context)),
                        ),
                      ),
                    ],
                    ReadReady(:final value) => _ready(value, t),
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

  Widget _band(Translations t, Standing? standing) => StandingBand(
    header: const WardSwitch(tone: HContextSwitchTone.band),
    showBack: false,
    caption: t.parent.attendance.overall,
    backLabel: t.student.attendance.back,
    figures: standing?.overall,
    marks: standing == null
        ? const []
        : thresholdMarks(standing.requirement, standing.thresholds),
    lines: standing == null
        ? const []
        : parentOverallLines(standing, ward.firstName, t),
  );

  List<Widget> _ready(AttendanceOverview overview, Translations t) {
    final full = overview.standing;
    final standing = full.toStanding();
    final conduct = full.suspensions.isNotEmpty || full.probations.isNotEmpty;
    final p = t.parent.attendance;
    return [
      SliverToBoxAdapter(child: _band(t, standing)),
      _padded(
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (conduct) ...[
              // Probation letters are the student's own; no letter button here.
              ConductCard(standing: full, onAppeals: onAppeals),
              HSpace.gap4,
            ],
            if (standing.subjects.isNotEmpty) ...[
              SubjectList(
                standing: standing,
                onOpen: onSubject,
                title: p.subjectsTitle,
              ),
              HSpace.gap4,
            ],
            CalendarCard(today: today, onLeave: onLeave),
            HSpace.gap4,
            LinkCard(
              tiles: [
                HListTile(
                  icon: HIcons.calendar,
                  title: p.leaveTitle,
                  subtitle: ward.canAct
                      ? p.leaveHint(name: ward.firstName)
                      : p.leaveHintReadOnly,
                  onTap: onLeave,
                ),
              ],
            ),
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
