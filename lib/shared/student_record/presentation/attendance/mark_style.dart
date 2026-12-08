import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// How a mark is drawn. Status colours keep their meaning (present is the
/// success role, a missed class danger, Excused info); warning stays
/// reserved for ladder steps, so a late is neutral, like its pill.
extension MarkStyle on MarkKind {
  /// The pill tone.
  HTone get tone => switch (this) {
    MarkKind.present => HTone.success,
    MarkKind.absent ||
    MarkKind.bunk ||
    MarkKind.notAttended ||
    MarkKind.suspended => HTone.danger,
    MarkKind.excused => HTone.info,
    MarkKind.late || MarkKind.held || MarkKind.other => HTone.neutral,
  };

  /// The calendar dot.
  Color dot(HColorScheme c) => switch (this) {
    MarkKind.present => c.success,
    MarkKind.absent ||
    MarkKind.bunk ||
    MarkKind.notAttended ||
    MarkKind.suspended => c.danger,
    MarkKind.excused => c.info,
    MarkKind.late => c.textSecondary,
    MarkKind.held || MarkKind.other => c.textTertiary,
  };

  /// The dot's shape. A bunk shares absent's danger colour (both are missed
  /// classes) and is told apart by a square, so the legend and calendar never
  /// show two identical marks for different things.
  BoxShape get dotShape => this == MarkKind.bunk || this == MarkKind.notAttended
      ? BoxShape.rectangle
      : BoxShape.circle;

  /// The backend `state` (and the calendar's `counts` key) for this mark.
  String get key => switch (this) {
    MarkKind.notAttended => 'not_attended',
    _ => name,
  };

  /// The word for it.
  String label(Translations t) {
    final m = t.student.attendance.marks;
    return switch (this) {
      MarkKind.present => m.present,
      MarkKind.late => m.late,
      MarkKind.absent => m.absent,
      MarkKind.bunk => m.bunk,
      MarkKind.notAttended => m.notAttended,
      MarkKind.excused => m.excused,
      MarkKind.suspended => m.suspended,
      MarkKind.held => m.held,
      MarkKind.other => m.other,
    };
  }
}

/// The marks in the order the legend lists them.
const List<MarkKind> legendOrder = [
  MarkKind.present,
  MarkKind.late,
  MarkKind.absent,
  MarkKind.bunk,
  MarkKind.notAttended,
  MarkKind.excused,
  MarkKind.suspended,
  MarkKind.held,
];

/// The line under an Excused mark naming its source ("Leave · 17–18 Nov",
/// "Finance & Accounts — Fee / Finance · off campus").
String excuseLine(Excuse e, Translations t) {
  final a = t.student.attendance;
  return switch (e) {
    LeaveExcuse(:final startDate?, :final endDate?) => a.excusedLeave(
      dates: dateRangeLabel(startDate, endDate),
    ),
    LeaveExcuse() => a.excusedLeaveUnknown,
    ExemptionExcuse(:final department, :final reason, :final offCampus) => [
      if (reason == null || reason.isEmpty)
        department
      else
        a.excusedExemption(department: department, reason: reason),
      if (offCampus) a.offCampus,
    ].join(' · '),
    OtherExcuse(:final label) => label,
  };
}

/// "09:30" from the server's "09:30:00".
String hhmm(String time) => time.length >= 5 ? time.substring(0, 5) : time;
