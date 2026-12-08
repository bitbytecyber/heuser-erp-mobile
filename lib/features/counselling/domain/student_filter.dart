import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';

/// The counsellor's quick views of their students.
enum StudentFilter {
  /// Everyone.
  all,

  /// Anything open: a threshold or Counselling flag, a freeze, a
  /// recommendation.
  attention,

  /// A Counselling flag in force.
  flagged,

  /// Portal frozen.
  frozen,
}

/// [students] matching [filter] and [query] (name or student ID, any case),
/// in the server's order (by name).
List<CounselledStudent> filterStudents(
  List<CounselledStudent> students,
  StudentFilter filter,
  String query,
) {
  final q = query.trim().toLowerCase();
  bool keep(CounselledStudent s) => switch (filter) {
    StudentFilter.all => true,
    StudentFilter.attention => s.needsAttention,
    StudentFilter.flagged => s.counsellingFlag != null,
    StudentFilter.frozen => s.freeze != null,
  };
  return [
    for (final s in students)
      if (keep(s) &&
          (q.isEmpty ||
              s.name.toLowerCase().contains(q) ||
              s.stdId.toLowerCase().contains(q)))
        s,
  ];
}

/// How many of [students] match each filter, for the chips.
Map<StudentFilter, int> filterCounts(List<CounselledStudent> students) => {
  for (final f in StudentFilter.values)
    f: filterStudents(students, f, '').length,
};
