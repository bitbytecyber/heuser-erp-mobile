part of 'routes.dart';

// --- staff shell ---------------------------------------------------------------
//
// Tabs (PortalShellSpec.staff): Today · Approvals · Find · Inbox · Me. Office
// and leadership staff on the go: the day's numbers and the live board, the
// decisions waiting on them, a student looked up, the inbox, and Me (their own
// HR area, counselling for counsellors, the account). The board's lists, a
// decision and a student cover the tab bar.

/// The Staff portal: five stateful branches under one tab bar.
@TypedStatefulShellRoute<StaffShellRoute>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<StaffTodayBranch>(
      routes: [TypedGoRoute<StaffRoute>(path: '/staff')],
    ),
    TypedStatefulShellBranch<StaffApprovalsBranch>(
      routes: [TypedGoRoute<StaffApprovalsRoute>(path: '/staff/approvals')],
    ),
    TypedStatefulShellBranch<StaffFindBranch>(
      routes: [TypedGoRoute<StaffFindRoute>(path: '/staff/find')],
    ),
    TypedStatefulShellBranch<StaffInboxBranch>(
      routes: [TypedGoRoute<StaffInboxRoute>(path: '/staff/inbox')],
    ),
    TypedStatefulShellBranch<StaffMeBranch>(
      routes: [
        TypedGoRoute<StaffMeRoute>(
          path: '/staff/me',
          routes: [
            TypedGoRoute<StaffHelpdeskRoute>(
              path: 'helpdesk',
              routes: [
                TypedGoRoute<StaffNewTicketRoute>(path: 'new'),
                TypedGoRoute<StaffTicketRoute>(path: 'ticket/:name'),
              ],
            ),
            TypedGoRoute<StaffNotificationPrefsRoute>(path: 'notifications'),
            TypedGoRoute<StaffSecurityRoute>(
              path: 'security',
              routes: [
                TypedGoRoute<StaffTwoStepRoute>(path: 'two-step'),
                TypedGoRoute<StaffRecoveryCodesRoute>(path: 'recovery-codes'),
              ],
            ),
            TypedGoRoute<StaffAppearanceRoute>(path: 'appearance'),
            TypedGoRoute<StaffChangePasswordRoute>(path: 'password'),
          ],
        ),
      ],
    ),
  ],
)
class StaffShellRoute extends StatefulShellRouteData {
  /// Const.
  const StaffShellRoute();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) => PortalShell(
    spec: PortalShellSpec.staff,
    navigationShell: navigationShell,
    onOpenLink: (link) {
      if (!_openStaffLink(context, link)) const StaffInboxRoute().go(context);
    },
  );
}

/// Today branch.
class StaffTodayBranch extends StatefulShellBranchData {
  /// Const.
  const StaffTodayBranch();
}

/// Approvals branch.
class StaffApprovalsBranch extends StatefulShellBranchData {
  /// Const.
  const StaffApprovalsBranch();
}

/// Find branch.
class StaffFindBranch extends StatefulShellBranchData {
  /// Const.
  const StaffFindBranch();
}

/// Inbox branch.
class StaffInboxBranch extends StatefulShellBranchData {
  /// Const.
  const StaffInboxBranch();
}

/// Me branch.
class StaffMeBranch extends StatefulShellBranchData {
  /// Const.
  const StaffMeBranch();
}

/// Whether the account may look students up (`student.view`).
bool _canFind(BuildContext context) => _abilities(context).has('student.view');

/// Today (`RoutePaths.staff`).
class StaffRoute extends GoRouteData with $StaffRoute {
  /// Const.
  const StaffRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<StaffPortalRepository>();
    final find = _canFind(context);
    return BlocProvider(
      create: (_) => ReadCubit<StaffHome>(
        cached: () => repo.cachedHome(userId: userId),
        fetch: () => repo.fetchHome(userId: userId),
      )..start().ignore(),
      child: Builder(
        builder: (context) => StaffTodayPage(
          onApprovals: () => const StaffApprovalsRoute().go(context),
          onAdmissions: _abilities(context).has('adm_application.view')
              ? () => const StaffAdmissionsRoute().push<void>(context).ignore()
              : null,
          onFind: find ? () => const StaffFindRoute().go(context) : null,
          onBoard: (bucket, group) {
            final home = context.read<ReadCubit<StaffHome>>().state;
            final read = switch (home) {
              ReadReady(:final value) => value,
              _ => null,
            };
            return StaffBoardRoute(
              $extra: StaffBoardArgs(
                campus: read?.campus.id,
                bucket: bucket,
                group: group,
                tally: group ?? read?.board?.totals,
              ),
            ).push<void>(context);
          },
        ),
      ),
    );
  }
}

/// Approvals: everything waiting on the person.
class StaffApprovalsRoute extends GoRouteData with $StaffApprovalsRoute {
  /// Const.
  const StaffApprovalsRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<StaffPortalRepository>();
    return BlocProvider(
      create: (_) => ReadCubit<ApprovalsInbox>(
        cached: () => repo.cachedApprovals(userId: userId),
        fetch: () => repo.fetchApprovals(userId: userId),
      )..start().ignore(),
      child: Builder(
        builder: (context) => ApprovalsPage(
          onOpen: (item) => StaffDecideRoute($extra: item).push<bool>(context),
        ),
      ),
    );
  }
}

/// Find a student.
class StaffFindRoute extends GoRouteData with $StaffFindRoute {
  /// Const.
  const StaffFindRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final repo = getIt<StudentFinderRepository>();
    return BlocProvider(
      create: (_) => LookupCubit<String, List<FoundStudent>>(repo.search),
      child: Builder(
        builder: (context) => FindPage(
          allowed: _canFind(context),
          onOpen: (s) =>
              StaffStudentRoute(id: s.id, $extra: s).push<void>(context),
        ),
      ),
    );
  }
}

/// Inbox: the shared notifications page.
class StaffInboxRoute extends GoRouteData with $StaffInboxRoute {
  /// Const.
  const StaffInboxRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) =>
        NotificationsBloc(getIt<NotificationsRepository>())
          ..add(const NotificationsEvent.started()),
    child: NotificationsPage(
      onOpenLink: (link) => _openStaffLink(context, link),
    ),
  );
}
