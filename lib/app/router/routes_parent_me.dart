part of 'routes.dart';

// --- parent Me: the Ward's own pages, fees, the college, the account ----------

/// Me: the Ward (switcher, About), their CRP and challans, the household
/// fees, the college and the account (the shared profile page).
class ParentMeRoute extends GoRouteData with $ParentMeRoute {
  /// Const.
  const ParentMeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    return BlocProvider(
      create: (_) =>
          FeatureFlagsCubit(getIt<FeatureFlagsRepository>(), userId: userId)
            ..start().ignore(),
      child: WardScope(
        title: Translations.of(context).profile.title,
        builder: (context, ward) =>
            BlocBuilder<FeatureFlagsCubit, Map<String, bool>>(
              builder: (context, flags) {
                final abilities = switch (context.read<AuthBloc>().state) {
                  AuthAuthenticated(:final abilities) => abilities,
                  _ => Abilities.none,
                };
                bool on(String flag) => flags[flag] ?? false;
                return ProfilePage(
                  onAppearance: () =>
                      const ParentAppearanceRoute().push<void>(context),
                  onRefresh: () => context.read<WardCubit>().refresh(),
                  sections: [
                    const ParentMeHeader(),
                    ParentMeLinks(
                      ward: ward,
                      onAbout: () =>
                          const ParentChildRoute().push<void>(context),
                      onCrp: () => const ParentCrpRoute().push<void>(context),
                      onChallans: () =>
                          const ParentChallansRoute().push<void>(context),
                      onFees: on('finance')
                          ? () => const ParentFeesRoute().push<void>(context)
                          : null,
                      onNotices: () =>
                          const ParentNoticesRoute().push<void>(context),
                      onGallery: on('gallery') && abilities.has('gallery.view')
                          ? () => const ParentGalleryRoute().push<void>(context)
                          : null,
                      onContact: () =>
                          const ParentContactRoute().push<void>(context),
                      onHelpdesk: on('support')
                          ? () =>
                                const ParentHelpdeskRoute().push<void>(context)
                          : null,
                      onNotifications: () =>
                          const ParentNotificationPrefsRoute().push<void>(
                            context,
                          ),
                      onSecurity: () =>
                          const ParentSecurityRoute().push<void>(context),
                    ),
                  ],
                );
              },
            ),
      ),
    );
  }
}

/// Me → About the Ward.
class ParentChildRoute extends GoRouteData with $ParentChildRoute {
  /// Const.
  const ParentChildRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _wardRead(
      context,
      title: Translations.of(context).profile.title,
      cached: (r, u) => r.cachedProfile(userId: u),
      fetch: (r, u) => r.fetchProfile(userId: u),
      page: (_, ward) => ChildPage(ward: ward),
    ),
  );
}

/// Me → the household's fees and bills, with each bill's bank voucher.
class ParentFeesRoute extends GoRouteData with $ParentFeesRoute {
  /// Const.
  const ParentFeesRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<WardsRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                FeesBloc(repo, userId: _userId(context))
                  ..add(const FeesEvent.started()),
          ),
          BlocProvider(
            create: (_) => StudentPdfCubit(repo, getIt<DocumentOpener>()),
          ),
        ],
        child: const FeesPage(),
      ),
    );
  }
}

/// Me → the Ward's printed challans.
class ParentChallansRoute extends GoRouteData with $ParentChallansRoute {
  /// Const.
  const ParentChallansRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _wardRead(
      context,
      title: Translations.of(context).parent.college.challansTitle,
      cached: (r, u) => r.cachedChallans(userId: u),
      fetch: (r, u) => r.fetchChallans(userId: u),
      page: (_, ward) => BlocProvider(
        create: (_) => StudentPdfCubit(
          PrintedChallans(_wardRepo(ward)),
          getIt<DocumentOpener>(),
        ),
        child: ChallansPage(ward: ward),
      ),
    ),
  );
}

/// Me → the Ward's Career Readiness.
class ParentCrpRoute extends GoRouteData with $ParentCrpRoute {
  /// Const.
  const ParentCrpRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _wardRead(
      context,
      title: Translations.of(context).parent.college.crpTitle,
      cached: (r, u) => r.cachedCrp(userId: u),
      fetch: (r, u) => r.fetchCrp(userId: u),
      page: (_, ward) => BlocProvider(
        create: (_) => CrpAppealCubit(_wardRepo(ward)),
        child: ParentCrpPage(ward: ward),
      ),
    ),
  );
}

/// Me → the notice board (account-wide).
class ParentNoticesRoute extends GoRouteData with $ParentNoticesRoute {
  /// Const.
  const ParentNoticesRoute();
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

/// Me → Contact the college (the Head of Academics' office).
class ParentContactRoute extends GoRouteData with $ParentContactRoute {
  /// Const.
  const ParentContactRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => FeatureFlagsCubit(
        getIt<FeatureFlagsRepository>(),
        userId: _userId(context),
      )..start().ignore(),
      child: WardScope(
        title: Translations.of(context).parent.college.contactTitle,
        builder: (context, ward) =>
            BlocSelector<FeatureFlagsCubit, Map<String, bool>, bool>(
              selector: (f) => f['support'] ?? false,
              builder: (context, helpdesk) => ContactPage(
                wardName: ward.firstName,
                onLeave: () => const ParentLeaveRoute().go(context),
                onMeetings: () =>
                    const ParentMeetingsRoute().push<void>(context),
                onFees: () => const ParentFeesRoute().push<void>(context),
                onHelpdesk: helpdesk
                    ? () => const ParentHelpdeskRoute().push<void>(context)
                    : null,
              ),
            ),
      ),
    ),
  );
}
