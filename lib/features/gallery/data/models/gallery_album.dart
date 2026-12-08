import 'package:freezed_annotation/freezed_annotation.dart';

part 'gallery_album.freezed.dart';
part 'gallery_album.g.dart';

/// A page of `GET gallery/portal/albums/` (enveloped, limit/offset): the
/// published albums shared with the student, newest event first.
@freezed
abstract class AlbumList with _$AlbumList {
  /// Creates the page.
  const factory AlbumList({
    @Default(0) int count,
    @Default(<GalleryAlbum>[]) List<GalleryAlbum> results,
  }) = _AlbumList;

  /// From JSON.
  factory AlbumList.fromJson(Map<String, dynamic> json) =>
      _$AlbumListFromJson(json);
}

/// An album: what it is, when, how many photos and its cover; [assets]
/// only on the detail (`GET gallery/portal/albums/{id}/`).
@freezed
abstract class GalleryAlbum with _$GalleryAlbum {
  /// Creates the album.
  const factory GalleryAlbum({
    required int id,
    @Default('') String title,
    @Default('') String description,
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'event_date') String? eventDate,
    @JsonKey(name: 'media_count') @Default(0) int mediaCount,
    @JsonKey(name: 'cover_thumbnail_url') @Default('') String coverThumbnailUrl,
    @JsonKey(name: 'cover_asset') int? coverAsset,
    @Default(<MediaAsset>[]) List<MediaAsset> assets,
  }) = _GalleryAlbum;

  /// From JSON.
  factory GalleryAlbum.fromJson(Map<String, dynamic> json) =>
      _$GalleryAlbumFromJson(json);
}

/// A photo or video in an album, with its renditions (absolute URLs; signed
/// and short-lived where the files live in object storage).
@freezed
abstract class MediaAsset with _$MediaAsset {
  /// Creates the asset.
  const factory MediaAsset({
    required int id,

    /// `photo` or `video`.
    @Default('photo') String kind,
    @Default('') String caption,
    @JsonKey(name: 'alt_text') @Default('') String altText,
    int? width,
    int? height,
    @Default(0) int order,
    @JsonKey(name: 'processing_status') @Default('') String processingStatus,
    @JsonKey(name: 'thumbnail_url') @Default('') String thumbnailUrl,
    @JsonKey(name: 'display_url') @Default('') String displayUrl,
    @JsonKey(name: 'poster_url') @Default('') String posterUrl,
  }) = _MediaAsset;
  const MediaAsset._();

  /// From JSON.
  factory MediaAsset.fromJson(Map<String, dynamic> json) =>
      _$MediaAssetFromJson(json);

  /// A video (shown by its poster; played on the web).
  bool get isVideo => kind == 'video';
}
