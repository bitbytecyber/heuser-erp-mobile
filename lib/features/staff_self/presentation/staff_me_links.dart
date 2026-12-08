import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// A member of staff's own HR rows on a portal's Me ("My work"): leave,
/// payslips, gate attendance, the staff card, HR notices and meetings,
/// and (HR only) staff complaints. Each is `null` when its module switch
/// is off or the account may not use it; the portal's route decides. With
/// every row hidden the section is not drawn.
class StaffMeLinks extends StatelessWidget {
  /// Creates the rows.
  const StaffMeLinks({
    this.onLeave,
    this.onPayslips,
    this.onAttendance,
    this.onCard,
    this.onHr,
    this.onComplaints,
    super.key,
  });

  /// Opens My leave.
  final VoidCallback? onLeave;

  /// Opens My payslips.
  final VoidCallback? onPayslips;

  /// Opens My attendance.
  final VoidCallback? onAttendance;

  /// Opens My staff card.
  final VoidCallback? onCard;

  /// Opens HR notices and meetings.
  final VoidCallback? onHr;

  /// Opens staff complaints (HR).
  final VoidCallback? onComplaints;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.me;
    final rows = [
      if (onLeave != null)
        HListTile(
          icon: HIcons.calendar,
          tone: HTone.success,
          title: t.leaveRow,
          onTap: onLeave,
        ),
      if (onPayslips != null)
        HListTile(
          icon: HIcons.payment,
          title: t.payslipsRow,
          onTap: onPayslips,
        ),
      if (onAttendance != null)
        HListTile(
          icon: HIcons.clock,
          tone: HTone.info,
          title: t.attendanceRow,
          onTap: onAttendance,
        ),
      if (onCard != null)
        HListTile(
          icon: HIcons.person,
          tone: HTone.neutral,
          title: t.cardRow,
          onTap: onCard,
        ),
      if (onHr != null)
        HListTile(
          icon: HIcons.mail,
          tone: HTone.warning,
          title: t.hrRow,
          onTap: onHr,
        ),
      if (onComplaints != null)
        HListTile(
          icon: HIcons.conduct,
          tone: HTone.danger,
          title: t.complaintsRow,
          onTap: onComplaints,
        ),
    ];
    if (rows.isEmpty) return const SizedBox.shrink();
    return HListSection(header: t.section, children: rows);
  }
}
