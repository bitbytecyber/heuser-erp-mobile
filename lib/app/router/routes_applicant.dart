part of 'routes.dart';

// --- applicant shell ----------------------------------------------------------

/// The applicant portal: three stateful branches under one nav bar.
@TypedStatefulShellRoute<ApplicantShellRoute>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<ApplicationsBranch>(
      routes: [
        TypedGoRoute<ApplicationsRoute>(
          path: '/apply',
          routes: [TypedGoRoute<ApplicationRoute>(path: 'application/:id')],
        ),
      ],
    ),
    TypedStatefulShellBranch<NotificationsBranch>(
      routes: [TypedGoRoute<NotificationsRoute>(path: '/apply/notifications')],
    ),
    TypedStatefulShellBranch<ProfileBranch>(
      routes: [
        TypedGoRoute<ProfileRoute>(
          path: '/apply/profile',
          routes: [
            TypedGoRoute<AppearanceRoute>(path: 'appearance'),
            TypedGoRoute<ChangePasswordRoute>(path: 'password'),
          ],
        ),
      ],
    ),
  ],
)
class ApplicantShellRoute extends StatefulShellRouteData {
  /// Const.
  const ApplicantShellRoute();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) => PortalShell(
    spec: PortalShellSpec.applicant,
    navigationShell: navigationShell,
    onOpenLink: (link) => switch (link) {
      ApplicationLink(:final id, :final tab) => ApplicationRoute(
        id: id,
        tab: tab,
      ).go(context),
      // Portal links never reach an applicant; the list is the safe place.
      ApplicationsLink() ||
      StudentCounsellingLink() ||
      StaffCounsellingLink() ||
      PortalLink() => const ApplicationsRoute().go(context),
    },
  );
}

/// Applications branch.
class ApplicationsBranch extends StatefulShellBranchData {
  /// Const.
  const ApplicationsBranch();
}

/// Notifications branch.
class NotificationsBranch extends StatefulShellBranchData {
  /// Const.
  const NotificationsBranch();
}

/// Profile branch.
class ProfileBranch extends StatefulShellBranchData {
  /// Const.
  const ProfileBranch();
}

/// Applications tab.
class ApplicationsRoute extends GoRouteData with $ApplicationsRoute {
  /// Const.
  const ApplicationsRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ApplicationsPage(
    collegeName: getIt<BrandingRepository>().current.displayName,
    onOpen: (id, {initial}) =>
        ApplicationRoute(id: id, $extra: initial).push<void>(context),
  );
}

/// One application: the form while a draft, the tracker once sent.
///
/// Pushed on the root navigator so it covers the tab bar (iOS
/// `hidesBottomBarWhenPushed`): swipe-back then reveals the tabs intact.
class ApplicationRoute extends GoRouteData with $ApplicationRoute {
  /// Creates the route. [$extra] skips the fetch when the caller has the
  /// application already (just created).
  const ApplicationRoute({required this.id, this.tab, this.$extra});

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  /// Application id.
  final int id;

  /// Tracker tab to open (`todo`, `docs`, `form`, `hist`), from a link.
  final String? tab;

  /// Preloaded application.
  final Application? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<IntakeRepository>();
    final branding = getIt<BrandingRepository>().current.displayName;
    final user = context.read<AuthBloc>().state.userOrNull;
    void leave() {
      context.read<ApplicationsBloc>().add(
        const ApplicationsEvent.refreshed(force: true),
      );
      if (context.canPop()) context.pop();
    }

    return _slide(
      state,
      BlocProvider(
        create: (_) => ApplicationLoadCubit(repo, id, initial: $extra),
        child: Builder(
          builder: (context) => ApplicationPage(
            formBuilder: (context, application) => ApplicationFormPage(
              key: ValueKey('form-${application.id}'),
              application: application,
              repo: repo,
              drafts: FileDraftStore(
                getIt<JsonFileCache>(instanceName: 'drafts'),
                userId: user?.id ?? 0,
              ),
              files: getIt<FilePickService>(),
              online: getIt<ConnectivityService>().statusStream.map(
                (s) => s == NetworkStatus.online,
              ),
              collegeName: branding,
              userEmail: user?.email,
              onLeave: leave,
              onSubmitted: (sent) {
                context.read<ApplicationLoadCubit>().replace(sent);
                context.read<ApplicationsBloc>().add(
                  const ApplicationsEvent.refreshed(force: true),
                );
              },
            ),
            trackerBuilder: (context, application) => TrackerPage(
              key: ValueKey('tracker-${application.id}'),
              application: application,
              repo: repo,
              files: getIt<FilePickService>(),
              opener: getIt<DocumentOpener>(),
              collegeName: branding,
              initialTab: tab,
              onStudentSignIn: (email) => _signInAsStudent(context, email),
              pushLinks: getIt<NotificationsSocket>().pushes.map((p) => p.link),
              onChanged: (_) => context.read<ApplicationsBloc>().add(
                const ApplicationsEvent.refreshed(force: true),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Notifications tab.
class NotificationsRoute extends GoRouteData with $NotificationsRoute {
  /// Const.
  const NotificationsRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) =>
        NotificationsBloc(getIt<NotificationsRepository>())
          ..add(const NotificationsEvent.started()),
    child: NotificationsPage(
      onOpenLink: (link) {
        switch (link) {
          case ApplicationLink(:final id, :final tab):
            ApplicationRoute(id: id, tab: tab).go(context);
          // Portal links never reach an applicant; the list is the safe place.
          case ApplicationsLink() ||
              StudentCounsellingLink() ||
              StaffCounsellingLink() ||
              PortalLink():
            const ApplicationsRoute().go(context);
        }
        return true;
      },
    ),
  );
}

/// Profile tab.
class ProfileRoute extends GoRouteData with $ProfileRoute {
  /// Const.
  const ProfileRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ProfilePage(
    onAppearance: () => const AppearanceRoute().push<void>(context),
    onPassword: () => const ChangePasswordRoute().push<void>(context),
  );
}

/// Appearance (preset + mode).
class AppearanceRoute extends GoRouteData with $AppearanceRoute {
  /// Const.
  const AppearanceRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, const AppearancePage());
}

/// Change (or set a first) password.
///
/// A page sheet over the whole app (root navigator).
class ChangePasswordRoute extends GoRouteData with $ChangePasswordRoute {
  /// Const.
  const ChangePasswordRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final user = context.read<AuthBloc>().state.userOrNull;
    return _sheet(
      state,
      _withAction(
        ChangePasswordPage(hasPassword: user?.hasUsablePassword ?? true),
      ),
    );
  }
}

/// Registration gave the student their own college login, separate from this
/// applicant account: sign out here, then open login with that email filled
/// in (ADR 0001).
Future<void> _signInAsStudent(BuildContext context, String email) async {
  final auth = context.read<AuthBloc>();
  final router = GoRouter.of(context);
  final signedOut = auth.stream.firstWhere((s) => s is AuthUnauthenticated);
  auth.add(const AuthEvent.signOutRequested());
  await signedOut;
  router.go(LoginRoute(email: email).location);
}
