import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/student_categories.dart';

/// Which section each category a teacher receives belongs to: their classes
/// (students pulled out, class-list changes, homework questions, marks to
/// enter, timetables), their students (conduct, section moves, parent
/// meetings), the college, and themselves as staff (their gate record,
/// leave decisions, HR notices). Decided from the live keys on the test
/// server and who each backend sender addresses; guardian- and student-only
/// keys are left out, as the web's personal settings leave out what a
/// teacher is never sent.
const Map<String, PrefSection> teacherCategoryKeys = {
  'academics.exemptions': PrefSection.teaching,
  'academics.roster': PrefSection.teaching,
  'academics.manual_day': PrefSection.teaching,
  'assignment_query.raised': PrefSection.teaching,
  'assignment_query.replied': PrefSection.teaching,
  'assignment_query.reopened': PrefSection.teaching,
  'assessment.marks_entry_pending': PrefSection.teaching,
  'timetable.published': PrefSection.teaching,
  'timetable.updated': PrefSection.teaching,
  'exam_schedule.published': PrefSection.teaching,
  'academics.my_work': PrefSection.teaching,
  'discipline.incident_section_staff': PrefSection.students,
  'student.section_changed_staff': PrefSection.students,
  'communication.ptm_request_created': PrefSection.students,
  'communication.ptm_request_updated': PrefSection.students,
  'announcement.general': PrefSection.college,
  'announcement.emergency': PrefSection.college,
  'communication.direct_message': PrefSection.college,
  'attendance.staff_check_in': PrefSection.staff,
  'attendance.staff_check_out': PrefSection.staff,
  'staff_leave.leave_request_decided': PrefSection.staff,
  'hr.notice': PrefSection.staff,
  'hr.meeting': PrefSection.staff,
  'employee.birthday_wish': PrefSection.staff,
  'support.ticket_resolved': PrefSection.helpdesk,
};

/// The active categories of [all] a teacher sees, grouped by section (their
/// classes first) and, inside one, in [teacherCategoryKeys] order.
List<(PrefSection, List<NotificationCategory>)> teacherSections(
  List<NotificationCategory> all,
) {
  final order = teacherCategoryKeys.keys.toList();
  final mine =
      all
          .where((c) => c.isActive && teacherCategoryKeys.containsKey(c.key))
          .toList()
        ..sort((a, b) => order.indexOf(a.key).compareTo(order.indexOf(b.key)));
  const sectionOrder = [
    PrefSection.teaching,
    PrefSection.students,
    PrefSection.college,
    PrefSection.staff,
    PrefSection.helpdesk,
  ];
  return [
    for (final s in sectionOrder)
      if (mine.any((c) => teacherCategoryKeys[c.key] == s))
        (s, mine.where((c) => teacherCategoryKeys[c.key] == s).toList()),
  ];
}
