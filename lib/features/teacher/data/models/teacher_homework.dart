import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_homework.freezed.dart';
part 'teacher_homework.g.dart';

/// A section or teaching group the teacher may see on `homework/` (`kind`
/// is `course` for a section, `teaching` / `lab` for a group). Homework is
/// set where [canSet].
@freezed
abstract class HomeworkGroup with _$HomeworkGroup {
  /// Creates the group.
  const factory HomeworkGroup({
    required int id,
    @Default('') String name,
    @Default('') String subject,
    @Default('') String code,
    @Default('') String level,
    @Default('') String kind,
    String? teacher,
    @Default(0) int students,
    @JsonKey(name: 'can_set') @Default(false) bool canSet,
  }) = _HomeworkGroup;

  /// From JSON.
  factory HomeworkGroup.fromJson(Map<String, dynamic> json) =>
      _$HomeworkGroupFromJson(json);
}

/// A homework type (`assignment_type` choices) with its label.
@freezed
abstract class HomeworkType with _$HomeworkType {
  /// Creates the type.
  const factory HomeworkType({
    required String value,
    @Default('') String label,
  }) = _HomeworkType;

  /// From JSON.
  factory HomeworkType.fromJson(Map<String, dynamic> json) =>
      _$HomeworkTypeFromJson(json);
}

/// A file attached to homework or to a hand-in.
@freezed
abstract class TeacherFile with _$TeacherFile {
  /// Creates the file.
  const factory TeacherFile({
    required int id,
    @Default('') String filename,
    String? url,
    int? size,
  }) = _TeacherFile;

  /// From JSON.
  factory TeacherFile.fromJson(Map<String, dynamic> json) =>
      _$TeacherFileFromJson(json);
}

/// A piece of homework as its teacher sees it (`homework_row`): the counts
/// are of the group's roster, handed in (submitted, late or graded) and
/// graded.
@freezed
abstract class TeacherHomework with _$TeacherHomework {
  /// Creates the homework.
  const factory TeacherHomework({
    required String id,
    required int group,
    @JsonKey(name: 'group_name') @Default('') String groupName,
    @Default('') String subject,
    @Default('') String code,
    @Default('') String title,
    @Default('') String description,
    @JsonKey(name: 'assignment_type') @Default('homework') String type,
    @JsonKey(name: 'assigned_date') String? assignedDate,
    @JsonKey(name: 'due_date') String? dueDate,
    @JsonKey(name: 'max_marks') int? maxMarks,
    @JsonKey(name: 'set_by') String? setBy,
    @Default(<TeacherFile>[]) List<TeacherFile> attachments,
    int? students,
    @JsonKey(name: 'handed_in') int? handedIn,
    int? graded,
  }) = _TeacherHomework;
  const TeacherHomework._();

  /// From JSON.
  factory TeacherHomework.fromJson(Map<String, dynamic> json) =>
      _$TeacherHomeworkFromJson(json);

  /// Handed in and not yet marked.
  int get toMark => ((handedIn ?? 0) - (graded ?? 0)).clamp(0, 1 << 30);

  /// The deadline as a local date-time, or `null`.
  DateTime? get due => dueDate == null ? null : DateTime.tryParse(dueDate!);
}

/// `GET homework/?academic_year=`: the groups the teacher may see, their
/// homework newest first, and the types.
@freezed
abstract class HomeworkBoard with _$HomeworkBoard {
  /// Creates the board.
  const factory HomeworkBoard({
    @Default(<HomeworkGroup>[]) List<HomeworkGroup> groups,
    @Default(<TeacherHomework>[]) List<TeacherHomework> homework,
    @Default(<HomeworkType>[]) List<HomeworkType> types,
  }) = _HomeworkBoard;

  /// From JSON.
  factory HomeworkBoard.fromJson(Map<String, dynamic> json) =>
      _$HomeworkBoardFromJson(json);
}
