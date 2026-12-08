import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

/// Whether the student may reply in [q]: only in their own, until closed.
bool canReply(HomeworkQuestion q) =>
    q.viewerRole == QuestionRole.asker && q.status != QuestionStatus.closed;

/// Whether the student may mark their own [q] resolved.
bool canResolve(HomeworkQuestion q) =>
    q.viewerRole == QuestionRole.asker &&
    q.status != QuestionStatus.resolved &&
    q.status != QuestionStatus.closed;

/// Whether the student may reopen their own resolved [q].
bool canReopen(HomeworkQuestion q) =>
    q.viewerRole == QuestionRole.asker && q.status == QuestionStatus.resolved;

/// Whether the student may follow a classmate's [q] ("I have the same
/// question").
bool canFollow(HomeworkQuestion q) =>
    q.viewerRole == QuestionRole.peer && q.status != QuestionStatus.closed;

/// [q] with the follow toggled, as the server will answer it (for an
/// optimistic update).
HomeworkQuestion toggledFollow(HomeworkQuestion q) {
  final on = !q.isFollowing;
  final count = q.followerCount + (on ? 1 : -1);
  return q.copyWith(isFollowing: on, followerCount: count < 0 ? 0 : count);
}

/// Longest subject line the server takes (`AssignmentQueryCreateSerializer`).
const questionSubjectMax = 255;

/// Shortest subject line and message the server takes.
const questionMinLength = 10;

/// Why a question cannot be sent as it is.
enum AskProblem {
  /// No subject line.
  subjectRequired,

  /// A subject line under [questionMinLength] characters.
  subjectTooShort,

  /// No message.
  messageRequired,

  /// A message under [questionMinLength] characters.
  messageTooShort,
}

/// The ask form's own checks, by field (`subject`, `message`).
Map<String, AskProblem> checkAsk({
  required String subject,
  required String message,
}) {
  AskProblem? check(String v, AskProblem empty, AskProblem short) {
    final x = v.trim();
    if (x.isEmpty) return empty;
    return x.length < questionMinLength ? short : null;
  }

  return {
    'subject': ?check(
      subject,
      AskProblem.subjectRequired,
      AskProblem.subjectTooShort,
    ),
    'message': ?check(
      message,
      AskProblem.messageRequired,
      AskProblem.messageTooShort,
    ),
  };
}
