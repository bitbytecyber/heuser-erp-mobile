import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_discipline.freezed.dart';
part 'student_discipline.g.dart';

/// `GET me/discipline/` (`portal/views.py` `MeDisciplineView`): the public
/// discipline records on the student's own file, newest first. Internal
/// (staff-only) records are never sent.
@freezed
abstract class StudentDiscipline with _$StudentDiscipline {
  /// Creates the payload.
  const factory StudentDiscipline({
    @Default(<DisciplineRecord>[]) List<DisciplineRecord> items,
    @Default(0) int count,
  }) = _StudentDiscipline;

  /// From JSON.
  factory StudentDiscipline.fromJson(Map<String, dynamic> json) =>
      _$StudentDisciplineFromJson(json);
}

/// One incident on the student's file (`DisciplineRecordSerializer`).
@freezed
abstract class DisciplineRecord with _$DisciplineRecord {
  /// Creates the row.
  const factory DisciplineRecord({
    required String id,
    @JsonKey(name: 'incident_date') required String incidentDate,

    /// `behavior`, `academic_dishonesty`, `bullying`, `property_damage`,
    /// `attendance`, `dress_code` or `other`.
    @Default('other') String category,

    /// `minor`, `moderate`, `major` or `severe`.
    @Default('minor') String severity,

    /// `open` or `resolved`.
    @Default('open') String status,

    /// Advisory demerit points (no automatic consequence).
    @Default(0) int points,
    @Default('') String description,
    @JsonKey(name: 'action_taken') @Default('') String actionTaken,
    @JsonKey(name: 'reported_by_name') @Default('') String reportedByName,
    @JsonKey(name: 'resolved_by_name') @Default('') String resolvedByName,
    @JsonKey(name: 'resolved_at') String? resolvedAt,
    @JsonKey(name: 'section_name') String? sectionName,
    @Default(<DisciplineAttachment>[]) List<DisciplineAttachment> attachments,
  }) = _DisciplineRecord;
  const DisciplineRecord._();

  /// From JSON.
  factory DisciplineRecord.fromJson(Map<String, dynamic> json) =>
      _$DisciplineRecordFromJson(json);

  /// Still being dealt with.
  bool get isOpen => status != 'resolved';
}

/// Evidence filed with a record (a photo, a scanned note).
@freezed
abstract class DisciplineAttachment with _$DisciplineAttachment {
  /// Creates the row.
  const factory DisciplineAttachment({
    int? id,
    @Default('') String filename,

    /// The API download route (needs the session); `null` when the file
    /// is missing.
    String? url,
    int? size,
  }) = _DisciplineAttachment;

  /// From JSON.
  factory DisciplineAttachment.fromJson(Map<String, dynamic> json) =>
      _$DisciplineAttachmentFromJson(json);
}
