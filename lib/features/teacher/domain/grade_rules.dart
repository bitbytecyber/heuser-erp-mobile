/// What is wrong with the marks typed for a hand-in, or `null`. Homework
/// with no maximum takes feedback only.
enum MarksProblem {
  /// Required (the homework is marked out of something).
  required,

  /// Not a whole number of zero or more.
  invalid,

  /// Above the maximum.
  tooHigh,
}

/// Checks [raw] against [max] as `assignments.services.grade_submission`
/// does.
MarksProblem? marksProblem(String raw, int? max) {
  final text = raw.trim();
  if (max == null) return null;
  if (text.isEmpty) return MarksProblem.required;
  final n = int.tryParse(text);
  if (n == null || n < 0) return MarksProblem.invalid;
  if (n > max) return MarksProblem.tooHigh;
  return null;
}
