import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';

/// Raw JSON captured from the test API as the demo student (1 Dec 2026,
/// albums seeded for the slice): `albums` (three published albums; the
/// draft is not sent), `album_detail` (the debating final, six photos),
/// `albums_disabled` (503 with the `gallery` switch off).
Object? galleryJson(String name) =>
    jsonDecode(File('test/fixtures/gallery/$name.json').readAsStringSync());

/// The albums page.
AlbumList albumsFixture() => AlbumList.fromJson(
  (galleryJson('albums')! as Map<String, dynamic>)['data']
      as Map<String, dynamic>,
);

/// The debating-final album with its photos.
GalleryAlbum albumFixture() => GalleryAlbum.fromJson(
  (galleryJson('album_detail')! as Map<String, dynamic>)['data']
      as Map<String, dynamic>,
);
