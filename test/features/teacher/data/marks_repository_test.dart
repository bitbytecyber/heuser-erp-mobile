import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/marks_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/register_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teaching_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/marks_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/register_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/quiz_draft.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../teacher_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;
  late JsonFileCache drafts;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('work_repos');
    cache = JsonFileCache('student', root: () async => dir);
    drafts = JsonFileCache('drafts', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  Dio dio(PathAdapter a) =>
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a;

  Map<String, StubReply> withCampus(Map<String, StubReply> more) => {
    TeachingApi.campuses: StubReply(200, teacherJson('campuses')),
    ...more,
  };

  TeachingContextStore context(Dio d) =>
      TeachingContextStore(TeachingApi(d), CachedReads(cache));

  group('MarksRepositoryImpl', () {
    MarksRepositoryImpl repo(PathAdapter a) {
      final d = dio(a);
      return MarksRepositoryImpl(
        MarksApi(d),
        context(d),
        CachedReads(cache),
        drafts,
      );
    }

    test('the list on the teacher’s campus is cached per user', () async {
      final a = PathAdapter(
        withCampus({
          MarksApi.mine: StubReply(200, teacherJson('my_assessments')),
        }),
      );
      final r = repo(a);
      final mine = (await r.fetchSittings(userId: 1)).valueOrNull!;
      expect(await r.cachedSittings(userId: 1), mine);
      expect(await r.cachedSittings(userId: 2), isNull);
      expect(a.requests.last.queryParameters['campus'], 1);
      final s = (await r.fetchSitting(35, userId: 1)).failureOrNull;
      expect(s, isNotNull); // no reply scripted: a failure, nothing cached
      expect(await r.cachedSitting(35, userId: 1), isNull);
    });

    test(
      'the outbox keeps one submission per sitting; flush sends and drops',
      () async {
        final a = PathAdapter({
          'POST ${MarksApi.marks(35)}': const StubReply(200, {
            'entered': 1,
            'changed': 0,
          }),
          'POST ${MarksApi.marks(36)}': const StubReply(400, {
            'code': 'sheet_submitted',
            'detail': 'With the HoA',
          }),
        });
        final r = repo(a);
        await r.keepPending(
          const PendingScores(
            assessment: 35,
            rows: [PendingScore(student: 1, state: 'zero')],
          ),
          userId: 1,
        );
        await r.keepPending(
          const PendingScores(
            assessment: 36,
            rows: [PendingScore(student: 2, state: 'zero')],
          ),
          userId: 1,
        );
        expect((await r.allPending(userId: 1)).length, 2);
        final f = await r.flushPending(userId: 1);
        expect(f, (sent: 1, left: 1));
        final left = await r.pending(36, userId: 1);
        expect(left!.refused, 'With the HoA');
        // Refused: not sent again by the next flush.
        await r.flushPending(userId: 1);
        expect(a.requests.where((q) => q.path == MarksApi.marks(36)).length, 1);
        await r.clearPending(36, userId: 1);
        expect(await r.allPending(userId: 1), isEmpty);
      },
    );

    test('send, submit, options (cached) and declare go to the api', () async {
      final a = PathAdapter(
        withCampus({
          'POST ${MarksApi.marks(1)}': const StubReply(200, {'entered': 1}),
          'POST ${MarksApi.submit(1)}': const StubReply(200, {'ok': true}),
          MarksApi.options: StubReply(200, teacherJson('assess_options')),
          'POST ${MarksApi.sittings}': const StubReply(201, {'id': 7}),
        }),
      );
      final r = repo(a);
      expect((await r.send(const PendingScores(assessment: 1))).valueOrNull, (
        entered: 1,
        changed: 0,
      ));
      expect((await r.submitSection(1, 2)).isOk, isTrue);
      final o = (await r.fetchQuizOptions(userId: 1)).valueOrNull!;
      expect(await r.cachedQuizOptions(userId: 1), o);
      expect(
        (await r.declareQuiz(
          QuizDraft(
            course: 14,
            groups: const {319},
            cycle: 4,
            date: DateTime(2026, 12, 5),
            maxMarks: '10',
          ),
        )).valueOrNull,
        7,
      );
    });
  });

  test(
    'RegisterRepositoryImpl flush keeps a refusal with its reason',
    () async {
      final a = PathAdapter({
        'POST ${RegisterApi.mark(5)}': const StubReply(400, {
          'code': 'closed',
          'detail': 'Day closed',
        }),
      });
      final r = RegisterRepositoryImpl(RegisterApi(dio(a)), cache, drafts);
      await r.keepPending(
        const PendingMarks(session: 5, label: 'A2 PHY'),
        userId: 1,
      );
      expect(await r.flushPending(userId: 1), (sent: 0, left: 1));
      expect((await r.pending(5, userId: 1))!.refused, 'Day closed');
    },
  );
}
