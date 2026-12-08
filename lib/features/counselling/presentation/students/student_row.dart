import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/widgets/counselling_labels.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// One counselled student on the list: name, student ID and attendance,
/// what is open on them, and the strongest of it as a pill (frozen, then
/// flagged, then a threshold flag).
class StudentRow extends StatelessWidget {
  /// Creates the row.
  const StudentRow({required this.student, this.onTap, super.key});

  /// The student.
  final CounselledStudent student;

  /// Opens the student.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    final s = student;
    final marks = [
      if (s.thresholdFlags.isNotEmpty) t.thresholds(n: s.thresholdFlags.length),
      if (s.recommendation case final r?)
        t.recommendedMark(wants: t.wants[r.wants] ?? r.wants),
    ];
    final pill = switch (s) {
      CounselledStudent(freeze: _?) => (
        label: t.frozenPill,
        tone: HTone.danger,
      ),
      CounselledStudent(counsellingFlag: _?) => (
        label: t.flaggedPill,
        tone: HTone.warning,
      ),
      _ => null,
    };
    return WorkRow(
      title: s.name,
      line: [
        s.stdId,
        attendanceLine(
          context,
          percent: s.attendance,
          attended: s.attended,
          delivered: s.delivered,
        ),
      ].join(' · '),
      detail: marks.join(' · '),
      pill: pill,
      onTap: onTap,
    );
  }
}
