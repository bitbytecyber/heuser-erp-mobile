import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';

/// The Attendance band's strip: the requirement, what can still be missed
/// overall, and for each subject below the requirement how many classes in a
/// row bring it back (or that it can no longer).
List<String> overallLines(Standing s, Translations tr) {
  final t = tr.student.attendance;
  final o = s.overall;
  return [
    t.required(requirement: '${s.requirement}'),
    if (o.percent != null && o.nextThreshold != null && o.canMiss != null)
      if (o.canMiss == 0)
        t.canMissNone(threshold: '${o.nextThreshold}')
      else
        t.canMiss(n: o.canMiss!, threshold: '${o.nextThreshold}'),
    for (final x in s.subjects)
      if (x.belowRequirement) _recoverLine(x, s.requirement, t),
  ];
}

String _recoverLine(
  AttendanceFigures x,
  int requirement,
  Translations$student$attendance$en t,
) {
  final n = classesToRecover(
    attended: x.attended,
    delivered: x.delivered,
    requirement: requirement,
    remaining: x.remaining,
  );
  return n == null
      ? t.outOfReach(subject: x.name, requirement: '$requirement')
      : t.recover(n: n, subject: x.name, requirement: '$requirement');
}

/// A subject band's strip: what to do next (recover, keep, or wait for the
/// % to count), the best % still possible, classes left, and the support
/// and Peer Learning counts kept apart from the %.
List<String> subjectLines(
  AttendanceFigures x,
  int requirement,
  Translations tr,
) {
  final t = tr.student.attendance;
  final recover = classesToRecover(
    attended: x.attended,
    delivered: x.delivered,
    requirement: requirement,
    remaining: x.remaining,
  );
  final best = x.bestPossible;
  return [
    if (x.belowRequirement && recover == null)
      t.subjectOutOfReach(requirement: '$requirement')
    else if (x.belowRequirement)
      t.subjectRecover(n: recover!, requirement: '$requirement')
    else if (x.pending)
      tr.student.countsAfter(n: x.activatesIn!)
    else if (x.nextThreshold != null && x.canMiss == 0)
      t.subjectCanMissNone(threshold: '${x.nextThreshold}')
    else if (x.nextThreshold != null && x.canMiss != null)
      t.subjectCanMiss(n: x.canMiss!, threshold: '${x.nextThreshold}')
    else
      t.required(requirement: '$requirement'),
    if (best != null) t.bestPossible(percent: percentLabel(best)),
    if (x.remaining case final r? when r > 0) t.remaining(n: r),
    if (x.supportDelivered > 0)
      t.support(
        attended: '${x.supportAttended}',
        delivered: '${x.supportDelivered}',
      ),
    if (x.peerDelivered > 0)
      t.peer(attended: '${x.peerAttended}', delivered: '${x.peerDelivered}'),
  ];
}
