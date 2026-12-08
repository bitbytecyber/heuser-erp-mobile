part of 'routes.dart';

// --- staff: the admissions office lite (today, every application, one
// application and its quick actions) over the tab bar -----------------------

/// The admissions office: today, the decisions waiting, every application.
@TypedGoRoute<StaffAdmissionsRoute>(path: '/staff/admissions')
class StaffAdmissionsRoute extends GoRouteData with $StaffAdmissionsRoute {
  /// Const.
  const StaffAdmissionsRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<AdmissionsRepository>();
    final userId = _userId(context);
    final a = _abilities(context);
    final approver =
        a.has('adm_application.reject_confirm') || a.has('adm_offer.approve');
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<AdmissionsDay>(
          cached: () => repo.cachedDay(userId: userId),
          fetch: () => repo.fetchDay(
            userId: userId,
            day: isoDay(DateTime.now()),
            withApprovals: approver,
          ),
        )..start().ignore(),
        child: Builder(
          builder: (context) => AdmissionsOfficePage(
            onAll: () => const StaffApplicationsRoute().push<void>(context),
            onApplication: (id, name, reason) => StaffApplicationRoute(
              id: id,
              $extra: ApplicationArgs(name: name, rejectionReason: reason),
            ).push<bool>(context),
          ),
        ),
      ),
    );
  }
}

/// Every application, searched and filtered.
@TypedGoRoute<StaffApplicationsRoute>(path: '/staff/admissions/all')
class StaffApplicationsRoute extends GoRouteData with $StaffApplicationsRoute {
  /// Const.
  const StaffApplicationsRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) =>
          ApplicationsCubit(getIt<AdmissionsRepository>())..start().ignore(),
      child: Builder(
        builder: (context) => OfficeApplicationsPage(
          onOpen: (r) => StaffApplicationRoute(
            id: r.id,
            $extra: ApplicationArgs(name: r.fullName),
          ).push<bool>(context).ignore(),
        ),
      ),
    ),
  );
}

/// One application; pops `true` when something on it changed.
@TypedGoRoute<StaffApplicationRoute>(path: '/staff/admissions/application/:id')
class StaffApplicationRoute extends GoRouteData with $StaffApplicationRoute {
  /// Creates the route for application [id].
  const StaffApplicationRoute({required this.id, this.$extra});

  /// The application's id.
  final int id;

  /// The name and, from the queue, the rejection's reason.
  final ApplicationArgs? $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<AdmissionsRepository>();
    final userId = _userId(context);
    final a = _abilities(context);
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<StaffApplication>(
              cached: () => repo.cachedApplication(id, userId: userId),
              fetch: () => repo.fetchApplication(id, userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => ApplicationActionsCubit(repo)),
        ],
        child: OfficeApplicationPage(
          name: $extra?.name ?? '',
          rejectionReason: $extra?.rejectionReason,
          canMoveInterview: a.has('adm_slot.book'),
          canDecide: a.has('adm_application.reject_confirm'),
        ),
      ),
    );
  }
}
