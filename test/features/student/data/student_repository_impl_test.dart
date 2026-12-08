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

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('student_cache');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  StudentRepositoryImpl repo(List<StubReply> replies) {
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = StubAdapter(replies);
    return StudentRepositoryImpl(StudentApi(dio), cache);
  }

  test('no cache at first; a fetch stores the payload per user', () async {
    final r = repo([StubReply(200, homeJson('home_weekday'))]);
    expect(await r.cachedHome(userId: 7), isNull);

    final fresh = (await r.fetchHome(userId: 7)).valueOrNull;
    expect(fresh, homeFixture('home_weekday'));
    expect(await r.cachedHome(userId: 7), fresh);
    // Another account on the same phone never sees it.
    expect(await r.cachedHome(userId: 8), isNull);
  });

  test('a failed fetch keeps the cached copy', () async {
    await repo([StubReply(200, homeJson('home'))]).fetchHome(userId: 7);
    final r = repo([const StubReply(500)]);

    final res = await r.fetchHome(userId: 7);
    expect(res.failureOrNull, isA<Server>());
    expect(await r.cachedHome(userId: 7), homeFixture('home'));
  });

  test('concurrent fetches share one request', () async {
    final adapter = StubAdapter([StubReply(200, homeJson('home'))]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    final r = StudentRepositoryImpl(StudentApi(dio), cache);
    await Future.wait([r.fetchHome(userId: 1), r.fetchHome(userId: 1)]);
    expect(adapter.requests, hasLength(1));
  });

  test('an unreadable cache is dropped', () async {
    await cache.write('home_7', {'date': 3});
    expect(await repo([const StubReply(200)]).cachedHome(userId: 7), isNull);
    expect(await cache.read('home_7'), isNull);
  });
}
