import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/gallery/data/gallery_api.dart';
import 'package:heuser_erp_mobile/features/gallery/data/gallery_repository_impl.dart';

import '../../helpers/path_adapter.dart';
import '../../helpers/stub_adapter.dart';
import 'gallery_fixtures.dart';

void main() {
  Dio dio(HttpClientAdapter a) =>
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a;
  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    expect(GalleryApi.albums, 'api/v1/gallery/portal/albums/');
    expect(GalleryApi.album(1), 'api/v1/gallery/portal/albums/1/');
    expect(
      GalleryApi.download(1, 7),
      'api/v1/gallery/portal/albums/1/assets/7/download/',
    );
  });

  test('albums: unwrapped from the envelope, filters as parameters', () async {
    final a = StubAdapter([StubReply(200, galleryJson('albums'))]);
    final page = value(
      await GalleryApi(dio(a))
          .fetchAlbums(limit: 20, search: ' debate ', year: 2026),
    );
    expect(a.requests.single.path, GalleryApi.albums);
    expect(a.requests.single.queryParameters, {
      'search': 'debate',
      'year': 2026,
      'limit': 20,
      'offset': 0,
    });
    expect(page.count, 3);
    expect(page.results.map((r) => r.title), [
      'Inter-college debating final',
      'Science week 2026',
      'Sports gala',
    ]);
    expect(page.results.first.mediaCount, 6);
    expect(page.results.first.coverThumbnailUrl, contains('/thumb/'));
  });

  test('album: its photos with renditions', () async {
    final a = StubAdapter([StubReply(200, galleryJson('album_detail'))]);
    final album = value(await GalleryApi(dio(a)).fetchAlbum(1));
    expect(a.requests.single.path, GalleryApi.album(1));
    expect(album.assets, hasLength(6));
    final p = album.assets.first;
    expect(
      (p.caption, p.width, p.height, p.isVideo),
      ('Team photo before the final', 1600, 1067, false),
    );
    expect(p.displayUrl, contains('/display/'));
  });

  test('gallery switched off: 503 module_disabled', () async {
    final a = StubAdapter([StubReply(503, galleryJson('albums_disabled'))]);
    final r = await GalleryApi(dio(a)).fetchAlbums(limit: 20);
    expect(r.getLeft().toNullable(), isA<ModuleDisabled>());
  });

  test('download: the signed URL, then the file', () async {
    final a = PathAdapter({
      GalleryApi.download(1, 7): const StubReply(200, {
        'ok': true,
        'data': {'download_url': 'https://files.test/orig/7.jpg'},
      }),
      'https://files.test/orig/7.jpg': const StubReply(200, [1, 2, 3]),
    });
    final r = await GalleryApi(dio(a)).downloadOriginal(1, 7);
    expect(a.requests.map((q) => q.path), [
      GalleryApi.download(1, 7),
      'https://files.test/orig/7.jpg',
    ]);
    expect(r.isRight(), isTrue);
  });

  group('repository', () {
    late Directory dir;
    late JsonFileCache cache;
    setUp(() async {
      dir = await Directory.systemTemp.createTemp('gallery');
      cache = JsonFileCache('student', root: () async => dir);
    });
    tearDown(() => dir.delete(recursive: true));

    test('first unfiltered page and albums are cached per user', () async {
      final a = PathAdapter({
        GalleryApi.albums: StubReply(200, galleryJson('albums')),
        GalleryApi.album(1): StubReply(200, galleryJson('album_detail')),
      });
      final r = GalleryRepositoryImpl(GalleryApi(dio(a)), cache);
      final page = value(await r.albums(userId: 1));
      expect(await r.cachedAlbums(userId: 1), page);
      await r.albums(userId: 1, year: 2025);
      expect(await r.cachedAlbums(userId: 1), page);
      expect(
        a.requests.last.queryParameters['limit'],
        GalleryRepositoryImpl.pageSize,
      );
      final album = value(await r.album(1, userId: 1));
      expect(await r.cachedAlbum(1, userId: 1), album);
      expect(await r.cachedAlbum(1, userId: 2), isNull);
    });

    test('original: bytes', () async {
      final a = PathAdapter({
        GalleryApi.download(1, 7): const StubReply(200, {
          'ok': true,
          'data': {'download_url': 'https://files.test/7.jpg'},
        }),
        'https://files.test/7.jpg': const StubReply(200, [9]),
      });
      final r = GalleryRepositoryImpl(GalleryApi(dio(a)), cache);
      expect(value(await r.original(1, 7)), isA<Uint8List>());
    });
  });
}
