part of 'routes.dart';

// --- teacher Me: the notice board, helpdesk and the account (shared pages) ---

/// Me: find a student, the notice board, help and the account on the shared
/// profile page (appearance, the role switcher, sign out).
class TeacherMeRoute extends GoRouteData with $TeacherMeRoute {
  /// Const.
  const TeacherMeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) => FeatureFlagsCubit(
      getIt<FeatureFlagsRepository>(),
      userId: _userId(context),
    )..start().ignore(),
    child: BlocBuilder<FeatureFlagsCubit, Map<String, bool>>(
      builder: (context, flags) {
        final helpdesk = flags['support'] ?? false;
        final can = _abilities(context).has;
        VoidCallback? go(GoRouteData route, {required bool allowed}) =>
            allowed ? () => route.push<void>(context) : null;
        return ProfilePage(
          onAppearance: () =>
              const TeacherAppearanceRoute().push<void>(context),
          unsentWarning: () => _unsentWarning(context),
          sections: [
            TeacherMeLinks(
              onMarks: go(
                const TeacherMarksRoute(),
                allowed:
                    can('assess_mark.enter_own') || can('assess_calendar.view'),
              ),
              onExemptions: go(
                const TeacherExemptionsRoute(),
                allowed: can('exemption.issue') || can('exemption.view_all'),
              ),
              onMeetings: go(
                const TeacherMeetingsRoute(),
                allowed:
                    (flags['communication'] ?? false) && can('ptmrequest.view'),
              ),
              onDiscipline: go(
                const TeacherDisciplineRoute(),
                allowed:
                    (flags['discipline'] ?? false) &&
                    can('discipline_record.view'),
              ),
              onChanges: go(
                const TeacherChangesRoute(),
                allowed: can('part_b.raise_teacher'),
              ),
              onPeer: go(
                const TeacherPeerRoute(),
                allowed: can('my_section.view') || can('peer_learning.view'),
              ),
              onStudents: () =>
                  const TeacherStudentsRoute().push<void>(context),
              onNotices: () => const TeacherNoticesRoute().push<void>(context),
              onHelpdesk: helpdesk
                  ? () => const TeacherHelpdeskRoute().push<void>(context)
                  : null,
              onNotifications: () =>
                  const TeacherNotificationPrefsRoute().push<void>(context),
              onSecurity: () =>
                  const TeacherSecurityRoute().push<void>(context),
              more: [
                if (can('counselling.view'))
                  CounsellingMeLinks(
                    onStudents: () =>
                        const WorkCounsellingRoute().push<void>(context),
                    onSessions: () => const WorkCounsellingSessionsRoute()
                        .push<void>(context),
                  )
                else
                  _sharedNotesLink(context),
                _staffLinks(context, flags),
              ],
            ),
          ],
        );
      },
    ),
  );
}

/// The sign-out warning while registers or marks are still on the phone
/// (signing out deletes the outbox), naming how many; `null` when nothing
/// waits.
Future<String?> _unsentWarning(BuildContext context) async {
  final t = Translations.of(context);
  final sync = context.read<OutboxSyncCubit>();
  await sync.recount();
  return unsentLine(
    t,
    registers: sync.state.registers.length,
    sheets: sync.state.marks.length,
  );
}

/// Me → the notice board (the shared page).
class TeacherNoticesRoute extends GoRouteData with $TeacherNoticesRoute {
  /// Const.
  const TeacherNoticesRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<NoticesRepository>();
    final userId = _userId(context);
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<NoticePage>(
          cached: () => repo.cachedNotices(userId: userId),
          fetch: () => repo.fetchNotices(userId: userId),
        )..start().ignore(),
        child: const NoticesPage(),
      ),
    );
  }
}

/// Me → Portal help (only while the `support` switch is on).
class TeacherHelpdeskRoute extends GoRouteData with $TeacherHelpdeskRoute {
  /// Const.
  const TeacherHelpdeskRoute();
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
              const TeacherNewTicketRoute().push<TicketCreated>(context),
          onOpen: (t) =>
              TeacherTicketRoute(name: t.id, $extra: t).push<void>(context),
        ),
      ),
    ),
  );
}

/// "Ask for help", a page sheet; phone and email come from the account.
class TeacherNewTicketRoute extends GoRouteData with $TeacherNewTicketRoute {
  /// Const.
  const TeacherNewTicketRoute();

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
class TeacherTicketRoute extends GoRouteData with $TeacherTicketRoute {
  /// Creates the route for ticket [name].
  const TeacherTicketRoute({required this.name, this.$extra});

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

/// Me → notification preferences (a teacher's categories).
class TeacherNotificationPrefsRoute extends GoRouteData
    with $TeacherNotificationPrefsRoute {
  /// Const.
  const TeacherNotificationPrefsRoute();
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
class TeacherSecurityRoute extends GoRouteData with $TeacherSecurityRoute {
  /// Const.
  const TeacherSecurityRoute();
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
              const TeacherChangePasswordRoute().push<void>(context),
          onSetUpTwoStep: () => const TeacherTwoStepRoute().push<bool>(context),
          onRecoveryCodes: () =>
              const TeacherRecoveryCodesRoute().push<void>(context),
        ),
      ),
    ),
  );
}

/// "Turn on two-step verification", a page sheet.
class TeacherTwoStepRoute extends GoRouteData with $TeacherTwoStepRoute {
  /// Const.
  const TeacherTwoStepRoute();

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
class TeacherRecoveryCodesRoute extends GoRouteData
    with $TeacherRecoveryCodesRoute {
  /// Const.
  const TeacherRecoveryCodesRoute();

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
class TeacherAppearanceRoute extends GoRouteData with $TeacherAppearanceRoute {
  /// Const.
  const TeacherAppearanceRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, const AppearancePage());
}

/// Change (or set a first) password, a page sheet.
class TeacherChangePasswordRoute extends GoRouteData
    with $TeacherChangePasswordRoute {
  /// Const.
  const TeacherChangePasswordRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    _withAction(ChangePasswordPage(hasPassword: _hasPassword(context))),
  );
}
