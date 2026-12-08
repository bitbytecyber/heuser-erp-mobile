import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/campus_life_api.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/campus_life_repositories_impl.dart';

import '../../../helpers/stub_adapter.dart';
import '../campus_fixtures.dart';

void main() {
  (Dio, StubAdapter) dio(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    return (
      Dio(BaseOptions(baseUrl: 'https://api.test/'))
        ..httpClientAdapter = adapter,
      adapter,
    );
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    expect(CampusLifeApi.discipline, 'api/v1/me/discipline/');
    expect(CampusLifeApi.loans, 'api/v1/library/my-loans/');
    expect(CampusLifeApi.catalog, 'api/v1/library/catalog/');
  });

  test('discipline: the public records, newest first', () async {
    final (d, adapter) = dio([StubReply(200, campusJson('discipline'))]);
    final file = value(await CampusLifeApi(d).fetchDiscipline());
    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.path, CampusLifeApi.discipline);
    expect(file.count, 3);
    expect(file.items.map((r) => r.category), [
      'behavior',
      'attendance',
      'dress_code',
    ]);
    final first = file.items.first;
    expect((first.isOpen, first.severity, first.points), (true, 'minor', 1));
    expect(first.reportedByName, 'Abdul Ghani Noor');
    expect(file.items[1].isOpen, isFalse);
    expect(file.items[1].actionTaken, contains('titration'));
  });

  test('loans: overdue ones included, history and fines', () async {
    final (d, adapter) = dio([StubReply(200, campusJson('library_loans'))]);
    final l = value(await CampusLifeApi(d).fetchLoans());
    expect(adapter.requests.single.path, CampusLifeApi.loans);
    expect(l.count, 4);
    expect(l.totalOverdue, 2);
    expect(l.items.first.status, 'overdue');
    expect(l.items.first.author, 'Philip Rayner, Peter Wall');
    expect(l.unpaidFines, '0.00');
    expect(l.history.single.title, 'A Brief History of Time');
    expect(l.history.single.returnDate, isNotNull);
  });

  test('catalogue: search, limit and offset as query parameters', () async {
    final (d, adapter) = dio([
      StubReply(200, campusJson('library_catalog_search')),
    ]);
    final p = value(
      await CampusLifeApi(d).fetchCatalog(search: ' chem ', limit: 30),
    );
    final q = adapter.requests.single.queryParameters;
    expect(q, {'search': 'chem', 'limit': 30, 'offset': 0});
    expect(p.count, 1);
    expect(p.items.single.title, contains('Chemistry'));
    expect((p.items.single.available, p.items.single.totalStock), (3, 4));
  });

  test('catalogue: no search parameter when empty', () async {
    final (d, adapter) = dio([StubReply(200, campusJson('library_catalog'))]);
    final p = value(await CampusLifeApi(d).fetchCatalog(limit: 30, offset: 30));
    expect(adapter.requests.single.queryParameters, {
      'limit': 30,
      'offset': 30,
    });
    expect(p.count, 8);
  });

  test('portal switched off: 503 module_disabled', () async {
    final (d, _) = dio([StubReply(503, campusJson('library_disabled'))]);
    final r = await CampusLifeApi(d).fetchLoans();
    expect(r.getLeft().toNullable(), isA<ModuleDisabled>());
  });

  group('repositories', () {
    late Directory dir;
    late JsonFileCache cache;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('campus');
      cache = JsonFileCache('student', root: () async => dir);
    });
    tearDown(() => dir.delete(recursive: true));

    test('discipline is cached per user; a failure keeps the cache', () async {
      final (d, _) = dio([
        StubReply(200, campusJson('discipline')),
        const StubReply(500),
      ]);
      final r = DisciplineRepositoryImpl(CampusLifeApi(d), cache);
      expect(await r.cached(userId: 1), isNull);
      final file = value(await r.fetch(userId: 1));
      expect(await r.cached(userId: 1), file);
      expect(await r.cached(userId: 2), isNull);
      expect((await r.fetch(userId: 1)).isLeft(), isTrue);
      expect(await r.cached(userId: 1), file);
    });

    test('loans cached; only the unfiltered first catalogue page', () async {
      final (d, adapter) = dio([
        StubReply(200, campusJson('library_loans')),
        StubReply(200, campusJson('library_catalog')),
        StubReply(200, campusJson('library_catalog_search')),
      ]);
      final r = LibraryRepositoryImpl(CampusLifeApi(d), cache);
      final loans = value(await r.fetchLoans(userId: 1));
      expect(await r.cachedLoans(userId: 1), loans);
      final all = value(await r.catalog(userId: 1));
      expect(await r.cachedCatalog(userId: 1), all);
      await r.catalog(userId: 1, search: 'chem');
      expect(await r.cachedCatalog(userId: 1), all);
      expect(
        adapter.requests.last.queryParameters['limit'],
        LibraryRepositoryImpl.pageSize,
      );
    });
  });
}
