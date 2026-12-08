import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_week.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teaching_context.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/today_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/sync/outbox_sync_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/today/needs_you_card.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/today/teacher_band.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/today/today_classes_card.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:intl/intl.dart';

/// The Teacher portal's Today: the band (classes left, now and next), what
/// needs the teacher, and today's classes, each opening its register for a
/// marker. Cache first; the skeleton is the real layout. Reads
/// `ReadCubit<TeacherHome>`, `ReadCubit<MySittings>`, `ReadCubit<PtmPage>`
/// and the shell's [OutboxSyncCubit].
class TeacherTodayPage extends StatefulWidget {
  /// Creates the page.
  const TeacherTodayPage({
    required this.onRegister,
    required this.onHomework,
    required this.onQuestions,
    required this.onFindStudent,
    this.onMarks,
    this.onSitting,
    this.onMeetings,
    this.clock = DateTime.now,
    super.key,
  });

  /// Opens a class's register; resolves when the register closes.
  final Future<void> Function(int session) onRegister;

  /// Opens Homework.
  final VoidCallback onHomework;

  /// Opens the questions.
  final VoidCallback onQuestions;

  /// Opens the student search.
  final VoidCallback onFindStudent;

  /// Opens Marks; resolves when it closes.
  final Future<void> Function()? onMarks;

  /// Opens a sitting's marks sheet; resolves when it closes.
  final Future<void> Function(int sitting)? onSitting;

  /// Opens the meeting requests (`null` while that module is off);
  /// resolves when they close.
  final Future<void> Function()? onMeetings;

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  State<TeacherTodayPage> createState() => _TeacherTodayPageState();
}

class _TeacherTodayPageState extends State<TeacherTodayPage> {
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onResume: () => unawaited(_refresh()),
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
    final sync = context.read<OutboxSyncCubit>();
    final marks = context.read<ReadCubit<MySittings>>();
    final meetings = context.read<ReadCubit<PtmPage>>();
    await context.read<ReadCubit<TeacherHome>>().refresh();
    await Future.wait([sync.recount(), marks.refresh(), meetings.refresh()]);
  }

  Future<void> _open(int session) async {
    await widget.onRegister(session);
    if (mounted) unawaited(_refresh());
  }

  static final _placeholder = TeacherHome(
    day: '2026-01-05',
    context: const TeachingContext(campusId: 0, campusName: 'Campus'),
    homework: const HomeworkBoard(
      homework: [TeacherHomework(id: '0', group: 0, handedIn: 9)],
    ),
    classes: [
      for (final h in const ['08', '10', '13'])
        MyClass(
          id: 0,
          date: '2026-01-05',
          startsAt: '$h:00:00',
          endsAt: '$h:50:00',
          group: 'AS SUB · G1',
          room: 'R100',
          students: 60,
        ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final unsent = context.watch<OutboxSyncCubit>().state;
    return BlocConsumer<ReadCubit<TeacherHome>, ReadState<TeacherHome>>(
      listenWhen: (a, b) =>
          a is ReadReady<TeacherHome> &&
          a.refreshing &&
          b is ReadReady<TeacherHome> &&
          b.failure != null,
      listener: (context, _) => HToast.error(context, t.teacher.refreshFailed),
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
            ...switch (state) {
              ReadLoading() => [
                SliverToBoxAdapter(
                  child: HSkeleton(
                    enabled: true,
                    child: _body(context, _placeholder, const Unsent()),
                  ),
                ),
              ],
              ReadFailed(:final failure) => [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    HSpace.gutter,
                    MediaQuery.paddingOf(context).top + HSpace.x8,
                    HSpace.gutter,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: HCard(
                      elevation: HCardElevation.flat,
                      child: HEmptyState(
                        compact: true,
                        icon: HIcons.warning,
                        tone: HTone.warning,
                        title: t.teacher.today.loadFailed,
                        message: failureMessage(failure, t),
                        actionLabel: t.common.retry,
                        onAction: () => unawaited(_refresh()),
                      ),
                    ),
                  ),
                ),
              ],
              ReadReady(:final value) => [
                SliverToBoxAdapter(child: _body(context, value, unsent)),
              ],
            },
            SliverToBoxAdapter(
              child: SizedBox(
                height: MediaQuery.paddingOf(context).bottom + HSpace.x6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context, TeacherHome home, Unsent unsent) {
    final t = Translations.of(context).teacher.today;
    final today = classesToday(home);
    final now = widget.clock();
    final day = DateTime.tryParse(home.day) ?? now;
    final isToday = home.day == isoDay(now);
    final toTake = registersToTake(home);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TeacherBand(
          home: home,
          onFindStudent: widget.onFindStudent,
          clock: widget.clock,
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
              NeedsYouCard(
                home: home,
                unsent: unsent,
                sittings: _value(context.watch<ReadCubit<MySittings>>().state),
                meetingsWaiting:
                    _value(context.watch<ReadCubit<PtmPage>>().state)?.results
                        .where(awaitsAnswer)
                        .length ??
                    0,
                onMarks: _then(widget.onMarks),
                onMeetings: _then(widget.onMeetings),
                onPendingSheet: widget.onSitting == null
                    ? null
                    : () => unawaited(
                        widget.onSitting!(unsent.marks.first.assessment).then(
                          (_) => _refresh(),
                        ),
                      ),
                onPending: () =>
                    unawaited(_open(unsent.registers.first.session)),
                onRegisters: () => unawaited(_open(toTake.first.id)),
                onHomework: widget.onHomework,
                onQuestions: widget.onQuestions,
              ),
              HSpace.gap4,
              TodayClassesCard(
                title: isToday
                    ? t.classesTitle
                    : t.classesOn(day: DateFormat('EEEE d MMM').format(day)),
                classes: today,
                registers: registersById(home),
                onRegister: (k) => unawaited(_open(k.id)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// [open], then Today read again (what was done there shows here).
  VoidCallback? _then(Future<void> Function()? open) => open == null
      ? null
      : () => unawaited(open().then((_) => mounted ? _refresh() : null));

  static T? _value<T>(ReadState<T> s) => switch (s) {
    ReadReady(:final value) => value,
    _ => null,
  };
}
