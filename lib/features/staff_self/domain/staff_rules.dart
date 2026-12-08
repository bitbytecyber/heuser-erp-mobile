import 'package:heuser_erp_mobile/features/staff_self/data/models/my_hr.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/payslip.dart';

/// Rupees from the payroll API (a JSON number) in paisa, so sums never
/// drift.
int paisa(num rupees) => (rupees * 100).round();

/// Days as people say them: "1", "1.5", "0.5" (no trailing zeros).
String daysText(num days) {
  final v = days.toDouble();
  return v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
}

/// [daysText] from the backend's decimal string ("14.00" → "14").
String daysFromString(String s) => daysText(num.tryParse(s) ?? 0);

/// A payslip's printed groups, in the web payslip's order.
const payslipGroups = [
  'earning',
  'deduction',
  'statutory',
  'correction',
  'employer_contribution',
];

/// [lines] grouped by [payslipGroups], each in printed order; empty groups
/// left out.
List<(String kind, List<PayslipLine> lines)> groupLines(
  List<PayslipLine> lines,
) {
  final sorted = [...lines]
    ..sort((a, b) {
      final s = a.sequence.compareTo(b.sequence);
      return s != 0 ? s : a.label.compareTo(b.label);
    });
  return [
    for (final kind in payslipGroups)
      if (sorted.any((l) => l.kind == kind))
        (
          kind,
          [
            for (final l in sorted)
              if (l.kind == kind) l,
          ],
        ),
  ];
}

/// How a month at the gate went.
typedef GateTally = ({
  int present,
  int late,
  int absent,
  int leave,
  int missing,
});

/// Counts [days]: present (late included), late, absent, on leave
/// (excused) and missing checkouts.
GateTally gateTally(List<GateDay> days) {
  var present = 0;
  var late = 0;
  var absent = 0;
  var leave = 0;
  var missing = 0;
  for (final d in days) {
    switch (d.status) {
      case 'present' || 'early_out' || 'half_day' || 'incomplete':
        present++;
      case 'late':
        present++;
        late++;
      case 'absent':
        absent++;
      case 'excused':
        leave++;
    }
    if (d.lateMinutes != null && d.status != 'late') late++;
    if (d.missingCheckout) missing++;
  }
  return (
    present: present,
    late: late,
    absent: absent,
    leave: leave,
    missing: missing,
  );
}

/// The month before or after [month] (`YYYY-MM`).
String shiftMonth(String month, int by) {
  final y = int.parse(month.substring(0, 4));
  final m = int.parse(month.substring(5, 7));
  final d = DateTime(y, m + by);
  return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}';
}

/// [d]'s month as `YYYY-MM`.
String monthOf(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}';
