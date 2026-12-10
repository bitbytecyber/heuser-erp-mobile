part of 'routes.dart';

// --- teacher shell -----------------------------------------------------------
//
// Tabs (PortalShellSpec.teacher): Today · Classes · Homework · Inbox · Me.
// A teacher's day runs class to class: what is on now and next, the
// registers to take and what waits to be marked (Today), the week (Classes),
// setting and marking homework and answering questions about it (Homework),
// the inbox, and Me for finding a student, the notice board and the account.
// The register, a student and the forms cover the tab bar.

/// The Teacher portal: five stateful branches under one tab bar.
@TypedStatefulShellRoute<TeacherShellRoute>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<TeacherTodayBranch>(
      routes: [TypedGoRoute<TeacherRoute>(path: '/teacher')],
    ),
    TypedStatefulShellBranch<TeacherClassesBranch>(
      routes: [TypedGoRoute<TeacherClassesRoute>(path: '/teacher/classes')],
    ),
    TypedStatefulShellBranch<TeacherHomeworkBranch>(
      routes: [
        TypedGoRoute<TeacherHomeworkRoute>(
          path: '/teacher/homework',
          routes: [
            TypedGoRoute<TeacherQueriesRoute>(
              path: 'questions',
              routes: [TypedGoRoute<TeacherQueryRoute>(path: ':id')],
            ),
            TypedGoRoute<TeacherHomeworkDetailRoute>(path: 'item/:id'),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<TeacherInboxBranch>(
      routes: [TypedGoRoute<TeacherInboxRoute>(path: '/teacher/inbox')],
    ),
    TypedStatefulShellBranch<TeacherMeBranch>(
      routes: [
        TypedGoRoute<TeacherMeRoute>(
          path: '/teacher/me',
          routes: [
            TypedGoRoute<TeacherNoticesRoute>(path: 'notices'),
            TypedGoRoute<TeacherHelpdeskRoute>(
              path: 'helpdesk',
              routes: [
                TypedGoRoute<TeacherNewTicketRoute>(path: 'new'),
                TypedGoRoute<TeacherTicketRoute>(path: 'ticket/:name'),
              ],
            ),
            TypedGoRoute<TeacherNotificationPrefsRoute>(path: 'notifications'),
            TypedGoRoute<TeacherSecurityRoute>(
              path: 'security',
              routes: [
                TypedGoRoute<TeacherTwoStepRoute>(path: 'two-step'),
                TypedGoRoute<TeacherRecoveryCodesRoute>(path: 'recovery-codes'),
              ],
            ),
            TypedGoRoute<TeacherAppearanceRoute>(path: 'appearance'),
            TypedGoRoute<TeacherChangePasswordRoute>(path: 'password'),
          ],
        ),
      ],
    ),
  ],
)
class TeacherShellRoute extends StatefulShellRouteData {
  /// Const.
  const TeacherShellRoute();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) => OutboxSyncScope(
    // Unsent registers and marks go on reconnect and resume, from any tab.
    create: () => OutboxSyncCubit(
      getIt<RegisterRepository>(),
      getIt<MarksRepository>(),
      userId: _userId(context),
      online: _online(),
    ),
    child: PortalShell(
      spec: PortalShellSpec.teacher,
      navigationShell: navigationShell,
      onOpenLink: (link) {
        if (!_openTeacherLink(context, link)) {
          const TeacherInboxRoute().go(context);
        }
      },
    ),
  );
}

/// Today branch.
class TeacherTodayBranch extends StatefulShellBranchData {
  /// Const.
  const TeacherTodayBranch();
}

/// Classes branch.
class TeacherClassesBranch extends StatefulShellBranchData {
  /// Const.
  const TeacherClassesBranch();
}

/// Homework branch.
class TeacherHomeworkBranch extends StatefulShellBranchData {
  /// Const.
  const TeacherHomeworkBranch();
}

/// Inbox branch.
class TeacherInboxBranch extends StatefulShellBranchData {
  /// Const.
  const TeacherInboxBranch();
}

/// Me branch.
class TeacherMeBranch extends StatefulShellBranchData {
  /// Const.
  const TeacherMeBranch();
}

/// Whether the signed-in account may mark registers (`att_session.mark`):
/// a marker on a section's rota, or the ADM. Without it Today shows no
/// registers at all (the server would refuse the day's list).
/// Online, as the register's send queue needs to know.
Stream<bool> _online() => getIt<ConnectivityService>().statusStream.map(
  (s) => s == NetworkStatus.online,
);
