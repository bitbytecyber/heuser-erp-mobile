part of 'routes.dart';

// --- teacher work: the register, homework, questions, students ----------------

/// A class's register, over the tab bar (a full-height page with its own
/// Send bar).
@TypedGoRoute<TeacherRegisterRoute>(path: '/teacher/register/:session')
class TeacherRegisterRoute extends GoRouteData with $TeacherRegisterRoute {
  /// Creates the route for class [session].
  const TeacherRegisterRoute({required this.session});

  /// The class session.
  final int session;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => RegisterBloc(
        getIt<RegisterRepository>(),
        session: session,
        userId: _userId(context),
        online: _online(),
      )..add(const RegisterEvent.started()),
      child: const RegisterPage(),
    ),
  );
}

/// Find a student, over the tab bar.
@TypedGoRoute<TeacherStudentsRoute>(
  path: '/teacher/students',
  routes: [TypedGoRoute<TeacherStudentRoute>(path: ':id')],
)
class TeacherStudentsRoute extends GoRouteData with $TeacherStudentsRoute {
  /// Const.
  const TeacherStudentsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => StudentSearchBloc(
        getIt<TeacherStudentsRepository>(),
        userId: _userId(context),
      )..add(const StudentSearchEvent.started()),
      child: Builder(
        builder: (context) => StudentsPage(
          onOpen: (s) => TeacherStudentRoute(
            id: s.student,
            name: s.fullName,
            program: s.program,
          ).push<void>(context),
        ),
      ),
    ),
  );
}

/// A student in the teacher's view.
class TeacherStudentRoute extends GoRouteData with $TeacherStudentRoute {
  /// Creates the route; [name] and [program] are the search's, drawn while
  /// loading (plain values: a route's extra does not survive Android
  /// recreating the activity).
  const TeacherStudentRoute({
    required this.id,
    this.name = '',
    this.program = '',
  });

  /// The student.
  final int id;

  /// The student's name.
  final String name;

  /// The programme code.
  final String program;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<TeacherStudentsRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<StudentBrief>(
          cached: () => repo.cachedStudent(id, userId: userId),
          fetch: () => repo.fetchStudent(id, userId: userId),
        )..start().ignore(),
        child: StudentPage(
          hit: StudentHit(student: id, fullName: name, program: program),
        ),
      ),
    );
  }
}

/// "Set homework", a page sheet over the whole app, over the board as cached
/// (its classes and types). Closes with the new homework.
@TypedGoRoute<TeacherNewHomeworkRoute>(path: '/teacher/homework-new')
class TeacherNewHomeworkRoute extends GoRouteData
    with $TeacherNewHomeworkRoute {
  /// Const.
  const TeacherNewHomeworkRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<TeacherHomeworkRepository>();
    return _sheet(
      state,
      BlocProvider(
        create: (_) => ReadCubit<HomeworkBoard>(
          cached: () => repo.cachedBoard(userId: userId),
          fetch: () => repo.fetchBoard(userId: userId),
        )..start().ignore(),
        child: BlocBuilder<ReadCubit<HomeworkBoard>, ReadState<HomeworkBoard>>(
          buildWhen: (a, b) => a is! ReadReady<HomeworkBoard>,
          builder: (context, s) {
            final board = switch (s) {
              ReadReady(:final value) => value,
              _ => const HomeworkBoard(),
            };
            final mine = [
              for (final g in board.groups)
                if (g.canSet) g,
            ];
            return BlocProvider(
              key: ValueKey(s is ReadReady<HomeworkBoard>),
              create: (_) => HomeworkFormCubit(
                repo,
                getIt<FilePickService>(),
                group: mine.length == 1 ? mine.single.id : null,
              ),
              child: HomeworkFormPage(groups: mine, types: board.types),
            );
          },
        ),
      ),
    );
  }
}

/// One piece of homework and its hand-ins.
class TeacherHomeworkDetailRoute extends GoRouteData
    with $TeacherHomeworkDetailRoute {
  /// Creates the route; [title] is the list's, drawn while loading.
  const TeacherHomeworkDetailRoute({required this.id, this.title = ''});

  /// The homework.
  final String id;

  /// The homework's title.
  final String title;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<TeacherHomeworkRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<HomeworkDetail>(
          cached: () => repo.cachedDetail(id, userId: userId),
          fetch: () => repo.fetchDetail(id, userId: userId),
        )..start().ignore(),
        child: TeacherHomeworkDetailPage(
          summary: TeacherHomework(id: id, group: 0, title: title),
          newGrade: () => GradeCubit(repo),
        ),
      ),
    );
  }
}

/// Questions about the teacher's homework.
class TeacherQueriesRoute extends GoRouteData with $TeacherQueriesRoute {
  /// Const.
  const TeacherQueriesRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<TeacherHomeworkRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<QuestionPage>(
          cached: () => repo.cachedQuestions(userId: userId),
          fetch: () => repo.fetchQuestions(userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => QueriesPage(
            onOpen: (q) async {
              final read = context.read<ReadCubit<QuestionPage>>();
              await TeacherQueryRoute(id: q.id).push<void>(context);
              await read.refresh();
            },
          ),
        ),
      ),
    );
  }
}

/// One question's thread.
class TeacherQueryRoute extends GoRouteData with $TeacherQueryRoute {
  /// Creates the route.
  const TeacherQueryRoute({required this.id});

  /// The question.
  final String id;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) =>
          QueryThreadCubit(getIt<TeacherHomeworkRepository>(), id)
            ..start().ignore(),
      child: const QueryThreadPage(),
    ),
  );
}
