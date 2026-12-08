import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';

/// The groups notification preferences are shown in (student, Guardian and
/// teacher sections).
enum PrefSection {
  /// Announcements and messages from staff.
  college,

  /// Timetable, exams and coursework.
  classes,

  /// Attendance, access, counselling and leave.
  wellbeing,

  /// Borrowed books.
  library,

  /// Helpdesk replies.
  helpdesk,

  /// A Guardian's Ward: status, attendance steps, leave, gate, trips.
  ward,

  /// Fees and challans.
  money,

  /// A teacher's classes: exemptions, class lists, homework questions.
  teaching,

  /// A teacher's students: conduct, section moves, parent meetings.
  students,

  /// The person as staff: gate record, leave, HR.
  staff,
}

/// Which section each student-facing category key belongs to. Anything not
/// listed is for staff or guardians (`hr.*`, admissions, marks entry, gate
/// check-ins sent to parents, `support.ticket_created`…) and is not shown to
/// a student. Decided from the live keys on the test server and who each
/// backend sender addresses (guardian-only senders such as
/// `attendance.absence`, `discipline.record_*`, `finance.challan_*` and
/// `assessment.result_*` notify parents, not the student).
const Map<String, PrefSection> studentCategoryKeys = {
  'announcement.general': PrefSection.college,
  'announcement.emergency': PrefSection.college,
  'communication.direct_message': PrefSection.college,
  'timetable.published': PrefSection.classes,
  'timetable.updated': PrefSection.classes,
  'exam_schedule.published': PrefSection.classes,
  'student.section_changed': PrefSection.classes,
  'assignment.posted': PrefSection.classes,
  'assignment.updated': PrefSection.classes,
  'assignment.due_soon': PrefSection.classes,
  'assignment.graded': PrefSection.classes,
  'assignment.regraded': PrefSection.classes,
  'assignment.submission_missed': PrefSection.classes,
  'academics.my_attendance': PrefSection.wellbeing,
  'academics.my_access': PrefSection.wellbeing,
  'academics.my_counselling': PrefSection.wellbeing,
  'staff_leave.leave_request_decided': PrefSection.wellbeing,
  'library.due_soon': PrefSection.library,
  'library.overdue': PrefSection.library,
  'library.due_date_changed': PrefSection.library,
  'support.ticket_resolved': PrefSection.helpdesk,
};

/// The section of [key] for a student, or `null` when it is not theirs.
PrefSection? studentSectionOf(String key) => studentCategoryKeys[key];

/// The active student categories of [all], grouped by section in
/// [PrefSection] order and, inside one, in [studentCategoryKeys] order.
/// Empty sections are left out.
List<(PrefSection, List<NotificationCategory>)> studentSections(
  List<NotificationCategory> all,
) {
  final order = studentCategoryKeys.keys.toList();
  final mine =
      all
          .where((c) => c.isActive && studentCategoryKeys.containsKey(c.key))
          .toList()
        ..sort((a, b) => order.indexOf(a.key).compareTo(order.indexOf(b.key)));
  return [
    for (final s in PrefSection.values)
      if (mine.any((c) => studentCategoryKeys[c.key] == s))
        (s, mine.where((c) => studentCategoryKeys[c.key] == s).toList()),
  ];
}
