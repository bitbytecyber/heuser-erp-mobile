import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';

/// The portal gallery (`gallery/api/urls.py` `PortalAlbumViewSet`): the
/// albums the signed-in user may see. Behind the `gallery` module switch
/// (`503 module_disabled`); answers in the `{ok, data}` envelope.
class GalleryApi {
  /// Creates the api.
  GalleryApi(this._dio);

  final Dio _dio;

  /// `gallery/portal/albums/`
  static const albums = 'api/v1/gallery/portal/albums/';

  /// `gallery/portal/albums/{id}/`
  static String album(int id) => '$albums$id/';

  /// `gallery/portal/albums/{id}/assets/{asset}/download/`
  static String download(int id, int asset) =>
      '${album(id)}assets/$asset/download/';

  /// `GET albums/?search=&year=&limit=&offset=`
  Future<Result<AlbumList>> fetchAlbums({
    required int limit,
    String search = '',
    int? year,
    int offset = 0,
  }) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      albums,
      queryParameters: {
        if (search.trim().isNotEmpty) 'search': search.trim(),
        'year': ?year,
        'limit': limit,
        'offset': offset,
      },
    );
    return AlbumList.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET albums/{id}/`: the album with its photos.
  Future<Result<GalleryAlbum>> fetchAlbum(int id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(album(id));
    return GalleryAlbum.fromJson(unwrapEnvelope(r.data));
  });

  /// The original of [asset] as bytes: a short-lived download URL, then
  /// the file.
  Future<Result<List<int>>> downloadOriginal(int id, int asset) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(download(id, asset));
        final url = unwrapEnvelope(r.data)['download_url'] as String;
        final file = await _dio.get<List<int>>(
          url,
          options: Options(responseType: ResponseType.bytes),
        );
        return file.data ?? const <int>[];
      });
}
