import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_results.freezed.dart';
part 'student_results.g.dart';

/// How a mark was recorded (`assessment_ops.models.MarkState`).
enum MarkState {
  /// Marked.
  @JsonValue('sat')
  sat,

  /// Excused: no mark counts.
  @JsonValue('excused')
  excused,

  /// Recorded as zero.
  @JsonValue('zero')
  zero,

  /// A state this build does not know.
  unknown,
}

/// `GET student-portal/results/` (`results_for`).
@freezed
abstract class StudentResults with _$StudentResults {
  /// Creates the payload.
  const factory StudentResults({
    @Default(<MarkRow>[]) List<MarkRow> marks,
    @Default(<UpcomingAssessment>[]) List<UpcomingAssessment> upcoming,

    /// The AS result once issued; not shown yet.
    Map<String, dynamic>? promotion,
  }) = _StudentResults;

  /// From JSON.
  factory StudentResults.fromJson(Map<String, dynamic> json) =>
      _$StudentResultsFromJson(json);
}

/// One mark entered so far.
@freezed
abstract class MarkRow with _$MarkRow {
  /// Creates a row.
  const factory MarkRow({
    @Default('') String title,
    @Default('') String subject,
    @Default('') String date,
    @Default('') String kind,
    String? cycle,
    @JsonKey(unknownEnumValue: MarkState.unknown)
    @Default(MarkState.sat)
    MarkState state,
    double? marks,
    @JsonKey(name: 'max_marks') double? maxMarks,
    double? percent,

    /// Raised after a mark query (a re-mark, signed by the teacher).
    @Default(false) bool raised,
  }) = _MarkRow;

  /// From JSON.
  factory MarkRow.fromJson(Map<String, dynamic> json) =>
      _$MarkRowFromJson(json);
}

/// An assessment coming up.
@freezed
abstract class UpcomingAssessment with _$UpcomingAssessment {
  /// Creates a row.
  const factory UpcomingAssessment({
    @Default('') String title,
    @Default('') String subject,
    @Default('') String date,
    @JsonKey(name: 'starts_at') String? startsAt,
    @JsonKey(name: 'ends_at') String? endsAt,
    @Default('') String kind,

    /// `{room, seat}` once the seating plan is fixed.
    Map<String, dynamic>? seat,
  }) = _UpcomingAssessment;
  const UpcomingAssessment._();

  /// From JSON.
  factory UpcomingAssessment.fromJson(Map<String, dynamic> json) =>
      _$UpcomingAssessmentFromJson(json);

  /// "R104 · Seat B7" parts, when fixed.
  String? get seatRoom => seat?['room'] as String?;

  /// The seat label, when fixed.
  String? get seatLabel => seat?['seat'] as String?;
}
