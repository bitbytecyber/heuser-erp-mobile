import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_homework.freezed.dart';
part 'student_homework.g.dart';

/// Where the student's own submission stands
/// (`choices.AssignmentSubmissionStatus`).
enum HomeworkStatus {
  /// Not handed in yet ("To do").
  @JsonValue('pending')
  pending,

  /// Handed in on time.
  @JsonValue('submitted')
  submitted,

  /// Handed in after the due date.
  @JsonValue('late')
  late,

  /// Marked by the teacher; it can no longer be handed in again.
  @JsonValue('graded')
  graded,

  /// A status this build does not know.
  unknown,
}

/// `GET student-portal/homework/` (`assessment_ops/api_student.py`): the
/// student's enrolled subjects (for the filter) and homework set for them.
@freezed
abstract class HomeworkList with _$HomeworkList {
  /// Creates the payload.
  const factory HomeworkList({
    @Default(<HomeworkSubject>[]) List<HomeworkSubject> subjects,
    @Default(<HomeworkItem>[]) List<HomeworkItem> items,
  }) = _HomeworkList;

  /// From JSON.
  factory HomeworkList.fromJson(Map<String, dynamic> json) =>
      _$HomeworkListFromJson(json);
}

/// One enrolled subject.
@freezed
abstract class HomeworkSubject with _$HomeworkSubject {
  /// Creates the subject.
  const factory HomeworkSubject({
    required int course,
    @Default('') String name,
    @Default('') String code,
  }) = _HomeworkSubject;

  /// From JSON.
  factory HomeworkSubject.fromJson(Map<String, dynamic> json) =>
      _$HomeworkSubjectFromJson(json);
}

/// One piece of homework with the student's own status. The list rows leave
/// [description], [attachments] and [submission] out; `GET homework/{id}/`
/// and `POST homework/{id}/submit/` carry them.
@freezed
abstract class HomeworkItem with _$HomeworkItem {
  /// Creates the item.
  const factory HomeworkItem({
    required String id,
    int? course,
    @Default('') String subject,
    @Default('') String code,
    String? teacher,
    @Default('') String title,
    @JsonKey(name: 'assignment_type') @Default('homework') String type,
    @JsonKey(name: 'assigned_date') String? assignedDate,

    /// ISO date-time with offset; `null` when there is no deadline.
    @JsonKey(name: 'due_date') String? dueDate,
    @JsonKey(name: 'max_marks') int? maxMarks,
    @JsonKey(unknownEnumValue: HomeworkStatus.unknown)
    @Default(HomeworkStatus.pending)
    HomeworkStatus status,
    @JsonKey(name: 'submitted_at') String? submittedAt,
    @JsonKey(name: 'marks_obtained') int? marksObtained,
    @JsonKey(name: 'graded_at') String? gradedAt,

    /// Detail only: the instructions.
    String? description,

    /// Detail only: the teacher's files.
    @Default(<HomeworkFile>[]) List<HomeworkFile> attachments,

    /// Detail only: what the student handed in, and the feedback.
    HomeworkSubmission? submission,
  }) = _HomeworkItem;
  const HomeworkItem._();

  /// From JSON.
  factory HomeworkItem.fromJson(Map<String, dynamic> json) =>
      _$HomeworkItemFromJson(json);

  /// The deadline, device-local.
  DateTime? get due => _local(dueDate);

  /// When it was handed in, device-local.
  DateTime? get handedInAt => _local(submittedAt);

  /// Whether this copy carries the detail (instructions, files, submission).
  bool get isDetail => submission != null;
}

/// A file of the homework or of the submission (`attachments_api`).
@freezed
abstract class HomeworkFile with _$HomeworkFile {
  /// Creates the file.
  const factory HomeworkFile({
    required int id,
    @Default('') String filename,

    /// Absolute download URL (same session).
    @Default('') String url,
    int? size,
  }) = _HomeworkFile;

  /// From JSON.
  factory HomeworkFile.fromJson(Map<String, dynamic> json) =>
      _$HomeworkFileFromJson(json);
}

/// The student's own submission. [id] is `null` until they first hand in.
@freezed
abstract class HomeworkSubmission with _$HomeworkSubmission {
  /// Creates the submission.
  const factory HomeworkSubmission({
    String? id,
    @Default('') String text,
    @Default(<HomeworkFile>[]) List<HomeworkFile> attachments,
    @Default('') String feedback,
  }) = _HomeworkSubmission;

  /// From JSON.
  factory HomeworkSubmission.fromJson(Map<String, dynamic> json) =>
      _$HomeworkSubmissionFromJson(json);
}

DateTime? _local(String? iso) {
  if (iso == null || iso.isEmpty) return null;
  return DateTime.tryParse(iso)?.toLocal();
}
