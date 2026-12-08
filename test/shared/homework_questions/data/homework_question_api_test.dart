import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question_api.dart';

import '../../../features/student/homework_fixtures.dart';
import '../../../helpers/stub_adapter.dart';

void main() {
  (HomeworkQuestionApi, StubAdapter) api(StubReply reply) {
    final adapter = StubAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (HomeworkQuestionApi(dio), adapter);
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    expect(
      HomeworkQuestionApi.base,
      'api/v1/homework-help/assignment-queries/',
    );
    expect(
      HomeworkQuestionApi.action('q', 'follow'),
      'api/v1/homework-help/assignment-queries/q/follow/',
    );
  });

  test('questions about one piece: theirs and the class archive', () async {
    final (a, adapter) = api(StubReply(200, homeworkJson('questions')));
    final p = value(await a.fetchFor('hw1'));
    final req = adapter.requests.single;
    expect(req.path, HomeworkQuestionApi.base);
    expect(req.queryParameters, {'assignment': 'hw1', 'page_size': 50});
    expect(p.count, 2);
    final mine = p.results.firstWhere((q) => q.isMine);
    expect(
      (mine.viewerRole, mine.isPrivate, mine.category),
      (QuestionRole.asker, true, QuestionCategory.needsMoreTime),
    );
    final peer = p.results.firstWhere((q) => !q.isMine);
    expect(
      (peer.viewerRole, peer.status, peer.replies),
      (QuestionRole.peer, QuestionStatus.answered, 1),
    );
    expect(questionsFixture('questions_empty').results, isEmpty);
  });

  test("a thread: a classmate's name never appears", () async {
    final (a, adapter) = api(StubReply(200, homeworkJson('question_peer')));
    final q = value(await a.fetch('q1'));
    expect(adapter.requests.single.path, HomeworkQuestionApi.one('q1'));
    expect(q.messages.map((m) => m.authorName), [
      'A student',
      'Adeel Paperwala',
    ]);
    expect(q.messages.last.fromStaff, isTrue);
  });

  test('ask posts the form as JSON', () async {
    final (a, adapter) = api(StubReply(201, homeworkJson('question_created')));
    final q = value(
      await a.ask(
        homework: 'hw1',
        category: 'too_difficult',
        subject: 'Stuck on question 5',
        message: 'I do not understand the merge step.',
        private: false,
      ),
    );
    final req = adapter.requests.single;
    expect((req.method, req.path), ('POST', HomeworkQuestionApi.base));
    expect(req.data, {
      'assignment': 'hw1',
      'category': 'too_difficult',
      'subject': 'Stuck on question 5',
      'message': 'I do not understand the merge step.',
      'visibility': 'class',
    });
    expect((q.isMine, q.category), (true, QuestionCategory.tooDifficult));
    final (b, _) = api(StubReply(400, homeworkJson('question_create_error')));
    final f = (await b.ask(
      homework: 'hw1',
      category: 'other',
      subject: '',
      message: '',
      private: true,
    )).failureOrNull;
    expect(
      (f! as Validation).fieldErrors.keys,
      containsAll(['subject', 'message']),
    );
  });

  test('every action posts to its path and answers the question', () async {
    for (final (call, path, fixture) in [
      (
        (HomeworkQuestionApi a) => a.reply('q', 'Hi'),
        'messages',
        'question_replied',
      ),
      (
        (HomeworkQuestionApi a) => a.follow('q', on: true),
        'follow',
        'question_followed',
      ),
      (
        (HomeworkQuestionApi a) => a.follow('q', on: false),
        'unfollow',
        'question_unfollowed',
      ),
      (
        (HomeworkQuestionApi a) => a.resolve('q', on: true),
        'resolve',
        'question_resolved',
      ),
      (
        (HomeworkQuestionApi a) => a.resolve('q', on: false),
        'reopen',
        'question_reopened',
      ),
      ((HomeworkQuestionApi a) => a.markRead('q'), 'read', 'question_read'),
    ]) {
      final (a, adapter) = api(StubReply(200, homeworkJson(fixture)));
      expect((await call(a)).isOk, isTrue, reason: path);
      final req = adapter.requests.single;
      expect(
        (req.method, req.path),
        ('POST', HomeworkQuestionApi.action('q', path)),
      );
    }
    expect(questionFixture('question_followed').isFollowing, isTrue);
    expect(
      questionFixture('question_resolved').status,
      QuestionStatus.resolved,
    );
    expect(questionFixture('question_reopened').status, QuestionStatus.open);
  });

  test("a classmate can't reply: 403 with the server's words", () async {
    final (a, _) = api(
      StubReply(403, homeworkJson('question_reply_error_peer')),
    );
    final f = (await a.reply('q', 'me too')).failureOrNull;
    expect(f, isA<Forbidden>());
  });
}
