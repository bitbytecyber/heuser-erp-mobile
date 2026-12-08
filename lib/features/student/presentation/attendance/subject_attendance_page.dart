import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/subject_attendance_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/subject_marks.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/week_trend.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/band_lines.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/standing_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';

/// One subject: its band (the %, the bar, what to do next, the best still
/// possible), the % week by week, every class with its mark, and the steps
/// reached. Reads [SubjectAttendanceBloc].
class SubjectAttendancePage extends StatelessWidget {
  /// Creates the page. [name] titles it before the figures arrive.
  const SubjectAttendancePage({
    required this.name,
    required this.onLeave,
    this.linesFor = subjectLines,
    super.key,
  });

  /// The band's strip for the subject (the parent portal words it about the
  /// Ward rather than "you").
  final List<String> Function(
    AttendanceFigures figures,
    int requirement,
    Translations t,
  )
  linesFor;

  /// The subject's name.
  final String name;

  /// Opens Leave.
  final VoidCallback onLeave;

  Future<void> _refresh(BuildContext context) async {
    final bloc = context.read<SubjectAttendanceBloc>()
      ..add(const SubjectAttendanceEvent.refreshed());
    await bloc.stream
        .firstWhere((s) => s is! SubjectAttendanceReady || !s.refreshing)
        .timeout(const Duration(seconds: 15), onTimeout: () => bloc.state);
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocListener<SubjectAttendanceBloc, SubjectAttendanceState>(
      listenWhen: (a, b) =>
          a is SubjectAttendanceReady &&
          a.refreshing &&
          b is SubjectAttendanceReady &&
          b.failure != null,
      listener: (context, _) =>
          HToast.error(context, t.student.attendance.refreshFailed),
      child: BlocBuilder<SubjectAttendanceBloc, SubjectAttendanceState>(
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
              SliverToBoxAdapter(child: _band(context, state, t)),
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

  Widget _band(
    BuildContext context,
    SubjectAttendanceState state,
    Translations t,
  ) {
    final overview = switch (state) {
      SubjectAttendanceReady(:final overview) => overview,
      _ => null,
    };
    final course = context.read<SubjectAttendanceBloc>().course;
    final standing = overview?.standing;
    final figures = standing?.subjects
        .where((s) => s.course == course)
        .firstOrNull;
    final band = StandingBand(
      caption: figures?.name ?? name,
      backLabel: t.student.attendance.back,
      figures: figures,
      marks: standing == null
          ? const []
          : thresholdMarks(standing.requirement, standing.thresholds),
      lines: figures == null || standing == null
          ? const []
          : linesFor(figures, standing.requirement, t),
    );
    return state is SubjectAttendanceLoading
        ? HSkeleton(enabled: true, child: _placeholderBand(t))
        : band;
  }

  Widget _placeholderBand(Translations t) => StandingBand(
    caption: name,
    backLabel: t.student.attendance.back,
    figures: const AttendanceFigures(percent: 90, delivered: 80, attended: 72),
    marks: const [75, 85],
    lines: [t.student.attendance.required(requirement: '85')],
  );

  List<Widget> _content(
    BuildContext context,
    SubjectAttendanceState state,
    Translations t,
  ) => switch (state) {
    SubjectAttendanceLoading() => const [],
    SubjectAttendanceFailed(:final failure) => [
      _padded(
        HCard(
          elevation: HCardElevation.flat,
          child: HEmptyState(
            compact: true,
            icon: HIcons.warning,
            tone: HTone.warning,
            title: t.student.attendance.subjectLoadFailed,
            message: failureMessage(failure, t),
            actionLabel: t.common.retry,
            onAction: () => context.read<SubjectAttendanceBloc>().add(
              const SubjectAttendanceEvent.refreshed(),
            ),
          ),
        ),
      ),
    ],
    SubjectAttendanceRestricted(:final restriction) => [
      _padded(RestrictionView(restriction: restriction)),
    ],
    SubjectAttendanceReady(:final history, :final overview) => [
      _padded(
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (overview != null && history.series.length > 1) ...[
              WeekTrend(
                series: history.series,
                requirement: overview.standing.requirement,
              ),
              HSpace.gap4,
            ],
            if (history.steps.isNotEmpty) ...[
              SubjectSteps(steps: history.steps),
              HSpace.gap4,
            ],
            SubjectMarks(history: history, onLeave: onLeave),
          ],
        ),
      ),
    ],
  };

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
