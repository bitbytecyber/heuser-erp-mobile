part of 'routes.dart';

// --- the student's Me tab -------------------------------------------------------

/// Me: the student's ID card and fees on top of the shared profile page
/// (account, security, sign-out).
class StudentMeRoute extends GoRouteData with $StudentMeRoute {
  /// Const.
  const StudentMeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final userId = context.read<AuthBloc>().state.userOrNull?.id ?? 0;
    final repo = getIt<StudentRepository>();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              IdCardBloc(repo, userId: userId)
                ..add(const IdCardEvent.started()),
        ),
        BlocProvider(
          create: (_) =>
              FeesBloc(repo, userId: userId)..add(const FeesEvent.started()),
        ),
        BlocProvider(
          create: (_) =>
              FeatureFlagsCubit(getIt<FeatureFlagsRepository>(), userId: userId)
                ..start().ignore(),
        ),
        BlocProvider(
          create: (_) =>
              AppealsBloc(getIt<AppealsRepository>(), repo, userId: userId)
                ..add(const AppealsEvent.started()),
        ),
      ],
      child: Builder(
        builder: (context) => ProfilePage(
          header: MeIdCard(
            campus: getIt<BrandingRepository>().current.displayName,
            onOpen: () => const StudentIdCardRoute().push<void>(context),
          ),
          sections: [
            FeesRow(onOpen: () => const StudentFeesRoute().push<void>(context)),
            RecordLinks(
              onOverview: () =>
                  const StudentOverviewRoute().push<void>(context),
              onChanges: () => const StudentChangesRoute().push<void>(context),
              onAppeals: () => const StudentAppealsRoute().push<void>(context),
            ),
            StudyLinks(
              onHomework: () =>
                  const StudentMeHomeworkRoute().push<void>(context),
              onGuidedStudy: () =>
                  const StudentMeGuidedStudyRoute().push<void>(context),
            ),
            MeLinks(
              onLeave: () => const StudentLeaveRoute().push<void>(context),
              onCounselling: () =>
                  const StudentCounsellingRoute().push<void>(context),
            ),
            BeyondClassLinks(
              onCrp: () => const StudentCrpRoute().push<void>(context),
              onPeer: () => const StudentPeerRoute().push<void>(context),
            ),
            BlocBuilder<FeatureFlagsCubit, Map<String, bool>>(
              builder: (context, flags) {
                final abilities = switch (context.read<AuthBloc>().state) {
                  AuthAuthenticated(:final abilities) => abilities,
                  _ => Abilities.none,
                };
                final show = CampusLinks.visible(flags, abilities.has);
                return CampusLinks(
                  onLibrary: show.library
                      ? () => const StudentLibraryRoute().push<void>(context)
                      : null,
                  onGallery: show.gallery
                      ? () => const StudentGalleryRoute().push<void>(context)
                      : null,
                  onDiscipline: show.discipline
                      ? () => const StudentDisciplineRoute().push<void>(context)
                      : null,
                );
              },
            ),
            BlocSelector<FeatureFlagsCubit, Map<String, bool>, bool>(
              selector: (f) => f['support'] ?? false,
              builder: (context, helpdesk) => HelpAccountLinks(
                showHelpdesk: helpdesk,
                onHelpdesk: () =>
                    const StudentHelpdeskRoute().push<void>(context),
                onNotifications: () =>
                    const StudentNotificationPrefsRoute().push<void>(context),
                onSecurity: () =>
                    const StudentSecurityRoute().push<void>(context),
              ),
            ),
          ],
          onRefresh: () async {
            context.read<IdCardBloc>().add(const IdCardEvent.refreshed());
            context.read<AppealsBloc>().add(const AppealsEvent.refreshed());
            final fees = context.read<FeesBloc>()
              ..add(const FeesEvent.refreshed(force: true));
            await fees.stream
                .firstWhere((s) => s is! FeesReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => fees.state,
                );
          },
          onAppearance: () =>
              const StudentAppearanceRoute().push<void>(context),
        ),
      ),
    );
  }
}
