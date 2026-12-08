part of 'routes.dart';

// --- student attendance (pushed from Today) --------------------------------------

/// Attendance: standing, gate today, subjects, CRP, calendar, lates.
class StudentAttendanceRoute extends GoRouteData with $StudentAttendanceRoute {
  /// Const.
  const StudentAttendanceRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = context.read<AuthBloc>().state.userOrNull?.id ?? 0;
    final today = DateTime.now();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AttendanceBloc(
              getIt<AttendanceRepository>(),
              getIt<StudentRepository>(),
              getIt<CrpRepository>(),
              userId: userId,
            )..add(const AttendanceEvent.started()),
          ),
          BlocProvider(
            create: (_) => StudentPdfCubit(
              getIt<StudentRepository>(),
              getIt<DocumentOpener>(),
            ),
          ),
          BlocProvider(
            create: (_) => CalendarBloc(
              getIt<AttendanceRepository>(),
              userId: userId,
              today: today,
            )..add(const CalendarEvent.started()),
          ),
        ],
        child: Builder(
          builder: (context) => AttendancePage(
            today: today,
            onSubject: (s) => StudentSubjectAttendanceRoute(
              course: s.course!,
              name: s.name,
            ).push<void>(context),
            onLeave: () =>
                const StudentAttendanceLeaveRoute().push<void>(context),
            onAppeals: () =>
                const StudentTodayAppealsRoute().push<void>(context),
          ),
        ),
      ),
    );
  }
}

/// One subject's attendance year.
class StudentSubjectAttendanceRoute extends GoRouteData
    with $StudentSubjectAttendanceRoute {
  /// Creates the route; [name] titles the page until the figures load.
  const StudentSubjectAttendanceRoute({required this.course, this.name = ''});

  /// The course id.
  final int course;

  /// The subject's name.
  final String name;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) {
        final userId = context.read<AuthBloc>().state.userOrNull?.id ?? 0;
        return SubjectAttendanceBloc(
          getIt<AttendanceRepository>(),
          userId: userId,
          course: course,
          restrictionAfter: (f) =>
              restrictionBehind(f, getIt<StudentRepository>(), userId: userId),
        )..add(const SubjectAttendanceEvent.started());
      },
      child: Builder(
        builder: (context) => SubjectAttendancePage(
          name: name,
          onLeave: () =>
              const StudentAttendanceLeaveRoute().push<void>(context),
        ),
      ),
    ),
  );
}

/// Leave, reached from Attendance (the same page as Me → Leave).
class StudentAttendanceLeaveRoute extends GoRouteData
    with $StudentAttendanceLeaveRoute {
  /// Const.
  const StudentAttendanceLeaveRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _leaveScreen(
      context,
      (context) =>
          const StudentAttendanceLeaveFormRoute().push<LeaveRow>(context),
    ),
  );
}

/// "Ask for leave" from Attendance, a page sheet over the whole app.
class StudentAttendanceLeaveFormRoute extends GoRouteData
    with $StudentAttendanceLeaveFormRoute {
  /// Const.
  const StudentAttendanceLeaveFormRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _sheet(state, _leaveForm());
}
