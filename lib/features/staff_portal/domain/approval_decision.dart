import 'package:flutter/foundation.dart';

/// A decision on one approval: yes or no, the note that goes with it, and
/// (HR leave only) "approve anyway" after the server warned the balance is
/// short.
@immutable
class ApprovalDecision {
  /// Creates the decision.
  const ApprovalDecision({
    required this.approve,
    this.note = '',
    this.force = false,
  });

  /// Approve (uphold an appeal) or not.
  final bool approve;

  /// The note or, for a CRP appeal, the decision the family reads.
  final String note;

  /// Approve although the leave balance is short.
  final bool force;

  @override
  bool operator ==(Object other) =>
      other is ApprovalDecision &&
      other.approve == approve &&
      other.note == note &&
      other.force == force;

  @override
  int get hashCode => Object.hash(approve, note, force);
}
