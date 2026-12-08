import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';
import 'package:heuser_erp_mobile/features/gallery/domain/gallery_repository.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/album_bloc.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/album_page.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/albums_bloc.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/gallery_page.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/photo_download_cubit.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/photo_viewer_page.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

import '../../helpers/pump_page.dart';
import '../student/presentation/today_harness.dart' show iPhone;
import '../student/student_fixtures.dart';
import 'gallery_fixtures.dart';

class _Repo extends Fake implements GalleryRepository {
  _Repo({this.page, this.detail, this.failure});
  final AlbumList? page;
  final GalleryAlbum? detail;
  final Failure? failure;
  @override
  Future<AlbumList?> cachedAlbums({required int userId}) async => null;
  @override
  Future<res.Result<AlbumList>> albums({
    required int userId,
    String search = '',
    int? year,
    int offset = 0,
  }) async => failure != null ? res.fail(failure!) : res.ok(page!);
  @override
  Future<GalleryAlbum?> cachedAlbum(int id, {required int userId}) async =>
      null;
  @override
  Future<res.Result<GalleryAlbum>> album(int id, {required int userId}) async =>
      res.ok(detail!);
}

class _Student extends Fake implements StudentRepository {
  @override
  Future<res.Result<StudentHome>> fetchHome({required int userId}) async =>
      res.ok(homeFixture('home'));
}

void main() {
  Future<void> gallery(
    WidgetTester t,
    _Repo repo, {
    double scale = 1,
    ValueChanged<GalleryAlbum>? onOpen,
  }) {
    iPhone(t);
    return pumpPage(
      t,
      BlocProvider(
        create: (_) =>
            AlbumsBloc(repo, _Student(), userId: 1, debounce: Duration.zero)
              ..add(const AlbumsEvent.started()),
        child: GalleryPage(
          onOpen: onOpen ?? (_) {},
          clock: () => DateTime(2026, 12),
        ),
      ),
      textScale: scale,
    );
  }

  testWidgets('albums with dates and counts; a card opens its album', (
    t,
  ) async {
    final opened = <int>[];
    await gallery(
      t,
      _Repo(page: albumsFixture()),
      onOpen: (a) => opened.add(a.id),
    );
    expect(find.text('Inter-college debating final'), findsOneWidget);
    expect(find.text('12 Nov 2026 · 6 photos'), findsOneWidget);
    expect(find.text('2026'), findsOneWidget);
    await t.tap(find.text('Inter-college debating final'));
    expect(opened, [1]);
  });

  testWidgets('gallery switched off: a plain message', (t) async {
    await gallery(
      t,
      _Repo(failure: const Failure.moduleDisabled(code: 'module_disabled')),
    );
    expect(find.text("The gallery isn't available"), findsOneWidget);
  });

  testWidgets('no albums: an empty state', (t) async {
    await gallery(t, _Repo(page: const AlbumList()));
    expect(find.text('No albums yet'), findsOneWidget);
  });

  testWidgets('2x text: one album a row, nothing overflows', (t) async {
    await gallery(t, _Repo(page: albumsFixture()), scale: 2);
    expect(t.takeException(), isNull);
  });

  testWidgets('album: description, a grid; a photo opens the viewer', (
    t,
  ) async {
    final opened = <int>[];
    iPhone(t);
    await pumpPage(
      t,
      BlocProvider(
        create: (_) =>
            AlbumBloc(_Repo(detail: albumFixture()), id: 1, userId: 1)
              ..add(const AlbumEvent.started()),
        child: AlbumPage(title: 'Debate', onPhoto: (_, i) => opened.add(i)),
      ),
    );
    expect(find.textContaining('Islamabad inter-college'), findsOneWidget);
    expect(find.bySemanticsLabel('Opening speech'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Opening speech'));
    expect(opened, [1]);
  });

  testWidgets('viewer: counter and caption follow the swipe', (t) async {
    iPhone(t);
    await pumpPage(
      t,
      BlocProvider(
        create: (_) => PhotoDownloadCubit(_Repo(), DocumentOpener(), album: 1),
        child: PhotoViewerPage(album: albumFixture(), initialIndex: 1),
      ),
    );
    expect(find.text('2 of 6'), findsOneWidget);
    expect(find.text('Opening speech'), findsOneWidget);
    await t.fling(find.byType(PageView), const Offset(-300, 0), 1500);
    await t.pumpAndSettle();
    expect(find.text('3 of 6'), findsOneWidget);
    expect(find.text('Rebuttal round'), findsOneWidget);
    expect(find.bySemanticsLabel('Download'), findsOneWidget);
    expect(find.byType(HPhotoViewer), findsOneWidget);
  });
}
