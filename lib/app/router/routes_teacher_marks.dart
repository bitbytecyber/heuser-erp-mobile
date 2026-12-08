part of 'routes.dart';

// --- teacher marks: assessments, a sitting's sheet, declaring a quiz --------
//
// Marks open from Classes (the band's Marks action), Me → Teaching work and
// Today's "Marks to enter"; the sheet covers the tab bar like the register.

/// The signed-in account's capabilities.
Abilities _abilities(BuildContext context) =>
    switch (context.read<AuthBloc>().state) {
      AuthAuthenticated(:final abilities) => abilities,
      _ => Abilities.none,
    };

/// The tests and quizzes of the teacher's sections.
@TypedGoRoute<TeacherMarksRoute>(
  path: '/teacher/marks',
  routes: [TypedGoRoute<TeacherSittingRoute>(path: ':id')],
)
class TeacherMarksRoute extends GoRouteData with $TeacherMarksRoute {
  /// Const.
  const TeacherMarksRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<MarksRepository>();
    final declare = _abilities(context).has('assess_quiz.declare');
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<MySittings>(
          cached: () => repo.cachedSittings(userId: userId),
          fetch: () => repo.fetchSittings(userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => MarksListPage(
            onOpen: (s) async {
              final read = context.read<ReadCubit<MySittings>>();
              await TeacherSittingRoute(id: s.id).push<void>(context);
              await read.refresh();
            },
            onDeclare: !declare
                ? null
                : () async {
                    final read = context.read<ReadCubit<MySittings>>();
                    final id = await const TeacherQuizRoute().push<int>(
                      context,
                    );
                    if (id != null) await read.refresh();
                  },
          ),
        ),
      ),
    );
  }
}

/// One sitting's marks sheet.
class TeacherSittingRoute extends GoRouteData with $TeacherSittingRoute {
  /// Creates the route for sitting [id].
  const TeacherSittingRoute({required this.id});

  /// The sitting.
  final int id;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => SittingBloc(
        getIt<MarksRepository>(),
        sitting: id,
        userId: _userId(context),
        online: _online(),
      )..add(const SittingEvent.started()),
      child: const SittingPage(),
    ),
  );
}

/// "Declare a quiz", a page sheet over the whole app. Closes with the new
/// sitting's id.
@TypedGoRoute<TeacherQuizRoute>(path: '/teacher/quiz-new')
class TeacherQuizRoute extends GoRouteData with $TeacherQuizRoute {
  /// Const.
  const TeacherQuizRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<MarksRepository>();
    return _sheet(
      state,
      BlocProvider(
        create: (_) => ReadCubit<QuizOptions>(
          cached: () => repo.cachedQuizOptions(userId: userId),
          fetch: () => repo.fetchQuizOptions(userId: userId),
        )..start().ignore(),
        child: BlocBuilder<ReadCubit<QuizOptions>, ReadState<QuizOptions>>(
          buildWhen: (a, b) => a is! ReadReady<QuizOptions>,
          builder: (context, s) {
            final options = switch (s) {
              ReadReady(:final value) => value,
              _ => null,
            };
            return BlocProvider(
              key: ValueKey(s is ReadReady<QuizOptions>),
              create: (_) => DraftFormCubit<QuizDraft, int>(
                initial: QuizDraft(instrument: options?.quiz?.code ?? 'QUIZ'),
                isValid: (d) => d.problems(DateTime.now()).isEmpty,
                send: repo.declareQuiz,
              ),
              child: QuizFormPage(options: options),
            );
          },
        ),
      ),
    );
  }
}
