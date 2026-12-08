part of 'routes.dart';

// --- student shell ------------------------------------------------------------

/// The Student portal: five stateful branches under one tab bar.
@TypedStatefulShellRoute<StudentShellRoute>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<StudentTodayBranch>(
      routes: [
        TypedGoRoute<StudentRoute>(
          path: '/student',
          routes: [
            TypedGoRoute<StudentTodayOverviewRoute>(path: 'overview'),
            TypedGoRoute<StudentTodayAppealsRoute>(path: 'appeals'),
            TypedGoRoute<StudentHomeworkRoute>(
              path: 'homework',
              routes: [
                TypedGoRoute<StudentHomeworkGuidedRoute>(path: 'guided-study'),
                TypedGoRoute<StudentHomeworkDetailRoute>(
                  path: ':id',
                  routes: [
                    TypedGoRoute<StudentHomeworkQuestionRoute>(
                      path: 'question/:question',
                    ),
                    TypedGoRoute<StudentHomeworkAskRoute>(path: 'ask'),
                  ],
                ),
              ],
            ),
            TypedGoRoute<StudentAttendanceRoute>(
              path: 'attendance',
              routes: [
                TypedGoRoute<StudentSubjectAttendanceRoute>(
                  path: 'subject/:course',
                ),
                TypedGoRoute<StudentAttendanceLeaveRoute>(
                  path: 'leave',
                  routes: [
                    TypedGoRoute<StudentAttendanceLeaveFormRoute>(path: 'new'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<StudentTimetableBranch>(
      routes: [TypedGoRoute<StudentTimetableRoute>(path: '/student/timetable')],
    ),
    TypedStatefulShellBranch<StudentResultsBranch>(
      routes: [TypedGoRoute<StudentResultsRoute>(path: '/student/results')],
    ),
    TypedStatefulShellBranch<StudentInboxBranch>(
      routes: [TypedGoRoute<StudentInboxRoute>(path: '/student/inbox')],
    ),
    TypedStatefulShellBranch<StudentMeBranch>(
      routes: [
        TypedGoRoute<StudentMeRoute>(
          path: '/student/me',
          routes: [
            TypedGoRoute<StudentAppearanceRoute>(path: 'appearance'),
            TypedGoRoute<StudentOverviewRoute>(
              path: 'overview',
              routes: [
                TypedGoRoute<StudentOverviewSubjectRoute>(
                  path: 'subject/:course',
                ),
              ],
            ),
            TypedGoRoute<StudentAppealsRoute>(path: 'appeals'),
            TypedGoRoute<StudentChangesRoute>(
              path: 'changes',
              routes: [TypedGoRoute<StudentChangeFormRoute>(path: 'new')],
            ),
            TypedGoRoute<StudentChangePasswordRoute>(path: 'password'),
            TypedGoRoute<StudentFeesRoute>(path: 'fees'),
            TypedGoRoute<StudentMeHomeworkRoute>(
              path: 'homework',
              routes: [
                TypedGoRoute<StudentMeHomeworkDetailRoute>(
                  path: ':id',
                  routes: [
                    TypedGoRoute<StudentMeHomeworkQuestionRoute>(
                      path: 'question/:question',
                    ),
                    TypedGoRoute<StudentMeHomeworkAskRoute>(path: 'ask'),
                  ],
                ),
              ],
            ),
            TypedGoRoute<StudentMeGuidedStudyRoute>(path: 'guided-study'),
            TypedGoRoute<StudentIdCardRoute>(path: 'id-card'),
            TypedGoRoute<StudentLeaveRoute>(
              path: 'leave',
              routes: [TypedGoRoute<StudentLeaveFormRoute>(path: 'new')],
            ),
            TypedGoRoute<StudentCounsellingRoute>(path: 'counselling'),
            TypedGoRoute<StudentCrpRoute>(path: 'crp'),
            TypedGoRoute<StudentPeerRoute>(
              path: 'peer-learning',
              routes: [TypedGoRoute<StudentPeerClassFormRoute>(path: 'new')],
            ),
            TypedGoRoute<StudentNotificationPrefsRoute>(path: 'notifications'),
            TypedGoRoute<StudentProfileEditRoute>(path: 'details'),
            TypedGoRoute<StudentDisciplineRoute>(
              path: 'discipline',
              routes: [TypedGoRoute<StudentDisciplineRecordRoute>(path: ':id')],
            ),
            TypedGoRoute<StudentLibraryRoute>(path: 'library'),
            TypedGoRoute<StudentGalleryRoute>(
              path: 'gallery',
              routes: [
                TypedGoRoute<StudentGalleryAlbumRoute>(
                  path: 'album/:id',
                  routes: [
                    TypedGoRoute<StudentPhotoViewerRoute>(path: 'photos'),
                  ],
                ),
              ],
            ),
            TypedGoRoute<StudentSecurityRoute>(
              path: 'security',
              routes: [
                TypedGoRoute<StudentTwoStepRoute>(path: 'two-step'),
                TypedGoRoute<StudentRecoveryCodesRoute>(path: 'recovery-codes'),
              ],
            ),
            TypedGoRoute<StudentHelpdeskRoute>(
              path: 'helpdesk',
              routes: [
                TypedGoRoute<StudentNewTicketRoute>(path: 'new'),
                TypedGoRoute<StudentTicketRoute>(path: 'ticket/:name'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
class StudentShellRoute extends StatefulShellRouteData {
  /// Const.
  const StudentShellRoute();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) => PortalShell(
    spec: PortalShellSpec.student,
    navigationShell: navigationShell,
    onOpenLink: (_) => _openStudentLink(context),
  );
}

/// Notification links are applicant-shaped today; a student's open Today.
void _openStudentLink(BuildContext context) => const StudentRoute().go(context);

/// Today branch.
class StudentTodayBranch extends StatefulShellBranchData {
  /// Const.
  const StudentTodayBranch();
}

/// Timetable branch.
class StudentTimetableBranch extends StatefulShellBranchData {
  /// Const.
  const StudentTimetableBranch();
}

/// Results branch.
class StudentResultsBranch extends StatefulShellBranchData {
  /// Const.
  const StudentResultsBranch();
}

/// Inbox branch.
class StudentInboxBranch extends StatefulShellBranchData {
  /// Const.
  const StudentInboxBranch();
}

/// Me branch.
class StudentMeBranch extends StatefulShellBranchData {
  /// Const.
  const StudentMeBranch();
}

/// Appearance (preset + mode).
class StudentAppearanceRoute extends GoRouteData with $StudentAppearanceRoute {
  /// Const.
  const StudentAppearanceRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, const AppearancePage());
}

/// Change (or set a first) password: a page sheet over the whole app.
class StudentChangePasswordRoute extends GoRouteData
    with $StudentChangePasswordRoute {
  /// Const.
  const StudentChangePasswordRoute();

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final user = context.read<AuthBloc>().state.userOrNull;
    return _sheet(
      state,
      _withAction(
        ChangePasswordPage(hasPassword: user?.hasUsablePassword ?? true),
      ),
    );
  }
}
