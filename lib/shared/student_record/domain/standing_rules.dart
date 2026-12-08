import 'package:flutter/foundation.dart' show immutable;
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';

/// The marks drawn on the threshold bar: the requirement (the per-subject
/// line) and the next lower ladder step present in [thresholds] (e.g. 85 and
/// 75), lowest first.
List<int> thresholdMarks(int requirement, List<int> thresholds) {
  final lower = thresholds.where((t) => t < requirement).toList()..sort();
  return [if (lower.isNotEmpty) lower.last, requirement];
}

/// The lowest level among a subject's open threshold flags (each flag row
/// carries the `level` it was raised at, e.g. 90), or `null` when it has
/// none or none carries a level.
int? lowestOpenFlagLevel(AttendanceFigures s) {
  final levels = openFlagLevels(s);
  return levels.isEmpty ? null : levels.reduce((a, b) => a < b ? a : b);
}

/// One line of the "Flags" note: an open threshold level and the SOP's own
/// action text for it, verbatim.
typedef FlagNote = ({int level, String action});

/// Each distinct open flag level across the subjects, highest first, with
/// the backend's `action` text (the first non-empty one seen for that
/// level). Rows without a numeric level are skipped.
List<FlagNote> flagNotes(Standing s) {
  final actions = <int, String>{};
  for (final subject in s.subjects) {
    for (final f in subject.openFlags) {
      if (f is! Map) continue;
      final level = f['level'];
      if (level is! num) continue;
      final action = f['action'];
      final text = action is String ? action.trim() : '';
      final key = level.toInt();
      if (!actions.containsKey(key) || actions[key]!.isEmpty) {
        actions[key] = text;
      }
    }
  }
  final levels = actions.keys.toList()..sort((a, b) => b.compareTo(a));
  return [for (final l in levels) (level: l, action: actions[l]!)];
}

/// One line of the "What the lines mean" note.
typedef LineNote = ({int level, String action, bool requirement});

/// What the bar's lines and the open flags mean, from the SOP ladder: the
/// requirement, the lower ladder step the bar marks, and every open flag
/// level, highest first, each with the ladder's action verbatim. Levels the
/// ladder does not list are left out. `null` when the payload carries no
/// ladder (older backend): show [flagNotes] instead.
List<LineNote>? lineNotes(Standing s) {
  final ladder = s.ladder;
  if (ladder == null) return null;
  final wanted = {
    ...thresholdMarks(s.requirement, s.thresholds),
    for (final subject in s.subjects) ...openFlagLevels(subject),
  };
  final steps = ladder.where((x) => wanted.contains(x.level)).toList()
    ..sort((a, b) => b.level.compareTo(a.level));
  return [
    for (final x in steps)
      (
        level: x.level,
        action: x.action.trim(),
        requirement: x.level == s.requirement,
      ),
  ];
}

/// Every numeric level among a subject's open flags.
Iterable<int> openFlagLevels(AttendanceFigures s) sync* {
  for (final f in s.openFlags) {
    final level = f is Map ? f['level'] : null;
    if (level is num) yield level.toInt();
  }
}

/// A percentage as shown: whole numbers, rounded down so a figure just under
/// a line never reads as on it (84.6 → "84").
String percentLabel(double percent) => percent.floor().toString();

/// The one recovery line under the subject table.
sealed class RecoveryHint {
  const RecoveryHint();
}

/// [subject] is below the requirement.
@immutable
final class BelowRequirementHint extends RecoveryHint {
  /// Creates the hint.
  const BelowRequirementHint(this.subject, this.requirement);

  /// Subject name.
  final String subject;

  /// The requirement %.
  final int requirement;

  @override
  bool operator ==(Object other) =>
      other is BelowRequirementHint &&
      other.subject == subject &&
      other.requirement == requirement;

  @override
  int get hashCode => Object.hash(subject, requirement);
}

/// [subject] can miss [classes] more before falling below [threshold].
@immutable
final class CanMissHint extends RecoveryHint {
  /// Creates the hint.
  const CanMissHint(this.subject, this.classes, this.threshold);

  /// Subject name.
  final String subject;

  /// Classes that can still be missed in a row (0 = none).
  final int classes;

  /// The threshold kept.
  final int threshold;

  @override
  bool operator ==(Object other) =>
      other is CanMissHint &&
      other.subject == subject &&
      other.classes == classes &&
      other.threshold == threshold;

  @override
  int get hashCode => Object.hash(subject, classes, threshold);
}

/// The line to show, from the backend's own figures only: the worst subject
/// below the requirement if any; otherwise the active subject with the
/// fewest classes to spare. `null` when nothing honest can be said.
RecoveryHint? recoveryHint(Standing s) {
  final active = s.subjects.where((x) => x.percent != null).toList();
  final below = active.where((x) => x.belowRequirement).toList()
    ..sort((a, b) => a.percent!.compareTo(b.percent!));
  if (below.isNotEmpty) {
    return BelowRequirementHint(below.first.name, s.requirement);
  }
  final spare =
      active.where((x) => x.canMiss != null && x.nextThreshold != null).toList()
        ..sort((a, b) => a.canMiss!.compareTo(b.canMiss!));
  if (spare.isEmpty) return null;
  final x = spare.first;
  return CanMissHint(x.name, x.canMiss!, x.nextThreshold!);
}
