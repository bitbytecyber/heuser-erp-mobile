part of 'routes.dart';

// --- the student's record: overview, appeals, subject changes ----------------
// Reached from Me, and (overview, appeals) from Today under a Restriction and
// from Attendance's conduct card; each branch has its own copy so a push
// never jumps tabs.

int _uid(BuildContext context) =>
    context.read<AuthBloc>().state.userOrNull?.id ?? 0;

/// The overview with its bloc.
Widget _overviewScreen(
  BuildContext context, {
  required ValueChanged<OverviewSubject> onSubject,
  required VoidCallback onAppeals,
  VoidCallback? onChanges,
  Future<ProfileContact?> Function(ProfileContact contact)? onEditContact,
}) => BlocProvider(
  create: (_) =>
      OverviewBloc(getIt<OverviewRepository>(), userId: _uid(context))
        ..add(const OverviewEvent.started()),
  child: OverviewPage(
    onSubject: onSubject,
    onChanges: onChanges,
    onAppeals: onAppeals,
    onEditContact: onEditContact,
  ),
);

/// Appeals with its bloc.
Widget _appealsScreen(BuildContext context, {VoidCallback? onOverview}) =>
    BlocProvider(
      create: (_) => AppealsBloc(
        getIt<AppealsRepository>(),
        getIt<StudentRepository>(),
        userId: _uid(context),
      )..add(const AppealsEvent.started()),
      child: AppealsPage(onOverview: onOverview),
    );

/// The subject attendance page for [course], with its bloc.
Widget _subjectScreen(
  BuildContext context, {
  required int course,
  required String name,
  required VoidCallback onLeave,
}) => BlocProvider(
  create: (_) => SubjectAttendanceBloc(
    getIt<AttendanceRepository>(),
    userId: _uid(context),
    course: course,
    restrictionAfter: (f) =>
        restrictionBehind(f, getIt<StudentRepository>(), userId: _uid(context)),
  )..add(const SubjectAttendanceEvent.started()),
  child: SubjectAttendancePage(name: name, onLeave: onLeave),
);

/// Me → Overview.
class StudentOverviewRoute extends GoRouteData with $StudentOverviewRoute {
  /// Const.
  const StudentOverviewRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    Builder(
      builder: (context) => _overviewScreen(
        context,
        onSubject: (s) => StudentOverviewSubjectRoute(
          course: s.course,
          name: s.name,
        ).push<void>(context),
        onChanges: () => const StudentChangesRoute().push<void>(context),
        onAppeals: () => const StudentAppealsRoute().push<void>(context),
        onEditContact: (c) =>
            StudentProfileEditRoute($extra: c).push<ProfileContact>(context),
      ),
    ),
  );
}

/// Me → Overview → a subject's attendance.
class StudentOverviewSubjectRoute extends GoRouteData
    with $StudentOverviewSubjectRoute {
  /// Creates the route.
  const StudentOverviewSubjectRoute({required this.course, this.name = ''});

  /// The course id.
  final int course;

  /// The subject's name.
  final String name;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    Builder(
      builder: (context) => _subjectScreen(
        context,
        course: course,
        name: name,
        onLeave: () => const StudentLeaveRoute().push<void>(context),
      ),
    ),
  );
}

/// Me → Appeals.
class StudentAppealsRoute extends GoRouteData with $StudentAppealsRoute {
  /// Const.
  const StudentAppealsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    Builder(
      builder: (context) => _appealsScreen(
        context,
        onOverview: () => const StudentOverviewRoute().push<void>(context),
      ),
    ),
  );
}

/// Me → Subject changes.
class StudentChangesRoute extends GoRouteData with $StudentChangesRoute {
  /// Const.
  const StudentChangesRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => ChangesBloc(
        getIt<SubjectChangeRepository>(),
        getIt<StudentRepository>(),
        userId: _uid(context),
      )..add(const ChangesEvent.started()),
      child: Builder(
        builder: (context) => ChangesPage(
          onNew: (options) =>
              StudentChangeFormRoute($extra: options)
                  .push<ChangeRequestRow>(context),
        ),
      ),
    ),
  );
}

/// "New request", a page sheet over the whole app.
class StudentChangeFormRoute extends GoRouteData with $StudentChangeFormRoute {
  /// Creates the route with the options from the Subject changes page.
  const StudentChangeFormRoute({required this.$extra});

  /// What can be asked for.
  final ChangeOptions $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    BlocProvider(
      create: (_) => ChangeFormCubit(getIt<SubjectChangeRepository>()),
      child: ChangeFormPage(options: $extra),
    ),
  );
}

/// Today → Overview (under a Restriction).
class StudentTodayOverviewRoute extends GoRouteData
    with $StudentTodayOverviewRoute {
  /// Const.
  const StudentTodayOverviewRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    Builder(
      builder: (context) => _overviewScreen(
        context,
        onSubject: (s) => StudentSubjectAttendanceRoute(
          course: s.course,
          name: s.name,
        ).push<void>(context),
        onAppeals: () => const StudentTodayAppealsRoute().push<void>(context),
      ),
    ),
  );
}

/// Today → Appeals (under a suspension, or from Attendance's conduct card).
class StudentTodayAppealsRoute extends GoRouteData
    with $StudentTodayAppealsRoute {
  /// Const.
  const StudentTodayAppealsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    Builder(
      builder: (context) => _appealsScreen(
        context,
        onOverview: () => const StudentTodayOverviewRoute().push<void>(context),
      ),
    ),
  );
}
