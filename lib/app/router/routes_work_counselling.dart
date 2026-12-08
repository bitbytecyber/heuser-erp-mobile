part of 'routes.dart';

// --- counselling: for staff holding the counsellor role (any staff portal) ---
//
// From Me → Counselling (only with `counselling.view`). Lists and records
// cover the tab bar; forms are page sheets over the whole app. The pages are
// the counselling feature's, composed here so any portal can use them.

/// My students.
@TypedGoRoute<WorkCounsellingRoute>(
  path: '/work/counselling',
  routes: [
    TypedGoRoute<WorkCounselledStudentRoute>(path: 'student/:id'),
    TypedGoRoute<WorkCounsellingSessionsRoute>(path: 'sessions'),
    TypedGoRoute<WorkCounsellingSessionRoute>(path: 'session/:id'),
    TypedGoRoute<WorkFreezesRoute>(path: 'freezes'),
    TypedGoRoute<WorkRecommendationsRoute>(path: 'recommendations'),
    TypedGoRoute<WorkSharedNotesRoute>(path: 'shared'),
  ],
)
class WorkCounsellingRoute extends GoRouteData with $WorkCounsellingRoute {
  /// Const.
  const WorkCounsellingRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<CounsellingRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<MyStudents>(
              cached: () => repo.cachedStudents(userId: userId),
              fetch: () => repo.fetchStudents(userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => StudentQueryCubit()),
        ],
        child: Builder(
          builder: (context) => MyStudentsPage(
            onOpen: (s) async {
              final read = context.read<ReadCubit<MyStudents>>();
              await WorkCounselledStudentRoute(
                id: s.student,
                name: s.name,
                stdId: s.stdId,
                $extra: s,
              ).push<void>(context);
              await read.refresh();
            },
            onSessions: () =>
                const WorkCounsellingSessionsRoute().push<void>(context),
            onFreezes: () => const WorkFreezesRoute().push<void>(context),
            onRecommendations: () =>
                const WorkRecommendationsRoute().push<void>(context),
            onShared: () => const WorkSharedNotesRoute().push<void>(context),
          ),
        ),
      ),
    );
  }
}

/// One counselled student.
class WorkCounselledStudentRoute extends GoRouteData
    with $WorkCounselledStudentRoute {
  /// Creates the route; [name] and [stdId] are drawn while loading.
  const WorkCounselledStudentRoute({
    required this.id,
    this.name = '',
    this.stdId = '',
    this.$extra,
  });

  /// The student.
  final int id;

  /// The student's name.
  final String name;

  /// The student ID.
  final String stdId;

  /// The row as listed.
  final CounselledStudent? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<CounsellingRepository>();
    final listed = $extra;
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<SessionList>(
              cached: () => repo.cachedHistory(id, userId: userId),
              fetch: () => repo.fetchHistory(id, userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(
            create: (_) {
              final cubit = StudentCaseCubit(
                repo,
                userId: userId,
                student:
                    listed ??
                    CounselledStudent(student: id, name: name, stdId: stdId),
              );
              if (listed == null) {
                repo.cachedStudents(userId: userId).then((m) {
                  final row = m?.students
                      .where((s) => s.student == id)
                      .firstOrNull;
                  if (row != null && !cubit.isClosed) cubit.seed(row);
                }).ignore();
              }
              return cubit;
            },
          ),
        ],
        child: Builder(
          builder: (context) {
            final history = context.read<ReadCubit<SessionList>>();
            Future<void> form(String mode) async {
              final made = await WorkSessionFormRoute(
                student: id,
                name: name,
                mode: mode,
              ).push<CounsellingSession>(context);
              if (made != null) await history.refresh();
            }

            return StudentCounsellingPage(
              canAct: _abilities(context).has('counselling.log'),
              onLog: () => form('log'),
              onPropose: () => form('propose'),
              onFreeze: () => WorkFreezeRoute(
                student: id,
                name: name,
              ).push<FreezeMark>(context),
              onRecommend: () => WorkRecommendRoute(
                student: id,
                name: name,
              ).push<Recommendation>(context),
              onOpenSession: (s) async {
                await WorkCounsellingSessionRoute(
                  id: s.id,
                  $extra: s,
                ).push<void>(context);
                await history.refresh();
              },
            );
          },
        ),
      ),
    );
  }
}

/// My sessions.
class WorkCounsellingSessionsRoute extends GoRouteData
    with $WorkCounsellingSessionsRoute {
  /// Const.
  const WorkCounsellingSessionsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<CounsellingRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<SessionList>(
          cached: () => repo.cachedMine(userId: userId),
          fetch: () => repo.fetchMine(userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => MySessionsPage(
            onOpen: (s) async {
              final read = context.read<ReadCubit<SessionList>>();
              await WorkCounsellingSessionRoute(
                id: s.id,
                $extra: s,
              ).push<void>(context);
              await read.refresh();
            },
          ),
        ),
      ),
    );
  }
}

/// One session.
class WorkCounsellingSessionRoute extends GoRouteData
    with $WorkCounsellingSessionRoute {
  /// Creates the route for session [id].
  const WorkCounsellingSessionRoute({required this.id, this.$extra});

  /// The session.
  final int id;

  /// The session as listed.
  final CounsellingSession? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<CounsellingRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<CounsellingSession>(
              cached: () => repo.cachedSession(id, userId: userId),
              fetch: () => repo.fetchSession(id, userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => SessionActions(repo)),
        ],
        child: Builder(
          builder: (context) => SessionPage(
            summary: $extra ?? CounsellingSession(id: id),
            onHold: (s) => WorkSessionFormRoute(
              student: s.student,
              name: s.studentName,
              mode: 'hold',
              session: s.id,
              kind: s.kind,
            ).push<CounsellingSession>(context),
            onCommit: (s) =>
                WorkCommitmentRoute(session: s.id)
                    .push<CounsellingSession>(context),
            onShare: (s) =>
                WorkShareNoteRoute(session: s.id)
                    .push<CounsellingSession>(context),
          ),
        ),
      ),
    );
  }
}
