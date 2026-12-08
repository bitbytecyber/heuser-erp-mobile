import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_homework_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_students_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teaching_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teacher_homework_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teacher_students_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_repository_impl.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question_api.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../teacher_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('teacher_repo');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  Dio dio(PathAdapter a) =>
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a;

  Map<String, StubReply> base() => {
    TeachingApi.campuses: StubReply(200, teacherJson('campuses')),
    TeachingApi.week: StubReply(200, teacherJson('my_week')),
    TeachingApi.home: StubReply(200, teacherJson('home')),
    TeacherHomeworkApi.homework: StubReply(200, teacherJson('homework_board')),
    HomeworkQuestionApi.summaryPath: StubReply(
      200,
      teacherJson('questions_summary'),
    ),
  };

  TeachingRepositoryImpl teaching(PathAdapter a) {
    final d = dio(a);
    final api = TeachingApi(d);
    return TeachingRepositoryImpl(
      api,
      TeachingContextStore(api, CachedReads(cache)),
      CachedReads(cache),
    );
  }

  group('TeachingRepositoryImpl', () {
    test('Today is one read beside the campus, cached', () async {
      final a = PathAdapter(base());
      final r = teaching(a);
      expect(await r.cachedHome(userId: 1), isNull);
      final home = (await r.fetchHome(
        userId: 1,
        today: DateTime(2026, 12, 2),
      )).valueOrNull!;
      expect(home.day, '2026-12-02');
      expect(home.context.campusId, 1);
      expect(home.registers, isNotNull);
      expect(home.homework!.homework, hasLength(2));
      expect(home.questions!.open, 0);
      expect(await r.cachedHome(userId: 1), home);
      expect(a.requests.map((q) => q.path), [
        TeachingApi.campuses,
        TeachingApi.home,
      ]);
      expect(a.requests.last.queryParameters, {'date': '2026-12-02'});
    });

    test('a failed read fails Today and keeps the cached copy', () async {
      final r = teaching(PathAdapter(base()));
      final first = (await r.fetchHome(
        userId: 1,
        today: DateTime(2026, 12, 2),
      )).valueOrNull!;
      final down = teaching(
        PathAdapter({...base(), TeachingApi.home: const StubReply(500)}),
      );
      expect(
        (await down.fetchHome(
          userId: 1,
          today: DateTime(2026, 12, 2),
        )).failureOrNull,
        isA<Server>(),
      );
      expect(await down.cachedHome(userId: 1), first);
    });

    test('no campus fails Today', () async {
      final a = PathAdapter({
        ...base(),
        TeachingApi.campuses: const StubReply(403, {'detail': 'No.'}),
      });
      expect(
        (await teaching(
          a,
        ).fetchHome(userId: 1, today: DateTime(2026, 12, 3))).failureOrNull,
        isA<Forbidden>(),
      );
    });

    test('the week, as the shared timetable reads it, is cached', () async {
      final r = teaching(PathAdapter(base()));
      final monday = DateTime(2026, 11, 30);
      final w = (await r.fetchWeek(userId: 1, monday: monday)).valueOrNull!;
      expect(w.classes.first.subject, 'A2 PHY · G1');
      expect(await r.cachedWeek(userId: 1, monday: monday), w);
    });
  });

  group('TeacherHomeworkRepositoryImpl', () {
    TeacherHomeworkRepositoryImpl repo(PathAdapter a) {
      final d = dio(a);
      return TeacherHomeworkRepositoryImpl(
        TeacherHomeworkApi(d),
        HomeworkQuestionApi(d),
        TeachingContextStore(TeachingApi(d), CachedReads(cache)),
        CachedReads(cache),
      );
    }

    test('the board for the campus year, cached', () async {
      final a = PathAdapter(base());
      final r = repo(a);
      final b = (await r.fetchBoard(userId: 1)).valueOrNull!;
      expect(await r.cachedBoard(userId: 1), b);
      final req = a.requests.lastWhere(
        (q) => q.path == TeacherHomeworkApi.homework,
      );
      expect(req.queryParameters, {'academic_year': 2});
    });

    test('no campus fails the board', () async {
      final r = repo(PathAdapter({TeachingApi.campuses: const StubReply(500)}));
      expect((await r.fetchBoard(userId: 1)).failureOrNull, isA<Server>());
    });

    test('details and questions are cached', () async {
      final a = PathAdapter({
        TeacherHomeworkApi.detail('h1'): StubReply(
          200,
          teacherJson('homework_detail'),
        ),
        HomeworkQuestionApi.base: StubReply(
          200,
          teacherJson('questions_empty'),
        ),
      });
      final r = repo(a);
      final d = (await r.fetchDetail('h1', userId: 1)).valueOrNull!;
      expect(await r.cachedDetail('h1', userId: 1), d);
      final q = (await r.fetchQuestions(userId: 1)).valueOrNull!;
      expect(await r.cachedQuestions(userId: 1), q);
    });
  });

  group('TeacherStudentsRepositoryImpl', () {
    test('search runs on the campus; a record is cached', () async {
      final a = PathAdapter({
        ...base(),
        TeacherStudentsApi.search: StubReply(
          200,
          teacherJson('student_search'),
        ),
        TeacherStudentsApi.profile(1825): StubReply(
          200,
          teacherJson('student_360'),
        ),
        TeacherStudentsApi.standing(1825): StubReply(
          200,
          teacherJson('standing_taught'),
        ),
        TeacherStudentsApi.standing(7): const StubReply(403, {'detail': 'No.'}),
        TeacherStudentsApi.profile(7): StubReply(
          200,
          teacherJson('student_360'),
        ),
      });
      final d = dio(a);
      final r = TeacherStudentsRepositoryImpl(
        TeacherStudentsApi(d),
        TeachingContextStore(TeachingApi(d), CachedReads(cache)),
        CachedReads(cache),
      );
      final hits = (await r.search(' ali ', userId: 1)).valueOrNull!;
      expect(hits, isNotEmpty);
      expect(a.requests.last.queryParameters, {'campus': 1, 'q': 'ali'});
      final s = (await r.fetchStudent(1825, userId: 1)).valueOrNull!;
      expect(s.attendance!.overall.attended, 252);
      expect(await r.cachedStudent(1825, userId: 1), s);
      // The standing refused: the record still reads, without attendance.
      final t = (await r.fetchStudent(7, userId: 1)).valueOrNull!;
      expect(t.attendance, isNull);
    });

    test('no campus fails the search', () async {
      final d = dio(PathAdapter({TeachingApi.campuses: const StubReply(500)}));
      final r = TeacherStudentsRepositoryImpl(
        TeacherStudentsApi(d),
        TeachingContextStore(TeachingApi(d), CachedReads(cache)),
        CachedReads(cache),
      );
      expect((await r.search('x', userId: 1)).failureOrNull, isA<Server>());
    });
  });

  test('the context falls back to the cached copy when offline', () async {
    final good = PathAdapter(base());
    await TeachingContextStore(
      TeachingApi(dio(good)),
      CachedReads(cache),
    ).context(userId: 1);
    final down = TeachingContextStore(
      TeachingApi(
        dio(PathAdapter({TeachingApi.campuses: const StubReply(500)})),
      ),
      CachedReads(cache),
    );
    expect((await down.context(userId: 1)).valueOrNull?.campusId, 1);
    expect((await down.context(userId: 2)).failureOrNull, isA<Failure>());
  });
}
