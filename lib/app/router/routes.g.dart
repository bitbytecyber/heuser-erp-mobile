// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $applicantShellRoute,
  $parentShellRoute,
  $splashRoute,
  $welcomeRoute,
  $loginRoute,
  $signupRoute,
  $verifyEmailRoute,
  $mfaRoute,
  $loginCodeRoute,
  $forgotPasswordRoute,
  $resetPasswordRoute,
  $socialChoiceRoute,
  $noPortalRoute,
  $staffShellRoute,
  $staffAdmissionsRoute,
  $staffApplicationsRoute,
  $staffApplicationRoute,
  $staffAnnouncementsRoute,
  $staffAnnouncementRoute,
  $staffComposeRoute,
  $staffHelpdeskQueueRoute,
  $staffQueueTicketRoute,
  $staffBoardRoute,
  $staffDecideRoute,
  $staffStudentRoute,
  $studentShellRoute,
  $teacherShellRoute,
  $teacherDisciplineRoute,
  $teacherNewDisciplineRoute,
  $teacherChangesRoute,
  $teacherNewChangeRoute,
  $teacherMarksRoute,
  $teacherQuizRoute,
  $teacherMeetingsRoute,
  $teacherNewMeetingRoute,
  $teacherPeerRoute,
  $teacherExemptionsRoute,
  $teacherNewExemptionRoute,
  $teacherRegisterRoute,
  $teacherStudentsRoute,
  $teacherNewHomeworkRoute,
  $workComplaintsRoute,
  $workFileComplaintRoute,
  $workCounsellingRoute,
  $workSessionFormRoute,
  $workCommitmentRoute,
  $workFreezeRoute,
  $workRecommendRoute,
  $workShareNoteRoute,
  $workMyLeaveRoute,
  $workApplyLeaveRoute,
  $workPayslipsRoute,
  $workMyAttendanceRoute,
  $workStaffCardRoute,
  $workHrRoute,
];

RouteBase get $applicantShellRoute => StatefulShellRouteData.$route(
  factory: $ApplicantShellRouteExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/apply',
          hasOverriddenOnExit: false,
          factory: $ApplicationsRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'application/:id',
              hasOverriddenOnExit: false,
              parentNavigatorKey: ApplicationRoute.$parentNavigatorKey,
              factory: $ApplicationRoute._fromState,
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/apply/notifications',
          hasOverriddenOnExit: false,
          factory: $NotificationsRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/apply/profile',
          hasOverriddenOnExit: false,
          factory: $ProfileRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'appearance',
              hasOverriddenOnExit: false,
              factory: $AppearanceRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'password',
              hasOverriddenOnExit: false,
              parentNavigatorKey: ChangePasswordRoute.$parentNavigatorKey,
              factory: $ChangePasswordRoute._fromState,
            ),
          ],
        ),
      ],
    ),
  ],
);

extension $ApplicantShellRouteExtension on ApplicantShellRoute {
  static ApplicantShellRoute _fromState(GoRouterState state) =>
      const ApplicantShellRoute();
}

