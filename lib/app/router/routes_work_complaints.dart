part of 'routes.dart';

// --- Me → Staff complaints (HR only; Teacher and Staff portals) --------------

/// Staff complaints (HR).
@TypedGoRoute<WorkComplaintsRoute>(
  path: '/work/complaints',
  routes: [TypedGoRoute<WorkComplaintRoute>(path: ':id')],
)
class WorkComplaintsRoute extends GoRouteData with $WorkComplaintsRoute {
  /// Const.
  const WorkComplaintsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<ComplaintsRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<ComplaintList>(
          cached: () => repo.cachedComplaints(userId: userId),
          fetch: () => repo.fetchComplaints(userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => ComplaintsPage(
            onOpen: (c) =>
                WorkComplaintRoute(id: c.id, $extra: c).push<void>(context),
            onFile: () async {
              final read = context.read<ReadCubit<ComplaintList>>();
              final made = await const WorkFileComplaintRoute()
                  .push<StaffComplaint>(context);
              if (made != null) await read.refresh();
            },
          ),
        ),
      ),
    );
  }
}

/// One complaint.
class WorkComplaintRoute extends GoRouteData with $WorkComplaintRoute {
  /// Creates the route for complaint [id].
  const WorkComplaintRoute({required this.id, this.$extra});

  /// The complaint.
  final int id;

  /// The complaint as listed.
  final StaffComplaint? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<ComplaintsRepository>();
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<StaffComplaint>(
          cached: () => repo.cachedComplaint(id, userId: userId),
          fetch: () => repo.fetchComplaint(id, userId: userId),
        )..start().ignore(),
        child: ComplaintPage(
          summary:
              $extra ??
              StaffComplaint(id: id, complainant: const StaffPerson(id: 0)),
        ),
      ),
    );
  }
}

/// "File a complaint", a page sheet.
@TypedGoRoute<WorkFileComplaintRoute>(path: '/work/complaints-new')
class WorkFileComplaintRoute extends GoRouteData with $WorkFileComplaintRoute {
  /// Const.
  const WorkFileComplaintRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<ComplaintsRepository>();
    return _sheet(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<ComplaintOptions>(
              cached: () async => null,
              fetch: () => repo.options(userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => ComplaintFormCubit(repo, userId: userId)),
        ],
        child: const ComplaintFormPage(),
      ),
    );
  }
}
