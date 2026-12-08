import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/app/router/auth_redirect.dart';
import 'package:heuser_erp_mobile/app/router/routes.dart';

void main() {
  test('the Student shell keeps Today at RoutePaths.student', () {
    expect(const StudentRoute().location, RoutePaths.student);
    expect(const StudentTimetableRoute().location, '/student/timetable');
    expect(const StudentResultsRoute().location, '/student/results');
    expect(const StudentInboxRoute().location, '/student/inbox');
    expect(const StudentMeRoute().location, '/student/me');
    expect(const StudentAppearanceRoute().location, '/student/me/appearance');
    expect(const StudentChangePasswordRoute().location, '/student/me/password');
  });

  test('help & account routes live under Me', () {
    expect(
      const StudentNotificationPrefsRoute().location,
      '/student/me/notifications',
    );
    expect(const StudentSecurityRoute().location, '/student/me/security');
    expect(
      const StudentTwoStepRoute().location,
      '/student/me/security/two-step',
    );
    expect(
      const StudentRecoveryCodesRoute().location,
      '/student/me/security/recovery-codes',
    );
    expect(const StudentHelpdeskRoute().location, '/student/me/helpdesk');
    expect(const StudentNewTicketRoute().location, '/student/me/helpdesk/new');
    expect(
      const StudentTicketRoute(name: '0000123').location,
      '/student/me/helpdesk/ticket/0000123',
    );
  });
}
