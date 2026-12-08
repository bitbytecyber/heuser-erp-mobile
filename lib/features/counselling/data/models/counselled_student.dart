import 'package:freezed_annotation/freezed_annotation.dart';

part 'counselled_student.freezed.dart';
part 'counselled_student.g.dart';

/// An open attendance threshold flag the rules raised (never by hand).
@freezed
abstract class ThresholdFlag with _$ThresholdFlag {
  /// Creates the flag.
  const factory ThresholdFlag({
    @Default(0) int level,
    String? course,
    @Default(0) double percent,
  }) = _ThresholdFlag;

  /// From JSON.
  factory ThresholdFlag.fromJson(Map<String, dynamic> json) =>
      _$ThresholdFlagFromJson(json);
}

/// A Counselling flag: the counsellor marking the student by hand for low
/// attendance, until they clear it with a note.
@freezed
abstract class CounsellingFlag with _$CounsellingFlag {
  /// Creates the flag.
  const factory CounsellingFlag({
    @Default(0) int id,
    @Default('') String note,
    String? since,
  }) = _CounsellingFlag;

  /// From JSON.
  factory CounsellingFlag.fromJson(Map<String, dynamic> json) =>
      _$CounsellingFlagFromJson(json);
}

/// A Portal freeze in force, as the student list shows it.
@freezed
abstract class FreezeMark with _$FreezeMark {
  /// Creates the mark.
  const factory FreezeMark({
    required int id,
    @Default('') String reason,
    String? since,
    @JsonKey(name: 'review_on') String? reviewOn,
  }) = _FreezeMark;

  /// From JSON.
  factory FreezeMark.fromJson(Map<String, dynamic> json) =>
      _$FreezeMarkFromJson(json);
}

/// An open Counsellor's recommendation, as the student list shows it.
@freezed
abstract class RecommendationMark with _$RecommendationMark {
  /// Creates the mark.
  const factory RecommendationMark({
    required int id,
    @Default('') String wants,
    String? since,
  }) = _RecommendationMark;

  /// From JSON.
  factory RecommendationMark.fromJson(Map<String, dynamic> json) =>
      _$RecommendationMarkFromJson(json);
}

/// One counselled student (`counselling/students/`, `student_watch.py`):
/// overall attendance (or the plain count before the % counts), open
/// threshold flags, and any Counselling flag, freeze or recommendation.
@freezed
abstract class CounselledStudent with _$CounselledStudent {
  /// Creates the row.
  const factory CounselledStudent({
    required int student,
    @Default('') String name,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @Default('') String counsellor,
    double? attendance,
    @Default(0) int attended,
    @Default(0) int delivered,
    @JsonKey(name: 'threshold_flags')
    @Default(<ThresholdFlag>[])
    List<ThresholdFlag> thresholdFlags,
    @JsonKey(name: 'counselling_flag') CounsellingFlag? counsellingFlag,
    FreezeMark? freeze,
    RecommendationMark? recommendation,
  }) = _CounselledStudent;
  const CounselledStudent._();

  /// From JSON.
  factory CounselledStudent.fromJson(Map<String, dynamic> json) =>
      _$CounselledStudentFromJson(json);

  /// Anything that asks for the counsellor's attention.
  bool get needsAttention =>
      thresholdFlags.isNotEmpty ||
      counsellingFlag != null ||
      freeze != null ||
      recommendation != null;
}

/// `GET counselling/students/`: the counsellor's students this year (the
/// Head of Counselling: everyone's), and whether they may flag.
@freezed
abstract class MyStudents with _$MyStudents {
  /// Creates the list.
  const factory MyStudents({
    @Default(false) bool head,
    @JsonKey(name: 'can_flag') @Default(false) bool canFlag,
    @Default(<CounselledStudent>[]) List<CounselledStudent> students,
  }) = _MyStudents;

  /// From JSON.
  factory MyStudents.fromJson(Map<String, dynamic> json) =>
      _$MyStudentsFromJson(json);
}
