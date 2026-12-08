import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';

part 'quiz_draft.freezed.dart';

/// What can stop a quiz from being declared, before the server is asked.
enum QuizProblem {
  /// No subject.
  subject,

  /// No section picked.
  sections,

  /// No cycle.
  cycle,

  /// No date, or not after today (a quiz is declared before the day, §31).
  date,

  /// Total marks missing, not a number or not above zero.
  maxMarks,
}

/// "Declare a quiz" as filled in.
@freezed
abstract class QuizDraft with _$QuizDraft {
  /// Creates the draft.
  const factory QuizDraft({
    @Default('QUIZ') String instrument,
    int? course,
    @Default(<int>{}) Set<int> groups,
    int? cycle,
    DateTime? date,
    @Default('') String maxMarks,
    @Default('') String title,
  }) = _QuizDraft;
  const QuizDraft._();

  /// What is missing or wrong on [today].
  Set<QuizProblem> problems(DateTime today) {
    final max = double.tryParse(maxMarks.trim());
    final day = date;
    return {
      if (course == null) QuizProblem.subject,
      if (groups.isEmpty) QuizProblem.sections,
      if (cycle == null) QuizProblem.cycle,
      if (day == null || isoDay(day).compareTo(isoDay(today)) <= 0)
        QuizProblem.date,
      if (max == null || max <= 0) QuizProblem.maxMarks,
    };
  }

  /// The `POST assessment-ops/assessments/` body.
  Map<String, Object?> body() => {
    'instrument': instrument,
    'cycle': cycle,
    'course': course,
    'groups': groups.toList()..sort(),
    'date': date == null ? null : isoDay(date!),
    'max_marks': maxMarks.trim(),
    'title': title.trim(),
  };
}
