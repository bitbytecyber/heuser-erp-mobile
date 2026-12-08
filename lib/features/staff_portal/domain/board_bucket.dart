import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';

/// Where a student stands on the live board right now. [inNow], [out],
/// [absent] and [leave] split the roll; [late] is apart.
enum BoardBucket {
  /// In college (their last gate event today is an entry).
  inNow('in'),

  /// Came and left (their last gate event today is an exit).
  out('out'),

  /// Not in college and not on approved leave.
  absent('absent'),

  /// Not in college, on approved leave today.
  leave('leave'),

  /// Marked Late in a register today (in or gone).
  late('late');

  BoardBucket(this.code);

  /// The server's word (`?bucket=`).
  final String code;

  /// The figure for this bucket on [t].
  int of(BoardTally t) => switch (this) {
    inNow => t.inNow,
    out => t.out,
    absent => t.absent,
    leave => t.leave,
    late => t.late,
  };

  /// The buckets that split the roll, in the bar's order.
  static const List<BoardBucket> split = [inNow, out, leave, absent];
}

/// The share of [t] in college now, 0–100 (`null` with nobody on the roll).
double? inShare(BoardTally t) =>
    t.strength == 0 ? null : 100 * t.inNow / t.strength;
