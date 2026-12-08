part of 'routes.dart';

// --- parent Me: gallery, helpdesk and the account (the shared pages) ----------

/// Me → Gallery.
class ParentGalleryRoute extends GoRouteData with $ParentGalleryRoute {
  /// Const.
  const ParentGalleryRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) =>
          AlbumsBloc(getIt<GalleryRepository>(), null, userId: _userId(context))
            ..add(const AlbumsEvent.started()),
      child: Builder(
        builder: (context) => GalleryPage(
          onOpen: (a) => ParentGalleryAlbumRoute(
            id: a.id,
            title: a.title,
            $extra: a,
          ).push<void>(context),
        ),
      ),
    ),
  );
}

/// Me → Gallery → an album.
class ParentGalleryAlbumRoute extends GoRouteData
    with $ParentGalleryAlbumRoute {
  /// Creates the route; [$extra] is the list's copy, shown while loading.
  const ParentGalleryAlbumRoute({
    required this.id,
    this.title = '',
    this.$extra,
  });

  /// The album id.
  final int id;

  /// Its title.
  final String title;

  /// The list's copy.
  final GalleryAlbum? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => AlbumBloc(
        getIt<GalleryRepository>(),
        id: id,
        userId: _userId(context),
        summary: $extra,
      )..add(const AlbumEvent.started()),
      child: Builder(
        builder: (context) => AlbumPage(
          title: title,
          onPhoto: (album, i) => ParentPhotoViewerRoute(
            id: album.id,
            index: i,
            $extra: album,
          ).push<void>(context),
        ),
      ),
    ),
  );
}

/// An album's photos full screen, over the tab bar.
class ParentPhotoViewerRoute extends GoRouteData with $ParentPhotoViewerRoute {
  /// Creates the route.
  const ParentPhotoViewerRoute({
    required this.id,
    required this.$extra,
    this.index = 0,
  });

  /// The album id.
  final int id;

  /// The photo to open at.
  final int index;

  /// The album with its photos.
  final GalleryAlbum $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _fade(
    state,
    BlocProvider(
      create: (_) => PhotoDownloadCubit(
        getIt<GalleryRepository>(),
        getIt<DocumentOpener>(),
        album: id,
      ),
      child: PhotoViewerPage(album: $extra, initialIndex: index),
    ),
  );
}

/// Me → Portal help (only while the `support` switch is on).
class ParentHelpdeskRoute extends GoRouteData with $ParentHelpdeskRoute {
  /// Const.
  const ParentHelpdeskRoute();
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
              const ParentNewTicketRoute().push<TicketCreated>(context),
          onOpen: (t) =>
              ParentTicketRoute(name: t.id, $extra: t).push<void>(context),
        ),
      ),
    ),
  );
}

/// "Ask for help", a page sheet; phone and email come from the account.
class ParentNewTicketRoute extends GoRouteData with $ParentNewTicketRoute {
  /// Const.
  const ParentNewTicketRoute();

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
class ParentTicketRoute extends GoRouteData with $ParentTicketRoute {
  /// Creates the route for ticket [name].
  const ParentTicketRoute({required this.name, this.$extra});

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

/// Me → notification preferences (the Guardian's categories; `parent.*`
/// ones locked by policy say so).
class ParentNotificationPrefsRoute extends GoRouteData
    with $ParentNotificationPrefsRoute {
  /// Const.
  const ParentNotificationPrefsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => NotificationPrefsBloc(
        getIt<NotificationPrefsRepository>(),
        userId: _userId(context),
      )..add(const NotificationPrefsEvent.started()),
      child: const NotificationPrefsPage(audience: PrefAudience.parent),
    ),
  );
}

/// Me → Password & security.
class ParentSecurityRoute extends GoRouteData with $ParentSecurityRoute {
  /// Const.
  const ParentSecurityRoute();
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
              const ParentChangePasswordRoute().push<void>(context),
          onSetUpTwoStep: () => const ParentTwoStepRoute().push<bool>(context),
          onRecoveryCodes: () =>
              const ParentRecoveryCodesRoute().push<void>(context),
        ),
      ),
    ),
  );
}

/// "Turn on two-step verification", a page sheet.
class ParentTwoStepRoute extends GoRouteData with $ParentTwoStepRoute {
  /// Const.
  const ParentTwoStepRoute();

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
class ParentRecoveryCodesRoute extends GoRouteData
    with $ParentRecoveryCodesRoute {
  /// Const.
  const ParentRecoveryCodesRoute();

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
class ParentAppearanceRoute extends GoRouteData with $ParentAppearanceRoute {
  /// Const.
  const ParentAppearanceRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, const AppearancePage());
}

/// Change (or set a first) password, a page sheet.
class ParentChangePasswordRoute extends GoRouteData
    with $ParentChangePasswordRoute {
  /// Const.
  const ParentChangePasswordRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    _withAction(ChangePasswordPage(hasPassword: _hasPassword(context))),
  );
}
