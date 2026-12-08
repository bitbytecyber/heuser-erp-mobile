import 'package:freezed_annotation/freezed_annotation.dart';

part 'discipline_record.freezed.dart';
part 'discipline_record.g.dart';

/// A discipline record (`discipline/serializers.py`). A teacher sees the
/// ones they reported, and every public record at their campus.
@freezed
abstract class DisciplineCase with _$DisciplineCase {
  /// Creates the record.
  const factory DisciplineCase({
    required String id,
    required int student,
    @JsonKey(name: 'student_std_id') @Default('') String studentStdId,
    @JsonKey(name: 'student_name') @Default('') String studentName,
    @JsonKey(name: 'section_name') String? sectionName,
    @JsonKey(name: 'incident_date') @Default('') String incidentDate,
    @Default('other') String category,
    @Default('minor') String severity,
    @Default('open') String status,
    @Default('internal') String visibility,
    @Default(0) int points,
    @Default('') String description,
    @JsonKey(name: 'action_taken') @Default('') String actionTaken,
    @JsonKey(name: 'reported_by') int? reportedBy,
    @JsonKey(name: 'reported_by_name') @Default('') String reportedByName,
    @JsonKey(name: 'resolved_by_name') String? resolvedByName,
    @JsonKey(name: 'resolved_at') String? resolvedAt,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _DisciplineCase;
  const DisciplineCase._();

  /// From JSON.
  factory DisciplineCase.fromJson(Map<String, dynamic> json) =>
      _$DisciplineCaseFromJson(json);

  /// Seen by the student and their guardians in the portal.
  bool get isPublic => visibility == 'public';

  /// Still open.
  bool get isOpen => status == 'open';
}

/// A page of `GET discipline-records/` (`{count, results}`).
@freezed
abstract class DisciplineCases with _$DisciplineCases {
  /// Creates the page.
  const factory DisciplineCases({
    @Default(0) int count,
    @Default(<DisciplineCase>[]) List<DisciplineCase> results,
  }) = _DisciplineCases;

  /// From JSON.
  factory DisciplineCases.fromJson(Map<String, dynamic> json) =>
      _$DisciplineCasesFromJson(json);
}
