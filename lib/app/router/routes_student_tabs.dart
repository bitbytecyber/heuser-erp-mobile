part of 'routes.dart';

// --- student tab roots: Today, Timetable, Results, Inbox ---------------------

/// Today: the scoreboard (`RoutePaths.student`).
class StudentRoute extends GoRouteData with $StudentRoute {
  /// Const.
  const StudentRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final userId = context.read<AuthBloc>().state.userOrNull?.id ?? 0;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              StudentHomeBloc(getIt<StudentRepository>(), userId: userId)
                ..add(const StudentHomeEvent.started()),
        ),
        BlocProvider(
          create: (_) => HomeworkBloc(
            getIt<HomeworkRepository>(),
            getIt<StudentRepository>(),
            userId: userId,
          )..add(const HomeworkEvent.started()),
        ),
        BlocProvider(
          create: (_) => AppealsBloc(
            getIt<AppealsRepository>(),
            getIt<StudentRepository>(),
            userId: userId,
          )..add(const AppealsEvent.started()),
        ),
      ],
      child: Builder(
        builder: (context) => StudentTodayPage(
          onAttendance: () =>
              const StudentAttendanceRoute().push<void>(context),
          onOverview: () =>
              const StudentTodayOverviewRoute().push<void>(context),
          onAppeals: () => const StudentTodayAppealsRoute().push<void>(context),
          onRefresh: () {
            context.read<HomeworkBloc>().add(const HomeworkEvent.refreshed());
            context.read<AppealsBloc>().add(const AppealsEvent.refreshed());
          },
          appealReminder: AppealReminderCard(
            onAppeals: () =>
                const StudentTodayAppealsRoute().push<void>(context),
          ),
          homework: TodayHomeworkCard(
            onAll: () => const StudentHomeworkRoute().push<void>(context),
            onOpen: (i) => StudentHomeworkDetailRoute(
              id: i.id,
              title: i.title,
            ).push<void>(context),
          ),
        ),
      ),
    );
  }
}

/// Timetable: the week, a day at a time.
class StudentTimetableRoute extends GoRouteData with $StudentTimetableRoute {
  /// Const.
  const StudentTimetableRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) {
      final repo = getIt<StudentRepository>();
      final userId = context.read<AuthBloc>().state.userOrNull?.id ?? 0;
      return TimetableBloc(
        repo,
        userId: userId,
        restrictionAfter: (f) => restrictionBehind(f, repo, userId: userId),
      )..add(const TimetableEvent.started());
    },
    child: const TimetablePage(),
  );
}

/// Results: coming up, marks, reports and the transcript.
class StudentResultsRoute extends GoRouteData with $StudentResultsRoute {
  /// Const.
  const StudentResultsRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) {
          final repo = getIt<StudentRepository>();
          final userId = context.read<AuthBloc>().state.userOrNull?.id ?? 0;
          return ResultsBloc(
            repo,
            userId: userId,
            restrictionAfter: (f) => restrictionBehind(f, repo, userId: userId),
          )..add(const ResultsEvent.started());
        },
      ),
      BlocProvider(
        create: (_) => StudentPdfCubit(
          getIt<StudentRepository>(),
          getIt<DocumentOpener>(),
        ),
      ),
    ],
    child: const ResultsPage(),
  );
}

/// Inbox: the shared notifications page.
class StudentInboxRoute extends GoRouteData with $StudentInboxRoute {
  /// Const.
  const StudentInboxRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) =>
        NotificationsBloc(getIt<NotificationsRepository>())
          ..add(const NotificationsEvent.started()),
    child: NotificationsPage(
      onOpenLink: (link) => _openStudentLink(context, link),
    ),
  );
}
