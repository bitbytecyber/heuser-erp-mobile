import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/homework_api.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/homework_repository_impl.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question_api.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../homework_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('student_homework');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  HomeworkRepositoryImpl repo(HttpClientAdapter a) {
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = a;
    return HomeworkRepositoryImpl(
      HomeworkApi(dio),
      HomeworkQuestionApi(dio),
      cache,
    );
  }

  final list = homeworkListFixture();
  final late = list.items.firstWhere(
    (i) => i.title == 'Chemistry: worksheet 3',
  );

  test('the list is cached per user and kept on failure', () async {
    final r = repo(
      StubAdapter([
        StubReply(200, homeworkJson('homework_list')),
        const StubReply(500),
      ]),
    );
    expect(await r.cachedList(userId: 1), isNull);
    final l = (await r.fetchList(userId: 1)).valueOrNull;
    expect(await r.cachedList(userId: 1), l);
    expect(await r.cachedList(userId: 2), isNull);
    expect((await r.fetchList(userId: 1)).failureOrNull, isA<Server>());
    expect(await r.cachedList(userId: 1), l);
  });

  test('handing in caches the detail and updates its list row', () async {
    final r = repo(
      PathAdapter({
        HomeworkApi.list: StubReply(200, homeworkJson('homework_list')),
        'POST ${HomeworkApi.submit(late.id)}': StubReply(
          200,
          homeworkJson('homework_submitted'),
        ),
      }),
    );
    await r.fetchList(userId: 1);
    final announced = r.handedIn.first;
    final sent = (await r.handIn(late.id, userId: 1, text: 'x')).valueOrNull!;
    expect(await announced, sent);
    expect(sent.status, HomeworkStatus.late);
    expect(await r.cachedDetail(late.id, userId: 1), sent);
    final row = (await r.cachedList(userId: 1))!.items
        .firstWhere((i) => i.id == late.id);
    expect(row.status, HomeworkStatus.late);
    expect(row.isDetail, isFalse);
  });

  test('opening a piece caches it and refreshes its row', () async {
    final marked = homeworkFixture('homework_marked');
    final r = repo(
      PathAdapter({
        HomeworkApi.detail(marked.id): StubReply(
          200,
          homeworkJson('homework_marked'),
        ),
      }),
    );
    expect((await r.fetchDetail(marked.id, userId: 1)).isOk, isTrue);
    expect((await r.cachedDetail(marked.id, userId: 1))!.isDetail, isTrue);
    // No list cached: nothing to patch, nothing breaks.
    expect(await r.cachedList(userId: 1), isNull);
  });

  test('Guided Study is cached; questions are always live', () async {
    final r = repo(
      PathAdapter({
        HomeworkApi.guidedStudy: StubReply(200, homeworkJson('guided_study')),
        HomeworkQuestionApi.base: StubReply(200, homeworkJson('questions')),
        'POST ${HomeworkQuestionApi.base}': StubReply(
          201,
          homeworkJson('question_created'),
        ),
        HomeworkQuestionApi.one('q'): StubReply(
          200,
          homeworkJson('question_mine'),
        ),
        HomeworkQuestionApi.action('q', 'messages'): StubReply(
          201,
          homeworkJson('question_replied'),
        ),
        HomeworkQuestionApi.action('q', 'follow'): StubReply(
          200,
          homeworkJson('question_followed'),
        ),
        HomeworkQuestionApi.action('q', 'resolve'): StubReply(
          200,
          homeworkJson('question_resolved'),
        ),
        HomeworkQuestionApi.action('q', 'read'): StubReply(
          200,
          homeworkJson('question_read'),
        ),
      }),
    );
    final g = (await r.fetchGuidedStudy(userId: 1)).valueOrNull;
    expect(await r.cachedGuidedStudy(userId: 1), g);
    expect((await r.questions('hw')).valueOrNull!.count, 2);
    for (final c in QuestionCategory.values) {
      expect(
        (await r.ask(
          homework: 'hw',
          category: c,
          subject: 's',
          message: 'm',
          private: false,
        )).isOk,
        isTrue,
      );
    }
    expect((await r.question('q')).isOk, isTrue);
    expect((await r.reply('q', 'b')).isOk, isTrue);
    expect((await r.follow('q', on: true)).isOk, isTrue);
    expect((await r.resolve('q', on: true)).isOk, isTrue);
    expect((await r.markRead('q')).isOk, isTrue);
  });
}
