part of 'routes.dart';

// --- parent: a subject, leave & absences, and the Results sub-pages -----------

/// Attendance → one subject's year.
class ParentSubjectRoute extends GoRouteData with $ParentSubjectRoute {
  /// Creates the route; [name] titles the page until the figures load.
  const ParentSubjectRoute({required this.course, this.name = ''});

  /// The course id.
  final int course;

  /// The subject's name.
  final String name;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    return _slide(
      state,
      WardScope(
        title: name,
        builder: (context, ward) => BlocProvider(
          create: (_) => SubjectAttendanceBloc(
            _wardRepo(ward),
            userId: userId,
            course: course,
          )..add(const SubjectAttendanceEvent.started()),
          child: Builder(
            builder: (context) => SubjectAttendancePage(
              name: name,
              linesFor: parentSubjectLines(ward.firstName),
              onLeave: () => const ParentLeaveRoute().push<void>(context),
            ),
          ),
        ),
      ),
    );
  }
}

/// Attendance → Leave & absences: the Ward's requests and uninformed
/// absences; ask, withdraw, send documents (while the Ward is still here).
class ParentLeaveRoute extends GoRouteData with $ParentLeaveRoute {
  /// Const.
  const ParentLeaveRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final t = Translations.of(context);
    return _slide(
      state,
      WardScope(
        title: t.parent.leave.title,
        builder: (context, ward) {
          final repo = _wardRepo(ward);
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) =>
                    LeaveBloc(repo, userId: userId)
                      ..add(const LeaveEvent.started()),
              ),
              BlocProvider(
                create: (_) =>
                    AbsenceDocumentsCubit(repo, getIt<FilePickService>()),
              ),
            ],
            child: ParentLeaveView(
              ward: ward,
              onAsk: (context) =>
                  const ParentLeaveFormRoute().push<LeaveRow>(context),
            ),
          );
        },
      ),
    );
  }
}

/// "Ask for leave" for the Ward, a page sheet over the whole app.
class ParentLeaveFormRoute extends GoRouteData with $ParentLeaveFormRoute {
  /// Const.
  const ParentLeaveFormRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final t = Translations.of(context);
    return _sheet(
      state,
      WardScope(
        title: t.student.leave.formTitle,
        builder: (context, ward) => BlocProvider(
          create: (_) =>
              LeaveFormCubit(_wardRepo(ward), getIt<FilePickService>()),
          child: LeaveFormPage(
            now: DateTime.now(),
            reasonHint: t.parent.leave.reasonHint(name: ward.firstName),
          ),
        ),
      ),
    );
  }
}

/// Results → homework.
class ParentHomeworkRoute extends GoRouteData with $ParentHomeworkRoute {
  /// Const.
  const ParentHomeworkRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _wardRead(
      context,
      title: Translations.of(context).parent.records.homeworkTitle,
      cached: (r, u) => r.cachedHomework(userId: u),
      fetch: (r, u) => r.fetchHomework(userId: u),
      page: (_, _) => const ParentHomeworkPage(),
    ),
  );
}

/// Results → exam timetable.
class ParentExamsRoute extends GoRouteData with $ParentExamsRoute {
  /// Const.
  const ParentExamsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _wardRead(
      context,
      title: Translations.of(context).parent.records.examsTitle,
      cached: (r, u) => r.cachedExams(userId: u),
      fetch: (r, u) => r.fetchExams(userId: u),
      page: (_, _) => const ParentExamsPage(),
    ),
  );
}

/// Results → appeals (read-only).
class ParentAppealsRoute extends GoRouteData with $ParentAppealsRoute {
  /// Const.
  const ParentAppealsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _wardRead(
      context,
      title: Translations.of(context).parent.records.appealsTitle,
      cached: (r, u) => r.cachedAppeals(userId: u),
      fetch: (r, u) => r.fetchAppeals(userId: u),
      page: (_, _) => const ParentAppealsPage(),
    ),
  );
}

/// Results → subject changes (read-only).
class ParentChangesRoute extends GoRouteData with $ParentChangesRoute {
  /// Const.
  const ParentChangesRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _wardRead(
      context,
      title: Translations.of(context).parent.records.changesTitle,
      cached: (r, u) => r.cachedChanges(userId: u),
      fetch: (r, u) => r.fetchChanges(userId: u),
      page: (_, _) => const ParentChangesPage(),
    ),
  );
}
