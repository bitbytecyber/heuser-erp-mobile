part of 'routes.dart';

// --- student homework (Today branch, and the same pages from Me) --------------

/// Homework: the band, tabs, subjects and the pieces by deadline.
class StudentHomeworkRoute extends GoRouteData with $StudentHomeworkRoute {
  /// Const.
  const StudentHomeworkRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _homeworkScreen(
      context,
      onOpen: (c, i) =>
          StudentHomeworkDetailRoute(id: i.id, title: i.title).push<void>(c),
      onGuided: (c) => const StudentHomeworkGuidedRoute().push<void>(c),
    ),
  );
}

/// One piece of homework.
class StudentHomeworkDetailRoute extends GoRouteData
    with $StudentHomeworkDetailRoute {
  /// Creates the route; [title] heads the page until it loads.
  const StudentHomeworkDetailRoute({required this.id, this.title = ''});

  /// The homework's id.
  final String id;

  /// Its title, from the list.
  final String title;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _homeworkDetailScreen(
      context,
      id: id,
      title: title,
      onQuestion: (c, q) => StudentHomeworkQuestionRoute(
        id: id,
        question: q.id,
        subject: q.subject,
      ).push<void>(c),
      onAsk: (c, teacher) => StudentHomeworkAskRoute(
        id: id,
        teacher: teacher,
      ).push<HomeworkQuestion>(c),
    ),
  );
}

/// A question about a piece of homework.
class StudentHomeworkQuestionRoute extends GoRouteData
    with $StudentHomeworkQuestionRoute {
  /// Creates the route.
  const StudentHomeworkQuestionRoute({
    required this.id,
    required this.question,
    this.subject = '',
  });

  /// The homework's id.
  final String id;

  /// The question's id.
  final String question;

  /// Its subject line, from the list.
  final String subject;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, _questionScreen(question, subject));
}

/// "Ask about this homework", a page sheet over the whole app.
class StudentHomeworkAskRoute extends GoRouteData
    with $StudentHomeworkAskRoute {
  /// Creates the route.
  const StudentHomeworkAskRoute({required this.id, this.teacher});

  /// The homework's id.
  final String id;

  /// Who the question goes to.
  final String? teacher;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _sheet(state, _askScreen(id, teacher));
}

/// Guided Study, from Homework.
class StudentHomeworkGuidedRoute extends GoRouteData
    with $StudentHomeworkGuidedRoute {
  /// Const.
  const StudentHomeworkGuidedRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, _guidedScreen(context));
}

Widget _homeworkScreen(
  BuildContext context, {
  required void Function(BuildContext, HomeworkItem) onOpen,
  required void Function(BuildContext) onGuided,
}) => BlocProvider(
  create: (_) => HomeworkBloc(
    getIt<HomeworkRepository>(),
    getIt<StudentRepository>(),
    userId: context.read<AuthBloc>().state.userOrNull?.id ?? 0,
  )..add(const HomeworkEvent.started()),
  child: Builder(
    builder: (context) => HomeworkPage(
      onOpen: (i) => onOpen(context, i),
      onGuidedStudy: () => onGuided(context),
    ),
  ),
);

Widget _homeworkDetailScreen(
  BuildContext context, {
  required String id,
  required String title,
  required Future<void> Function(BuildContext, HomeworkQuestion) onQuestion,
  required Future<HomeworkQuestion?> Function(BuildContext, String?) onAsk,
}) {
  final userId = context.read<AuthBloc>().state.userOrNull?.id ?? 0;
  final repo = getIt<HomeworkRepository>();
  return MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => HomeworkDetailBloc(
          repo,
          getIt<StudentRepository>(),
          id,
          userId: userId,
        )..add(const HomeworkDetailEvent.started()),
      ),
      BlocProvider(
        create: (_) =>
            HandInCubit(repo, getIt<FilePickService>(), id, userId: userId),
      ),
      BlocProvider(
        create: (_) => HomeworkFileCubit(repo, getIt<DocumentOpener>()),
      ),
    ],
    child: Builder(
      builder: (context) => HomeworkDetailPage(
        caption: title,
        onQuestion: (q) => onQuestion(context, q),
        onAsk: () {
          final s = context.read<HomeworkDetailBloc>().state;
          return onAsk(
            context,
            s is HomeworkDetailReady ? s.item.teacher : null,
          );
        },
      ),
    ),
  );
}

Widget _questionScreen(String id, String subject) => BlocProvider(
  create: (_) =>
      QuestionThreadBloc(getIt<HomeworkRepository>(), id)
        ..add(const QuestionThreadEvent.started()),
  child: QuestionThreadPage(subject: subject),
);

Widget _askScreen(String id, String? teacher) => BlocProvider(
  create: (_) => AskQuestionCubit(getIt<HomeworkRepository>(), id),
  child: AskQuestionPage(teacher: teacher),
);

Widget _guidedScreen(BuildContext context) => BlocProvider(
  create: (_) => GuidedStudyBloc(
    getIt<HomeworkRepository>(),
    getIt<StudentRepository>(),
    userId: context.read<AuthBloc>().state.userOrNull?.id ?? 0,
  )..add(const GuidedStudyEvent.started()),
  child: const GuidedStudyPage(),
);
