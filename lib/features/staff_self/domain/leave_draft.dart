import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';

part 'leave_draft.freezed.dart';

/// The longest span one request may cover (`_max_range_days`).
const maxLeaveDays = 90;

/// What stops a leave request from being sent (the server's rules in
/// `staff_leave/leave_requests.py`, checked here first).
enum LeaveProblem {
  /// No start or end date.
  dates,

  /// The end is before the start.
  order,

  /// More than [maxLeaveDays] days.
  tooLong,

  /// No reason.
  reason,
}

/// A staff leave request as filled in: an optional leave type, the dates
/// (a half day only for a single day), and the reason.
@freezed
abstract class LeaveDraft with _$LeaveDraft {
  /// Creates the draft.
  const factory LeaveDraft({
    String? leaveType,
    DateTime? from,
    DateTime? to,
    @Default(false) bool halfDay,
    @Default('') String reason,
  }) = _LeaveDraft;
  const LeaveDraft._();

  /// Calendar days covered, both ends included (`null` until both dates).
  int? get span => from == null || to == null
      ? null
      : DateTime.utc(to!.year, to!.month, to!.day)
                .difference(DateTime.utc(from!.year, from!.month, from!.day))
                .inDays +
            1;

  /// A half day applies to a single day only.
  bool get isHalfDay => halfDay && span == 1;

  /// The days this request covers ("0.5" for a half day), the same span the
  /// server reports; weekends and closures are not charged.
  num? get days => span == null || span! < 1 ? null : (isHalfDay ? 0.5 : span);

  /// What is missing or wrong.
  Set<LeaveProblem> problems() => {
    if (from == null || to == null) LeaveProblem.dates,
    if (span != null && span! < 1) LeaveProblem.order,
    if (span != null && span! > maxLeaveDays) LeaveProblem.tooLong,
    if (reason.trim().isEmpty) LeaveProblem.reason,
  };

  /// The `POST me/leave-requests/` body on [campus].
  Map<String, Object?> body(int campus) => {
    'campus': campus,
    'leave_type': ?leaveType,
    'from_date': from == null ? null : isoDay(from!),
    'to_date': to == null ? null : isoDay(to!),
    'half_day': isHalfDay,
    'reason': reason.trim(),
  };
}
