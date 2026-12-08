import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/student_categories.dart';

/// Which section each category a Guardian receives belongs to: the new
/// `parent.*` categories (status banner, ladder steps, leave, leaving early,
/// college trips, schedule changes) and the older guardian-addressed ones
/// (absence, gate, results, challans). Staff and student-only keys are left
/// out, as the web's parent settings page leaves them out.
const Map<String, PrefSection> parentCategoryKeys = {
  'parent.status_banner': PrefSection.ward,
  'parent.ladder_step': PrefSection.ward,
  'parent.leave': PrefSection.ward,
  'attendance.absence': PrefSection.ward,
  'attendance.absence_corrected': PrefSection.ward,
  'parent.campus_exit': PrefSection.ward,
  'attendance.gate_check_in': PrefSection.ward,
  'attendance.gate_check_out': PrefSection.ward,
  'parent.college_trip': PrefSection.ward,
  'parent.schedule_change_same_day': PrefSection.classes,
  'parent.schedule_change_planned': PrefSection.classes,
  'timetable.published': PrefSection.classes,
  'timetable.updated': PrefSection.classes,
  'exam_schedule.published': PrefSection.classes,
  'assessment.result_published': PrefSection.classes,
  'assessment.result_updated': PrefSection.classes,
  'assessment.monthly_pack': PrefSection.classes,
  'assignment.daily_digest': PrefSection.classes,
  'assignment.submission_missed': PrefSection.classes,
  'announcement.general': PrefSection.college,
  'announcement.emergency': PrefSection.college,
  'communication.direct_message': PrefSection.college,
  'finance.challan_published': PrefSection.money,
  'finance.challan_due_soon': PrefSection.money,
  'support.ticket_resolved': PrefSection.helpdesk,
};

/// A locked `parent.*` category: the college requires it by policy (the
/// web says "Required by college policy").
bool isPolicyCategory(NotificationCategory c) =>
    !c.allowUserDisable && c.key.startsWith('parent.');

/// The active categories of [all] a Guardian sees, grouped by section (the
/// Ward first) and, inside one, in [parentCategoryKeys] order.
List<(PrefSection, List<NotificationCategory>)> parentSections(
  List<NotificationCategory> all,
) {
  final order = parentCategoryKeys.keys.toList();
  final mine =
      all
          .where((c) => c.isActive && parentCategoryKeys.containsKey(c.key))
          .toList()
        ..sort((a, b) => order.indexOf(a.key).compareTo(order.indexOf(b.key)));
  const sectionOrder = [
    PrefSection.ward,
    PrefSection.classes,
    PrefSection.college,
    PrefSection.money,
    PrefSection.helpdesk,
  ];
  return [
    for (final s in sectionOrder)
      if (mine.any((c) => parentCategoryKeys[c.key] == s))
        (s, mine.where((c) => parentCategoryKeys[c.key] == s).toList()),
  ];
}
