part of 'routes.dart';

// --- teacher cases: discipline records and subject changes -------------------
//
// From Me → Teaching work; lists and records cover the tab bar, forms are
// page sheets over the whole app.

/// Discipline records the teacher reported or may see.
@TypedGoRoute<TeacherDisciplineRoute>(
  path: '/teacher/discipline',
  routes: [TypedGoRoute<TeacherDisciplineRecordRoute>(path: ':id')],
)
class TeacherDisciplineRoute extends GoRouteData with $TeacherDisciplineRoute {
  /// Const.
  const TeacherDisciplineRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<DisciplineCasesRepository>();
    final add = _abilities(context).has('discipline_record.add');
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<DisciplineCases>(
          cached: () => repo.cachedRecords(userId: userId),
          fetch: () => repo.fetchRecords(userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => DisciplineListPage(
            onOpen: (r) async {
              final read = context.read<ReadCubit<DisciplineCases>>();
              await TeacherDisciplineRecordRoute(
                id: r.id,
                $extra: r,
              ).push<void>(context);
              await read.refresh();
            },
            onNew: !add
                ? null
                : () async {
                    final read = context.read<ReadCubit<DisciplineCases>>();
                    final made = await const TeacherNewDisciplineRoute()
                        .push<DisciplineCase>(context);
                    if (made != null) await read.refresh();
                  },
          ),
        ),
      ),
    );
  }
}

/// One discipline record.
class TeacherDisciplineRecordRoute extends GoRouteData
    with $TeacherDisciplineRecordRoute {
  /// Creates the route for record [id].
  const TeacherDisciplineRecordRoute({required this.id, this.$extra});

  /// The record.
  final String id;

  /// The record as listed.
  final DisciplineCase? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<DisciplineCasesRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<DisciplineCase>(
              cached: () => repo.cachedRecord(id, userId: userId),
              fetch: () => repo.fetchRecord(id, userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => DisciplineActions(repo)),
        ],
        child: DisciplineCasePage(
          summary: $extra ?? DisciplineCase(id: id, student: 0),
          canResolve: _abilities(context).has('discipline_record.change'),
        ),
      ),
    );
  }
}

/// "New discipline record", a page sheet. Closes with the record.
@TypedGoRoute<TeacherNewDisciplineRoute>(path: '/teacher/discipline-new')
class TeacherNewDisciplineRoute extends GoRouteData
    with $TeacherNewDisciplineRoute {
  /// Const.
  const TeacherNewDisciplineRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    BlocProvider(
      create: (_) => DisciplineFormCubit(
        getIt<DisciplineCasesRepository>(),
        userId: _userId(context),
      ),
      child: const DisciplineFormPage(),
    ),
  );
}

/// Subject change requests the teacher raised.
@TypedGoRoute<TeacherChangesRoute>(
  path: '/teacher/subject-changes',
  routes: [TypedGoRoute<TeacherChangeRoute>(path: ':id')],
)
class TeacherChangesRoute extends GoRouteData with $TeacherChangesRoute {
  /// Const.
  const TeacherChangesRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<ChangeRequestsRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<ChangeList>(
          cached: () => repo.cachedRequests(userId: userId),
          fetch: () => repo.fetchRequests(userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => ChangesListPage(
            onOpen: (r) =>
                TeacherChangeRoute(id: r.id, $extra: r).push<void>(context),
            onNew: () async {
              final read = context.read<ReadCubit<ChangeList>>();
              final made = await const TeacherNewChangeRoute()
                  .push<ChangeRequest>(context);
              if (made != null) await read.refresh();
            },
          ),
        ),
      ),
    );
  }
}

/// One subject change request.
class TeacherChangeRoute extends GoRouteData with $TeacherChangeRoute {
  /// Creates the route for request [id].
  const TeacherChangeRoute({required this.id, this.$extra});

  /// The request.
  final int id;

  /// The request as listed.
  final ChangeRequest? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<ChangeRequestsRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<ChangeRequest>(
          cached: () => repo.cachedRequest(id, userId: userId),
          fetch: () => repo.fetchRequest(id, userId: userId),
        )..start().ignore(),
        child: ChangeDetailPage(
          summary: $extra ?? ChangeRequest(id: id, student: 0),
        ),
      ),
    );
  }
}

/// "Ask for a subject change", a page sheet. Closes with the request.
@TypedGoRoute<TeacherNewChangeRoute>(path: '/teacher/subject-change-new')
class TeacherNewChangeRoute extends GoRouteData with $TeacherNewChangeRoute {
  /// Const.
  const TeacherNewChangeRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<ChangeRequestsRepository>();
    return _sheet(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => RaiseChangeCubit(
              repo,
              getIt<TeacherStudentsRepository>(),
              userId: userId,
            ),
          ),
          BlocProvider(
            create: (_) => LookupCubit<int, RaiseOptions>(
              (student) => repo.options(student, userId: userId),
            ),
          ),
        ],
        child: const RaiseChangePage(),
      ),
    );
  }
}
