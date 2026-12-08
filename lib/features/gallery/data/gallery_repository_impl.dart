import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/gallery/data/gallery_api.dart';
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';
import 'package:heuser_erp_mobile/features/gallery/domain/gallery_repository.dart';

/// [GalleryRepository] over [GalleryApi], cached per user (the JSON; the
/// images themselves are cached by the image cache, keyed by asset id).
class GalleryRepositoryImpl implements GalleryRepository {
  /// Creates the repository.
  GalleryRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final GalleryApi _api;
  final CachedReads _cached;

  /// Albums per page.
  static const pageSize = 20;

  @override
  Future<AlbumList?> cachedAlbums({required int userId}) =>
      _cached.read('gallery_$userId', AlbumList.fromJson);

  @override
  Future<Result<AlbumList>> albums({
    required int userId,
    String search = '',
    int? year,
    int offset = 0,
  }) {
    Future<Result<AlbumList>> run() => _api.fetchAlbums(
      search: search,
      year: year,
      limit: pageSize,
      offset: offset,
    );
    if (search.trim().isNotEmpty || year != null || offset > 0) return run();
    return _cached.fetch('gallery_$userId', run, (p) => p.toJson());
  }

  @override
  Future<GalleryAlbum?> cachedAlbum(int id, {required int userId}) =>
      _cached.read('gallery_${userId}_$id', GalleryAlbum.fromJson);

  @override
  Future<Result<GalleryAlbum>> album(int id, {required int userId}) =>
      _cached.fetch(
        'gallery_${userId}_$id',
        () => _api.fetchAlbum(id),
        (a) => a.toJson(),
      );

  @override
  Future<Result<Uint8List>> original(int id, int asset) async =>
      (await _api.downloadOriginal(id, asset)).map(Uint8List.fromList);
}
