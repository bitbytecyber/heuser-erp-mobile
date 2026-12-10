part of 'routes.dart';

// --- parent shell ------------------------------------------------------------
//
// Tabs (PortalShellSpec.parent): Today · Attendance · Results · Inbox · Me.
// A Guardian's day is about the Ward: whether they are in college and what
// needs the family (Today), the attendance standing, calendar and leave that
// parents act on most (Attendance), how they are doing (Results, with
// homework, exams, appeals and subject changes one level down), the inbox,
// and Me for fees, the college and the account. The timetable, which a
// parent checks rather than lives in, sits under Today.

/// The Parent portal: five stateful branches under one tab bar.
@TypedStatefulShellRoute<ParentShellRoute>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<ParentTodayBranch>(
      routes: [
        TypedGoRoute<ParentRoute>(
          path: '/parent',
          routes: [
            TypedGoRoute<ParentTimetableRoute>(path: 'timetable'),
            TypedGoRoute<ParentMeetingsRoute>(path: 'meetings'),
            TypedGoRoute<ParentStepsRoute>(path: 'steps'),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<ParentAttendanceBranch>(
      routes: [
        TypedGoRoute<ParentAttendanceRoute>(
          path: '/parent/attendance',
          routes: [
            TypedGoRoute<ParentSubjectRoute>(path: 'subject/:course'),
            TypedGoRoute<ParentLeaveRoute>(
              path: 'leave',
              routes: [TypedGoRoute<ParentLeaveFormRoute>(path: 'new')],
            ),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<ParentResultsBranch>(
      routes: [
        TypedGoRoute<ParentResultsRoute>(
          path: '/parent/results',
          routes: [
            TypedGoRoute<ParentHomeworkRoute>(path: 'homework'),
            TypedGoRoute<ParentExamsRoute>(path: 'exams'),
            TypedGoRoute<ParentAppealsRoute>(path: 'appeals'),
            TypedGoRoute<ParentChangesRoute>(path: 'changes'),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<ParentInboxBranch>(
      routes: [TypedGoRoute<ParentInboxRoute>(path: '/parent/inbox')],
    ),
    TypedStatefulShellBranch<ParentMeBranch>(
      routes: [
        TypedGoRoute<ParentMeRoute>(
          path: '/parent/me',
          routes: [
            TypedGoRoute<ParentChildRoute>(path: 'child'),
            TypedGoRoute<ParentFeesRoute>(path: 'fees'),
            TypedGoRoute<ParentChallansRoute>(path: 'challans'),
            TypedGoRoute<ParentCrpRoute>(path: 'crp'),
            TypedGoRoute<ParentNoticesRoute>(path: 'notices'),
            TypedGoRoute<ParentContactRoute>(path: 'contact'),
            TypedGoRoute<ParentGalleryRoute>(
              path: 'gallery',
              routes: [
                TypedGoRoute<ParentGalleryAlbumRoute>(
                  path: 'album/:id',
                  routes: [
                    TypedGoRoute<ParentPhotoViewerRoute>(path: 'photos'),
                  ],
                ),
              ],
            ),
            TypedGoRoute<ParentHelpdeskRoute>(
              path: 'helpdesk',
              routes: [
                TypedGoRoute<ParentNewTicketRoute>(path: 'new'),
                TypedGoRoute<ParentTicketRoute>(path: 'ticket/:name'),
              ],
            ),
            TypedGoRoute<ParentNotificationPrefsRoute>(path: 'notifications'),
            TypedGoRoute<ParentSecurityRoute>(
              path: 'security',
              routes: [
                TypedGoRoute<ParentTwoStepRoute>(path: 'two-step'),
                TypedGoRoute<ParentRecoveryCodesRoute>(path: 'recovery-codes'),
              ],
            ),
            TypedGoRoute<ParentAppearanceRoute>(path: 'appearance'),
            TypedGoRoute<ParentChangePasswordRoute>(path: 'password'),
          ],
        ),
      ],
    ),
  ],
)
class ParentShellRoute extends StatefulShellRouteData {
  /// Const.
  const ParentShellRoute();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) => PortalShell(
    spec: PortalShellSpec.parent,
    navigationShell: navigationShell,
    onOpenLink: (link) {
      if (!_openParentLink(context, link)) {
        const ParentInboxRoute().go(context);
      }
    },
  );
}

/// Today branch.
class ParentTodayBranch extends StatefulShellBranchData {
  /// Const.
  const ParentTodayBranch();
}

/// Attendance branch.
class ParentAttendanceBranch extends StatefulShellBranchData {
  /// Const.
  const ParentAttendanceBranch();
}

/// Results branch.
class ParentResultsBranch extends StatefulShellBranchData {
  /// Const.
  const ParentResultsBranch();
}

/// Inbox branch.
class ParentInboxBranch extends StatefulShellBranchData {
  /// Const.
  const ParentInboxBranch();
}

/// Me branch.
class ParentMeBranch extends StatefulShellBranchData {
  /// Const.
  const ParentMeBranch();
}

/// The Ward repository for [ward].
WardRepository _wardRepo(Ward ward) => getIt<WardsRepository>().ward(ward.id);

/// A read-only Ward screen: [WardScope] (rebuilt per Ward) around a
/// `ReadCubit<T>` over the Ward's [cached] / [fetch], started at once.
Widget _wardRead<T>(
  BuildContext context, {
  required String title,
  required Future<T?> Function(WardRepository repo, int userId) cached,
  required Future<Result<T>> Function(WardRepository repo, int userId) fetch,
  required Widget Function(BuildContext context, Ward ward) page,
  Widget? placeholder,
}) {
  final userId = _userId(context);
  return WardScope(
    title: title,
    placeholder: placeholder,
    builder: (context, ward) {
      final repo = _wardRepo(ward);
      return BlocProvider(
        create: (_) => ReadCubit<T>(
          cached: () => cached(repo, userId),
          fetch: () => fetch(repo, userId),
        )..start().ignore(),
        child: Builder(builder: (context) => page(context, ward)),
      );
    },
  );
}
