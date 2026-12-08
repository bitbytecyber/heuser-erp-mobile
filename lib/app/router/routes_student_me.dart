part of 'routes.dart';

// --- student Me sub-pages -------------------------------------------------------

/// The student's fees and bills, with bank challans.
class StudentFeesRoute extends GoRouteData with $StudentFeesRoute {
  /// Const.
  const StudentFeesRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<StudentRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => FeesBloc(
              repo,
              userId: context.read<AuthBloc>().state.userOrNull?.id ?? 0,
            )..add(const FeesEvent.started()),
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

/// "Show at the gate": the ID card full screen, over the tab bar.
class StudentIdCardRoute extends GoRouteData with $StudentIdCardRoute {
  /// Const.
  const StudentIdCardRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => IdCardBloc(
        getIt<StudentRepository>(),
        userId: context.read<AuthBloc>().state.userOrNull?.id ?? 0,
      )..add(const IdCardEvent.started()),
      child: IdCardGatePage(
        campus: getIt<BrandingRepository>().current.displayName,
      ),
    ),
  );
}

/// The student's leave requests and absences.
class StudentLeaveRoute extends GoRouteData with $StudentLeaveRoute {
  /// Const.
  const StudentLeaveRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    _leaveScreen(
      context,
      (context) => const StudentLeaveFormRoute().push<LeaveRow>(context),
    ),
  );
}

/// The Leave page with its bloc; [ask] opens "Ask for leave" from the
/// branch it was reached in (Me, or Attendance in Today).
Widget _leaveScreen(
  BuildContext context,
  Future<LeaveRow?> Function(BuildContext context) ask,
) => BlocProvider(
  create: (_) {
    final repo = getIt<StudentRepository>();
    final userId = context.read<AuthBloc>().state.userOrNull?.id ?? 0;
    return LeaveBloc(
      repo,
      userId: userId,
      restrictionAfter: (f) => restrictionBehind(f, repo, userId: userId),
    )..add(const LeaveEvent.started());
  },
  child: Builder(builder: (context) => LeavePage(onAsk: () => ask(context))),
);

/// "Ask for leave" with its cubit.
Widget _leaveForm() => BlocProvider(
  create: (_) =>
      LeaveFormCubit(getIt<StudentRepository>(), getIt<FilePickService>()),
  child: LeaveFormPage(now: DateTime.now()),
);

/// "Ask for leave", a page sheet over the whole app.
class StudentLeaveFormRoute extends GoRouteData with $StudentLeaveFormRoute {
  /// Const.
  const StudentLeaveFormRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _sheet(state, _leaveForm());
}

/// Counselling: sessions and commitments.
class StudentCounsellingRoute extends GoRouteData
    with $StudentCounsellingRoute {
  /// Const.
  const StudentCounsellingRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => CounsellingBloc(
        getIt<StudentRepository>(),
        userId: context.read<AuthBloc>().state.userOrNull?.id ?? 0,
      )..add(const CounsellingEvent.started()),
      child: const CounsellingPage(),
    ),
  );
}

/// Career Readiness: the student's places and open CRPs.
class StudentCrpRoute extends GoRouteData with $StudentCrpRoute {
  /// Const.
  const StudentCrpRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => CrpBloc(
        getIt<CrpRepository>(),
        getIt<StudentRepository>(),
        userId: context.read<AuthBloc>().state.userOrNull?.id ?? 0,
      )..add(const CrpEvent.started()),
      child: CrpPage(repo: getIt<CrpRepository>()),
    ),
  );
}

/// Peer Learning: join classes, or tutor.
class StudentPeerRoute extends GoRouteData with $StudentPeerRoute {
  /// Const.
  const StudentPeerRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => PeerBloc(
        getIt<PeerRepository>(),
        getIt<StudentRepository>(),
        userId: context.read<AuthBloc>().state.userOrNull?.id ?? 0,
      )..add(const PeerEvent.started()),
      child: Builder(
        builder: (context) => PeerPage(
          repo: getIt<PeerRepository>(),
          onNewClass: (peer) =>
              StudentPeerClassFormRoute($extra: peer)
                  .push<PeerClassRow>(context),
        ),
      ),
    ),
  );
}

/// "New Peer Learning class", a page sheet over the whole app.
class StudentPeerClassFormRoute extends GoRouteData
    with $StudentPeerClassFormRoute {
  /// Creates the route with the page payload (subjects, periods, rooms).
  const StudentPeerClassFormRoute({required this.$extra});

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  /// The Peer Learning payload.
  final StudentPeer $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final approved = approvedTutoring($extra.approvals);
    return _sheet(
      state,
      BlocProvider(
        create: (_) => ClassFormCubit(
          getIt<PeerRepository>(),
          approval: approved.length == 1 ? approved.single.id : null,
        ),
        child: ClassFormPage(peer: $extra, now: DateTime.now()),
      ),
    );
  }
}
