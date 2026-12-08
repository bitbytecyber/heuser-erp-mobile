import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/announcements/data/datasources/announcements_api.dart';
import 'package:heuser_erp_mobile/features/announcements/data/repositories/announcements_repository_impl.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../announcements_fixtures.dart';

void main() {
  late Directory dir;
  late CachedReads cached;
  setUp(() async {
    dir = await Directory.systemTemp.createTemp('announcements_repo');
    cached = CachedReads(JsonFileCache('student', root: () async => dir));
  });
  tearDown(() => dir.delete(recursive: true));

  test('the first page of each list and each announcement are cached per user; more pages and writes are live', () async {
    final a = PathAdapter({
      'GET ${AnnouncementsApi.list}': StubReply(200, announcementsJson('list')),
      'GET ${AnnouncementsApi.one(1)}': StubReply(
        200,
        announcementsJson('detail'),
      ),
      'POST ${AnnouncementsApi.list}': StubReply(
        201,
        announcementsJson('detail'),
      ),
      'POST ${AnnouncementsApi.publishPath(1)}': StubReply(
        200,
        announcementsJson('detail'),
      ),
      AnnouncementsApi.previewPath: StubReply(
        200,
        announcementsJson('preview'),
      ),
      AnnouncementsApi.rolesPath: StubReply(200, announcementsJson('roles')),
      AnnouncementsApi.peoplePath: StubReply(
        200,
        announcementsJson('users_search'),
      ),
    });
    final repo = AnnouncementsRepositoryImpl(
      AnnouncementsApi(
        Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a,
      ),
      cached,
    );
    expect(await repo.cachedList(null, userId: 7), isNull);
    expect((await repo.fetchList(null, userId: 7)).isOk, isTrue);
    expect((await repo.cachedList(null, userId: 7))!.count, 2);
    expect(await repo.cachedList('draft', userId: 7), isNull);
    expect(await repo.cachedList(null, userId: 8), isNull);
    expect((await repo.fetchList(null, userId: 7, offset: 20)).isOk, isTrue);
    expect(a.requests.last.queryParameters['offset'], 20);
    expect((await repo.fetchOne(1, userId: 7)).isOk, isTrue);
    expect((await repo.cachedOne(1, userId: 7))!.attachments, hasLength(1));
    expect((await repo.save({'title': 'x'})).isOk, isTrue);
    expect((await repo.publish(1)).isOk, isTrue);
    expect((await repo.preview({})).valueOrNull!.count, 1);
    expect((await repo.roles()).valueOrNull, isNotEmpty);
    expect((await repo.people('asma')).valueOrNull, hasLength(1));
  });
}
