part of 'routes.dart';

// --- student homework reached from Me (same pages, Me branch) ----------------

/// Homework from Me.
class StudentMeHomeworkRoute extends GoRouteData with $StudentMeHomeworkRoute {
  /// Const.
  const StudentMeHomeworkRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _homeworkScreen(
      context,
      onOpen: (c, i) =>
          StudentMeHomeworkDetailRoute(id: i.id, title: i.title).push<void>(c),
      onGuided: (c) => const StudentMeGuidedStudyRoute().push<void>(c),
    ),
  );
}

/// One piece of homework, from Me.
class StudentMeHomeworkDetailRoute extends GoRouteData
    with $StudentMeHomeworkDetailRoute {
  /// Creates the route.
  const StudentMeHomeworkDetailRoute({required this.id, this.title = ''});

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
      onQuestion: (c, q) => StudentMeHomeworkQuestionRoute(
        id: id,
        question: q.id,
        subject: q.subject,
      ).push<void>(c),
      onAsk: (c, teacher) => StudentMeHomeworkAskRoute(
        id: id,
        teacher: teacher,
      ).push<HomeworkQuestion>(c),
    ),
  );
}

/// A question about a piece of homework, from Me.
class StudentMeHomeworkQuestionRoute extends GoRouteData
    with $StudentMeHomeworkQuestionRoute {
  /// Creates the route.
  const StudentMeHomeworkQuestionRoute({
    required this.id,
    required this.question,
    this.subject = '',
  });

  /// The homework's id.
  final String id;

  /// The question's id.
  final String question;

  /// Its subject line.
  final String subject;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, _questionScreen(question, subject));
}

/// "Ask about this homework" from Me, a page sheet over the whole app.
class StudentMeHomeworkAskRoute extends GoRouteData
    with $StudentMeHomeworkAskRoute {
  /// Creates the route.
  const StudentMeHomeworkAskRoute({required this.id, this.teacher});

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

/// Guided Study, from Me.
class StudentMeGuidedStudyRoute extends GoRouteData
    with $StudentMeGuidedStudyRoute {
  /// Const.
  const StudentMeGuidedStudyRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, _guidedScreen(context));
}
