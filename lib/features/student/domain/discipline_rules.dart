import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';

/// What the top of the Discipline page says about a file.
typedef DisciplineSummary = ({int records, int open, int points});

/// Records, how many are still open, and the advisory demerit points.
DisciplineSummary disciplineSummary(List<DisciplineRecord> items) => (
  records: items.length,
  open: items.where((r) => r.isOpen).length,
  points: items.fold(0, (sum, r) => sum + r.points),
);

/// How serious [severity] is, 0 (minor) to 3 (severe); unknown is minor.
int severityRank(String severity) => switch (severity) {
  'moderate' => 1,
  'major' => 2,
  'severe' => 3,
  _ => 0,
};
