import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/timetable_rules.dart';

/// A register mark as the app draws it.
enum MarkKind {
  /// In class.
  present,

  /// In class, late (no % effect, §5.2).
  late,

  /// Not in college.
  absent,

  /// In college but not in class.
  bunk,

  /// Missed a class while in college, as a Guardian is told it (the parent
  /// portal never names a bunk before its parent-level step).
  notAttended,

  /// Approved leave or an Exemption (ADR 0002): left out of the %.
  excused,

  /// Suspension in force.
  suspended,

  /// With staff (called to an office).
  held,

  /// A state this build does not know.
  other,
}

/// The [MarkKind] of a backend `state`.
MarkKind markKind(String? state) => switch (state) {
  'present' => MarkKind.present,
  'late' => MarkKind.late,
  'absent' => MarkKind.absent,
  'bunk' => MarkKind.bunk,
  'not_attended' => MarkKind.notAttended,
  'excused' => MarkKind.excused,
  'suspended' => MarkKind.suspended,
  'held' => MarkKind.held,
  _ => MarkKind.other,
};

/// Marks that count as a missed class (the ones the student can act on).
bool isMissed(MarkKind k) =>
    k == MarkKind.absent || k == MarkKind.bunk || k == MarkKind.notAttended;

/// The first of [d]'s month.
DateTime firstOfMonth(DateTime d) => DateTime(d.year, d.month);

/// The first of the month [delta] months from [month].
DateTime shiftMonth(DateTime month, int delta) =>
    DateTime(month.year, month.month + delta);

/// The month as Monday-first weeks of seven cells; days outside the month
/// are `null`.
List<List<DateTime?>> monthGrid(DateTime month) {
  final first = firstOfMonth(month);
  final days = DateTime(first.year, first.month + 1, 0).day;
  final lead = first.weekday - DateTime.monday;
  final cells = <DateTime?>[
    for (var i = 0; i < lead; i++) null,
    for (var d = 1; d <= days; d++) DateTime(first.year, first.month, d),
  ];
  while (cells.length % 7 != 0) {
    cells.add(null);
  }
  return [for (var i = 0; i < cells.length; i += 7) cells.sublist(i, i + 7)];
}

/// The payload's day for [date], or `null`.
CalendarDay? dayOf(AttendanceMonth m, DateTime date) {
  final want = dateOnly(date);
  for (final d in m.days) {
    final day = d.day;
    if (day != null && dateOnly(day) == want) return d;
  }
  return null;
}

/// The day to open a month on: [today] when it is in the month, else the
/// last day with marks, else `null`.
DateTime? initialDay(AttendanceMonth m, DateTime today) {
  final t = dateOnly(today);
  if (dayOf(m, t) != null) return t;
  for (final d in m.days.reversed) {
    if (d.classes.isNotEmpty) return d.day;
  }
  return null;
}

/// Where an Excused mark comes from, as the app words it.
sealed class Excuse {
  const Excuse();
}

/// Approved leave; [leaveId] opens the request when the server named it.
final class LeaveExcuse extends Excuse {
  /// Creates the source.
  const LeaveExcuse({this.leaveId, this.startDate, this.endDate});

  /// The request.
  final int? leaveId;

  /// Its first day (ISO), when known.
  final String? startDate;

  /// Its last day (ISO), when known.
  final String? endDate;
}

/// An Exemption: the department, and the reason unless it is hidden from
/// the student.
final class ExemptionExcuse extends Excuse {
  /// Creates the source.
  const ExemptionExcuse({
    required this.department,
    this.reason,
    this.offCampus = false,
  });

  /// The issuing department.
  final String department;

  /// The category, `null` when hidden from the student.
  final String? reason;

  /// Off campus (a trip).
  final bool offCampus;
}

/// Anything else (a suspension, a hold): the server's own label.
final class OtherExcuse extends Excuse {
  /// Creates the source.
  const OtherExcuse(this.label);

  /// The label.
  final String label;
}

/// The [Excuse] behind [e], or `null` when there is none.
Excuse? excuseOf(ExcusedBy? e) => switch (e?.kind) {
  null => null,
  'leave' => LeaveExcuse(
    leaveId: e!.leave,
    startDate: e.startDate,
    endDate: e.endDate,
  ),
  'exemption' => ExemptionExcuse(
    department: e!.department ?? '',
    reason: e.reason,
    offCampus: e.offCampus,
  ),
  _ => OtherExcuse(e!.label ?? e.kind),
};

/// Classes in a row the student must attend to bring [attended] of
/// [delivered] back up to [requirement] %, or `null` when already there or
/// when [remaining] classes (if known) are not enough.
int? classesToRecover({
  required int attended,
  required int delivered,
  required int requirement,
  int? remaining,
}) {
  if (requirement >= 100 || delivered == 0) return null;
  if (attended * 100 >= requirement * delivered) return null;
  final need =
      ((requirement * delivered - 100 * attended) / (100 - requirement)).ceil();
  if (remaining != null && need > remaining) return null;
  return need;
}

/// A subject's marks list filter.
enum MarkFilter {
  /// Every class.
  all,

  /// Absent or bunked.
  missed,

  /// Late.
  late,

  /// Excused.
  excused,
}

/// [h]'s classes matching [f], newest first.
List<SubjectClass> marksFor(SubjectHistory h, MarkFilter f) {
  bool keep(SubjectClass c) {
    final k = markKind(c.state);
    return switch (f) {
      MarkFilter.all => true,
      MarkFilter.missed => isMissed(k),
      MarkFilter.late => k == MarkKind.late,
      MarkFilter.excused => k == MarkKind.excused,
    };
  }

  return h.classes.where(keep).toList().reversed.toList();
}

/// How many of [h]'s classes fall under each filter.
Map<MarkFilter, int> filterCounts(SubjectHistory h) => {
  for (final f in MarkFilter.values) f: marksFor(h, f).length,
};

/// CRP places whose attendance is shown: active ones (a place still held
/// for payment has no classes yet).
List<CrpPlace> crpWithFigures(List<CrpPlace> mine) => [
  for (final p in mine)
    if (p.status == 'active' && p.figure != null) p,
];

/// Today's gate entry and exit, device-local.
typedef GateDay = ({DateTime? entered, DateTime? left});

/// The gate times in [home] when it is [now]'s day; `null` for a copy from
/// another day (a cached `home/` from yesterday says nothing about today).
GateDay? gateToday(StudentHome? home, DateTime now) {
  final day = home?.day;
  final gate = home?.gate;
  if (day == null || gate == null || dateOnly(day) != dateOnly(now)) {
    return null;
  }
  final out = gate.outAt == null ? null : DateTime.tryParse(gate.outAt!);
  return (entered: gate.entered, left: out?.toLocal());
}
