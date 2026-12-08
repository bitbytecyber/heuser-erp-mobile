part of 'routes.dart';

// --- student Me: help & account ---------------------------------------------

int _userId(BuildContext context) =>
    context.read<AuthBloc>().state.userOrNull?.id ?? 0;

/// Notification preferences: quiet hours, the summary and the categories.
class StudentNotificationPrefsRoute extends GoRouteData
    with $StudentNotificationPrefsRoute {
  /// Const.
  const StudentNotificationPrefsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => NotificationPrefsBloc(
        getIt<NotificationPrefsRepository>(),
        userId: _userId(context),
      )..add(const NotificationPrefsEvent.started()),
      child: const NotificationPrefsPage(),
    ),
  );
}

/// Security: password, two-step verification, signed-in devices.
class StudentSecurityRoute extends GoRouteData with $StudentSecurityRoute {
  /// Const.
  const StudentSecurityRoute();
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
              const StudentChangePasswordRoute().push<void>(context),
          onSetUpTwoStep: () => const StudentTwoStepRoute().push<bool>(context),
          onRecoveryCodes: () =>
              const StudentRecoveryCodesRoute().push<void>(context),
        ),
      ),
    ),
  );
}

bool _hasPassword(BuildContext context) =>
    context.read<AuthBloc>().state.userOrNull?.hasUsablePassword ?? true;

/// "Turn on two-step verification", a page sheet over the whole app.
class StudentTwoStepRoute extends GoRouteData with $StudentTwoStepRoute {
  /// Const.
  const StudentTwoStepRoute();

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

/// Recovery codes, a page sheet over the whole app.
class StudentRecoveryCodesRoute extends GoRouteData
    with $StudentRecoveryCodesRoute {
  /// Const.
  const StudentRecoveryCodesRoute();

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

/// Helpdesk: the student's tickets (the Me row shows only while the
/// `support` switch is on).
class StudentHelpdeskRoute extends GoRouteData with $StudentHelpdeskRoute {
  /// Const.
  const StudentHelpdeskRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) =>
          HelpdeskBloc(getIt<SupportRepository>(), userId: _userId(context))
            ..add(const HelpdeskEvent.started()),
      child: Builder(
        builder: (context) => HelpdeskPage(
          onAsk: () =>
              const StudentNewTicketRoute().push<TicketCreated>(context),
          onOpen: (t) =>
              StudentTicketRoute(name: t.id, $extra: t).push<void>(context),
        ),
      ),
    ),
  );
}

/// "Ask for help", a page sheet over the whole app; phone, email and the
/// admission number come from the account.
class StudentNewTicketRoute extends GoRouteData with $StudentNewTicketRoute {
  /// Const.
  const StudentNewTicketRoute();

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
    final home = getIt<StudentRepository>().cachedHome(userId: user?.id ?? 0);
    return _sheet(
      state,
      BlocProvider(
        create: (_) =>
            NewTicketCubit(getIt<SupportRepository>(), draft)
              ..admissionFrom(home.then((h) => h?.student.stdId)).ignore(),
        child: const NewTicketPage(),
      ),
    );
  }
}

/// One ticket's read-only thread.
class StudentTicketRoute extends GoRouteData with $StudentTicketRoute {
  /// Creates the route for ticket [name] ([$extra]: the listed ticket).
  const StudentTicketRoute({required this.name, this.$extra});

  /// Frappe's ticket name (`0000123`).
  final String name;

  /// The ticket as listed, to title the page while it loads.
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
