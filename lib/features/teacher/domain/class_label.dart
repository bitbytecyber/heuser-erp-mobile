import 'package:heuser_erp_mobile/features/teacher/data/models/my_week.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';

/// A group's name as a teacher says it: the section's teacher name dropped
/// ("A2 PHY – Abdul Ghani Noor · G1" → "A2 PHY · G1"). Names without the
/// "–" part are kept whole.
String classLabel(String name) {
  final dash = name.indexOf(' – ');
  if (dash < 0) return name.trim();
  final head = name.substring(0, dash).trim();
  final dot = name.indexOf(' · ', dash);
  return dot < 0 ? head : '$head${name.substring(dot)}';
}

/// [c] in the shape the shared timetable and the now / next strip read:
/// the class's label as the subject, its room and kind.
TodayClass todayClassOf(MyClass c) => TodayClass(
  date: c.date,
  startsAt: c.startsAt,
  endsAt: c.endsAt,
  subject: classLabel(c.group.isEmpty ? c.section : c.group),
  period: c.period,
  group: c.group,
  room: c.room,
  kind: c.kind,
  cancelled: c.cancelled,
  online: c.online,
  sessionId: c.id,
);

/// [w] as a timetable week.
TimetableWeek timetableWeekOf(MyWeek w) => TimetableWeek(
  weekOf: w.weekOf,
  classes: [for (final c in w.classes) todayClassOf(c)],
);
