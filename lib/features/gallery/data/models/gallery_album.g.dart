// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_album.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AlbumList _$AlbumListFromJson(Map<String, dynamic> json) => _AlbumList(
  count: (json['count'] as num?)?.toInt() ?? 0,
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => GalleryAlbum.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <GalleryAlbum>[],
);

Map<String, dynamic> _$AlbumListToJson(_AlbumList instance) =>
    <String, dynamic>{
      'count': instance.count,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };

_GalleryAlbum _$GalleryAlbumFromJson(Map<String, dynamic> json) =>
    _GalleryAlbum(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      categoryName: json['category_name'] as String?,
      eventDate: json['event_date'] as String?,
      mediaCount: (json['media_count'] as num?)?.toInt() ?? 0,
      coverThumbnailUrl: json['cover_thumbnail_url'] as String? ?? '',
      coverAsset: (json['cover_asset'] as num?)?.toInt(),
      assets:
          (json['assets'] as List<dynamic>?)
              ?.map((e) => MediaAsset.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MediaAsset>[],
    );

Map<String, dynamic> _$GalleryAlbumToJson(_GalleryAlbum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'category_name': instance.categoryName,
      'event_date': instance.eventDate,
      'media_count': instance.mediaCount,
      'cover_thumbnail_url': instance.coverThumbnailUrl,
      'cover_asset': instance.coverAsset,
      'assets': instance.assets.map((e) => e.toJson()).toList(),
    };

_MediaAsset _$MediaAssetFromJson(Map<String, dynamic> json) => _MediaAsset(
  id: (json['id'] as num).toInt(),
  kind: json['kind'] as String? ?? 'photo',
  caption: json['caption'] as String? ?? '',
  altText: json['alt_text'] as String? ?? '',
  width: (json['width'] as num?)?.toInt(),
  height: (json['height'] as num?)?.toInt(),
  order: (json['order'] as num?)?.toInt() ?? 0,
  processingStatus: json['processing_status'] as String? ?? '',
  thumbnailUrl: json['thumbnail_url'] as String? ?? '',
  displayUrl: json['display_url'] as String? ?? '',
  posterUrl: json['poster_url'] as String? ?? '',
);

Map<String, dynamic> _$MediaAssetToJson(_MediaAsset instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'caption': instance.caption,
      'alt_text': instance.altText,
      'width': instance.width,
      'height': instance.height,
      'order': instance.order,
      'processing_status': instance.processingStatus,
      'thumbnail_url': instance.thumbnailUrl,
      'display_url': instance.displayUrl,
      'poster_url': instance.posterUrl,
    };
