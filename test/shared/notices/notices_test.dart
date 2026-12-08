import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notices_api.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notices_repository_impl.dart';

import '../../features/parent/parent_fixtures.dart';
import '../../helpers/path_adapter.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('notices');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  test('the path ends with a slash', () {
    expect(NoticesApi.notices, 'api/v1/announcements/');
  });

  test(
    'GETs published notices, newest first, from the envelope (captured)',
    () async {
      final adapter = StubAdapter([
        StubReply(200, parentJson('notices_empty')),
      ]);
      final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
        ..httpClientAdapter = adapter;
      final page = (await NoticesApi(dio).fetchNotices()).valueOrNull!;
      expect(adapter.requests.single.queryParameters, {
        'status': 'published',
        'ordering': '-published_at',
        'limit': 20,
        'offset': 0,
      });
      expect(page.results, isEmpty);
    },
  );

  test('the first page is cached per user; later pages are not', () async {
    final a = PathAdapter({
      NoticesApi.notices: StubReply(200, parentJson('notices_empty')),
    });
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = a;
    final r = NoticesRepositoryImpl(NoticesApi(dio), cache);
    expect(await r.cachedNotices(userId: 9), isNull);
    final page = (await r.fetchNotices(userId: 9)).valueOrNull;
    expect(await r.cachedNotices(userId: 9), page);
    expect(await r.cachedNotices(userId: 10), isNull);
    await r.fetchNotices(userId: 9, offset: 20);
    expect(a.requests.last.queryParameters['offset'], 20);
  });
}
