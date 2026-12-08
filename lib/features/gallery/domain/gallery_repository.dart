import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';

/// The albums shared with the signed-in user, cache first.
abstract class GalleryRepository {
  /// The cached first page of all albums, or `null`.
  Future<AlbumList?> cachedAlbums({required int userId});

  /// A page of albums; the first page with no filter is cached.
  Future<Result<AlbumList>> albums({
    required int userId,
    String search = '',
    int? year,
    int offset = 0,
  });

  /// The cached album [id], or `null`.
  Future<GalleryAlbum?> cachedAlbum(int id, {required int userId});

  /// Album [id] with its photos; a success is cached.
  Future<Result<GalleryAlbum>> album(int id, {required int userId});

  /// The original of [asset] in album [id].
  Future<Result<Uint8List>> original(int id, int asset);
}
