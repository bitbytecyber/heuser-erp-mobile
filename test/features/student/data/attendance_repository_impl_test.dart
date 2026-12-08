import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/attendance_repository_impl.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/attendance_api.dart';

import '../../../helpers/stub_adapter.dart';
import '../attendance_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('student_attendance');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  AttendanceRepositoryImpl repo(StubAdapter a) => AttendanceRepositoryImpl(
    AttendanceApi(
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a,
    ),
    cache,
  );

  test('overview: standing and counters together, cached per user', () async {
    final adapter = StubAdapter([
      StubReply(200, attendanceJson('standing')),
      StubReply(200, attendanceJson('counters')),
    ]);
    final r = repo(adapter);
    expect(await r.cachedOverview(userId: 1), isNull);
    final o = (await r.fetchOverview(userId: 1)).valueOrNull!;
    expect(o, overviewFixture());
    expect(adapter.requests.map((q) => q.path).toSet(), {
      AttendanceApi.standing,
      AttendanceApi.counters,
    });
    expect(await r.cachedOverview(userId: 1), o);
    expect(await r.cachedOverview(userId: 2), isNull);
  });

  test('overview: either call failing fails the whole, cache kept', () async {
    final ok = StubAdapter([
      StubReply(200, attendanceJson('standing')),
      StubReply(200, attendanceJson('counters')),
    ]);
    await repo(ok).fetchOverview(userId: 1);
    final half = StubAdapter([
      StubReply(200, attendanceJson('standing')),
      const StubReply(500),
    ]);
    final r = repo(half);
    expect((await r.fetchOverview(userId: 1)).failureOrNull, isA<Server>());
    expect(await r.cachedOverview(userId: 1), overviewFixture());
  });

  test('months and subjects are cached under their own keys', () async {
    final adapter = StubAdapter([
      StubReply(200, attendanceJson('calendar_2026_11')),
      StubReply(200, attendanceJson('subject_media')),
    ]);
    final r = repo(adapter);
    final nov = DateTime(2026, 11);
    await r.fetchMonth(userId: 1, month: nov);
    await r.fetchSubject(userId: 1, course: 13);
    expect(
      await r.cachedMonth(userId: 1, month: nov),
      monthFixture('calendar_2026_11'),
    );
    expect(await r.cachedMonth(userId: 1, month: DateTime(2026, 10)), isNull);
    expect(
      await r.cachedSubject(userId: 1, course: 13),
      subjectFixture('subject_media'),
    );
    expect(await r.cachedSubject(userId: 1, course: 4), isNull);
  });
}
