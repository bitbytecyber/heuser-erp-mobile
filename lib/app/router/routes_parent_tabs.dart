part of 'routes.dart';

// --- parent tab roots: Today, Attendance, Results, Inbox ----------------------

/// Today (`RoutePaths.parent`): the Ward's day.
class ParentRoute extends GoRouteData with $ParentRoute {
  /// Const.
  const ParentRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => _wardRead(
    context,
    title: Translations.of(context).parent.today.title,
    placeholder: const TodaySkeleton(),
    cached: (r, u) => r.cachedHome(userId: u),
    fetch: (r, u) => r.fetchHome(userId: u),
    page: (context, ward) => ParentTodayPage(
      ward: ward,
      onAttendance: () => const ParentAttendanceRoute().go(context),
      onLeave: () => const ParentLeaveRoute().go(context),
      onMeetings: () => const ParentMeetingsRoute().push<void>(context),
      onWeek: () => const ParentTimetableRoute().push<void>(context),
      onSteps: () => const ParentStepsRoute().push<void>(context),
    ),
  );
}

/// Attendance: standing, subjects, calendar, leave.
class ParentAttendanceRoute extends GoRouteData with $ParentAttendanceRoute {
  /// Const.
  const ParentAttendanceRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final today = DateTime.now();
    final userId = _userId(context);
    return WardScope(
      title: Translations.of(context).parent.attendance.title,
      placeholder: const AttendanceSkeleton(),
      builder: (context, ward) {
        final repo = _wardRepo(ward);
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => ReadCubit<AttendanceOverview>(
                cached: () => repo.cachedOverview(userId: userId),
                fetch: () => repo.fetchOverview(userId: userId),
              )..start().ignore(),
            ),
            BlocProvider(
              create: (_) =>
                  CalendarBloc(repo, userId: userId, today: today)
                    ..add(const CalendarEvent.started()),
            ),
          ],
          child: Builder(
            builder: (context) => ParentAttendancePage(
              ward: ward,
              today: today,
              onSubject: (s) => ParentSubjectRoute(
                course: s.course!,
                name: s.name,
              ).push<void>(context),
              onLeave: () => const ParentLeaveRoute().push<void>(context),
              onAppeals: () => const ParentAppealsRoute().go(context),
            ),
          ),
        );
      },
    );
  }
}

/// Results: coming up, marks, reports (finance lock), and the way to
/// homework, exams, appeals and subject changes.
class ParentResultsRoute extends GoRouteData with $ParentResultsRoute {
  /// Const.
  const ParentResultsRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final t = Translations.of(context);
    final userId = _userId(context);
    return WardScope(
      title: t.parent.records.resultsTitle,
      builder: (context, ward) {
        final repo = _wardRepo(ward);
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) =>
                  ResultsBloc(repo, userId: userId)
                    ..add(const ResultsEvent.started()),
            ),
            BlocProvider(
              create: (_) => StudentPdfCubit(repo, getIt<DocumentOpener>()),
            ),
          ],
          child: Builder(
            builder: (context) => ResultsPage(
              title: t.parent.records.resultsTitle,
              showTranscript: false,
              header: const Padding(
                padding: EdgeInsets.only(bottom: HSpace.x4),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: WardSwitch(),
                ),
              ),
              footer: Padding(
                padding: const EdgeInsets.only(top: HSpace.x4),
                child: StudiesLinks(
                  onHomework: () =>
                      const ParentHomeworkRoute().push<void>(context),
                  onExams: () => const ParentExamsRoute().push<void>(context),
                  onAppeals: () =>
                      const ParentAppealsRoute().push<void>(context),
                  onChanges: () =>
                      const ParentChangesRoute().push<void>(context),
                  onMeetings: () =>
                      const ParentMeetingsRoute().push<void>(context),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Inbox: the shared notifications page (account-wide, not per Ward).
class ParentInboxRoute extends GoRouteData with $ParentInboxRoute {
  /// Const.
  const ParentInboxRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) =>
        NotificationsBloc(getIt<NotificationsRepository>())
          ..add(const NotificationsEvent.started()),
    child: NotificationsPage(
      onOpenLink: (link) => _openParentLink(context, link),
    ),
  );
}

/// Today → the Ward's week.
class ParentTimetableRoute extends GoRouteData with $ParentTimetableRoute {
  /// Const.
  const ParentTimetableRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final t = Translations.of(context);
    return _slide(
      state,
      WardScope(
        title: t.parent.records.timetableRow,
        builder: (context, ward) => BlocProvider(
          create: (_) =>
              TimetableBloc(_wardRepo(ward), userId: userId)
                ..add(const TimetableEvent.started()),
          child: TimetablePage(
            header: BandBackRow(
              title: t.parent.records.weekTitle(name: ward.firstName),
              backLabel: t.parent.records.back,
            ),
          ),
        ),
      ),
    );
  }
}

/// Today → meetings the family is called to.
class ParentMeetingsRoute extends GoRouteData with $ParentMeetingsRoute {
  /// Const.
  const ParentMeetingsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _wardRead(
      context,
      title: Translations.of(context).parent.records.meetingsTitle,
      cached: (r, u) => r.cachedMeetings(userId: u),
      fetch: (r, u) => r.fetchMeetings(userId: u),
      page: (_, _) => const MeetingsPage(),
    ),
  );
}

/// Today → every parent-level step.
class ParentStepsRoute extends GoRouteData with $ParentStepsRoute {
  /// Const.
  const ParentStepsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _wardRead(
      context,
      title: Translations.of(context).parent.records.stepsTitle,
      cached: (r, u) => r.cachedSteps(userId: u),
      fetch: (r, u) => r.fetchSteps(userId: u),
      page: (_, _) => const StepsPage(),
    ),
  );
}
