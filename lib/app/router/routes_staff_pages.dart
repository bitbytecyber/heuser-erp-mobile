part of 'routes.dart';

// --- staff: the pages over the tab bar (the board's lists, a decision, a
// student) ------------------------------------------------------------------

/// The students behind a board figure, live.
@TypedGoRoute<StaffBoardRoute>(path: '/staff/board')
class StaffBoardRoute extends GoRouteData with $StaffBoardRoute {
  /// Creates the route.
  const StaffBoardRoute({this.$extra});

  /// The bucket, group and campus to open on.
  final StaffBoardArgs? $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final args = $extra ?? const StaffBoardArgs(bucket: BoardBucket.absent);
    final repo = getIt<StaffPortalRepository>();
    final group = args.group?.key;
    return _slide(
      state,
      BlocProvider(
        create: (_) => LookupCubit<BoardBucket, List<BoardStudent>>(
          (b) => repo.fetchBoard(
            campus: args.campus,
            bucket: b.code,
            group: group,
          ),
        )..load(args.bucket).ignore(),
        child: Builder(
          builder: (context) => BoardListPage(
            initial: args.bucket,
            group: args.group,
            tally: args.tally,
            onStudent: _canFind(context)
                ? (id) => StaffStudentRoute(id: id).push<void>(context)
                : null,
          ),
        ),
      ),
    );
  }
}

/// Deciding one approval, a page sheet; pops `true` once decided.
@TypedGoRoute<StaffDecideRoute>(path: '/staff/decide')
class StaffDecideRoute extends GoRouteData with $StaffDecideRoute {
  /// Creates the route.
  const StaffDecideRoute({this.$extra});

  /// The approval as listed.
  final ApprovalItem? $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<StaffPortalRepository>();
    final item =
        $extra ?? const ApprovalItem(kind: ApprovalKind.unknown, id: '');
    return _sheet(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => DecideCubit(repo, item)),
          BlocProvider(
            // The figures beside a tutor application; nothing to read for
            // the other kinds.
            create: (_) => ReadCubit<TutorFacts>(
              cached: () async => null,
              fetch: () => item.kind == ApprovalKind.tutor
                  ? repo.fetchTutorFacts(item.id)
                  : Future.value(ok(const TutorFacts())),
            )..start().ignore(),
          ),
        ],
        child: const DecideSheet(),
      ),
    );
  }
}

/// A student, read only.
@TypedGoRoute<StaffStudentRoute>(path: '/staff/student/:id')
class StaffStudentRoute extends GoRouteData with $StaffStudentRoute {
  /// Creates the route for student [id].
  const StaffStudentRoute({required this.id, this.$extra});

  /// The student's id.
  final int id;

  /// The search row.
  final FoundStudent? $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<StudentFinderRepository>();
    final userId = _userId(context);
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<StudentBrief>(
          cached: () => repo.cachedStudent(id, userId: userId),
          fetch: () => repo.fetchStudent(id, userId: userId),
        )..start().ignore(),
        child: StudentProfilePage(found: $extra),
      ),
    );
  }
}
