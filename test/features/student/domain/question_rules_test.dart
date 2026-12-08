import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/domain/question_rules.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

import '../homework_fixtures.dart';

void main() {
  final mine = questionFixture('question_mine');
  final peer = questionFixture('question_peer');

  test('the asker replies and resolves; a classmate only follows', () {
    expect(
      (canReply(mine), canResolve(mine), canReopen(mine), canFollow(mine)),
      (true, true, false, false),
    );
    expect(
      (canReply(peer), canResolve(peer), canFollow(peer)),
      (false, false, true),
    );
    final resolved = questionFixture('question_resolved');
    expect((canResolve(resolved), canReopen(resolved)), (false, true));
    final closed = mine.copyWith(status: QuestionStatus.closed);
    expect((canReply(closed), canResolve(closed)), (false, false));
    expect(canFollow(peer.copyWith(status: QuestionStatus.closed)), isFalse);
  });

  test('follow toggles optimistically as the server answers it', () {
    final on = toggledFollow(peer);
    final server = questionFixture('question_followed');
    expect(
      (on.isFollowing, on.followerCount),
      (server.isFollowing, server.followerCount),
    );
    expect(toggledFollow(on).followerCount, 0);
    expect(toggledFollow(peer.copyWith(isFollowing: true)).followerCount, 0);
  });

  test('the ask form needs 10 characters in both fields', () {
    expect(checkAsk(subject: '', message: ' '), {
      'subject': AskProblem.subjectRequired,
      'message': AskProblem.messageRequired,
    });
    expect(checkAsk(subject: 'short', message: 'tiny'), {
      'subject': AskProblem.subjectTooShort,
      'message': AskProblem.messageTooShort,
    });
    expect(
      checkAsk(subject: 'Stuck on question 7', message: 'Where does it go?'),
      isEmpty,
    );
    expect(mine.replies, mine.messageCount - 1);
    expect(const HomeworkQuestion(id: '').replies, 0);
  });
}
