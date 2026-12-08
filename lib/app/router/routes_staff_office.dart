part of 'routes.dart';

// --- staff: office work over the tab bar (announcements, the admissions
// office, the Helpdesk queue), reached from Me → Office and, for admissions,
// from Today's admissions card ------------------------------------------------

/// Whether the account may write and send announcements: it can add one and
/// publish it to its campus or the whole college.
bool _canSendAnnouncements(Abilities a) =>
    a.has('announcement.add') &&
    (a.has('announcement.publish_campus') ||
        a.has('announcement.publish_schoolwide'));

/// Me → Office: each row only while its module is on and the person may use
/// it (announcements: the `communication` switch, as the web's menu;
/// admissions: `admissions` and `adm_application.view`; the Helpdesk queue:
/// what `staff-portal/home/` says, the Admin group while `support` is on).
Widget? _officeLinks(
  BuildContext context,
  Map<String, bool> flags, {
  required bool helpdeskQueue,
}) {
  final a = _abilities(context);
  final t = Translations.of(context).staffPortal.me;
  final rows = [
    if ((flags['communication'] ?? false) && a.has('announcement.view'))
      HListTile(
        icon: HIcons.bell,
        title: t.announcementsRow,
        onTap: () => const StaffAnnouncementsRoute().push<void>(context),
      ),
    if ((flags['admissions'] ?? false) && a.has('adm_application.view'))
      HListTile(
        icon: HIcons.school,
        title: t.admissionsRow,
        onTap: () => const StaffAdmissionsRoute().push<void>(context),
      ),
    if (helpdeskQueue)
      HListTile(
        icon: HIcons.help,
        title: t.helpdeskQueueRow,
        onTap: () => const StaffHelpdeskQueueRoute().push<void>(context),
      ),
  ];
  return rows.isEmpty
      ? null
      : HListSection(header: t.officeSection, children: rows);
}

/// Announcements the person may see; "Write" for whoever may send.
@TypedGoRoute<StaffAnnouncementsRoute>(path: '/staff/announcements')
class StaffAnnouncementsRoute extends GoRouteData
    with $StaffAnnouncementsRoute {
  /// Const.
  const StaffAnnouncementsRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final send = _canSendAnnouncements(_abilities(context));
    return _slide(
      state,
      BlocProvider(
        create: (_) => AnnouncementsCubit(
          getIt<AnnouncementsRepository>(),
          userId: _userId(context),
        )..start().ignore(),
        child: Builder(
          builder: (context) => AnnouncementsListPage(
            onWrite: send
                ? () => const StaffComposeRoute().push<bool>(context)
                : null,
            onOpen: (a) async {
              final editable =
                  send &&
                  a.status == 'draft' &&
                  Audience.fromFilter(a.audienceFilter) != null;
              if (editable) {
                return await StaffComposeRoute($extra: a).push<bool>(context);
              }
              await StaffAnnouncementRoute(
                id: a.id,
                $extra: a,
              ).push<void>(context);
              return false;
            },
          ),
        ),
      ),
    );
  }
}

/// One announcement, read only.
@TypedGoRoute<StaffAnnouncementRoute>(path: '/staff/announcement/:id')
class StaffAnnouncementRoute extends GoRouteData with $StaffAnnouncementRoute {
  /// Creates the route for announcement [id].
  const StaffAnnouncementRoute({required this.id, this.$extra});

  /// The announcement's id.
  final int id;

  /// The announcement as listed.
  final Announcement? $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<AnnouncementsRepository>();
    final userId = _userId(context);
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<Announcement>(
          cached: () => repo.cachedOne(id, userId: userId),
          fetch: () => repo.fetchOne(id, userId: userId),
        )..start().ignore(),
        child: AnnouncementPage(listed: $extra ?? Announcement(id: id)),
      ),
    );
  }
}

/// The composer, a page sheet: a new announcement, or a saved draft
/// ([$extra]) to finish; pops `true` once saved or sent.
@TypedGoRoute<StaffComposeRoute>(path: '/staff/compose-announcement')
class StaffComposeRoute extends GoRouteData with $StaffComposeRoute {
  /// Creates the route.
  const StaffComposeRoute({this.$extra});

  /// The draft to finish.
  final Announcement? $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<AnnouncementsRepository>();
    final abilities = _abilities(context);
    final userId = _userId(context);
    final d = $extra;
    final draft = d == null
        ? const AnnouncementDraft()
        : AnnouncementDraft(
            id: d.id,
            title: d.title,
            body: bodyPlain(d.body),
            priority: d.priority == 'low' ? 'normal' : d.priority,
            audience: Audience.fromFilter(d.audienceFilter) ?? const Audience(),
          );
    Future<int?> campusOf() async {
      // One campus for a campus publisher; the whole college otherwise.
      if (!abilities.has('announcement.publish_campus')) return null;
      final c = await getIt<CampusSource>().campus(userId: userId);
      return c.valueOrNull;
    }

    return _sheet(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                ComposerCubit(repo, initial: draft, campusOf: campusOf),
          ),
          BlocProvider(
            create: (_) => LookupCubit<Audience, AudiencePreview>(
              (a) => repo.preview(a.toFilter()),
            ),
          ),
        ],
        child: Builder(
          builder: (context) => ComposerPage(
            onPick: (current) => HBottomSheet.show<Audience>(
              context,
              builder: (_) => MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (_) =>
                        LookupCubit<String, List<PersonOption>>(repo.people),
                  ),
                  BlocProvider(
                    create: (_) => ReadCubit<List<RoleOption>>(
                      cached: () async => null,
                      fetch: repo.roles,
                    )..start().ignore(),
                  ),
                ],
                child: AudienceSheet(
                  initial: current,
                  canFindPeople: abilities.has('user.view'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The Helpdesk queue (the Admin group).
@TypedGoRoute<StaffHelpdeskQueueRoute>(path: '/staff/helpdesk-queue')
class StaffHelpdeskQueueRoute extends GoRouteData
    with $StaffHelpdeskQueueRoute {
  /// Const.
  const StaffHelpdeskQueueRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<SupportRepository>();
    final userId = _userId(context);
    return _slide(
      state,
      BlocProvider(
        create: (_) => ReadCubit<MyTickets>(
          cached: () => repo.cachedQueue(userId: userId),
          fetch: () => repo.fetchQueue(userId: userId),
        )..start().ignore(),
        child: Builder(
          builder: (context) => HelpdeskQueuePage(
            onOpen: (x) => StaffQueueTicketRoute(
              name: x.id,
              $extra: x,
            ).push<void>(context).ignore(),
          ),
        ),
      ),
    );
  }
}

/// Someone else's ticket from the queue, read only.
@TypedGoRoute<StaffQueueTicketRoute>(path: '/staff/helpdesk-queue/:name')
class StaffQueueTicketRoute extends GoRouteData with $StaffQueueTicketRoute {
  /// Creates the route for ticket [name].
  const StaffQueueTicketRoute({required this.name, this.$extra});

  /// The ticket's name.
  final String name;

  /// The ticket as listed (with who raised it).
  final Ticket? $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final ticket = $extra ?? Ticket(id: name);
    final who = ticket.requester?.name ?? '';
    return _slide(
      state,
      BlocProvider(
        create: (_) => TicketThreadBloc(
          getIt<SupportRepository>(),
          name,
          userId: _userId(context),
        )..add(const TicketThreadEvent.started()),
        child: TicketThreadPage(
          ticket: ticket,
          requester: who.isEmpty
              ? Translations.of(context).helpdesk.requester
              : who,
        ),
      ),
    );
  }
}
