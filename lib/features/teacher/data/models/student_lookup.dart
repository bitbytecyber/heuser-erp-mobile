import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_lookup.freezed.dart';
part 'student_lookup.g.dart';

/// A student a teacher may pick (`GET academic-ops/student-search/`): only
/// the students they teach, at most twenty.
@freezed
abstract class StudentHit with _$StudentHit {
  /// Creates the hit.
  const factory StudentHit({
    required int student,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @JsonKey(name: 'full_name') @Default('') String fullName,

    /// The programme code (`AS`, `A2`).
    @Default('') String program,
  }) = _StudentHit;

  /// From JSON.
  factory StudentHit.fromJson(Map<String, dynamic> json) =>
      _$StudentHitFromJson(json);
}
