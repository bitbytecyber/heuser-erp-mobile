part of 'routes.dart';

// --- staff Me: the staff member's own HR area, counselling, help, the account

/// Me: My work (leave, payslips, attendance, card, HR; each while its module
/// is on), counselling for a counsellor, then help and the account on the
/// shared profile page (appearance, the role switcher, sign out).
class StaffMeRoute extends GoRouteData with $StaffMeRoute {
  /// Const.
  const StaffMeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => FeatureFlagsCubit(
          getIt<FeatureFlagsRepository>(),
          userId: _userId(context),
        )..start().ignore(),
      ),
      // Today's read says whether the person works the Helpdesk queue.
      BlocProvider(
        create: (_) {
          final repo = getIt<StaffPortalRepository>();
          final userId = _userId(context);
          return ReadCubit<StaffHome>(
            cached: () => repo.cachedHome(userId: userId),
            fetch: () => repo.fetchHome(userId: userId),
          )..start().ignore();
        },
      ),
    ],
    child: BlocBuilder<FeatureFlagsCubit, Map<String, bool>>(
      builder: (context, flags) {
        final t = Translations.of(context).staffPortal.me;
        final helpdesk = flags['support'] ?? false;
        final home = context.watch<ReadCubit<StaffHome>>().state;
        final office = _officeLinks(
          context,
          flags,
          helpdeskQueue:
              helpdesk &&
              switch (home) {
                ReadReady(:final value) => value.helpdesk?.queue ?? false,
                _ => false,
              },
        );
        return ProfilePage(
          onAppearance: () => const StaffAppearanceRoute().push<void>(context),
          sections: [
            ?office,
            _staffLinks(context, flags),
            if (_abilities(context).has('counselling.view'))
              CounsellingMeLinks(
                onStudents: () =>
                    const WorkCounsellingRoute().push<void>(context),
                onSessions: () =>
                    const WorkCounsellingSessionsRoute().push<void>(context),
              )
            else
              _sharedNotesLink(context),
            HListSection(
              header: t.helpSection,
              children: [
                if (helpdesk)
                  HListTile(
                    icon: HIcons.help,
                    title: t.helpdeskRow,
                    onTap: () => const StaffHelpdeskRoute().push<void>(context),
                  ),
                HListTile(
                  icon: HIcons.bell,
                  title: t.notificationsRow,
                  onTap: () =>
                      const StaffNotificationPrefsRoute().push<void>(context),
                ),
                HListTile(
                  icon: HIcons.shield,
                  title: t.securityRow,
                  onTap: () => const StaffSecurityRoute().push<void>(context),
                ),
              ],
            ),
          ],
        );
      },
    ),
  );
}

/// Me → Portal help (only while the `support` switch is on).
class StaffHelpdeskRoute extends GoRouteData with $StaffHelpdeskRoute {
  /// Const.
  const StaffHelpdeskRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) =>
          HelpdeskBloc(getIt<SupportRepository>(), userId: _userId(context))
            ..add(const HelpdeskEvent.started()),
      child: Builder(
        builder: (context) => HelpdeskPage(
          onAsk: () => const StaffNewTicketRoute().push<TicketCreated>(context),
          onOpen: (t) =>
              StaffTicketRoute(name: t.id, $extra: t).push<void>(context),
        ),
      ),
    ),
  );
}

/// "Ask for help", a page sheet; phone and email come from the account.
class StaffNewTicketRoute extends GoRouteData with $StaffNewTicketRoute {
  /// Const.
  const StaffNewTicketRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final user = context.read<AuthBloc>().state.userOrNull;
    final draft = NewTicket(
      subject: '',
      description: '',
      phone: user?.phone?.trim() ?? '',
      email: usableEmail(user?.email),
    );
    return _sheet(
      state,
      BlocProvider(
        create: (_) => NewTicketCubit(getIt<SupportRepository>(), draft),
        child: const NewTicketPage(),
      ),
    );
  }
}

/// One ticket's read-only thread.
class StaffTicketRoute extends GoRouteData with $StaffTicketRoute {
  /// Creates the route for ticket [name].
  const StaffTicketRoute({required this.name, this.$extra});

  /// The ticket's name.
  final String name;

  /// The ticket as listed.
  final Ticket? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => TicketThreadBloc(
        getIt<SupportRepository>(),
        name,
        userId: _userId(context),
      )..add(const TicketThreadEvent.started()),
      child: TicketThreadPage(ticket: $extra ?? Ticket(id: name)),
    ),
  );
}

/// Me → notification preferences (a member of staff's categories: the
/// teacher set, which covers staff notices, HR and the office).
class StaffNotificationPrefsRoute extends GoRouteData
    with $StaffNotificationPrefsRoute {
  /// Const.
  const StaffNotificationPrefsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => NotificationPrefsBloc(
        getIt<NotificationPrefsRepository>(),
        userId: _userId(context),
      )..add(const NotificationPrefsEvent.started()),
      child: const NotificationPrefsPage(audience: PrefAudience.teacher),
    ),
  );
}

/// Me → Password & security.
class StaffSecurityRoute extends GoRouteData with $StaffSecurityRoute {
  /// Const.
  const StaffSecurityRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => SecurityBloc(
        getIt<AccountSecurityRepository>(),
        userId: _userId(context),
      )..add(const SecurityEvent.started()),
      child: Builder(
        builder: (context) => SecurityPage(
          onPassword: () =>
              const StaffChangePasswordRoute().push<void>(context),
          onSetUpTwoStep: () => const StaffTwoStepRoute().push<bool>(context),
          onRecoveryCodes: () =>
              const StaffRecoveryCodesRoute().push<void>(context),
        ),
      ),
    ),
  );
}

/// "Turn on two-step verification", a page sheet.
class StaffTwoStepRoute extends GoRouteData with $StaffTwoStepRoute {
  /// Const.
  const StaffTwoStepRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    BlocProvider(
      create: (_) =>
          TotpSetupCubit(getIt<AccountSecurityRepository>())..start().ignore(),
      child: TotpSetupPage(hasPassword: _hasPassword(context)),
    ),
  );
}

/// Recovery codes, a page sheet.
class StaffRecoveryCodesRoute extends GoRouteData
    with $StaffRecoveryCodesRoute {
  /// Const.
  const StaffRecoveryCodesRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    BlocProvider(
      create: (_) =>
          RecoveryCodesCubit(getIt<AccountSecurityRepository>())
            ..start().ignore(),
      child: RecoveryCodesPage(hasPassword: _hasPassword(context)),
    ),
  );
}

/// Me → Appearance.
class StaffAppearanceRoute extends GoRouteData with $StaffAppearanceRoute {
  /// Const.
  const StaffAppearanceRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, const AppearancePage());
}

/// Change (or set a first) password, a page sheet.
class StaffChangePasswordRoute extends GoRouteData
    with $StaffChangePasswordRoute {
  /// Const.
  const StaffChangePasswordRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    _withAction(ChangePasswordPage(hasPassword: _hasPassword(context))),
  );
}
