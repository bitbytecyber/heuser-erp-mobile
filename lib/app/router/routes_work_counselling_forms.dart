part of 'routes.dart';

// --- counselling forms: page sheets over the whole app ----------------------

/// "Log a session", "Propose a session" or "Mark held" ([mode] `log`,
/// `propose`, `hold`). Closes with the session.
@TypedGoRoute<WorkSessionFormRoute>(path: '/work/counselling-session')
class WorkSessionFormRoute extends GoRouteData with $WorkSessionFormRoute {
  /// Creates the route.
  const WorkSessionFormRoute({
    required this.student,
    this.name = '',
    this.mode = 'log',
    this.session,
    this.kind = 'academic',
  });

  /// The student.
  final int student;

  /// The student's name.
  final String name;

  /// `log`, `propose` or `hold`.
  final String mode;

  /// The proposed session being marked held.
  final int? session;

  /// That session's type (a Wellness one keeps no notes).
  final String kind;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final m = SessionMode.values.firstWhere(
      (x) => x.name == mode,
      orElse: () => SessionMode.log,
    );
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _sheet(
      state,
      BlocProvider(
        create: (_) => SessionFormCubit(
          getIt<CounsellingRepository>(),
          userId: _userId(context),
          session: session,
          initial: SessionDraft(
            mode: m,
            student: student,
            studentLabel: name,
            kind: kind,
            heldOn: m == SessionMode.propose ? null : today,
          ),
        ),
        child: const SessionFormPage(),
      ),
    );
  }
}

/// "Add a commitment". Closes with the session.
@TypedGoRoute<WorkCommitmentRoute>(path: '/work/counselling-commitment')
class WorkCommitmentRoute extends GoRouteData with $WorkCommitmentRoute {
  /// Creates the route for held session [session].
  const WorkCommitmentRoute({required this.session});

  /// The session.
  final int session;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    BlocProvider(
      create: (_) =>
          CommitmentFormCubit(getIt<CounsellingRepository>(), session: session),
      child: const CommitmentFormPage(),
    ),
  );
}

/// "Freeze the portal". Closes with the freeze.
@TypedGoRoute<WorkFreezeRoute>(path: '/work/counselling-freeze')
class WorkFreezeRoute extends GoRouteData with $WorkFreezeRoute {
  /// Creates the route for [student].
  const WorkFreezeRoute({required this.student, this.name = ''});

  /// The student.
  final int student;

  /// The student's name.
  final String name;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    BlocProvider(
      create: (_) => FreezeFormCubit(
        getIt<CounsellingRepository>(),
        student: student,
        userId: _userId(context),
      ),
      child: FreezeFormPage(name: name),
    ),
  );
}

/// "Recommend to the Head of Academics". Closes with the recommendation.
@TypedGoRoute<WorkRecommendRoute>(path: '/work/counselling-recommend')
class WorkRecommendRoute extends GoRouteData with $WorkRecommendRoute {
  /// Creates the route for [student].
  const WorkRecommendRoute({required this.student, this.name = ''});

  /// The student.
  final int student;

  /// The student's name.
  final String name;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    BlocProvider(
      create: (_) => RecommendFormCubit(
        getIt<CounsellingRepository>(),
        student: student,
        userId: _userId(context),
      ),
      child: RecommendFormPage(name: name),
    ),
  );
}

/// "Share the private note". Closes with the session.
@TypedGoRoute<WorkShareNoteRoute>(path: '/work/counselling-share')
class WorkShareNoteRoute extends GoRouteData with $WorkShareNoteRoute {
  /// Creates the route for session [session].
  const WorkShareNoteRoute({required this.session});

  /// The session.
  final int session;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<CounsellingRepository>();
    final userId = _userId(context);
    return _sheet(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<ShareOptions>(
              cached: () async => null,
              fetch: () => repo.shareOptions(userId: userId),
            )..start().ignore(),
          ),
          BlocProvider<ShareFormCubit>(
            create: (_) => ShareFormCubit(
              initial: (
                departments: const <int>{},
                users: const <int>{},
                query: '',
              ),
              isValid: (d) => d.departments.isNotEmpty || d.users.isNotEmpty,
              send: (d) => repo.share(
                session,
                departments: d.departments.toList(),
                users: d.users.toList(),
              ),
            ),
          ),
        ],
        child: const ShareSheetPage(),
      ),
    );
  }
}
