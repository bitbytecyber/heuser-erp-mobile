import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/band_lines.dart';

/// The Attendance band's strip as a Guardian reads it: the student's own
/// lines, with the ones spoken to "you" worded about [name] instead.
List<String> parentOverallLines(Standing s, String name, Translations tr) {
  final t = tr.parent.attendance;
  final o = s.overall;
  final student = overallLines(s, tr);
  final canMiss =
      o.percent != null && o.nextThreshold != null && o.canMiss != null;
  return [
    student.first,
    if (canMiss)
      if (o.canMiss == 0)
        t.canMissNone(name: name, threshold: '${o.nextThreshold}')
      else
        t.canMiss(n: o.canMiss!, name: name, threshold: '${o.nextThreshold}'),
    ...student.skip(canMiss ? 2 : 1),
  ];
}

/// A subject band's strip, about [name].
List<String> Function(AttendanceFigures, int, Translations) parentSubjectLines(
  String name,
) => (x, requirement, tr) {
  final t = tr.parent.attendance;
  final lines = subjectLines(x, requirement, tr);
  final first = switch (x) {
    _ when x.belowRequirement || x.pending => lines.first,
    AttendanceFigures(:final nextThreshold?, canMiss: 0) =>
      t.subjectCanMissNone(name: name, threshold: '$nextThreshold'),
    AttendanceFigures(:final nextThreshold?, :final canMiss?) =>
      t.subjectCanMiss(n: canMiss, name: name, threshold: '$nextThreshold'),
    _ => lines.first,
  };
  return [first, ...lines.skip(1)];
};
