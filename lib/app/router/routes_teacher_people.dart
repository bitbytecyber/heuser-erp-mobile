part of 'routes.dart';

// --- teacher people: parent meetings, peer learning, exemptions --------------

/// Parent meeting requests addressed to the teacher.
@TypedGoRoute<TeacherMeetingsRoute>(
  path: '/teacher/meetings',
  routes: [TypedGoRoute<TeacherMeetingRoute>(path: ':id')],
)
class TeacherMeetingsRoute extends GoRouteData with $TeacherMeetingsRoute {
  /// Const.
  const TeacherMeetingsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<MeetingsRepository>();
    final add = _abilities(context).has('ptmrequest.add');
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<PtmPage>(
          cached: () => repo.cachedRequests(userId: userId),
          fetch: () => repo.fetchRequests(userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => MeetingsListPage(
            onOpen: (r) async {
              final read = context.read<ReadCubit<PtmPage>>();
              await TeacherMeetingRoute(
                id: r.id,
                $extra: r,
              ).push<void>(context);
              await read.refresh();
            },
            onInvite: !add
                ? null
                : () async {
                    final read = context.read<ReadCubit<PtmPage>>();
                    final made = await const TeacherNewMeetingRoute()
                        .push<PtmRequest>(context);
                    if (made != null) await read.refresh();
                  },
          ),
        ),
      ),
    );
  }
}

/// One meeting request.
class TeacherMeetingRoute extends GoRouteData with $TeacherMeetingRoute {
  /// Creates the route for request [id].
  const TeacherMeetingRoute({required this.id, this.$extra});

  /// The request.
  final String id;

  /// The request as listed.
  final PtmRequest? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<MeetingsRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<PtmRequest>(
              cached: () => repo.cachedRequest(id, userId: userId),
              fetch: () => repo.fetchRequest(id, userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => MeetingActions(repo)),
        ],
        child: MeetingDetailPage(
          summary: $extra ?? PtmRequest(id: id, student: 0),
          canRespond: _abilities(context).has('ptmrequest.respond'),
        ),
      ),
    );
  }
}

/// "Invite parents to a meeting", a page sheet.
@TypedGoRoute<TeacherNewMeetingRoute>(path: '/teacher/meeting-new')
class TeacherNewMeetingRoute extends GoRouteData with $TeacherNewMeetingRoute {
  /// Const.
  const TeacherNewMeetingRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<MeetingsRepository>();
    return _sheet(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => MeetingFormCubit(repo, userId: _userId(context)),
          ),
          BlocProvider(
            create: (_) =>
                LookupCubit<int, List<GuardianContact>>(repo.guardians),
          ),
        ],
        child: const MeetingFormPage(),
      ),
    );
  }
}

/// Peer learning in the teacher's subjects.
@TypedGoRoute<TeacherPeerRoute>(path: '/teacher/peer-learning')
class TeacherPeerRoute extends GoRouteData with $TeacherPeerRoute {
  /// Const.
  const TeacherPeerRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<PeerDecisionsRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<PeerOverview>(
              cached: () => repo.cachedOverview(userId: userId),
              fetch: () => repo.fetchOverview(userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => PeerActions(repo)),
        ],
        child: const PeerDecisionsPage(),
      ),
    );
  }
}

/// Exemptions the Issuer made (or their department's).
@TypedGoRoute<TeacherExemptionsRoute>(
  path: '/teacher/exemptions',
  routes: [TypedGoRoute<TeacherExemptionRoute>(path: ':id')],
)
class TeacherExemptionsRoute extends GoRouteData with $TeacherExemptionsRoute {
  /// Const.
  const TeacherExemptionsRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<ExemptionsRepository>();
    final issue = _abilities(context).has('exemption.issue');
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<ExemptionList>(
          cached: () => repo.cachedList('all', userId: userId),
          fetch: () => repo.fetchList('all', userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => ExemptionsListPage(
            onOpen: (e) async {
              final read = context.read<ReadCubit<ExemptionList>>();
              await TeacherExemptionRoute(
                id: e.id,
                $extra: e,
              ).push<void>(context);
              await read.refresh();
            },
            onNew: !issue
                ? null
                : () async {
                    final read = context.read<ReadCubit<ExemptionList>>();
                    final made = await const TeacherNewExemptionRoute()
                        .push<Exemption>(context);
                    if (made != null) await read.refresh();
                  },
          ),
        ),
      ),
    );
  }
}

/// One exemption.
class TeacherExemptionRoute extends GoRouteData with $TeacherExemptionRoute {
  /// Creates the route for exemption [id].
  const TeacherExemptionRoute({required this.id, this.$extra});

  /// The exemption.
  final int id;

  /// The exemption as listed.
  final Exemption? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<ExemptionsRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<Exemption>(
              cached: () async => $extra,
              fetch: () => repo.fetchOne(id),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => ExemptionActions(repo)),
        ],
        child: ExemptionDetailPage(summary: $extra ?? Exemption(id: id)),
      ),
    );
  }
}

/// "Pull students out", a page sheet over the Issuer's options.
@TypedGoRoute<TeacherNewExemptionRoute>(path: '/teacher/exemption-new')
class TeacherNewExemptionRoute extends GoRouteData
    with $TeacherNewExemptionRoute {
  /// Const.
  const TeacherNewExemptionRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final userId = _userId(context);
    final repo = getIt<ExemptionsRepository>();
    return _sheet(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ReadCubit<ExemptionOptions>(
              cached: () async => null,
              fetch: () => repo.options(userId: userId),
            )..start().ignore(),
          ),
          BlocProvider(create: (_) => ExemptionFormCubit(repo, userId: userId)),
          BlocProvider(
            create: (_) => LookupCubit<ExemptionDraft, ExemptPreview>(
              (d) => repo.preview(d, userId: userId),
            ),
          ),
        ],
        child:
            BlocConsumer<
              ReadCubit<ExemptionOptions>,
              ReadState<ExemptionOptions>
            >(
              // One department: it is the one issued for.
              listener: (context, s) {
                if (s case ReadReady(:final value)
                    when value.departments.length == 1) {
                  final only = value.departments.single.id;
                  context.read<ExemptionFormCubit>().edit(
                    (d) =>
                        d.department == null ? d.copyWith(department: only) : d,
                  );
                }
              },
              builder: (context, s) => ExemptionFormPage(
                options: switch (s) {
                  ReadReady(:final value) => value,
                  _ => null,
                },
                optionsFailed: s is ReadFailed<ExemptionOptions>,
              ),
            ),
      ),
    );
  }
}
