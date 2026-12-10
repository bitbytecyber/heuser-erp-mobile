part of 'routes.dart';

// --- where a notification's link opens in each portal ------------------------
// Each answers whether the app has a screen for the link; `false` leaves the
// inbox to show the message itself.

bool _openParentLink(BuildContext context, AppLink link) {
  if (link is! PortalLink || link.portal != 'parent') return false;
  switch (link.page) {
    case 'attendance':
      const ParentAttendanceRoute().go(context);
    case 'results':
      const ParentResultsRoute().go(context);
    case 'leave':
      const ParentLeaveRoute().push<void>(context).ignore();
    case 'fees' || 'challans':
      const ParentFeesRoute().push<void>(context).ignore();
    case 'timetable':
      const ParentTimetableRoute().push<void>(context).ignore();
    case 'assignments':
      const ParentHomeworkRoute().push<void>(context).ignore();
    case 'crp':
      const ParentCrpRoute().push<void>(context).ignore();
    case 'teacher':
      const ParentMeetingsRoute().push<void>(context).ignore();
    default:
      return false;
  }
  return true;
}

bool _openStudentLink(BuildContext context, AppLink link) {
  if (link is StudentCounsellingLink) {
    const StudentCounsellingRoute().go(context);
    return true;
  }
  if (link is! PortalLink || link.portal != 'student') return false;
  switch (link.page) {
    case 'attendance':
      const StudentAttendanceRoute().go(context);
    case 'timetable':
      const StudentTimetableRoute().go(context);
    case 'crp':
      const StudentCrpRoute().push<void>(context).ignore();
    case 'peer-learning':
      const StudentPeerRoute().push<void>(context).ignore();
    default:
      return false;
  }
  return true;
}

/// Counselling is the same under `/work` for teachers and staff.
bool _openWorkLink(BuildContext context, AppLink link) {
  if (link is! StaffCounsellingLink) return false;
  switch (link.page) {
    case 'shared':
      const WorkSharedNotesRoute().push<void>(context).ignore();
    case 'recommendations':
      const WorkRecommendationsRoute().push<void>(context).ignore();
    default:
      const WorkCounsellingRoute().push<void>(context).ignore();
  }
  return true;
}

bool _openStaffLink(BuildContext context, AppLink link) {
  if (_openWorkLink(context, link)) return true;
  if (link is! PortalLink || link.portal != 'staff') return false;
  switch (link.page) {
    case 'attendance/leave' || 'attendance/absences' || 'subject-changes':
      const StaffApprovalsRoute().go(context);
    default:
      return false;
  }
  return true;
}

bool _openTeacherLink(BuildContext context, AppLink link) {
  if (_openWorkLink(context, link)) return true;
  if (link is! PortalLink) return false;
  switch ((link.portal, link.page)) {
    case ('staff', 'my-teaching'):
      const TeacherClassesRoute().go(context);
    case ('teacher', 'assessment'):
      const TeacherMarksRoute().push<void>(context).ignore();
    case ('teacher', 'peer-learning'):
      const TeacherPeerRoute().push<void>(context).ignore();
    default:
      return false;
  }
  return true;
}
