import 'package:flutter/foundation.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/board_bucket.dart';

/// What the board's list opens on: the campus Today read, the bucket and
/// the group (`null`: everyone). A route's typed `$extra`.
@immutable
class StaffBoardArgs {
  /// Creates the args.
  const StaffBoardArgs({
    required this.bucket,
    this.campus,
    this.group,
    this.tally,
  });

  /// The campus (`null`: the person's own).
  final int? campus;

  /// The bucket opened.
  final BoardBucket bucket;

  /// The group.
  final BoardTally? group;

  /// The figures of the group (or the campus) as Today read them.
  final BoardTally? tally;
}