mixin $ApplicationsRoute on GoRouteData {
  static ApplicationsRoute _fromState(GoRouterState state) =>
      const ApplicationsRoute();

  @override
  String get location => GoRouteData.$location('/apply');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ApplicationRoute on GoRouteData {
  static ApplicationRoute _fromState(GoRouterState state) => ApplicationRoute(
    id: int.parse(state.pathParameters['id']!),
    tab: state.uri.queryParameters['tab'],
    $extra: state.extra as Application?,
  );

  ApplicationRoute get _self => this as ApplicationRoute;

  @override
  String get location => GoRouteData.$location(
    '/apply/application/${Uri.encodeComponent(_self.id.toString())}',
    queryParams: {if (_self.tab != null) 'tab': _self.tab},
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $NotificationsRoute on GoRouteData {
  static NotificationsRoute _fromState(GoRouterState state) =>
      const NotificationsRoute();

  @override
  String get location => GoRouteData.$location('/apply/notifications');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ProfileRoute on GoRouteData {
  static ProfileRoute _fromState(GoRouterState state) => const ProfileRoute();

  @override
  String get location => GoRouteData.$location('/apply/profile');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AppearanceRoute on GoRouteData {
  static AppearanceRoute _fromState(GoRouterState state) =>
      const AppearanceRoute();

  @override
  String get location => GoRouteData.$location('/apply/profile/appearance');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ChangePasswordRoute on GoRouteData {
  static ChangePasswordRoute _fromState(GoRouterState state) =>
      const ChangePasswordRoute();

  @override
  String get location => GoRouteData.$location('/apply/profile/password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $parentShellRoute => StatefulShellRouteData.$route(
  factory: $ParentShellRouteExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/parent',
          hasOverriddenOnExit: false,
          factory: $ParentRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'timetable',
              hasOverriddenOnExit: false,
              factory: $ParentTimetableRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'meetings',
              hasOverriddenOnExit: false,
              factory: $ParentMeetingsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'steps',
              hasOverriddenOnExit: false,
              factory: $ParentStepsRoute._fromState,
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/parent/attendance',
          hasOverriddenOnExit: false,
          factory: $ParentAttendanceRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'subject/:course',
              hasOverriddenOnExit: false,
              factory: $ParentSubjectRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'leave',
              hasOverriddenOnExit: false,
              factory: $ParentLeaveRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'new',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: ParentLeaveFormRoute.$parentNavigatorKey,
                  factory: $ParentLeaveFormRoute._fromState,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/parent/results',
          hasOverriddenOnExit: false,
          factory: $ParentResultsRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'homework',
              hasOverriddenOnExit: false,
              factory: $ParentHomeworkRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'exams',
              hasOverriddenOnExit: false,
              factory: $ParentExamsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'appeals',
              hasOverriddenOnExit: false,
              factory: $ParentAppealsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'changes',
              hasOverriddenOnExit: false,
              factory: $ParentChangesRoute._fromState,
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/parent/inbox',
          hasOverriddenOnExit: false,
          factory: $ParentInboxRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/parent/me',
          hasOverriddenOnExit: false,
          factory: $ParentMeRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'child',
              hasOverriddenOnExit: false,
              factory: $ParentChildRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'fees',
              hasOverriddenOnExit: false,
              factory: $ParentFeesRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'challans',
              hasOverriddenOnExit: false,
              factory: $ParentChallansRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'crp',
              hasOverriddenOnExit: false,
              factory: $ParentCrpRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'notices',
              hasOverriddenOnExit: false,
              factory: $ParentNoticesRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'contact',
              hasOverriddenOnExit: false,
              factory: $ParentContactRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'gallery',
              hasOverriddenOnExit: false,
              factory: $ParentGalleryRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'album/:id',
                  hasOverriddenOnExit: false,
                  factory: $ParentGalleryAlbumRoute._fromState,
                  routes: [
                    GoRouteData.$route(
                      path: 'photos',
                      hasOverriddenOnExit: false,
                      parentNavigatorKey:
                          ParentPhotoViewerRoute.$parentNavigatorKey,
                      factory: $ParentPhotoViewerRoute._fromState,
                    ),
                  ],
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'helpdesk',
              hasOverriddenOnExit: false,
              factory: $ParentHelpdeskRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'new',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: ParentNewTicketRoute.$parentNavigatorKey,
                  factory: $ParentNewTicketRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'ticket/:name',
                  hasOverriddenOnExit: false,
                  factory: $ParentTicketRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'notifications',
              hasOverriddenOnExit: false,
              factory: $ParentNotificationPrefsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'security',
              hasOverriddenOnExit: false,
              factory: $ParentSecurityRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'two-step',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: ParentTwoStepRoute.$parentNavigatorKey,
                  factory: $ParentTwoStepRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'recovery-codes',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      ParentRecoveryCodesRoute.$parentNavigatorKey,
                  factory: $ParentRecoveryCodesRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'appearance',
              hasOverriddenOnExit: false,
              factory: $ParentAppearanceRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'password',
              hasOverriddenOnExit: false,
              parentNavigatorKey: ParentChangePasswordRoute.$parentNavigatorKey,
              factory: $ParentChangePasswordRoute._fromState,
            ),
          ],
        ),
      ],
    ),
  ],
);

extension $ParentShellRouteExtension on ParentShellRoute {
  static ParentShellRoute _fromState(GoRouterState state) =>
      const ParentShellRoute();
}

mixin $ParentRoute on GoRouteData {
  static ParentRoute _fromState(GoRouterState state) => const ParentRoute();

  @override
  String get location => GoRouteData.$location('/parent');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentTimetableRoute on GoRouteData {
  static ParentTimetableRoute _fromState(GoRouterState state) =>
      const ParentTimetableRoute();

  @override
  String get location => GoRouteData.$location('/parent/timetable');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentMeetingsRoute on GoRouteData {
  static ParentMeetingsRoute _fromState(GoRouterState state) =>
      const ParentMeetingsRoute();

  @override
  String get location => GoRouteData.$location('/parent/meetings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentStepsRoute on GoRouteData {
  static ParentStepsRoute _fromState(GoRouterState state) =>
      const ParentStepsRoute();

  @override
  String get location => GoRouteData.$location('/parent/steps');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentAttendanceRoute on GoRouteData {
  static ParentAttendanceRoute _fromState(GoRouterState state) =>
      const ParentAttendanceRoute();

  @override
  String get location => GoRouteData.$location('/parent/attendance');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentSubjectRoute on GoRouteData {
  static ParentSubjectRoute _fromState(GoRouterState state) =>
      ParentSubjectRoute(
        course: int.parse(state.pathParameters['course']!),
        name: state.uri.queryParameters['name'] ?? '',
      );

  ParentSubjectRoute get _self => this as ParentSubjectRoute;

  @override
  String get location => GoRouteData.$location(
    '/parent/attendance/subject/${Uri.encodeComponent(_self.course.toString())}',
    queryParams: {if (_self.name != '') 'name': _self.name},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentLeaveRoute on GoRouteData {
  static ParentLeaveRoute _fromState(GoRouterState state) =>
      const ParentLeaveRoute();

  @override
  String get location => GoRouteData.$location('/parent/attendance/leave');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentLeaveFormRoute on GoRouteData {
  static ParentLeaveFormRoute _fromState(GoRouterState state) =>
      const ParentLeaveFormRoute();

  @override
  String get location => GoRouteData.$location('/parent/attendance/leave/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentResultsRoute on GoRouteData {
  static ParentResultsRoute _fromState(GoRouterState state) =>
      const ParentResultsRoute();

  @override
  String get location => GoRouteData.$location('/parent/results');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentHomeworkRoute on GoRouteData {
  static ParentHomeworkRoute _fromState(GoRouterState state) =>
      const ParentHomeworkRoute();

  @override
  String get location => GoRouteData.$location('/parent/results/homework');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentExamsRoute on GoRouteData {
  static ParentExamsRoute _fromState(GoRouterState state) =>
      const ParentExamsRoute();

  @override
  String get location => GoRouteData.$location('/parent/results/exams');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentAppealsRoute on GoRouteData {
  static ParentAppealsRoute _fromState(GoRouterState state) =>
      const ParentAppealsRoute();

  @override
  String get location => GoRouteData.$location('/parent/results/appeals');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentChangesRoute on GoRouteData {
  static ParentChangesRoute _fromState(GoRouterState state) =>
      const ParentChangesRoute();

  @override
  String get location => GoRouteData.$location('/parent/results/changes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentInboxRoute on GoRouteData {
  static ParentInboxRoute _fromState(GoRouterState state) =>
      const ParentInboxRoute();

  @override
  String get location => GoRouteData.$location('/parent/inbox');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentMeRoute on GoRouteData {
  static ParentMeRoute _fromState(GoRouterState state) => const ParentMeRoute();

  @override
  String get location => GoRouteData.$location('/parent/me');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentChildRoute on GoRouteData {
  static ParentChildRoute _fromState(GoRouterState state) =>
      const ParentChildRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/child');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentFeesRoute on GoRouteData {
  static ParentFeesRoute _fromState(GoRouterState state) =>
      const ParentFeesRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/fees');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentChallansRoute on GoRouteData {
  static ParentChallansRoute _fromState(GoRouterState state) =>
      const ParentChallansRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/challans');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentCrpRoute on GoRouteData {
  static ParentCrpRoute _fromState(GoRouterState state) =>
      const ParentCrpRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/crp');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentNoticesRoute on GoRouteData {
  static ParentNoticesRoute _fromState(GoRouterState state) =>
      const ParentNoticesRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/notices');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentContactRoute on GoRouteData {
  static ParentContactRoute _fromState(GoRouterState state) =>
      const ParentContactRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/contact');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentGalleryRoute on GoRouteData {
  static ParentGalleryRoute _fromState(GoRouterState state) =>
      const ParentGalleryRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/gallery');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentGalleryAlbumRoute on GoRouteData {
  static ParentGalleryAlbumRoute _fromState(GoRouterState state) =>
      ParentGalleryAlbumRoute(
        id: int.parse(state.pathParameters['id']!),
        title: state.uri.queryParameters['title'] ?? '',
        $extra: state.extra as GalleryAlbum?,
      );

  ParentGalleryAlbumRoute get _self => this as ParentGalleryAlbumRoute;

  @override
  String get location => GoRouteData.$location(
    '/parent/me/gallery/album/${Uri.encodeComponent(_self.id.toString())}',
    queryParams: {if (_self.title != '') 'title': _self.title},
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $ParentPhotoViewerRoute on GoRouteData {
  static ParentPhotoViewerRoute _fromState(GoRouterState state) =>
      ParentPhotoViewerRoute(
        id: int.parse(state.pathParameters['id']!),
        index:
            _$convertMapValue('index', state.uri.queryParameters, int.parse) ??
            0,
        $extra: state.extra as GalleryAlbum,
      );

  ParentPhotoViewerRoute get _self => this as ParentPhotoViewerRoute;

  @override
  String get location => GoRouteData.$location(
    '/parent/me/gallery/album/${Uri.encodeComponent(_self.id.toString())}/photos',
    queryParams: {if (_self.index != 0) 'index': _self.index.toString()},
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $ParentHelpdeskRoute on GoRouteData {
  static ParentHelpdeskRoute _fromState(GoRouterState state) =>
      const ParentHelpdeskRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/helpdesk');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentNewTicketRoute on GoRouteData {
  static ParentNewTicketRoute _fromState(GoRouterState state) =>
      const ParentNewTicketRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/helpdesk/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentTicketRoute on GoRouteData {
  static ParentTicketRoute _fromState(GoRouterState state) => ParentTicketRoute(
    name: state.pathParameters['name']!,
    $extra: state.extra as Ticket?,
  );

  ParentTicketRoute get _self => this as ParentTicketRoute;

  @override
  String get location => GoRouteData.$location(
    '/parent/me/helpdesk/ticket/${Uri.encodeComponent(_self.name)}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $ParentNotificationPrefsRoute on GoRouteData {
  static ParentNotificationPrefsRoute _fromState(GoRouterState state) =>
      const ParentNotificationPrefsRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/notifications');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentSecurityRoute on GoRouteData {
  static ParentSecurityRoute _fromState(GoRouterState state) =>
      const ParentSecurityRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/security');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentTwoStepRoute on GoRouteData {
  static ParentTwoStepRoute _fromState(GoRouterState state) =>
      const ParentTwoStepRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/security/two-step');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentRecoveryCodesRoute on GoRouteData {
  static ParentRecoveryCodesRoute _fromState(GoRouterState state) =>
      const ParentRecoveryCodesRoute();

  @override
  String get location =>
      GoRouteData.$location('/parent/me/security/recovery-codes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentAppearanceRoute on GoRouteData {
  static ParentAppearanceRoute _fromState(GoRouterState state) =>
      const ParentAppearanceRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/appearance');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParentChangePasswordRoute on GoRouteData {
  static ParentChangePasswordRoute _fromState(GoRouterState state) =>
      const ParentChangePasswordRoute();

  @override
  String get location => GoRouteData.$location('/parent/me/password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

RouteBase get $splashRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $SplashRoute._fromState,
);

mixin $SplashRoute on GoRouteData {
  static SplashRoute _fromState(GoRouterState state) => const SplashRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $welcomeRoute => GoRouteData.$route(
  path: '/welcome',
  hasOverriddenOnExit: false,
  factory: $WelcomeRoute._fromState,
);

mixin $WelcomeRoute on GoRouteData {
  static WelcomeRoute _fromState(GoRouterState state) => const WelcomeRoute();

  @override
  String get location => GoRouteData.$location('/welcome');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginRoute => GoRouteData.$route(
  path: '/login',
  hasOverriddenOnExit: false,
  factory: $LoginRoute._fromState,
);

mixin $LoginRoute on GoRouteData {
  static LoginRoute _fromState(GoRouterState state) =>
      LoginRoute(email: state.uri.queryParameters['email']);

  LoginRoute get _self => this as LoginRoute;

  @override
  String get location => GoRouteData.$location(
    '/login',
    queryParams: {if (_self.email != null) 'email': _self.email},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $signupRoute => GoRouteData.$route(
  path: '/signup',
  hasOverriddenOnExit: false,
  factory: $SignupRoute._fromState,
);

mixin $SignupRoute on GoRouteData {
  static SignupRoute _fromState(GoRouterState state) => const SignupRoute();

  @override
  String get location => GoRouteData.$location('/signup');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $verifyEmailRoute => GoRouteData.$route(
  path: '/verify-email',
  hasOverriddenOnExit: false,
  factory: $VerifyEmailRoute._fromState,
);

mixin $VerifyEmailRoute on GoRouteData {
  static VerifyEmailRoute _fromState(GoRouterState state) =>
      const VerifyEmailRoute();

  @override
  String get location => GoRouteData.$location('/verify-email');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $mfaRoute => GoRouteData.$route(
  path: '/mfa',
  hasOverriddenOnExit: false,
  factory: $MfaRoute._fromState,
);

mixin $MfaRoute on GoRouteData {
  static MfaRoute _fromState(GoRouterState state) => const MfaRoute();

  @override
  String get location => GoRouteData.$location('/mfa');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginCodeRoute => GoRouteData.$route(
  path: '/login-code',
  hasOverriddenOnExit: false,
  factory: $LoginCodeRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'confirm',
      hasOverriddenOnExit: false,
      factory: $LoginCodeConfirmRoute._fromState,
    ),
  ],
);

mixin $LoginCodeRoute on GoRouteData {
  static LoginCodeRoute _fromState(GoRouterState state) =>
      const LoginCodeRoute();

  @override
  String get location => GoRouteData.$location('/login-code');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $LoginCodeConfirmRoute on GoRouteData {
  static LoginCodeConfirmRoute _fromState(GoRouterState state) =>
      const LoginCodeConfirmRoute();

  @override
  String get location => GoRouteData.$location('/login-code/confirm');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $forgotPasswordRoute => GoRouteData.$route(
  path: '/forgot-password',
  hasOverriddenOnExit: false,
  factory: $ForgotPasswordRoute._fromState,
);

mixin $ForgotPasswordRoute on GoRouteData {
  static ForgotPasswordRoute _fromState(GoRouterState state) =>
      const ForgotPasswordRoute();

  @override
  String get location => GoRouteData.$location('/forgot-password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $resetPasswordRoute => GoRouteData.$route(
  path: '/reset-password',
  hasOverriddenOnExit: false,
  factory: $ResetPasswordRoute._fromState,
);

mixin $ResetPasswordRoute on GoRouteData {
  static ResetPasswordRoute _fromState(GoRouterState state) =>
      ResetPasswordRoute(key: state.uri.queryParameters['key'] ?? '');

  ResetPasswordRoute get _self => this as ResetPasswordRoute;

  @override
  String get location => GoRouteData.$location(
    '/reset-password',
    queryParams: {if (_self.key != '') 'key': _self.key},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $socialChoiceRoute => GoRouteData.$route(
  path: '/social-choice',
  hasOverriddenOnExit: false,
  factory: $SocialChoiceRoute._fromState,
);

mixin $SocialChoiceRoute on GoRouteData {
  static SocialChoiceRoute _fromState(GoRouterState state) =>
      SocialChoiceRoute($extra: state.extra as SocialPrecheck);

  SocialChoiceRoute get _self => this as SocialChoiceRoute;

  @override
  String get location => GoRouteData.$location('/social-choice');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $noPortalRoute => GoRouteData.$route(
  path: '/no-portal',
  hasOverriddenOnExit: false,
  factory: $NoPortalRoute._fromState,
);

mixin $NoPortalRoute on GoRouteData {
  static NoPortalRoute _fromState(GoRouterState state) => const NoPortalRoute();

  @override
  String get location => GoRouteData.$location('/no-portal');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $staffShellRoute => StatefulShellRouteData.$route(
  factory: $StaffShellRouteExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/staff',
          hasOverriddenOnExit: false,
          factory: $StaffRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/staff/approvals',
          hasOverriddenOnExit: false,
          factory: $StaffApprovalsRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/staff/find',
          hasOverriddenOnExit: false,
          factory: $StaffFindRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/staff/inbox',
          hasOverriddenOnExit: false,
          factory: $StaffInboxRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/staff/me',
          hasOverriddenOnExit: false,
          factory: $StaffMeRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'helpdesk',
              hasOverriddenOnExit: false,
              factory: $StaffHelpdeskRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'new',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: StaffNewTicketRoute.$parentNavigatorKey,
                  factory: $StaffNewTicketRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'ticket/:name',
                  hasOverriddenOnExit: false,
                  factory: $StaffTicketRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'notifications',
              hasOverriddenOnExit: false,
              factory: $StaffNotificationPrefsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'security',
              hasOverriddenOnExit: false,
              factory: $StaffSecurityRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'two-step',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: StaffTwoStepRoute.$parentNavigatorKey,
                  factory: $StaffTwoStepRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'recovery-codes',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      StaffRecoveryCodesRoute.$parentNavigatorKey,
                  factory: $StaffRecoveryCodesRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'appearance',
              hasOverriddenOnExit: false,
              factory: $StaffAppearanceRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'password',
              hasOverriddenOnExit: false,
              parentNavigatorKey: StaffChangePasswordRoute.$parentNavigatorKey,
              factory: $StaffChangePasswordRoute._fromState,
            ),
          ],
        ),
      ],
    ),
  ],
);

extension $StaffShellRouteExtension on StaffShellRoute {
  static StaffShellRoute _fromState(GoRouterState state) =>
      const StaffShellRoute();
}

mixin $StaffRoute on GoRouteData {
  static StaffRoute _fromState(GoRouterState state) => const StaffRoute();

  @override
  String get location => GoRouteData.$location('/staff');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffApprovalsRoute on GoRouteData {
  static StaffApprovalsRoute _fromState(GoRouterState state) =>
      const StaffApprovalsRoute();

  @override
  String get location => GoRouteData.$location('/staff/approvals');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffFindRoute on GoRouteData {
  static StaffFindRoute _fromState(GoRouterState state) =>
      const StaffFindRoute();

  @override
  String get location => GoRouteData.$location('/staff/find');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffInboxRoute on GoRouteData {
  static StaffInboxRoute _fromState(GoRouterState state) =>
      const StaffInboxRoute();

  @override
  String get location => GoRouteData.$location('/staff/inbox');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffMeRoute on GoRouteData {
  static StaffMeRoute _fromState(GoRouterState state) => const StaffMeRoute();

  @override
  String get location => GoRouteData.$location('/staff/me');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffHelpdeskRoute on GoRouteData {
  static StaffHelpdeskRoute _fromState(GoRouterState state) =>
      const StaffHelpdeskRoute();

  @override
  String get location => GoRouteData.$location('/staff/me/helpdesk');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffNewTicketRoute on GoRouteData {
  static StaffNewTicketRoute _fromState(GoRouterState state) =>
      const StaffNewTicketRoute();

  @override
  String get location => GoRouteData.$location('/staff/me/helpdesk/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffTicketRoute on GoRouteData {
  static StaffTicketRoute _fromState(GoRouterState state) => StaffTicketRoute(
    name: state.pathParameters['name']!,
    $extra: state.extra as Ticket?,
  );

  StaffTicketRoute get _self => this as StaffTicketRoute;

  @override
  String get location => GoRouteData.$location(
    '/staff/me/helpdesk/ticket/${Uri.encodeComponent(_self.name)}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $StaffNotificationPrefsRoute on GoRouteData {
  static StaffNotificationPrefsRoute _fromState(GoRouterState state) =>
      const StaffNotificationPrefsRoute();

  @override
  String get location => GoRouteData.$location('/staff/me/notifications');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffSecurityRoute on GoRouteData {
  static StaffSecurityRoute _fromState(GoRouterState state) =>
      const StaffSecurityRoute();

  @override
  String get location => GoRouteData.$location('/staff/me/security');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffTwoStepRoute on GoRouteData {
  static StaffTwoStepRoute _fromState(GoRouterState state) =>
      const StaffTwoStepRoute();

  @override
  String get location => GoRouteData.$location('/staff/me/security/two-step');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffRecoveryCodesRoute on GoRouteData {
  static StaffRecoveryCodesRoute _fromState(GoRouterState state) =>
      const StaffRecoveryCodesRoute();

  @override
  String get location =>
      GoRouteData.$location('/staff/me/security/recovery-codes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffAppearanceRoute on GoRouteData {
  static StaffAppearanceRoute _fromState(GoRouterState state) =>
      const StaffAppearanceRoute();

  @override
  String get location => GoRouteData.$location('/staff/me/appearance');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StaffChangePasswordRoute on GoRouteData {
  static StaffChangePasswordRoute _fromState(GoRouterState state) =>
      const StaffChangePasswordRoute();

  @override
  String get location => GoRouteData.$location('/staff/me/password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $staffAdmissionsRoute => GoRouteData.$route(
  path: '/staff/admissions',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffAdmissionsRoute.$parentNavigatorKey,
  factory: $StaffAdmissionsRoute._fromState,
);

mixin $StaffAdmissionsRoute on GoRouteData {
  static StaffAdmissionsRoute _fromState(GoRouterState state) =>
      const StaffAdmissionsRoute();

  @override
  String get location => GoRouteData.$location('/staff/admissions');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $staffApplicationsRoute => GoRouteData.$route(
  path: '/staff/admissions/all',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffApplicationsRoute.$parentNavigatorKey,
  factory: $StaffApplicationsRoute._fromState,
);

mixin $StaffApplicationsRoute on GoRouteData {
  static StaffApplicationsRoute _fromState(GoRouterState state) =>
      const StaffApplicationsRoute();

  @override
  String get location => GoRouteData.$location('/staff/admissions/all');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $staffApplicationRoute => GoRouteData.$route(
  path: '/staff/admissions/application/:id',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffApplicationRoute.$parentNavigatorKey,
  factory: $StaffApplicationRoute._fromState,
);

mixin $StaffApplicationRoute on GoRouteData {
  static StaffApplicationRoute _fromState(GoRouterState state) =>
      StaffApplicationRoute(
        id: int.parse(state.pathParameters['id']!),
        $extra: state.extra as ApplicationArgs?,
      );

  StaffApplicationRoute get _self => this as StaffApplicationRoute;

  @override
  String get location => GoRouteData.$location(
    '/staff/admissions/application/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $staffAnnouncementsRoute => GoRouteData.$route(
  path: '/staff/announcements',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffAnnouncementsRoute.$parentNavigatorKey,
  factory: $StaffAnnouncementsRoute._fromState,
);

mixin $StaffAnnouncementsRoute on GoRouteData {
  static StaffAnnouncementsRoute _fromState(GoRouterState state) =>
      const StaffAnnouncementsRoute();

  @override
  String get location => GoRouteData.$location('/staff/announcements');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $staffAnnouncementRoute => GoRouteData.$route(
  path: '/staff/announcement/:id',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffAnnouncementRoute.$parentNavigatorKey,
  factory: $StaffAnnouncementRoute._fromState,
);

mixin $StaffAnnouncementRoute on GoRouteData {
  static StaffAnnouncementRoute _fromState(GoRouterState state) =>
      StaffAnnouncementRoute(
        id: int.parse(state.pathParameters['id']!),
        $extra: state.extra as Announcement?,
      );

  StaffAnnouncementRoute get _self => this as StaffAnnouncementRoute;

  @override
  String get location => GoRouteData.$location(
    '/staff/announcement/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $staffComposeRoute => GoRouteData.$route(
  path: '/staff/compose-announcement',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffComposeRoute.$parentNavigatorKey,
  factory: $StaffComposeRoute._fromState,
);

mixin $StaffComposeRoute on GoRouteData {
  static StaffComposeRoute _fromState(GoRouterState state) =>
      StaffComposeRoute($extra: state.extra as Announcement?);

  StaffComposeRoute get _self => this as StaffComposeRoute;

  @override
  String get location => GoRouteData.$location('/staff/compose-announcement');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $staffHelpdeskQueueRoute => GoRouteData.$route(
  path: '/staff/helpdesk-queue',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffHelpdeskQueueRoute.$parentNavigatorKey,
  factory: $StaffHelpdeskQueueRoute._fromState,
);

mixin $StaffHelpdeskQueueRoute on GoRouteData {
  static StaffHelpdeskQueueRoute _fromState(GoRouterState state) =>
      const StaffHelpdeskQueueRoute();

  @override
  String get location => GoRouteData.$location('/staff/helpdesk-queue');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $staffQueueTicketRoute => GoRouteData.$route(
  path: '/staff/helpdesk-queue/:name',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffQueueTicketRoute.$parentNavigatorKey,
  factory: $StaffQueueTicketRoute._fromState,
);

mixin $StaffQueueTicketRoute on GoRouteData {
  static StaffQueueTicketRoute _fromState(GoRouterState state) =>
      StaffQueueTicketRoute(
        name: state.pathParameters['name']!,
        $extra: state.extra as Ticket?,
      );

  StaffQueueTicketRoute get _self => this as StaffQueueTicketRoute;

  @override
  String get location => GoRouteData.$location(
    '/staff/helpdesk-queue/${Uri.encodeComponent(_self.name)}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $staffBoardRoute => GoRouteData.$route(
  path: '/staff/board',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffBoardRoute.$parentNavigatorKey,
  factory: $StaffBoardRoute._fromState,
);

mixin $StaffBoardRoute on GoRouteData {
  static StaffBoardRoute _fromState(GoRouterState state) =>
      StaffBoardRoute($extra: state.extra as StaffBoardArgs?);

  StaffBoardRoute get _self => this as StaffBoardRoute;

  @override
  String get location => GoRouteData.$location('/staff/board');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $staffDecideRoute => GoRouteData.$route(
  path: '/staff/decide',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffDecideRoute.$parentNavigatorKey,
  factory: $StaffDecideRoute._fromState,
);

mixin $StaffDecideRoute on GoRouteData {
  static StaffDecideRoute _fromState(GoRouterState state) =>
      StaffDecideRoute($extra: state.extra as ApprovalItem?);

  StaffDecideRoute get _self => this as StaffDecideRoute;

  @override
  String get location => GoRouteData.$location('/staff/decide');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $staffStudentRoute => GoRouteData.$route(
  path: '/staff/student/:id',
  hasOverriddenOnExit: false,
  parentNavigatorKey: StaffStudentRoute.$parentNavigatorKey,
  factory: $StaffStudentRoute._fromState,
);

mixin $StaffStudentRoute on GoRouteData {
  static StaffStudentRoute _fromState(GoRouterState state) => StaffStudentRoute(
    id: int.parse(state.pathParameters['id']!),
    $extra: state.extra as FoundStudent?,
  );

  StaffStudentRoute get _self => this as StaffStudentRoute;

  @override
  String get location => GoRouteData.$location(
    '/staff/student/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $studentShellRoute => StatefulShellRouteData.$route(
  factory: $StudentShellRouteExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/student',
          hasOverriddenOnExit: false,
          factory: $StudentRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'overview',
              hasOverriddenOnExit: false,
              factory: $StudentTodayOverviewRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'appeals',
              hasOverriddenOnExit: false,
              factory: $StudentTodayAppealsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'homework',
              hasOverriddenOnExit: false,
              factory: $StudentHomeworkRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'guided-study',
                  hasOverriddenOnExit: false,
                  factory: $StudentHomeworkGuidedRoute._fromState,
                ),
                GoRouteData.$route(
                  path: ':id',
                  hasOverriddenOnExit: false,
                  factory: $StudentHomeworkDetailRoute._fromState,
                  routes: [
                    GoRouteData.$route(
                      path: 'question/:question',
                      hasOverriddenOnExit: false,
                      factory: $StudentHomeworkQuestionRoute._fromState,
                    ),
                    GoRouteData.$route(
                      path: 'ask',
                      hasOverriddenOnExit: false,
                      parentNavigatorKey:
                          StudentHomeworkAskRoute.$parentNavigatorKey,
                      factory: $StudentHomeworkAskRoute._fromState,
                    ),
                  ],
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'attendance',
              hasOverriddenOnExit: false,
              factory: $StudentAttendanceRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'subject/:course',
                  hasOverriddenOnExit: false,
                  factory: $StudentSubjectAttendanceRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'leave',
                  hasOverriddenOnExit: false,
                  factory: $StudentAttendanceLeaveRoute._fromState,
                  routes: [
                    GoRouteData.$route(
                      path: 'new',
                      hasOverriddenOnExit: false,
                      parentNavigatorKey:
                          StudentAttendanceLeaveFormRoute.$parentNavigatorKey,
                      factory: $StudentAttendanceLeaveFormRoute._fromState,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/student/timetable',
          hasOverriddenOnExit: false,
          factory: $StudentTimetableRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/student/results',
          hasOverriddenOnExit: false,
          factory: $StudentResultsRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/student/inbox',
          hasOverriddenOnExit: false,
          factory: $StudentInboxRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/student/me',
          hasOverriddenOnExit: false,
          factory: $StudentMeRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'appearance',
              hasOverriddenOnExit: false,
              factory: $StudentAppearanceRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'overview',
              hasOverriddenOnExit: false,
              factory: $StudentOverviewRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'subject/:course',
                  hasOverriddenOnExit: false,
                  factory: $StudentOverviewSubjectRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'appeals',
              hasOverriddenOnExit: false,
              factory: $StudentAppealsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'changes',
              hasOverriddenOnExit: false,
              factory: $StudentChangesRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'new',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      StudentChangeFormRoute.$parentNavigatorKey,
                  factory: $StudentChangeFormRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'password',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  StudentChangePasswordRoute.$parentNavigatorKey,
              factory: $StudentChangePasswordRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'fees',
              hasOverriddenOnExit: false,
              factory: $StudentFeesRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'homework',
              hasOverriddenOnExit: false,
              factory: $StudentMeHomeworkRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: ':id',
                  hasOverriddenOnExit: false,
                  factory: $StudentMeHomeworkDetailRoute._fromState,
                  routes: [
                    GoRouteData.$route(
                      path: 'question/:question',
                      hasOverriddenOnExit: false,
                      factory: $StudentMeHomeworkQuestionRoute._fromState,
                    ),
                    GoRouteData.$route(
                      path: 'ask',
                      hasOverriddenOnExit: false,
                      parentNavigatorKey:
                          StudentMeHomeworkAskRoute.$parentNavigatorKey,
                      factory: $StudentMeHomeworkAskRoute._fromState,
                    ),
                  ],
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'guided-study',
              hasOverriddenOnExit: false,
              factory: $StudentMeGuidedStudyRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'id-card',
              hasOverriddenOnExit: false,
              parentNavigatorKey: StudentIdCardRoute.$parentNavigatorKey,
              factory: $StudentIdCardRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'leave',
              hasOverriddenOnExit: false,
              factory: $StudentLeaveRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'new',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: StudentLeaveFormRoute.$parentNavigatorKey,
                  factory: $StudentLeaveFormRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'counselling',
              hasOverriddenOnExit: false,
              factory: $StudentCounsellingRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'crp',
              hasOverriddenOnExit: false,
              factory: $StudentCrpRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'peer-learning',
              hasOverriddenOnExit: false,
              factory: $StudentPeerRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'new',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      StudentPeerClassFormRoute.$parentNavigatorKey,
                  factory: $StudentPeerClassFormRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'notifications',
              hasOverriddenOnExit: false,
              factory: $StudentNotificationPrefsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'details',
              hasOverriddenOnExit: false,
              parentNavigatorKey: StudentProfileEditRoute.$parentNavigatorKey,
              factory: $StudentProfileEditRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'discipline',
              hasOverriddenOnExit: false,
              factory: $StudentDisciplineRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: ':id',
                  hasOverriddenOnExit: false,
                  factory: $StudentDisciplineRecordRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'library',
              hasOverriddenOnExit: false,
              factory: $StudentLibraryRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'gallery',
              hasOverriddenOnExit: false,
              factory: $StudentGalleryRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'album/:id',
                  hasOverriddenOnExit: false,
                  factory: $StudentGalleryAlbumRoute._fromState,
                  routes: [
                    GoRouteData.$route(
                      path: 'photos',
                      hasOverriddenOnExit: false,
                      parentNavigatorKey:
                          StudentPhotoViewerRoute.$parentNavigatorKey,
                      factory: $StudentPhotoViewerRoute._fromState,
                    ),
                  ],
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'security',
              hasOverriddenOnExit: false,
              factory: $StudentSecurityRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'two-step',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: StudentTwoStepRoute.$parentNavigatorKey,
                  factory: $StudentTwoStepRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'recovery-codes',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      StudentRecoveryCodesRoute.$parentNavigatorKey,
                  factory: $StudentRecoveryCodesRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'helpdesk',
              hasOverriddenOnExit: false,
              factory: $StudentHelpdeskRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'new',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: StudentNewTicketRoute.$parentNavigatorKey,
                  factory: $StudentNewTicketRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'ticket/:name',
                  hasOverriddenOnExit: false,
                  factory: $StudentTicketRoute._fromState,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

extension $StudentShellRouteExtension on StudentShellRoute {
  static StudentShellRoute _fromState(GoRouterState state) =>
      const StudentShellRoute();
}

mixin $StudentRoute on GoRouteData {
  static StudentRoute _fromState(GoRouterState state) => const StudentRoute();

  @override
  String get location => GoRouteData.$location('/student');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentTodayOverviewRoute on GoRouteData {
  static StudentTodayOverviewRoute _fromState(GoRouterState state) =>
      const StudentTodayOverviewRoute();

  @override
  String get location => GoRouteData.$location('/student/overview');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentTodayAppealsRoute on GoRouteData {
  static StudentTodayAppealsRoute _fromState(GoRouterState state) =>
      const StudentTodayAppealsRoute();

  @override
  String get location => GoRouteData.$location('/student/appeals');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentHomeworkRoute on GoRouteData {
  static StudentHomeworkRoute _fromState(GoRouterState state) =>
      const StudentHomeworkRoute();

  @override
  String get location => GoRouteData.$location('/student/homework');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentHomeworkGuidedRoute on GoRouteData {
  static StudentHomeworkGuidedRoute _fromState(GoRouterState state) =>
      const StudentHomeworkGuidedRoute();

  @override
  String get location =>
      GoRouteData.$location('/student/homework/guided-study');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentHomeworkDetailRoute on GoRouteData {
  static StudentHomeworkDetailRoute _fromState(GoRouterState state) =>
      StudentHomeworkDetailRoute(
        id: state.pathParameters['id']!,
        title: state.uri.queryParameters['title'] ?? '',
      );

  StudentHomeworkDetailRoute get _self => this as StudentHomeworkDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/homework/${Uri.encodeComponent(_self.id)}',
    queryParams: {if (_self.title != '') 'title': _self.title},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentHomeworkQuestionRoute on GoRouteData {
  static StudentHomeworkQuestionRoute _fromState(GoRouterState state) =>
      StudentHomeworkQuestionRoute(
        id: state.pathParameters['id']!,
        question: state.pathParameters['question']!,
        subject: state.uri.queryParameters['subject'] ?? '',
      );

  StudentHomeworkQuestionRoute get _self =>
      this as StudentHomeworkQuestionRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/homework/${Uri.encodeComponent(_self.id)}/question/${Uri.encodeComponent(_self.question)}',
    queryParams: {if (_self.subject != '') 'subject': _self.subject},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentHomeworkAskRoute on GoRouteData {
  static StudentHomeworkAskRoute _fromState(GoRouterState state) =>
      StudentHomeworkAskRoute(
        id: state.pathParameters['id']!,
        teacher: state.uri.queryParameters['teacher'],
      );

  StudentHomeworkAskRoute get _self => this as StudentHomeworkAskRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/homework/${Uri.encodeComponent(_self.id)}/ask',
    queryParams: {if (_self.teacher != null) 'teacher': _self.teacher},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentAttendanceRoute on GoRouteData {
  static StudentAttendanceRoute _fromState(GoRouterState state) =>
      const StudentAttendanceRoute();

  @override
  String get location => GoRouteData.$location('/student/attendance');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentSubjectAttendanceRoute on GoRouteData {
  static StudentSubjectAttendanceRoute _fromState(GoRouterState state) =>
      StudentSubjectAttendanceRoute(
        course: int.parse(state.pathParameters['course']!),
        name: state.uri.queryParameters['name'] ?? '',
      );

  StudentSubjectAttendanceRoute get _self =>
      this as StudentSubjectAttendanceRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/attendance/subject/${Uri.encodeComponent(_self.course.toString())}',
    queryParams: {if (_self.name != '') 'name': _self.name},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentAttendanceLeaveRoute on GoRouteData {
  static StudentAttendanceLeaveRoute _fromState(GoRouterState state) =>
      const StudentAttendanceLeaveRoute();

  @override
  String get location => GoRouteData.$location('/student/attendance/leave');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentAttendanceLeaveFormRoute on GoRouteData {
  static StudentAttendanceLeaveFormRoute _fromState(GoRouterState state) =>
      const StudentAttendanceLeaveFormRoute();

  @override
  String get location => GoRouteData.$location('/student/attendance/leave/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentTimetableRoute on GoRouteData {
  static StudentTimetableRoute _fromState(GoRouterState state) =>
      const StudentTimetableRoute();

  @override
  String get location => GoRouteData.$location('/student/timetable');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentResultsRoute on GoRouteData {
  static StudentResultsRoute _fromState(GoRouterState state) =>
      const StudentResultsRoute();

  @override
  String get location => GoRouteData.$location('/student/results');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentInboxRoute on GoRouteData {
  static StudentInboxRoute _fromState(GoRouterState state) =>
      const StudentInboxRoute();

  @override
  String get location => GoRouteData.$location('/student/inbox');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentMeRoute on GoRouteData {
  static StudentMeRoute _fromState(GoRouterState state) =>
      const StudentMeRoute();

  @override
  String get location => GoRouteData.$location('/student/me');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentAppearanceRoute on GoRouteData {
  static StudentAppearanceRoute _fromState(GoRouterState state) =>
      const StudentAppearanceRoute();

  @override
  String get location => GoRouteData.$location('/student/me/appearance');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentOverviewRoute on GoRouteData {
  static StudentOverviewRoute _fromState(GoRouterState state) =>
      const StudentOverviewRoute();

  @override
  String get location => GoRouteData.$location('/student/me/overview');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentOverviewSubjectRoute on GoRouteData {
  static StudentOverviewSubjectRoute _fromState(GoRouterState state) =>
      StudentOverviewSubjectRoute(
        course: int.parse(state.pathParameters['course']!),
        name: state.uri.queryParameters['name'] ?? '',
      );

  StudentOverviewSubjectRoute get _self => this as StudentOverviewSubjectRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/me/overview/subject/${Uri.encodeComponent(_self.course.toString())}',
    queryParams: {if (_self.name != '') 'name': _self.name},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentAppealsRoute on GoRouteData {
  static StudentAppealsRoute _fromState(GoRouterState state) =>
      const StudentAppealsRoute();

  @override
  String get location => GoRouteData.$location('/student/me/appeals');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentChangesRoute on GoRouteData {
  static StudentChangesRoute _fromState(GoRouterState state) =>
      const StudentChangesRoute();

  @override
  String get location => GoRouteData.$location('/student/me/changes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentChangeFormRoute on GoRouteData {
  static StudentChangeFormRoute _fromState(GoRouterState state) =>
      StudentChangeFormRoute($extra: state.extra as ChangeOptions);

  StudentChangeFormRoute get _self => this as StudentChangeFormRoute;

  @override
  String get location => GoRouteData.$location('/student/me/changes/new');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $StudentChangePasswordRoute on GoRouteData {
  static StudentChangePasswordRoute _fromState(GoRouterState state) =>
      const StudentChangePasswordRoute();

  @override
  String get location => GoRouteData.$location('/student/me/password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentFeesRoute on GoRouteData {
  static StudentFeesRoute _fromState(GoRouterState state) =>
      const StudentFeesRoute();

  @override
  String get location => GoRouteData.$location('/student/me/fees');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentMeHomeworkRoute on GoRouteData {
  static StudentMeHomeworkRoute _fromState(GoRouterState state) =>
      const StudentMeHomeworkRoute();

  @override
  String get location => GoRouteData.$location('/student/me/homework');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentMeHomeworkDetailRoute on GoRouteData {
  static StudentMeHomeworkDetailRoute _fromState(GoRouterState state) =>
      StudentMeHomeworkDetailRoute(
        id: state.pathParameters['id']!,
        title: state.uri.queryParameters['title'] ?? '',
      );

  StudentMeHomeworkDetailRoute get _self =>
      this as StudentMeHomeworkDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/me/homework/${Uri.encodeComponent(_self.id)}',
    queryParams: {if (_self.title != '') 'title': _self.title},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentMeHomeworkQuestionRoute on GoRouteData {
  static StudentMeHomeworkQuestionRoute _fromState(GoRouterState state) =>
      StudentMeHomeworkQuestionRoute(
        id: state.pathParameters['id']!,
        question: state.pathParameters['question']!,
        subject: state.uri.queryParameters['subject'] ?? '',
      );

  StudentMeHomeworkQuestionRoute get _self =>
      this as StudentMeHomeworkQuestionRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/me/homework/${Uri.encodeComponent(_self.id)}/question/${Uri.encodeComponent(_self.question)}',
    queryParams: {if (_self.subject != '') 'subject': _self.subject},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentMeHomeworkAskRoute on GoRouteData {
  static StudentMeHomeworkAskRoute _fromState(GoRouterState state) =>
      StudentMeHomeworkAskRoute(
        id: state.pathParameters['id']!,
        teacher: state.uri.queryParameters['teacher'],
      );

  StudentMeHomeworkAskRoute get _self => this as StudentMeHomeworkAskRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/me/homework/${Uri.encodeComponent(_self.id)}/ask',
    queryParams: {if (_self.teacher != null) 'teacher': _self.teacher},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentMeGuidedStudyRoute on GoRouteData {
  static StudentMeGuidedStudyRoute _fromState(GoRouterState state) =>
      const StudentMeGuidedStudyRoute();

  @override
  String get location => GoRouteData.$location('/student/me/guided-study');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentIdCardRoute on GoRouteData {
  static StudentIdCardRoute _fromState(GoRouterState state) =>
      const StudentIdCardRoute();

  @override
  String get location => GoRouteData.$location('/student/me/id-card');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentLeaveRoute on GoRouteData {
  static StudentLeaveRoute _fromState(GoRouterState state) =>
      const StudentLeaveRoute();

  @override
  String get location => GoRouteData.$location('/student/me/leave');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentLeaveFormRoute on GoRouteData {
  static StudentLeaveFormRoute _fromState(GoRouterState state) =>
      const StudentLeaveFormRoute();

  @override
  String get location => GoRouteData.$location('/student/me/leave/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentCounsellingRoute on GoRouteData {
  static StudentCounsellingRoute _fromState(GoRouterState state) =>
      const StudentCounsellingRoute();

  @override
  String get location => GoRouteData.$location('/student/me/counselling');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentCrpRoute on GoRouteData {
  static StudentCrpRoute _fromState(GoRouterState state) =>
      const StudentCrpRoute();

  @override
  String get location => GoRouteData.$location('/student/me/crp');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentPeerRoute on GoRouteData {
  static StudentPeerRoute _fromState(GoRouterState state) =>
      const StudentPeerRoute();

  @override
  String get location => GoRouteData.$location('/student/me/peer-learning');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentPeerClassFormRoute on GoRouteData {
  static StudentPeerClassFormRoute _fromState(GoRouterState state) =>
      StudentPeerClassFormRoute($extra: state.extra as StudentPeer);

  StudentPeerClassFormRoute get _self => this as StudentPeerClassFormRoute;

  @override
  String get location => GoRouteData.$location('/student/me/peer-learning/new');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $StudentNotificationPrefsRoute on GoRouteData {
  static StudentNotificationPrefsRoute _fromState(GoRouterState state) =>
      const StudentNotificationPrefsRoute();

  @override
  String get location => GoRouteData.$location('/student/me/notifications');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentProfileEditRoute on GoRouteData {
  static StudentProfileEditRoute _fromState(GoRouterState state) =>
      StudentProfileEditRoute($extra: state.extra as ProfileContact);

  StudentProfileEditRoute get _self => this as StudentProfileEditRoute;

  @override
  String get location => GoRouteData.$location('/student/me/details');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $StudentDisciplineRoute on GoRouteData {
  static StudentDisciplineRoute _fromState(GoRouterState state) =>
      const StudentDisciplineRoute();

  @override
  String get location => GoRouteData.$location('/student/me/discipline');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentDisciplineRecordRoute on GoRouteData {
  static StudentDisciplineRecordRoute _fromState(GoRouterState state) =>
      StudentDisciplineRecordRoute(
        id: state.pathParameters['id']!,
        $extra: state.extra as DisciplineRecord,
      );

  StudentDisciplineRecordRoute get _self =>
      this as StudentDisciplineRecordRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/me/discipline/${Uri.encodeComponent(_self.id)}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $StudentLibraryRoute on GoRouteData {
  static StudentLibraryRoute _fromState(GoRouterState state) =>
      const StudentLibraryRoute();

  @override
  String get location => GoRouteData.$location('/student/me/library');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentGalleryRoute on GoRouteData {
  static StudentGalleryRoute _fromState(GoRouterState state) =>
      const StudentGalleryRoute();

  @override
  String get location => GoRouteData.$location('/student/me/gallery');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentGalleryAlbumRoute on GoRouteData {
  static StudentGalleryAlbumRoute _fromState(GoRouterState state) =>
      StudentGalleryAlbumRoute(
        id: int.parse(state.pathParameters['id']!),
        title: state.uri.queryParameters['title'] ?? '',
        $extra: state.extra as GalleryAlbum?,
      );

  StudentGalleryAlbumRoute get _self => this as StudentGalleryAlbumRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/me/gallery/album/${Uri.encodeComponent(_self.id.toString())}',
    queryParams: {if (_self.title != '') 'title': _self.title},
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $StudentPhotoViewerRoute on GoRouteData {
  static StudentPhotoViewerRoute _fromState(GoRouterState state) =>
      StudentPhotoViewerRoute(
        id: int.parse(state.pathParameters['id']!),
        index:
            _$convertMapValue('index', state.uri.queryParameters, int.parse) ??
            0,
        $extra: state.extra as GalleryAlbum,
      );

  StudentPhotoViewerRoute get _self => this as StudentPhotoViewerRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/me/gallery/album/${Uri.encodeComponent(_self.id.toString())}/photos',
    queryParams: {if (_self.index != 0) 'index': _self.index.toString()},
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $StudentSecurityRoute on GoRouteData {
  static StudentSecurityRoute _fromState(GoRouterState state) =>
      const StudentSecurityRoute();

  @override
  String get location => GoRouteData.$location('/student/me/security');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentTwoStepRoute on GoRouteData {
  static StudentTwoStepRoute _fromState(GoRouterState state) =>
      const StudentTwoStepRoute();

  @override
  String get location => GoRouteData.$location('/student/me/security/two-step');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentRecoveryCodesRoute on GoRouteData {
  static StudentRecoveryCodesRoute _fromState(GoRouterState state) =>
      const StudentRecoveryCodesRoute();

  @override
  String get location =>
      GoRouteData.$location('/student/me/security/recovery-codes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentHelpdeskRoute on GoRouteData {
  static StudentHelpdeskRoute _fromState(GoRouterState state) =>
      const StudentHelpdeskRoute();

  @override
  String get location => GoRouteData.$location('/student/me/helpdesk');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentNewTicketRoute on GoRouteData {
  static StudentNewTicketRoute _fromState(GoRouterState state) =>
      const StudentNewTicketRoute();

  @override
  String get location => GoRouteData.$location('/student/me/helpdesk/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $StudentTicketRoute on GoRouteData {
  static StudentTicketRoute _fromState(GoRouterState state) =>
      StudentTicketRoute(
        name: state.pathParameters['name']!,
        $extra: state.extra as Ticket?,
      );

  StudentTicketRoute get _self => this as StudentTicketRoute;

  @override
  String get location => GoRouteData.$location(
    '/student/me/helpdesk/ticket/${Uri.encodeComponent(_self.name)}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $teacherShellRoute => StatefulShellRouteData.$route(
  factory: $TeacherShellRouteExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/teacher',
          hasOverriddenOnExit: false,
          factory: $TeacherRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/teacher/classes',
          hasOverriddenOnExit: false,
          factory: $TeacherClassesRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/teacher/homework',
          hasOverriddenOnExit: false,
          factory: $TeacherHomeworkRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'questions',
              hasOverriddenOnExit: false,
              factory: $TeacherQueriesRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: ':id',
                  hasOverriddenOnExit: false,
                  factory: $TeacherQueryRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'item/:id',
              hasOverriddenOnExit: false,
              factory: $TeacherHomeworkDetailRoute._fromState,
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/teacher/inbox',
          hasOverriddenOnExit: false,
          factory: $TeacherInboxRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/teacher/me',
          hasOverriddenOnExit: false,
          factory: $TeacherMeRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'notices',
              hasOverriddenOnExit: false,
              factory: $TeacherNoticesRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'helpdesk',
              hasOverriddenOnExit: false,
              factory: $TeacherHelpdeskRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'new',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: TeacherNewTicketRoute.$parentNavigatorKey,
                  factory: $TeacherNewTicketRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'ticket/:name',
                  hasOverriddenOnExit: false,
                  factory: $TeacherTicketRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'notifications',
              hasOverriddenOnExit: false,
              factory: $TeacherNotificationPrefsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'security',
              hasOverriddenOnExit: false,
              factory: $TeacherSecurityRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'two-step',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: TeacherTwoStepRoute.$parentNavigatorKey,
                  factory: $TeacherTwoStepRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'recovery-codes',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      TeacherRecoveryCodesRoute.$parentNavigatorKey,
                  factory: $TeacherRecoveryCodesRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'appearance',
              hasOverriddenOnExit: false,
              factory: $TeacherAppearanceRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'password',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  TeacherChangePasswordRoute.$parentNavigatorKey,
              factory: $TeacherChangePasswordRoute._fromState,
            ),
          ],
        ),
      ],
    ),
  ],
);

extension $TeacherShellRouteExtension on TeacherShellRoute {
  static TeacherShellRoute _fromState(GoRouterState state) =>
      const TeacherShellRoute();
}

mixin $TeacherRoute on GoRouteData {
  static TeacherRoute _fromState(GoRouterState state) => const TeacherRoute();

  @override
  String get location => GoRouteData.$location('/teacher');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherClassesRoute on GoRouteData {
  static TeacherClassesRoute _fromState(GoRouterState state) =>
      const TeacherClassesRoute();

  @override
  String get location => GoRouteData.$location('/teacher/classes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherHomeworkRoute on GoRouteData {
  static TeacherHomeworkRoute _fromState(GoRouterState state) =>
      const TeacherHomeworkRoute();

  @override
  String get location => GoRouteData.$location('/teacher/homework');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherQueriesRoute on GoRouteData {
  static TeacherQueriesRoute _fromState(GoRouterState state) =>
      const TeacherQueriesRoute();

  @override
  String get location => GoRouteData.$location('/teacher/homework/questions');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherQueryRoute on GoRouteData {
  static TeacherQueryRoute _fromState(GoRouterState state) =>
      TeacherQueryRoute(id: state.pathParameters['id']!);

  TeacherQueryRoute get _self => this as TeacherQueryRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/homework/questions/${Uri.encodeComponent(_self.id)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherHomeworkDetailRoute on GoRouteData {
  static TeacherHomeworkDetailRoute _fromState(GoRouterState state) =>
      TeacherHomeworkDetailRoute(
        id: state.pathParameters['id']!,
        title: state.uri.queryParameters['title'] ?? '',
      );

  TeacherHomeworkDetailRoute get _self => this as TeacherHomeworkDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/homework/item/${Uri.encodeComponent(_self.id)}',
    queryParams: {if (_self.title != '') 'title': _self.title},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherInboxRoute on GoRouteData {
  static TeacherInboxRoute _fromState(GoRouterState state) =>
      const TeacherInboxRoute();

  @override
  String get location => GoRouteData.$location('/teacher/inbox');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherMeRoute on GoRouteData {
  static TeacherMeRoute _fromState(GoRouterState state) =>
      const TeacherMeRoute();

  @override
  String get location => GoRouteData.$location('/teacher/me');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherNoticesRoute on GoRouteData {
  static TeacherNoticesRoute _fromState(GoRouterState state) =>
      const TeacherNoticesRoute();

  @override
  String get location => GoRouteData.$location('/teacher/me/notices');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherHelpdeskRoute on GoRouteData {
  static TeacherHelpdeskRoute _fromState(GoRouterState state) =>
      const TeacherHelpdeskRoute();

  @override
  String get location => GoRouteData.$location('/teacher/me/helpdesk');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherNewTicketRoute on GoRouteData {
  static TeacherNewTicketRoute _fromState(GoRouterState state) =>
      const TeacherNewTicketRoute();

  @override
  String get location => GoRouteData.$location('/teacher/me/helpdesk/new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherTicketRoute on GoRouteData {
  static TeacherTicketRoute _fromState(GoRouterState state) =>
      TeacherTicketRoute(
        name: state.pathParameters['name']!,
        $extra: state.extra as Ticket?,
      );

  TeacherTicketRoute get _self => this as TeacherTicketRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/me/helpdesk/ticket/${Uri.encodeComponent(_self.name)}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $TeacherNotificationPrefsRoute on GoRouteData {
  static TeacherNotificationPrefsRoute _fromState(GoRouterState state) =>
      const TeacherNotificationPrefsRoute();

  @override
  String get location => GoRouteData.$location('/teacher/me/notifications');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherSecurityRoute on GoRouteData {
  static TeacherSecurityRoute _fromState(GoRouterState state) =>
      const TeacherSecurityRoute();

  @override
  String get location => GoRouteData.$location('/teacher/me/security');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherTwoStepRoute on GoRouteData {
  static TeacherTwoStepRoute _fromState(GoRouterState state) =>
      const TeacherTwoStepRoute();

  @override
  String get location => GoRouteData.$location('/teacher/me/security/two-step');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherRecoveryCodesRoute on GoRouteData {
  static TeacherRecoveryCodesRoute _fromState(GoRouterState state) =>
      const TeacherRecoveryCodesRoute();

  @override
  String get location =>
      GoRouteData.$location('/teacher/me/security/recovery-codes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherAppearanceRoute on GoRouteData {
  static TeacherAppearanceRoute _fromState(GoRouterState state) =>
      const TeacherAppearanceRoute();

  @override
  String get location => GoRouteData.$location('/teacher/me/appearance');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherChangePasswordRoute on GoRouteData {
  static TeacherChangePasswordRoute _fromState(GoRouterState state) =>
      const TeacherChangePasswordRoute();

  @override
  String get location => GoRouteData.$location('/teacher/me/password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherDisciplineRoute => GoRouteData.$route(
  path: '/teacher/discipline',
  hasOverriddenOnExit: false,
  factory: $TeacherDisciplineRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':id',
      hasOverriddenOnExit: false,
      factory: $TeacherDisciplineRecordRoute._fromState,
    ),
  ],
);

mixin $TeacherDisciplineRoute on GoRouteData {
  static TeacherDisciplineRoute _fromState(GoRouterState state) =>
      const TeacherDisciplineRoute();

  @override
  String get location => GoRouteData.$location('/teacher/discipline');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherDisciplineRecordRoute on GoRouteData {
  static TeacherDisciplineRecordRoute _fromState(GoRouterState state) =>
      TeacherDisciplineRecordRoute(
        id: state.pathParameters['id']!,
        $extra: state.extra as DisciplineCase?,
      );

  TeacherDisciplineRecordRoute get _self =>
      this as TeacherDisciplineRecordRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/discipline/${Uri.encodeComponent(_self.id)}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $teacherNewDisciplineRoute => GoRouteData.$route(
  path: '/teacher/discipline-new',
  hasOverriddenOnExit: false,
  factory: $TeacherNewDisciplineRoute._fromState,
);

mixin $TeacherNewDisciplineRoute on GoRouteData {
  static TeacherNewDisciplineRoute _fromState(GoRouterState state) =>
      const TeacherNewDisciplineRoute();

  @override
  String get location => GoRouteData.$location('/teacher/discipline-new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherChangesRoute => GoRouteData.$route(
  path: '/teacher/subject-changes',
  hasOverriddenOnExit: false,
  factory: $TeacherChangesRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':id',
      hasOverriddenOnExit: false,
      factory: $TeacherChangeRoute._fromState,
    ),
  ],
);

mixin $TeacherChangesRoute on GoRouteData {
  static TeacherChangesRoute _fromState(GoRouterState state) =>
      const TeacherChangesRoute();

  @override
  String get location => GoRouteData.$location('/teacher/subject-changes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherChangeRoute on GoRouteData {
  static TeacherChangeRoute _fromState(GoRouterState state) =>
      TeacherChangeRoute(
        id: int.parse(state.pathParameters['id']!),
        $extra: state.extra as ChangeRequest?,
      );

  TeacherChangeRoute get _self => this as TeacherChangeRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/subject-changes/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $teacherNewChangeRoute => GoRouteData.$route(
  path: '/teacher/subject-change-new',
  hasOverriddenOnExit: false,
  factory: $TeacherNewChangeRoute._fromState,
);

mixin $TeacherNewChangeRoute on GoRouteData {
  static TeacherNewChangeRoute _fromState(GoRouterState state) =>
      const TeacherNewChangeRoute();

  @override
  String get location => GoRouteData.$location('/teacher/subject-change-new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherMarksRoute => GoRouteData.$route(
  path: '/teacher/marks',
  hasOverriddenOnExit: false,
  factory: $TeacherMarksRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':id',
      hasOverriddenOnExit: false,
      factory: $TeacherSittingRoute._fromState,
    ),
  ],
);

mixin $TeacherMarksRoute on GoRouteData {
  static TeacherMarksRoute _fromState(GoRouterState state) =>
      const TeacherMarksRoute();

  @override
  String get location => GoRouteData.$location('/teacher/marks');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherSittingRoute on GoRouteData {
  static TeacherSittingRoute _fromState(GoRouterState state) =>
      TeacherSittingRoute(id: int.parse(state.pathParameters['id']!));

  TeacherSittingRoute get _self => this as TeacherSittingRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/marks/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherQuizRoute => GoRouteData.$route(
  path: '/teacher/quiz-new',
  hasOverriddenOnExit: false,
  factory: $TeacherQuizRoute._fromState,
);

mixin $TeacherQuizRoute on GoRouteData {
  static TeacherQuizRoute _fromState(GoRouterState state) =>
      const TeacherQuizRoute();

  @override
  String get location => GoRouteData.$location('/teacher/quiz-new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherMeetingsRoute => GoRouteData.$route(
  path: '/teacher/meetings',
  hasOverriddenOnExit: false,
  factory: $TeacherMeetingsRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':id',
      hasOverriddenOnExit: false,
      factory: $TeacherMeetingRoute._fromState,
    ),
  ],
);

mixin $TeacherMeetingsRoute on GoRouteData {
  static TeacherMeetingsRoute _fromState(GoRouterState state) =>
      const TeacherMeetingsRoute();

  @override
  String get location => GoRouteData.$location('/teacher/meetings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherMeetingRoute on GoRouteData {
  static TeacherMeetingRoute _fromState(GoRouterState state) =>
      TeacherMeetingRoute(
        id: state.pathParameters['id']!,
        $extra: state.extra as PtmRequest?,
      );

  TeacherMeetingRoute get _self => this as TeacherMeetingRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/meetings/${Uri.encodeComponent(_self.id)}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $teacherNewMeetingRoute => GoRouteData.$route(
  path: '/teacher/meeting-new',
  hasOverriddenOnExit: false,
  factory: $TeacherNewMeetingRoute._fromState,
);

mixin $TeacherNewMeetingRoute on GoRouteData {
  static TeacherNewMeetingRoute _fromState(GoRouterState state) =>
      const TeacherNewMeetingRoute();

  @override
  String get location => GoRouteData.$location('/teacher/meeting-new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherPeerRoute => GoRouteData.$route(
  path: '/teacher/peer-learning',
  hasOverriddenOnExit: false,
  factory: $TeacherPeerRoute._fromState,
);

mixin $TeacherPeerRoute on GoRouteData {
  static TeacherPeerRoute _fromState(GoRouterState state) =>
      const TeacherPeerRoute();

  @override
  String get location => GoRouteData.$location('/teacher/peer-learning');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherExemptionsRoute => GoRouteData.$route(
  path: '/teacher/exemptions',
  hasOverriddenOnExit: false,
  factory: $TeacherExemptionsRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':id',
      hasOverriddenOnExit: false,
      factory: $TeacherExemptionRoute._fromState,
    ),
  ],
);

mixin $TeacherExemptionsRoute on GoRouteData {
  static TeacherExemptionsRoute _fromState(GoRouterState state) =>
      const TeacherExemptionsRoute();

  @override
  String get location => GoRouteData.$location('/teacher/exemptions');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherExemptionRoute on GoRouteData {
  static TeacherExemptionRoute _fromState(GoRouterState state) =>
      TeacherExemptionRoute(
        id: int.parse(state.pathParameters['id']!),
        $extra: state.extra as Exemption?,
      );

  TeacherExemptionRoute get _self => this as TeacherExemptionRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/exemptions/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $teacherNewExemptionRoute => GoRouteData.$route(
  path: '/teacher/exemption-new',
  hasOverriddenOnExit: false,
  factory: $TeacherNewExemptionRoute._fromState,
);

mixin $TeacherNewExemptionRoute on GoRouteData {
  static TeacherNewExemptionRoute _fromState(GoRouterState state) =>
      const TeacherNewExemptionRoute();

  @override
  String get location => GoRouteData.$location('/teacher/exemption-new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherRegisterRoute => GoRouteData.$route(
  path: '/teacher/register/:session',
  hasOverriddenOnExit: false,
  factory: $TeacherRegisterRoute._fromState,
);

mixin $TeacherRegisterRoute on GoRouteData {
  static TeacherRegisterRoute _fromState(GoRouterState state) =>
      TeacherRegisterRoute(
        session: int.parse(state.pathParameters['session']!),
      );

  TeacherRegisterRoute get _self => this as TeacherRegisterRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/register/${Uri.encodeComponent(_self.session.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherStudentsRoute => GoRouteData.$route(
  path: '/teacher/students',
  hasOverriddenOnExit: false,
  factory: $TeacherStudentsRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':id',
      hasOverriddenOnExit: false,
      factory: $TeacherStudentRoute._fromState,
    ),
  ],
);

mixin $TeacherStudentsRoute on GoRouteData {
  static TeacherStudentsRoute _fromState(GoRouterState state) =>
      const TeacherStudentsRoute();

  @override
  String get location => GoRouteData.$location('/teacher/students');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeacherStudentRoute on GoRouteData {
  static TeacherStudentRoute _fromState(GoRouterState state) =>
      TeacherStudentRoute(
        id: int.parse(state.pathParameters['id']!),
        name: state.uri.queryParameters['name'] ?? '',
        program: state.uri.queryParameters['program'] ?? '',
      );

  TeacherStudentRoute get _self => this as TeacherStudentRoute;

  @override
  String get location => GoRouteData.$location(
    '/teacher/students/${Uri.encodeComponent(_self.id.toString())}',
    queryParams: {
      if (_self.name != '') 'name': _self.name,
      if (_self.program != '') 'program': _self.program,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teacherNewHomeworkRoute => GoRouteData.$route(
  path: '/teacher/homework-new',
  hasOverriddenOnExit: false,
  factory: $TeacherNewHomeworkRoute._fromState,
);

mixin $TeacherNewHomeworkRoute on GoRouteData {
  static TeacherNewHomeworkRoute _fromState(GoRouterState state) =>
      const TeacherNewHomeworkRoute();

  @override
  String get location => GoRouteData.$location('/teacher/homework-new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workComplaintsRoute => GoRouteData.$route(
  path: '/work/complaints',
  hasOverriddenOnExit: false,
  factory: $WorkComplaintsRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':id',
      hasOverriddenOnExit: false,
      factory: $WorkComplaintRoute._fromState,
    ),
  ],
);

mixin $WorkComplaintsRoute on GoRouteData {
  static WorkComplaintsRoute _fromState(GoRouterState state) =>
      const WorkComplaintsRoute();

  @override
  String get location => GoRouteData.$location('/work/complaints');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WorkComplaintRoute on GoRouteData {
  static WorkComplaintRoute _fromState(GoRouterState state) =>
      WorkComplaintRoute(
        id: int.parse(state.pathParameters['id']!),
        $extra: state.extra as StaffComplaint?,
      );

  WorkComplaintRoute get _self => this as WorkComplaintRoute;

  @override
  String get location => GoRouteData.$location(
    '/work/complaints/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $workFileComplaintRoute => GoRouteData.$route(
  path: '/work/complaints-new',
  hasOverriddenOnExit: false,
  factory: $WorkFileComplaintRoute._fromState,
);

mixin $WorkFileComplaintRoute on GoRouteData {
  static WorkFileComplaintRoute _fromState(GoRouterState state) =>
      const WorkFileComplaintRoute();

  @override
  String get location => GoRouteData.$location('/work/complaints-new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workCounsellingRoute => GoRouteData.$route(
  path: '/work/counselling',
  hasOverriddenOnExit: false,
  factory: $WorkCounsellingRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'student/:id',
      hasOverriddenOnExit: false,
      factory: $WorkCounselledStudentRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'sessions',
      hasOverriddenOnExit: false,
      factory: $WorkCounsellingSessionsRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'session/:id',
      hasOverriddenOnExit: false,
      factory: $WorkCounsellingSessionRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'freezes',
      hasOverriddenOnExit: false,
      factory: $WorkFreezesRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'recommendations',
      hasOverriddenOnExit: false,
      factory: $WorkRecommendationsRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'shared',
      hasOverriddenOnExit: false,
      factory: $WorkSharedNotesRoute._fromState,
    ),
  ],
);

mixin $WorkCounsellingRoute on GoRouteData {
  static WorkCounsellingRoute _fromState(GoRouterState state) =>
      const WorkCounsellingRoute();

  @override
  String get location => GoRouteData.$location('/work/counselling');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WorkCounselledStudentRoute on GoRouteData {
  static WorkCounselledStudentRoute _fromState(GoRouterState state) =>
      WorkCounselledStudentRoute(
        id: int.parse(state.pathParameters['id']!),
        name: state.uri.queryParameters['name'] ?? '',
        stdId: state.uri.queryParameters['std-id'] ?? '',
        $extra: state.extra as CounselledStudent?,
      );

  WorkCounselledStudentRoute get _self => this as WorkCounselledStudentRoute;

  @override
  String get location => GoRouteData.$location(
    '/work/counselling/student/${Uri.encodeComponent(_self.id.toString())}',
    queryParams: {
      if (_self.name != '') 'name': _self.name,
      if (_self.stdId != '') 'std-id': _self.stdId,
    },
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $WorkCounsellingSessionsRoute on GoRouteData {
  static WorkCounsellingSessionsRoute _fromState(GoRouterState state) =>
      const WorkCounsellingSessionsRoute();

  @override
  String get location => GoRouteData.$location('/work/counselling/sessions');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WorkCounsellingSessionRoute on GoRouteData {
  static WorkCounsellingSessionRoute _fromState(GoRouterState state) =>
      WorkCounsellingSessionRoute(
        id: int.parse(state.pathParameters['id']!),
        $extra: state.extra as CounsellingSession?,
      );

  WorkCounsellingSessionRoute get _self => this as WorkCounsellingSessionRoute;

  @override
  String get location => GoRouteData.$location(
    '/work/counselling/session/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

mixin $WorkFreezesRoute on GoRouteData {
  static WorkFreezesRoute _fromState(GoRouterState state) =>
      const WorkFreezesRoute();

  @override
  String get location => GoRouteData.$location('/work/counselling/freezes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WorkRecommendationsRoute on GoRouteData {
  static WorkRecommendationsRoute _fromState(GoRouterState state) =>
      const WorkRecommendationsRoute();

  @override
  String get location =>
      GoRouteData.$location('/work/counselling/recommendations');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WorkSharedNotesRoute on GoRouteData {
  static WorkSharedNotesRoute _fromState(GoRouterState state) =>
      const WorkSharedNotesRoute();

  @override
  String get location => GoRouteData.$location('/work/counselling/shared');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workSessionFormRoute => GoRouteData.$route(
  path: '/work/counselling-session',
  hasOverriddenOnExit: false,
  factory: $WorkSessionFormRoute._fromState,
);

mixin $WorkSessionFormRoute on GoRouteData {
  static WorkSessionFormRoute _fromState(GoRouterState state) =>
      WorkSessionFormRoute(
        student: int.parse(state.uri.queryParameters['student']!),
        name: state.uri.queryParameters['name'] ?? '',
        mode: state.uri.queryParameters['mode'] ?? 'log',
        session: _$convertMapValue(
          'session',
          state.uri.queryParameters,
          int.tryParse,
        ),
        kind: state.uri.queryParameters['kind'] ?? 'academic',
      );

  WorkSessionFormRoute get _self => this as WorkSessionFormRoute;

  @override
  String get location => GoRouteData.$location(
    '/work/counselling-session',
    queryParams: {
      'student': _self.student.toString(),
      if (_self.name != '') 'name': _self.name,
      if (_self.mode != 'log') 'mode': _self.mode,
      if (_self.session != null) 'session': _self.session!.toString(),
      if (_self.kind != 'academic') 'kind': _self.kind,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workCommitmentRoute => GoRouteData.$route(
  path: '/work/counselling-commitment',
  hasOverriddenOnExit: false,
  factory: $WorkCommitmentRoute._fromState,
);

mixin $WorkCommitmentRoute on GoRouteData {
  static WorkCommitmentRoute _fromState(GoRouterState state) =>
      WorkCommitmentRoute(
        session: int.parse(state.uri.queryParameters['session']!),
      );

  WorkCommitmentRoute get _self => this as WorkCommitmentRoute;

  @override
  String get location => GoRouteData.$location(
    '/work/counselling-commitment',
    queryParams: {'session': _self.session.toString()},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workFreezeRoute => GoRouteData.$route(
  path: '/work/counselling-freeze',
  hasOverriddenOnExit: false,
  factory: $WorkFreezeRoute._fromState,
);

mixin $WorkFreezeRoute on GoRouteData {
  static WorkFreezeRoute _fromState(GoRouterState state) => WorkFreezeRoute(
    student: int.parse(state.uri.queryParameters['student']!),
    name: state.uri.queryParameters['name'] ?? '',
  );

  WorkFreezeRoute get _self => this as WorkFreezeRoute;

  @override
  String get location => GoRouteData.$location(
    '/work/counselling-freeze',
    queryParams: {
      'student': _self.student.toString(),
      if (_self.name != '') 'name': _self.name,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workRecommendRoute => GoRouteData.$route(
  path: '/work/counselling-recommend',
  hasOverriddenOnExit: false,
  factory: $WorkRecommendRoute._fromState,
);

mixin $WorkRecommendRoute on GoRouteData {
  static WorkRecommendRoute _fromState(GoRouterState state) =>
      WorkRecommendRoute(
        student: int.parse(state.uri.queryParameters['student']!),
        name: state.uri.queryParameters['name'] ?? '',
      );

  WorkRecommendRoute get _self => this as WorkRecommendRoute;

  @override
  String get location => GoRouteData.$location(
    '/work/counselling-recommend',
    queryParams: {
      'student': _self.student.toString(),
      if (_self.name != '') 'name': _self.name,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workShareNoteRoute => GoRouteData.$route(
  path: '/work/counselling-share',
  hasOverriddenOnExit: false,
  factory: $WorkShareNoteRoute._fromState,
);

mixin $WorkShareNoteRoute on GoRouteData {
  static WorkShareNoteRoute _fromState(GoRouterState state) =>
      WorkShareNoteRoute(
        session: int.parse(state.uri.queryParameters['session']!),
      );

  WorkShareNoteRoute get _self => this as WorkShareNoteRoute;

  @override
  String get location => GoRouteData.$location(
    '/work/counselling-share',
    queryParams: {'session': _self.session.toString()},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workMyLeaveRoute => GoRouteData.$route(
  path: '/work/my-leave',
  hasOverriddenOnExit: false,
  factory: $WorkMyLeaveRoute._fromState,
);

mixin $WorkMyLeaveRoute on GoRouteData {
  static WorkMyLeaveRoute _fromState(GoRouterState state) =>
      const WorkMyLeaveRoute();

  @override
  String get location => GoRouteData.$location('/work/my-leave');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workApplyLeaveRoute => GoRouteData.$route(
  path: '/work/my-leave-apply',
  hasOverriddenOnExit: false,
  factory: $WorkApplyLeaveRoute._fromState,
);

mixin $WorkApplyLeaveRoute on GoRouteData {
  static WorkApplyLeaveRoute _fromState(GoRouterState state) =>
      WorkApplyLeaveRoute($extra: state.extra as MyLeave?);

  WorkApplyLeaveRoute get _self => this as WorkApplyLeaveRoute;

  @override
  String get location => GoRouteData.$location('/work/my-leave-apply');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $workPayslipsRoute => GoRouteData.$route(
  path: '/work/payslips',
  hasOverriddenOnExit: false,
  factory: $WorkPayslipsRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':id',
      hasOverriddenOnExit: false,
      factory: $WorkPayslipRoute._fromState,
    ),
  ],
);

mixin $WorkPayslipsRoute on GoRouteData {
  static WorkPayslipsRoute _fromState(GoRouterState state) =>
      const WorkPayslipsRoute();

  @override
  String get location => GoRouteData.$location('/work/payslips');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WorkPayslipRoute on GoRouteData {
  static WorkPayslipRoute _fromState(GoRouterState state) => WorkPayslipRoute(
    id: state.pathParameters['id']!,
    $extra: state.extra as Payslip?,
  );

  WorkPayslipRoute get _self => this as WorkPayslipRoute;

  @override
  String get location =>
      GoRouteData.$location('/work/payslips/${Uri.encodeComponent(_self.id)}');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $workMyAttendanceRoute => GoRouteData.$route(
  path: '/work/my-attendance',
  hasOverriddenOnExit: false,
  factory: $WorkMyAttendanceRoute._fromState,
);

mixin $WorkMyAttendanceRoute on GoRouteData {
  static WorkMyAttendanceRoute _fromState(GoRouterState state) =>
      const WorkMyAttendanceRoute();

  @override
  String get location => GoRouteData.$location('/work/my-attendance');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workStaffCardRoute => GoRouteData.$route(
  path: '/work/my-card',
  hasOverriddenOnExit: false,
  factory: $WorkStaffCardRoute._fromState,
);

mixin $WorkStaffCardRoute on GoRouteData {
  static WorkStaffCardRoute _fromState(GoRouterState state) =>
      const WorkStaffCardRoute();

  @override
  String get location => GoRouteData.$location('/work/my-card');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $workHrRoute => GoRouteData.$route(
  path: '/work/hr',
  hasOverriddenOnExit: false,
  factory: $WorkHrRoute._fromState,
);

mixin $WorkHrRoute on GoRouteData {
  static WorkHrRoute _fromState(GoRouterState state) => const WorkHrRoute();

  @override
  String get location => GoRouteData.$location('/work/hr');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
