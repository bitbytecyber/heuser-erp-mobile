import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_options.freezed.dart';
part 'quiz_options.g.dart';

/// An assessment type (`QUIZ` is declared by a teacher; the rest are put
/// on the calendar by the Head of Academics).
@freezed
abstract class AssessInstrument with _$AssessInstrument {
  /// Creates the instrument.
  const factory AssessInstrument({
    required String code,
    @Default('') String name,
    @JsonKey(name: 'on_calendar') @Default(true) bool onCalendar,
  }) = _AssessInstrument;

  /// From JSON.
  factory AssessInstrument.fromJson(Map<String, dynamic> json) =>
      _$AssessInstrumentFromJson(json);
}

/// An assessment cycle of the year.
@freezed
abstract class AssessCycle with _$AssessCycle {
  /// Creates the cycle.
  const factory AssessCycle({
    required int id,
    @Default('') String title,
    @JsonKey(name: 'starts_on') String? startsOn,
    @JsonKey(name: 'ends_on') String? endsOn,
  }) = _AssessCycle;

  /// From JSON.
  factory AssessCycle.fromJson(Map<String, dynamic> json) =>
      _$AssessCycleFromJson(json);
}

/// A section of a subject.
@freezed
abstract class AssessSection with _$AssessSection {
  /// Creates the section.
  const factory AssessSection({
    required int id,
    @Default('') String name,
    @Default('') String type,
  }) = _AssessSection;

  /// From JSON.
  factory AssessSection.fromJson(Map<String, dynamic> json) =>
      _$AssessSectionFromJson(json);
}

/// A subject the teacher teaches, with their sections.
@freezed
abstract class AssessSubject with _$AssessSubject {
  /// Creates the subject.
  const factory AssessSubject({
    required int id,
    @Default('') String name,
    @Default(<AssessSection>[]) List<AssessSection> sections,
  }) = _AssessSubject;

  /// From JSON.
  factory AssessSubject.fromJson(Map<String, dynamic> json) =>
      _$AssessSubjectFromJson(json);
}

/// `GET assessment-ops/options/?campus=`, the parts "Declare a quiz" needs
/// (a teacher sees only the sections they teach).
@freezed
abstract class QuizOptions with _$QuizOptions {
  /// Creates the options.
  const factory QuizOptions({
    @JsonKey(name: 'academic_year') int? academicYear,
    @Default(<AssessInstrument>[]) List<AssessInstrument> instruments,
    @Default(<AssessCycle>[]) List<AssessCycle> cycles,
    @Default(<AssessSubject>[]) List<AssessSubject> subjects,
  }) = _QuizOptions;
  const QuizOptions._();

  /// From JSON.
  factory QuizOptions.fromJson(Map<String, dynamic> json) =>
      _$QuizOptionsFromJson(json);

  /// The quiz instrument (`on_calendar: false`), or `null`.
  AssessInstrument? get quiz =>
      instruments.where((i) => !i.onCalendar).firstOrNull;
}
