import 'package:freezed_annotation/freezed_annotation.dart';

part 'homework_question.freezed.dart';
part 'homework_question.g.dart';

/// Where a question stands (`communication.AssignmentQueryStatus`).
enum QuestionStatus {
  /// Waiting for the teacher.
  @JsonValue('open')
  open,

  /// The teacher replied.
  @JsonValue('answered')
  answered,

  /// The student (or teacher) marked it resolved.
  @JsonValue('resolved')
  resolved,

  /// Closed by the college; no more replies.
  @JsonValue('closed')
  closed,

  /// A status this build does not know.
  unknown,
}

/// How the signed-in student relates to a question (`viewer_role`).
enum QuestionRole {
  /// They asked it.
  @JsonValue('asker')
  asker,

  /// A classmate's question visible to the class.
  @JsonValue('peer')
  peer,

  /// Anything else (teacher, admin, unknown).
  other,
}

/// Why the homework stalled (`AssignmentQueryCategory`), in the order the
/// ask form offers them.
enum QuestionCategory {
  /// "I don't understand the instructions".
  @JsonValue('unclear_instructions')
  unclearInstructions,

  /// "It's too hard".
  @JsonValue('too_difficult')
  tooDifficult,

  /// "I need more time".
  @JsonValue('needs_more_time')
  needsMoreTime,

  /// "I don't have what's needed".
  @JsonValue('resource_unavailable')
  resourceUnavailable,

  /// "Something isn't working".
  @JsonValue('technical_issue')
  technicalIssue,

  /// "I was absent".
  @JsonValue('child_absent')
  absent,

  /// "Something else".
  @JsonValue('other')
  other,
}

/// A page of `GET homework-help/assignment-queries/?assignment=`.
@freezed
abstract class QuestionPage with _$QuestionPage {
  /// Creates the page.
  const factory QuestionPage({
    @Default(0) int count,
    @Default(<HomeworkQuestion>[]) List<HomeworkQuestion> results,
  }) = _QuestionPage;

  /// From JSON.
  factory QuestionPage.fromJson(Map<String, dynamic> json) =>
      _$QuestionPageFromJson(json);
}

/// A question about a piece of homework
/// (`assessment_ops/api_homework_help.py`, the K-12 assignment queries), as
/// the student who asked it, a classmate or the teacher sees it.
/// Classmates' questions come without the asker's name. [messages] is
/// filled on the detail and after every action.
@freezed
abstract class HomeworkQuestion with _$HomeworkQuestion {
  /// Creates the question.
  const factory HomeworkQuestion({
    required String id,
    @Default('') String assignment,
    @JsonKey(name: 'assignment_title') String? assignmentTitle,
    @JsonKey(name: 'assignment_due_date') String? assignmentDueDate,
    @JsonKey(name: 'subject_name') String? subjectName,
    @JsonKey(name: 'student_name') String? studentName,
    @JsonKey(name: 'student_std_id') String? studentStdId,
    @JsonKey(name: 'raised_by_name') String? raisedByName,

    /// `student` or `guardian`.
    @JsonKey(name: 'raised_by_role') String? raisedByRole,
    @JsonKey(name: 'teacher_name') String? teacherName,
    @Default('class') String visibility,
    @JsonKey(unknownEnumValue: QuestionCategory.other)
    @Default(QuestionCategory.other)
    QuestionCategory category,
    @Default('') String subject,
    @JsonKey(unknownEnumValue: QuestionStatus.unknown)
    @Default(QuestionStatus.open)
    QuestionStatus status,
    @JsonKey(name: 'follower_count') @Default(0) int followerCount,
    @JsonKey(name: 'message_count') @Default(0) int messageCount,
    @JsonKey(name: 'is_mine') @Default(false) bool isMine,
    @JsonKey(name: 'is_following') @Default(false) bool isFollowing,
    @Default(false) bool unread,
    @JsonKey(name: 'last_message_at') String? lastMessageAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'viewer_role', unknownEnumValue: QuestionRole.other)
    @Default(QuestionRole.other)
    QuestionRole viewerRole,
    @Default(<QuestionMessage>[]) List<QuestionMessage> messages,
  }) = _HomeworkQuestion;
  const HomeworkQuestion._();

  /// From JSON.
  factory HomeworkQuestion.fromJson(Map<String, dynamic> json) =>
      _$HomeworkQuestionFromJson(json);

  /// Seen only by the student and the teacher.
  bool get isPrivate => visibility == 'private';

  /// Replies after the question itself.
  int get replies => messageCount > 0 ? messageCount - 1 : 0;
}

/// One message in a question's thread.
@freezed
abstract class QuestionMessage with _$QuestionMessage {
  /// Creates the message.
  const factory QuestionMessage({
    required String id,

    /// `student`, `teacher`, `admin` or `guardian`.
    @JsonKey(name: 'author_role') @Default('student') String authorRole,
    @JsonKey(name: 'author_display_name') @Default('') String authorName,
    @Default('') String body,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _QuestionMessage;
  const QuestionMessage._();

  /// From JSON.
  factory QuestionMessage.fromJson(Map<String, dynamic> json) =>
      _$QuestionMessageFromJson(json);

  /// Written by the college's side.
  bool get fromStaff => authorRole == 'teacher' || authorRole == 'admin';
}

/// `GET homework-help/assignment-queries/summary/`: the counts a teacher's
/// queue shows.
@freezed
abstract class QuestionSummary with _$QuestionSummary {
  /// Creates the counts.
  const factory QuestionSummary({
    @Default(0) int open,
    @Default(0) int answered,
    @Default(0) int resolved,
    @Default(0) int closed,
    @Default(0) int unread,
  }) = _QuestionSummary;

  /// From JSON.
  factory QuestionSummary.fromJson(Map<String, dynamic> json) =>
      _$QuestionSummaryFromJson(json);
}
