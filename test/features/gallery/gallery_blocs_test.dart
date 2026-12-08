import 'dart:io';
import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';
import 'package:heuser_erp_mobile/features/gallery/domain/gallery_repository.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/album_bloc.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/albums_bloc.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/photo_download_cubit.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../student/student_fixtures.dart';
import 'gallery_fixtures.dart';

class _Repo extends Mock implements GalleryRepository;

class _Student extends Mock implements StudentRepository;

class _Opener extends Mock implements DocumentOpener;

void main() {
  late _Repo repo;
  late _Student student;
  final page = albumsFixture();
  final album = albumFixture();
  const offline = Failure.noConnection();
  const off = Failure.moduleDisabled(code: 'module_disabled');

  setUpAll(() => registerFallbackValue(Uint8List(0)));
  setUp(() {
    repo = _Repo();
    student = _Student();
    when(() => student.fetchHome(userId: 1))
        .thenAnswer((_) async => res.ok(homeFixture('home')));
  });

  void albums(
    res.Result<AlbumList> r, {
    String search = '',
    int? year,
    int offset = 0,
  }) => when(
    () => repo.albums(userId: 1, search: search, year: year, offset: offset),
  ).thenAnswer((_) async => r);

  group('AlbumsBloc', () {
    AlbumsBloc build() =>
        AlbumsBloc(repo, student, userId: 1, debounce: Duration.zero);

    blocTest<AlbumsBloc, AlbumsState>(
      'cache, then fresh',
      setUp: () {
        when(() => repo.cachedAlbums(userId: 1)).thenAnswer((_) async => page);
        albums(res.ok(page));
      },
      build: build,
      act: (b) => b.add(const AlbumsEvent.started()),
      expect: () => [
        AlbumsState.ready(albums: page.results, count: 3, refreshing: true),
        AlbumsState.ready(albums: page.results, count: 3),
      ],
    );

    blocTest<AlbumsBloc, AlbumsState>(
      'switched off: the failure',
      setUp: () {
        when(() => repo.cachedAlbums(userId: 1)).thenAnswer((_) async => null);
        albums(res.fail(off));
      },
      build: build,
      act: (b) => b.add(const AlbumsEvent.started()),
      expect: () => [const AlbumsState.failure(off)],
    );

    blocTest<AlbumsBloc, AlbumsState>(
      'a Restriction closes it',
      setUp: () {
        when(() => repo.cachedAlbums(userId: 1)).thenAnswer((_) async => null);
        albums(res.ok(page));
        when(() => student.fetchHome(userId: 1))
            .thenAnswer((_) async => res.ok(homeFixture('home_restricted')));
      },
      build: build,
      act: (b) => b.add(const AlbumsEvent.started()),
      expect: () => [
        AlbumsState.restricted(homeFixture('home_restricted').restriction!),
      ],
    );

    final debate = AlbumList(count: 1, results: [page.results.first]);
    blocTest<AlbumsBloc, AlbumsState>(
      'search and year filter; the same year again is ignored',
      setUp: () {
        albums(res.ok(debate), search: 'debate');
        albums(res.ok(debate), search: 'debate', year: 2026);
      },
      build: build,
      seed: () => AlbumsState.ready(albums: page.results, count: 3),
      act: (b) async {
        b.add(const AlbumsEvent.searched('debate'));
        await b.stream.firstWhere((s) => s is AlbumsReady);
        b
          ..add(const AlbumsEvent.yearChanged(2026))
          ..add(const AlbumsEvent.yearChanged(2026));
      },
      expect: () => [
        const AlbumsState.loading(filter: (search: 'debate', year: null)),
        AlbumsState.ready(
          albums: debate.results,
          count: 1,
          filter: (search: 'debate', year: null),
        ),
        const AlbumsState.loading(filter: (search: 'debate', year: 2026)),
        AlbumsState.ready(
          albums: debate.results,
          count: 1,
          filter: (search: 'debate', year: 2026),
        ),
      ],
    );

    final two = page.results.take(2).toList();
    blocTest<AlbumsBloc, AlbumsState>(
      'more: appended; a failed page keeps the list',
      setUp: () => albums(
        res.ok(AlbumList(count: 3, results: [page.results.last])),
        offset: 2,
      ),
      build: build,
      seed: () => AlbumsState.ready(albums: two, count: 3),
      act: (b) => b.add(const AlbumsEvent.moreRequested()),
      expect: () => [
        AlbumsState.ready(albums: two, count: 3, loadingMore: true),
        AlbumsState.ready(albums: page.results, count: 3),
      ],
    );

    blocTest<AlbumsBloc, AlbumsState>(
      'a failed refresh keeps the albums with the failure',
      setUp: () => albums(res.fail(offline)),
      build: build,
      seed: () => AlbumsState.ready(albums: page.results, count: 3),
      act: (b) => b.add(const AlbumsEvent.refreshed()),
      expect: () => [
        AlbumsState.ready(albums: page.results, count: 3, refreshing: true),
        AlbumsState.ready(albums: page.results, count: 3, failure: offline),
      ],
    );
  });

  group('AlbumBloc', () {
    final summary = page.results.first;
    AlbumBloc build() => AlbumBloc(repo, id: 1, userId: 1, summary: summary);
    void network(res.Result<GalleryAlbum> r) =>
        when(() => repo.album(1, userId: 1)).thenAnswer((_) async => r);

    blocTest<AlbumBloc, AlbumState>(
      'no cache: the album',
      setUp: () {
        when(() => repo.cachedAlbum(1, userId: 1))
            .thenAnswer((_) async => null);
        network(res.ok(album));
      },
      build: build,
      act: (b) => b.add(const AlbumEvent.started()),
      expect: () => [AlbumState.ready(album: album)],
    );

    blocTest<AlbumBloc, AlbumState>(
      'failure keeps the summary; retry loads it',
      setUp: () {
        when(() => repo.cachedAlbum(1, userId: 1))
            .thenAnswer((_) async => null);
        network(res.fail(offline));
      },
      build: build,
      act: (b) async {
        b.add(const AlbumEvent.started());
        await b.stream.firstWhere((s) => s is AlbumFailed);
        network(res.ok(album));
        b.add(const AlbumEvent.refreshed());
      },
      expect: () => [
        AlbumState.failure(offline, summary: summary),
        AlbumState.loading(summary: summary),
        AlbumState.ready(album: album),
      ],
    );

    blocTest<AlbumBloc, AlbumState>(
      'cached, refresh fails: the cache with the failure',
      setUp: () {
        when(() => repo.cachedAlbum(1, userId: 1))
            .thenAnswer((_) async => album);
        network(res.fail(offline));
      },
      build: build,
      act: (b) => b.add(const AlbumEvent.started()),
      expect: () => [
        AlbumState.ready(album: album, refreshing: true),
        AlbumState.ready(album: album, failure: offline),
      ],
    );
  });

  group('PhotoDownloadCubit', () {
    late _Opener opener;
    setUp(() => opener = _Opener());

    blocTest<PhotoDownloadCubit, PhotoDownload>(
      'downloads and opens; a failure is told once',
      setUp: () {
        when(() => repo.original(1, 7))
            .thenAnswer((_) async => res.ok(Uint8List.fromList([1])));
        when(() => repo.original(1, 8))
            .thenAnswer((_) async => res.fail(offline));
        when(() => opener.open(any(), any())).thenAnswer((_) async => true);
      },
      build: () => PhotoDownloadCubit(repo, opener, album: 1),
      act: (c) async {
        await c.download(7);
        await c.download(8);
      },
      expect: () => [
        (busy: 7, failure: null, unopened: false, seq: 0),
        (busy: null, failure: null, unopened: false, seq: 0),
        (busy: 8, failure: null, unopened: false, seq: 0),
        (busy: null, failure: offline, unopened: false, seq: 1),
      ],
      verify: (_) => verify(() => opener.open(any(), 'heuser-photo-7.jpg')),
    );

    blocTest<PhotoDownloadCubit, PhotoDownload>(
      'nothing could open it: told',
      setUp: () {
        when(() => repo.original(1, 7))
            .thenAnswer((_) async => res.ok(Uint8List.fromList([1])));
        when(() => opener.open(any(), any())).thenAnswer((_) async => false);
      },
      build: () => PhotoDownloadCubit(repo, opener, album: 1),
      act: (c) => c.download(7),
      skip: 1,
      expect: () => [(busy: null, failure: null, unopened: true, seq: 1)],
    );
  });

  test('fixtures are on disk', () {
    expect(File('test/fixtures/gallery/albums.json').existsSync(), isTrue);
  });
}
