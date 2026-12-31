import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/timetable/class_rows.dart';
import 'package:heuser_erp_mobile/features/student/presentation/timetable/timetable_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/timetable/week_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/timetable_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';

/// The Student portal's Timetable tab: a week band with the day selector,
/// and the selected day's classes. Swipe sideways to change day. Reads
/// [TimetableBloc] from the route.
class TimetablePage extends StatefulWidget {
  /// Creates the page.
  const TimetablePage({this.header, this.onClass, super.key});

  /// Opens a class (a teacher's register); `null` for one that does not.
  final VoidCallback? Function(TodayClass k)? onClass;

  /// On the band above the week (a back row, the child switcher).
  final Widget? header;

  @override
  State<TimetablePage> createState() => _TimetablePageState();
}

class _TimetablePageState extends State<TimetablePage> {
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onResume: () => context.read<TimetableBloc>().add(
      const TimetableEvent.refreshed(force: true),
    ),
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
    final bloc = context.read<TimetableBloc>()
      ..add(const TimetableEvent.refreshed(force: true));
    await bloc.stream
        .firstWhere(
          (s) => switch (s) {
            TimetableReady(:final refreshing) => !refreshing,
            TimetableLoading() => false,
            TimetableFailed() || TimetableRestricted() => true,
          },
        )
        .timeout(const Duration(seconds: 15), onTimeout: () => bloc.state);
  }

  /// Swipe left: next teaching day; right: previous (crossing weeks).
  void _swipe(DragEndDetails d, TimetableState s) {
    final v = d.primaryVelocity ?? 0;
    if (v.abs() < 300) return;
    final bloc = context.read<TimetableBloc>();
    final days = teachingDays(s.weekStart);
    final i = days.indexOf(dateOnly(s.selectedDay)) + (v < 0 ? 1 : -1);
    if (i < 0) {
      bloc.add(const TimetableEvent.weekShifted(-1));
    } else if (i >= days.length) {
      bloc.add(const TimetableEvent.weekShifted(1));
    } else {
      bloc.add(TimetableEvent.daySelected(days[i]));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocListener<TimetableBloc, TimetableState>(
      listenWhen: (a, b) =>
          a is TimetableReady &&
          a.refreshing &&
          b is TimetableReady &&
          b.failure != null,
      listener: (context, _) => HToast.error(context, t.student.refreshFailed),
      child: BlocBuilder<TimetableBloc, TimetableState>(
        builder: (context, state) => GestureDetector(
          behavior: HitTestBehavior.translucent,
          onHorizontalDragEnd: (d) => _swipe(d, state),
          child: ColoredBox(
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
      ),
    );
  }

  List<Widget> _content(
    BuildContext context,
    TimetableState state,
    Translations t,
  ) {
    if (state is TimetableRestricted) {
      return [
        _pad(
          RestrictionView(restriction: state.restriction),
          top: MediaQuery.paddingOf(context).top + HSpace.x8,
        ),
      ];
    }
    final bloc = context.read<TimetableBloc>();
    final week = switch (state) {
      TimetableReady(:final week) => week.classes,
      _ => const <TodayClass>[],
    };
    final band = SliverToBoxAdapter(
      child: WeekBand(
        monday: state.weekStart,
        day: state.selectedDay,
        busyDays: daysWithClasses(week),
        onWeek: (w) => bloc.add(TimetableEvent.weekShifted(w)),
        onDay: (d) => bloc.add(TimetableEvent.daySelected(d)),
        header: widget.header,
      ),
    );
    final body = switch (state) {
      TimetableLoading() => HSkeleton(
        enabled: true,
        child: DayClasses(
          classes: _placeholder(state.selectedDay),
          day: state.selectedDay,
          week: const [],
        ),
      ),
      TimetableFailed(:final failure) => HCard(
        elevation: HCardElevation.flat,
        child: HEmptyState(
          compact: true,
          icon: HIcons.warning,
          tone: HTone.warning,
          title: t.student.timetable.loadFailedTitle,
          message: failureMessage(failure, t),
          actionLabel: t.common.retry,
          onAction: () => bloc.add(const TimetableEvent.refreshed(force: true)),
        ),
      ),
      _ => DayClasses(
        classes: classesOn(week, state.selectedDay),
        day: state.selectedDay,
        week: week,
        onClass: widget.onClass,
      ),
    };
    return [band, _pad(body, top: HSpace.x4)];
  }

  static Widget _pad(Widget child, {required double top}) => SliverPadding(
    padding: EdgeInsets.fromLTRB(HSpace.gutter, top, HSpace.gutter, 0),
    sliver: SliverToBoxAdapter(child: child),
  );

  /// Four rows of the real layout for the skeleton.
  static List<TodayClass> _placeholder(DateTime day) {
    final date =
        '${day.year}-${day.month.toString().padLeft(2, '0')}-'
        '${day.day.toString().padLeft(2, '0')}';
    return [
      for (final h in const ['09', '10', '11', '13'])
        TodayClass(
          date: date,
          startsAt: '$h:00:00',
          endsAt: '$h:50:00',
          subject: 'Subject name',
          room: 'Room',
          teacher: 'Teacher name',
        ),
    ];
  }
}
