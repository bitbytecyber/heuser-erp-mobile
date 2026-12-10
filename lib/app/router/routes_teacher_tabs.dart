part of 'routes.dart';

// --- teacher tab roots: Today, Classes, Homework, Inbox -----------------------

/// Today (`RoutePaths.teacher`): now and next, what needs the teacher, the
/// day's classes and their registers.
class TeacherRoute extends GoRouteData with $TeacherRoute {
  /// Const.
  const TeacherRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<TeachingRepository>();
    final marks = getIt<MarksRepository>();
    final meetings = getIt<MeetingsRepository>();
    final meetingsOn = _abilities(context).has('ptmrequest.view');
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ReadCubit<TeacherHome>(
            cached: () => repo.cachedHome(userId: userId),
            fetch: () => repo.fetchHome(userId: userId, today: DateTime.now()),
          )..start().ignore(),
        ),
        BlocProvider(
          create: (_) => ReadCubit<MySittings>(
            cached: () => marks.cachedSittings(userId: userId),
            fetch: () => marks.fetchSittings(userId: userId),
          )..start().ignore(),
        ),
        BlocProvider(
          // Requests waiting for an answer, while the module is on for this
          // account; otherwise an empty page that never asks the server.
          create: (_) => ReadCubit<PtmPage>(
            cached: () => meetingsOn
                ? meetings.cachedRequests(userId: userId)
                : Future.value(const PtmPage()),
            fetch: () => meetingsOn
                ? meetings.fetchRequests(userId: userId)
                : Future.value(ok(const PtmPage())),
          )..start().ignore(),
        ),
      ],
      child: Builder(
        builder: (context) => TeacherTodayPage(
          onRegister: (id) =>
              TeacherRegisterRoute(session: id).push<void>(context),
          onHomework: () => const TeacherHomeworkRoute().go(context),
          onQuestions: () => const TeacherQueriesRoute().go(context),
          onFindStudent: () => const TeacherStudentsRoute().push<void>(context),
          onMarks: () => const TeacherMarksRoute().push<void>(context),
          onSitting: (id) => TeacherSittingRoute(id: id).push<void>(context),
          onMeetings: meetingsOn
              ? () => const TeacherMeetingsRoute().push<void>(context)
              : null,
        ),
      ),
    );
  }
}

/// Classes: the teacher's week on the shared timetable.
class TeacherClassesRoute extends GoRouteData with $TeacherClassesRoute {
  /// Const.
  const TeacherClassesRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final t = Translations.of(context).teacher.classes;
    return BlocProvider(
      create: (_) =>
          TimetableBloc(getIt<TeachingRepository>(), userId: _userId(context))
            ..add(const TimetableEvent.started()),
      child: Builder(
        builder: (context) => TimetablePage(
          // A class that has started its day opens its register.
          onClass: (k) {
            final id = k.sessionId;
            final day = DateTime.tryParse(k.date);
            if (id == null || k.cancelled || day == null) return null;
            if (day.isAfter(DateTime.now())) return null;
            return () => TeacherRegisterRoute(session: id).push<void>(context);
          },
          header: _ClassesHeader(
            title: t.title,
            searchLabel: t.findStudent,
            onSearch: () => const TeacherStudentsRoute().push<void>(context),
            marksLabel: t.marks,
            onMarks: () => const TeacherMarksRoute().push<void>(context),
          ),
        ),
      ),
    );
  }
}

/// The Classes band's title with the student search.
class _ClassesHeader extends StatelessWidget {
  const _ClassesHeader({
    required this.title,
    required this.searchLabel,
    required this.onSearch,
    required this.marksLabel,
    required this.onMarks,
  });

  final String title;
  final String searchLabel;
  final VoidCallback onSearch;
  final String marksLabel;
  final VoidCallback onMarks;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: HText(
              title,
              style: HTextStyle.titleMd,
              color: c.onBrandFill,
            ),
          ),
        ),
        HPressable(
          onPressed: onMarks,
          semanticsLabel: marksLabel,
          excludeChildSemantics: true,
          builder: (context, _) => Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HSpace.x3,
              vertical: HSpace.x2,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                HIcon(HIcons.edit, size: HIconSize.sm, color: c.onBrandFill),
                HSpace.hgap1,
                HText(
                  marksLabel,
                  style: HTextStyle.labelLg,
                  color: c.onBrandFill,
                ),
              ],
            ),
          ),
        ),
        HPressable(
          onPressed: onSearch,
          semanticsLabel: searchLabel,
          excludeChildSemantics: true,
          builder: (context, _) => SizedBox.square(
            dimension: HSpace.x10,
            child: Align(
              alignment: Alignment.centerRight,
              child: HIcon(HIcons.search, color: c.onBrandFill),
            ),
          ),
        ),
      ],
    );
  }
}

/// Homework: questions, what waits to be marked, every piece set.
class TeacherHomeworkRoute extends GoRouteData with $TeacherHomeworkRoute {
  /// Const.
  const TeacherHomeworkRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<TeacherHomeworkRepository>();
    return BlocProvider(
      create: (_) => ReadCubit<HomeworkBoard>(
        cached: () => repo.cachedBoard(userId: userId),
        fetch: () => repo.fetchBoard(userId: userId),
      )..start().ignore(),
      child: Builder(
        builder: (context) => HomeworkListPage(
          onOpen: (h) => TeacherHomeworkDetailRoute(
            id: h.id,
            title: h.title,
          ).push<void>(context),
          onQuestions: () => const TeacherQueriesRoute().push<void>(context),
          onSet: () async {
            final read = context.read<ReadCubit<HomeworkBoard>>();
            final made = await const TeacherNewHomeworkRoute()
                .push<TeacherHomework>(context);
            if (made != null) await read.refresh();
          },
        ),
      ),
    );
  }
}

/// Inbox: the shared notifications page.
class TeacherInboxRoute extends GoRouteData with $TeacherInboxRoute {
  /// Const.
  const TeacherInboxRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) =>
        NotificationsBloc(getIt<NotificationsRepository>())
          ..add(const NotificationsEvent.started()),
    child: NotificationsPage(
      onOpenLink: (link) => _openTeacherLink(context, link),
    ),
  );
}
