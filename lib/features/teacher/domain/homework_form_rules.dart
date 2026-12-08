/// What is wrong with the "Set homework" form, field by field.
enum HomeworkFormProblem {
  /// No class picked.
  group,

  /// No title.
  title,

  /// Out of: not a whole number above zero.
  maxMarks,
}

/// The form's problems, as the server checks them (`set_homework`, `_marks`).
Set<HomeworkFormProblem> homeworkFormProblems({
  required int? group,
  required String title,
  required String maxMarks,
}) {
  final m = maxMarks.trim();
  final n = int.tryParse(m);
  return {
    if (group == null) HomeworkFormProblem.group,
    if (title.trim().isEmpty) HomeworkFormProblem.title,
    if (m.isNotEmpty && (n == null || n <= 0)) HomeworkFormProblem.maxMarks,
  };
}

/// A due date as the end of that day (the web's default, 23:59).
DateTime endOfDay(DateTime d) => DateTime(d.year, d.month, d.day, 23, 59);
