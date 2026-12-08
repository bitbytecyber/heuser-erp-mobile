import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/student_repository_impl.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';

import '../../../helpers/stub_adapter.dart';
import '../student_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;
  final monday = DateTime(2026, 11, 23);

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('student_records');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  (StudentRepositoryImpl, StubAdapter) repo(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (StudentRepositoryImpl(StudentApi(dio), cache), adapter);
  }

  test('a week is cached per user and per Monday', () async {
    final (r, _) = repo([StubReply(200, fixtureJson('timetable'))]);
    expect(await r.cachedWeek(userId: 1, monday: monday), isNull);
    final w = (await r.fetchWeek(userId: 1, monday: monday)).valueOrNull;
    expect(await r.cachedWeek(userId: 1, monday: monday), w);
    expect(
      await r.cachedWeek(userId: 1, monday: DateTime(2026, 11, 30)),
      isNull,
    );
    expect(await r.cachedWeek(userId: 2, monday: monday), isNull);
  });

  test('a failed week fetch keeps the cached week', () async {
    await repo([StubReply(200, fixtureJson('timetable'))]).$1
        .fetchWeek(userId: 1, monday: monday);
    final (r, _) = repo([const StubReply(500)]);
    final res = await r.fetchWeek(userId: 1, monday: monday);
    expect(res.failureOrNull, isA<Server>());
    expect(await r.cachedWeek(userId: 1, monday: monday), isNotNull);
  });

  test(
    'records: results, reports and the lock fetched and cached together',
    () async {
      final (r, adapter) = repo([
        StubReply(200, fixtureJson('results')),
        StubReply(200, fixtureJson('reports')),
        StubReply(200, fixtureJson('downloads')),
      ]);
      final rec = (await r.fetchRecords(userId: 1)).valueOrNull!;
      expect(adapter.requests.map((q) => q.path).toSet(), {
        StudentApi.results,
        StudentApi.reports,
        StudentApi.downloads,
      });
      expect(rec.results.marks, hasLength(3));
      expect(rec.reports, hasLength(2));
      expect(rec.downloads.downloads, isTrue);
      expect(await r.cachedRecords(userId: 1), rec);
    },
  );

  test('records: any part failing fails the refresh, cache kept', () async {
    final (first, _) = repo([
      StubReply(200, fixtureJson('results')),
      StubReply(200, fixtureJson('reports')),
      StubReply(200, fixtureJson('downloads')),
    ]);
    final good = (await first.fetchRecords(userId: 1)).valueOrNull;
    final (r, _) = repo([
      StubReply(200, fixtureJson('results')),
      const StubReply(500),
      StubReply(200, fixtureJson('downloads')),
    ]);
    expect((await r.fetchRecords(userId: 1)).failureOrNull, isA<Server>());
    expect(await r.cachedRecords(userId: 1), good);
  });

  test('PDFs pass through', () async {
    final (r, adapter) = repo([
      const StubReply(200, {'a': 1}),
    ]);
    expect((await r.reportPdf(5)).isOk, isTrue);
    expect((await r.transcriptPdf()).isOk, isTrue);
    expect(adapter.requests.map((q) => q.path), [
      StudentApi.reportPdf(5),
      StudentApi.transcriptPdf,
    ]);
  });
}
