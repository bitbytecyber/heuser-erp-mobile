part of 'routes.dart';

// --- counselling lists: freezes, recommendations, shared notes --------------

/// Portal freezes.
class WorkFreezesRoute extends GoRouteData with $WorkFreezesRoute {
  /// Const.
  const WorkFreezesRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<CounsellingRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<FreezeBoard>(
          cached: () async {
            final (a, b) = await (
              repo.cachedFreezes(userId: userId),
              repo.cachedFreezes(userId: userId, lifted: true),
            ).wait;
            return a == null || b == null ? null : (inForce: a, lifted: b);
          },
          fetch: () async {
            final (a, b) = await (
              repo.fetchFreezes(userId: userId),
              repo.fetchFreezes(userId: userId, lifted: true),
            ).wait;
            return a.flatMap((x) => b.map((y) => (inForce: x, lifted: y)));
          },
        )..start().ignore(),
        child: Builder(
          builder: (context) => FreezesPage(
            onOpen: (f) async {
              final read = context.read<ReadCubit<FreezeBoard>>();
              await WorkCounselledStudentRoute(
                id: f.student,
                name: f.studentName,
                stdId: f.stdId,
              ).push<void>(context);
              await read.refresh();
            },
          ),
        ),
      ),
    );
  }
}

/// Recommendations.
class WorkRecommendationsRoute extends GoRouteData
    with $WorkRecommendationsRoute {
  /// Const.
  const WorkRecommendationsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<CounsellingRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<RecommendationBoard>(
          cached: () async {
            final (a, b) = await (
              repo.cachedRecommendations(userId: userId),
              repo.cachedRecommendations(userId: userId, decided: true),
            ).wait;
            return a == null || b == null ? null : (open: a, decided: b);
          },
          fetch: () async {
            final (a, b) = await (
              repo.fetchRecommendations(userId: userId),
              repo.fetchRecommendations(userId: userId, decided: true),
            ).wait;
            return a.flatMap((x) => b.map((y) => (open: x, decided: y)));
          },
        )..start().ignore(),
        child: Builder(
          builder: (context) => RecommendationsPage(
            onDecline: (r, note) async {
              final tr = Translations.of(context);
              final read = context.read<ReadCubit<RecommendationBoard>>();
              final done = await repo.decline(r.id, note);
              if (!context.mounted) return;
              done.fold(
                (f) => HToast.error(context, failureMessage(f, tr)),
                (_) => HToast.success(context, tr.counselling.declined),
              );
              await read.refresh();
            },
          ),
        ),
      ),
    );
  }
}

/// Private notes shared with me.
class WorkSharedNotesRoute extends GoRouteData with $WorkSharedNotesRoute {
  /// Const.
  const WorkSharedNotesRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<CounsellingRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<SharedNotes>(
          cached: () => repo.cachedShared(userId: userId),
          fetch: () => repo.fetchShared(userId: userId),
        )..start().ignore(),
        child: const SharedNotesPage(),
      ),
    );
  }
}

/// Me → "Shared with me" for a viewer without `counselling.view`.
Widget _sharedNotesLink(BuildContext context) {
  final userId = _userId(context);
  final repo = getIt<CounsellingRepository>();
  return BlocProvider(
    create: (_) => ReadCubit<SharedNotes>(
      cached: () => repo.cachedShared(userId: userId),
      fetch: () => repo.fetchShared(userId: userId),
    )..start().ignore(),
    child: Builder(
      builder: (context) => SharedNotesLink(
        onOpen: () => const WorkSharedNotesRoute().push<void>(context),
      ),
    ),
  );
}
