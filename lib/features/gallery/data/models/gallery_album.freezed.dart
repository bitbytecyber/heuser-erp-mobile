// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gallery_album.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlbumList {

 int get count; List<GalleryAlbum> get results;
/// Create a copy of AlbumList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumListCopyWith<AlbumList> get copyWith => _$AlbumListCopyWithImpl<AlbumList>(this as AlbumList, _$identity);

  /// Serializes this AlbumList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AlbumList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumList&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AlbumList;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as AlbumList;
  return 'AlbumList(count: ${_this.count}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $AlbumListCopyWith<$Res>  {
  factory $AlbumListCopyWith(AlbumList value, $Res Function(AlbumList) _then) = _$AlbumListCopyWithImpl;
@useResult
$Res call({
 int count, List<GalleryAlbum> results
});




}
/// @nodoc
class _$AlbumListCopyWithImpl<$Res>
    implements $AlbumListCopyWith<$Res> {
  _$AlbumListCopyWithImpl(this._self, this._then);

  final AlbumList _self;
  final $Res Function(AlbumList) _then;

/// Create a copy of AlbumList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? results = null,}) {
  return _then(AlbumList(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<GalleryAlbum>,
  ));
}

}


/// Adds pattern-matching-related methods to [AlbumList].
extension AlbumListPatterns on AlbumList {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlbumList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlbumList() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlbumList value)  $default,){
final _that = this;
switch (_that) {
case _AlbumList():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlbumList value)?  $default,){
final _that = this;
switch (_that) {
case _AlbumList() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<GalleryAlbum> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlbumList() when $default != null:
return $default(_that.count,_that.results);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<GalleryAlbum> results)  $default,) {final _that = this;
switch (_that) {
case _AlbumList():
return $default(_that.count,_that.results);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<GalleryAlbum> results)?  $default,) {final _that = this;
switch (_that) {
case _AlbumList() when $default != null:
return $default(_that.count,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlbumList implements AlbumList {
  const _AlbumList({this.count = 0,  List<GalleryAlbum> results = const <GalleryAlbum>[]}): _results = results;
  factory _AlbumList.fromJson(Map<String, dynamic> json) => _$AlbumListFromJson(json);

@override@JsonKey() final  int count;
 final  List<GalleryAlbum> _results;
@override@JsonKey() List<GalleryAlbum> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of AlbumList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlbumListCopyWith<_AlbumList> get copyWith => __$AlbumListCopyWithImpl<_AlbumList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlbumListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlbumList&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'AlbumList(count: $count, results: $results)';
}


}

/// @nodoc
abstract mixin class _$AlbumListCopyWith<$Res> implements $AlbumListCopyWith<$Res> {
  factory _$AlbumListCopyWith(_AlbumList value, $Res Function(_AlbumList) _then) = __$AlbumListCopyWithImpl;
@override @useResult
$Res call({
 int count, List<GalleryAlbum> results
});




}
/// @nodoc
class __$AlbumListCopyWithImpl<$Res>
    implements _$AlbumListCopyWith<$Res> {
  __$AlbumListCopyWithImpl(this._self, this._then);

  final _AlbumList _self;
  final $Res Function(_AlbumList) _then;

/// Create a copy of AlbumList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? results = null,}) {
  return _then(_AlbumList(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<GalleryAlbum>,
  ));
}


}


/// @nodoc
mixin _$GalleryAlbum {

 int get id; String get title; String get description;@JsonKey(name: 'category_name') String? get categoryName;@JsonKey(name: 'event_date') String? get eventDate;@JsonKey(name: 'media_count') int get mediaCount;@JsonKey(name: 'cover_thumbnail_url') String get coverThumbnailUrl;@JsonKey(name: 'cover_asset') int? get coverAsset; List<MediaAsset> get assets;
/// Create a copy of GalleryAlbum
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GalleryAlbumCopyWith<GalleryAlbum> get copyWith => _$GalleryAlbumCopyWithImpl<GalleryAlbum>(this as GalleryAlbum, _$identity);

  /// Serializes this GalleryAlbum to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GalleryAlbum;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GalleryAlbum&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.eventDate, _this.eventDate) || other.eventDate == _this.eventDate)&&(identical(other.mediaCount, _this.mediaCount) || other.mediaCount == _this.mediaCount)&&(identical(other.coverThumbnailUrl, _this.coverThumbnailUrl) || other.coverThumbnailUrl == _this.coverThumbnailUrl)&&(identical(other.coverAsset, _this.coverAsset) || other.coverAsset == _this.coverAsset)&&const DeepCollectionEquality().equals(other.assets, _this.assets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GalleryAlbum;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.categoryName,_this.eventDate,_this.mediaCount,_this.coverThumbnailUrl,_this.coverAsset,const DeepCollectionEquality().hash(_this.assets));
}

@override
String toString() {
  final _this = this as GalleryAlbum;
  return 'GalleryAlbum(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, categoryName: ${_this.categoryName}, eventDate: ${_this.eventDate}, mediaCount: ${_this.mediaCount}, coverThumbnailUrl: ${_this.coverThumbnailUrl}, coverAsset: ${_this.coverAsset}, assets: ${_this.assets})';
}


}

/// @nodoc
abstract mixin class $GalleryAlbumCopyWith<$Res>  {
  factory $GalleryAlbumCopyWith(GalleryAlbum value, $Res Function(GalleryAlbum) _then) = _$GalleryAlbumCopyWithImpl;
@useResult
$Res call({
 int id, String title, String description,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'event_date') String? eventDate,@JsonKey(name: 'media_count') int mediaCount,@JsonKey(name: 'cover_thumbnail_url') String coverThumbnailUrl,@JsonKey(name: 'cover_asset') int? coverAsset, List<MediaAsset> assets
});




}
/// @nodoc
class _$GalleryAlbumCopyWithImpl<$Res>
    implements $GalleryAlbumCopyWith<$Res> {
  _$GalleryAlbumCopyWithImpl(this._self, this._then);

  final GalleryAlbum _self;
  final $Res Function(GalleryAlbum) _then;

/// Create a copy of GalleryAlbum
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? categoryName = freezed,Object? eventDate = freezed,Object? mediaCount = null,Object? coverThumbnailUrl = null,Object? coverAsset = freezed,Object? assets = null,}) {
  return _then(GalleryAlbum(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,eventDate: freezed == eventDate ? _self.eventDate : eventDate // ignore: cast_nullable_to_non_nullable
as String?,mediaCount: null == mediaCount ? _self.mediaCount : mediaCount // ignore: cast_nullable_to_non_nullable
as int,coverThumbnailUrl: null == coverThumbnailUrl ? _self.coverThumbnailUrl : coverThumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,coverAsset: freezed == coverAsset ? _self.coverAsset : coverAsset // ignore: cast_nullable_to_non_nullable
as int?,assets: null == assets ? _self.assets : assets // ignore: cast_nullable_to_non_nullable
as List<MediaAsset>,
  ));
}

}


/// Adds pattern-matching-related methods to [GalleryAlbum].
extension GalleryAlbumPatterns on GalleryAlbum {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GalleryAlbum value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GalleryAlbum() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GalleryAlbum value)  $default,){
final _that = this;
switch (_that) {
case _GalleryAlbum():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GalleryAlbum value)?  $default,){
final _that = this;
switch (_that) {
case _GalleryAlbum() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String description, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'event_date')  String? eventDate, @JsonKey(name: 'media_count')  int mediaCount, @JsonKey(name: 'cover_thumbnail_url')  String coverThumbnailUrl, @JsonKey(name: 'cover_asset')  int? coverAsset,  List<MediaAsset> assets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GalleryAlbum() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.categoryName,_that.eventDate,_that.mediaCount,_that.coverThumbnailUrl,_that.coverAsset,_that.assets);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String description, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'event_date')  String? eventDate, @JsonKey(name: 'media_count')  int mediaCount, @JsonKey(name: 'cover_thumbnail_url')  String coverThumbnailUrl, @JsonKey(name: 'cover_asset')  int? coverAsset,  List<MediaAsset> assets)  $default,) {final _that = this;
switch (_that) {
case _GalleryAlbum():
return $default(_that.id,_that.title,_that.description,_that.categoryName,_that.eventDate,_that.mediaCount,_that.coverThumbnailUrl,_that.coverAsset,_that.assets);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String description, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'event_date')  String? eventDate, @JsonKey(name: 'media_count')  int mediaCount, @JsonKey(name: 'cover_thumbnail_url')  String coverThumbnailUrl, @JsonKey(name: 'cover_asset')  int? coverAsset,  List<MediaAsset> assets)?  $default,) {final _that = this;
switch (_that) {
case _GalleryAlbum() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.categoryName,_that.eventDate,_that.mediaCount,_that.coverThumbnailUrl,_that.coverAsset,_that.assets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GalleryAlbum implements GalleryAlbum {
  const _GalleryAlbum({required this.id, this.title = '', this.description = '', @JsonKey(name: 'category_name') this.categoryName, @JsonKey(name: 'event_date') this.eventDate, @JsonKey(name: 'media_count') this.mediaCount = 0, @JsonKey(name: 'cover_thumbnail_url') this.coverThumbnailUrl = '', @JsonKey(name: 'cover_asset') this.coverAsset,  List<MediaAsset> assets = const <MediaAsset>[]}): _assets = assets;
  factory _GalleryAlbum.fromJson(Map<String, dynamic> json) => _$GalleryAlbumFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'category_name') final  String? categoryName;
@override@JsonKey(name: 'event_date') final  String? eventDate;
@override@JsonKey(name: 'media_count') final  int mediaCount;
@override@JsonKey(name: 'cover_thumbnail_url') final  String coverThumbnailUrl;
@override@JsonKey(name: 'cover_asset') final  int? coverAsset;
 final  List<MediaAsset> _assets;
@override@JsonKey() List<MediaAsset> get assets {
  if (_assets is EqualUnmodifiableListView) return _assets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assets);
}


/// Create a copy of GalleryAlbum
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GalleryAlbumCopyWith<_GalleryAlbum> get copyWith => __$GalleryAlbumCopyWithImpl<_GalleryAlbum>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GalleryAlbumToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GalleryAlbum&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.eventDate, eventDate) || other.eventDate == eventDate)&&(identical(other.mediaCount, mediaCount) || other.mediaCount == mediaCount)&&(identical(other.coverThumbnailUrl, coverThumbnailUrl) || other.coverThumbnailUrl == coverThumbnailUrl)&&(identical(other.coverAsset, coverAsset) || other.coverAsset == coverAsset)&&const DeepCollectionEquality().equals(other.assets, _assets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,categoryName,eventDate,mediaCount,coverThumbnailUrl,coverAsset,const DeepCollectionEquality().hash(_assets));
}

@override
String toString() {
    return 'GalleryAlbum(id: $id, title: $title, description: $description, categoryName: $categoryName, eventDate: $eventDate, mediaCount: $mediaCount, coverThumbnailUrl: $coverThumbnailUrl, coverAsset: $coverAsset, assets: $assets)';
}


}

/// @nodoc
abstract mixin class _$GalleryAlbumCopyWith<$Res> implements $GalleryAlbumCopyWith<$Res> {
  factory _$GalleryAlbumCopyWith(_GalleryAlbum value, $Res Function(_GalleryAlbum) _then) = __$GalleryAlbumCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String description,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'event_date') String? eventDate,@JsonKey(name: 'media_count') int mediaCount,@JsonKey(name: 'cover_thumbnail_url') String coverThumbnailUrl,@JsonKey(name: 'cover_asset') int? coverAsset, List<MediaAsset> assets
});




}
/// @nodoc
class __$GalleryAlbumCopyWithImpl<$Res>
    implements _$GalleryAlbumCopyWith<$Res> {
  __$GalleryAlbumCopyWithImpl(this._self, this._then);

  final _GalleryAlbum _self;
  final $Res Function(_GalleryAlbum) _then;

/// Create a copy of GalleryAlbum
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? categoryName = freezed,Object? eventDate = freezed,Object? mediaCount = null,Object? coverThumbnailUrl = null,Object? coverAsset = freezed,Object? assets = null,}) {
  return _then(_GalleryAlbum(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,eventDate: freezed == eventDate ? _self.eventDate : eventDate // ignore: cast_nullable_to_non_nullable
as String?,mediaCount: null == mediaCount ? _self.mediaCount : mediaCount // ignore: cast_nullable_to_non_nullable
as int,coverThumbnailUrl: null == coverThumbnailUrl ? _self.coverThumbnailUrl : coverThumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,coverAsset: freezed == coverAsset ? _self.coverAsset : coverAsset // ignore: cast_nullable_to_non_nullable
as int?,assets: null == assets ? _self._assets : assets // ignore: cast_nullable_to_non_nullable
as List<MediaAsset>,
  ));
}


}


/// @nodoc
mixin _$MediaAsset {

 int get id;/// `photo` or `video`.
 String get kind; String get caption;@JsonKey(name: 'alt_text') String get altText; int? get width; int? get height; int get order;@JsonKey(name: 'processing_status') String get processingStatus;@JsonKey(name: 'thumbnail_url') String get thumbnailUrl;@JsonKey(name: 'display_url') String get displayUrl;@JsonKey(name: 'poster_url') String get posterUrl;
/// Create a copy of MediaAsset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaAssetCopyWith<MediaAsset> get copyWith => _$MediaAssetCopyWithImpl<MediaAsset>(this as MediaAsset, _$identity);

  /// Serializes this MediaAsset to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaAsset;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaAsset&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.caption, _this.caption) || other.caption == _this.caption)&&(identical(other.altText, _this.altText) || other.altText == _this.altText)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.processingStatus, _this.processingStatus) || other.processingStatus == _this.processingStatus)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.displayUrl, _this.displayUrl) || other.displayUrl == _this.displayUrl)&&(identical(other.posterUrl, _this.posterUrl) || other.posterUrl == _this.posterUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaAsset;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.caption,_this.altText,_this.width,_this.height,_this.order,_this.processingStatus,_this.thumbnailUrl,_this.displayUrl,_this.posterUrl);
}

@override
String toString() {
  final _this = this as MediaAsset;
  return 'MediaAsset(id: ${_this.id}, kind: ${_this.kind}, caption: ${_this.caption}, altText: ${_this.altText}, width: ${_this.width}, height: ${_this.height}, order: ${_this.order}, processingStatus: ${_this.processingStatus}, thumbnailUrl: ${_this.thumbnailUrl}, displayUrl: ${_this.displayUrl}, posterUrl: ${_this.posterUrl})';
}


}

/// @nodoc
abstract mixin class $MediaAssetCopyWith<$Res>  {
  factory $MediaAssetCopyWith(MediaAsset value, $Res Function(MediaAsset) _then) = _$MediaAssetCopyWithImpl;
@useResult
$Res call({
 int id, String kind, String caption,@JsonKey(name: 'alt_text') String altText, int? width, int? height, int order,@JsonKey(name: 'processing_status') String processingStatus,@JsonKey(name: 'thumbnail_url') String thumbnailUrl,@JsonKey(name: 'display_url') String displayUrl,@JsonKey(name: 'poster_url') String posterUrl
});




}
/// @nodoc
class _$MediaAssetCopyWithImpl<$Res>
    implements $MediaAssetCopyWith<$Res> {
  _$MediaAssetCopyWithImpl(this._self, this._then);

  final MediaAsset _self;
  final $Res Function(MediaAsset) _then;

/// Create a copy of MediaAsset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? caption = null,Object? altText = null,Object? width = freezed,Object? height = freezed,Object? order = null,Object? processingStatus = null,Object? thumbnailUrl = null,Object? displayUrl = null,Object? posterUrl = null,}) {
  return _then(MediaAsset(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,altText: null == altText ? _self.altText : altText // ignore: cast_nullable_to_non_nullable
as String,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,processingStatus: null == processingStatus ? _self.processingStatus : processingStatus // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,displayUrl: null == displayUrl ? _self.displayUrl : displayUrl // ignore: cast_nullable_to_non_nullable
as String,posterUrl: null == posterUrl ? _self.posterUrl : posterUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaAsset].
extension MediaAssetPatterns on MediaAsset {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaAsset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaAsset() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaAsset value)  $default,){
final _that = this;
switch (_that) {
case _MediaAsset():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaAsset value)?  $default,){
final _that = this;
switch (_that) {
case _MediaAsset() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String kind,  String caption, @JsonKey(name: 'alt_text')  String altText,  int? width,  int? height,  int order, @JsonKey(name: 'processing_status')  String processingStatus, @JsonKey(name: 'thumbnail_url')  String thumbnailUrl, @JsonKey(name: 'display_url')  String displayUrl, @JsonKey(name: 'poster_url')  String posterUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaAsset() when $default != null:
return $default(_that.id,_that.kind,_that.caption,_that.altText,_that.width,_that.height,_that.order,_that.processingStatus,_that.thumbnailUrl,_that.displayUrl,_that.posterUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String kind,  String caption, @JsonKey(name: 'alt_text')  String altText,  int? width,  int? height,  int order, @JsonKey(name: 'processing_status')  String processingStatus, @JsonKey(name: 'thumbnail_url')  String thumbnailUrl, @JsonKey(name: 'display_url')  String displayUrl, @JsonKey(name: 'poster_url')  String posterUrl)  $default,) {final _that = this;
switch (_that) {
case _MediaAsset():
return $default(_that.id,_that.kind,_that.caption,_that.altText,_that.width,_that.height,_that.order,_that.processingStatus,_that.thumbnailUrl,_that.displayUrl,_that.posterUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String kind,  String caption, @JsonKey(name: 'alt_text')  String altText,  int? width,  int? height,  int order, @JsonKey(name: 'processing_status')  String processingStatus, @JsonKey(name: 'thumbnail_url')  String thumbnailUrl, @JsonKey(name: 'display_url')  String displayUrl, @JsonKey(name: 'poster_url')  String posterUrl)?  $default,) {final _that = this;
switch (_that) {
case _MediaAsset() when $default != null:
return $default(_that.id,_that.kind,_that.caption,_that.altText,_that.width,_that.height,_that.order,_that.processingStatus,_that.thumbnailUrl,_that.displayUrl,_that.posterUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaAsset extends MediaAsset {
  const _MediaAsset({required this.id, this.kind = 'photo', this.caption = '', @JsonKey(name: 'alt_text') this.altText = '', this.width, this.height, this.order = 0, @JsonKey(name: 'processing_status') this.processingStatus = '', @JsonKey(name: 'thumbnail_url') this.thumbnailUrl = '', @JsonKey(name: 'display_url') this.displayUrl = '', @JsonKey(name: 'poster_url') this.posterUrl = ''}): super._();
  factory _MediaAsset.fromJson(Map<String, dynamic> json) => _$MediaAssetFromJson(json);

@override final  int id;
/// `photo` or `video`.
@override@JsonKey() final  String kind;
@override@JsonKey() final  String caption;
@override@JsonKey(name: 'alt_text') final  String altText;
@override final  int? width;
@override final  int? height;
@override@JsonKey() final  int order;
@override@JsonKey(name: 'processing_status') final  String processingStatus;
@override@JsonKey(name: 'thumbnail_url') final  String thumbnailUrl;
@override@JsonKey(name: 'display_url') final  String displayUrl;
@override@JsonKey(name: 'poster_url') final  String posterUrl;

/// Create a copy of MediaAsset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaAssetCopyWith<_MediaAsset> get copyWith => __$MediaAssetCopyWithImpl<_MediaAsset>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaAssetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaAsset&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.altText, altText) || other.altText == altText)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.order, order) || other.order == order)&&(identical(other.processingStatus, processingStatus) || other.processingStatus == processingStatus)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.displayUrl, displayUrl) || other.displayUrl == displayUrl)&&(identical(other.posterUrl, posterUrl) || other.posterUrl == posterUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,caption,altText,width,height,order,processingStatus,thumbnailUrl,displayUrl,posterUrl);
}

@override
String toString() {
    return 'MediaAsset(id: $id, kind: $kind, caption: $caption, altText: $altText, width: $width, height: $height, order: $order, processingStatus: $processingStatus, thumbnailUrl: $thumbnailUrl, displayUrl: $displayUrl, posterUrl: $posterUrl)';
}


}

/// @nodoc
abstract mixin class _$MediaAssetCopyWith<$Res> implements $MediaAssetCopyWith<$Res> {
  factory _$MediaAssetCopyWith(_MediaAsset value, $Res Function(_MediaAsset) _then) = __$MediaAssetCopyWithImpl;
@override @useResult
$Res call({
 int id, String kind, String caption,@JsonKey(name: 'alt_text') String altText, int? width, int? height, int order,@JsonKey(name: 'processing_status') String processingStatus,@JsonKey(name: 'thumbnail_url') String thumbnailUrl,@JsonKey(name: 'display_url') String displayUrl,@JsonKey(name: 'poster_url') String posterUrl
});




}
/// @nodoc
class __$MediaAssetCopyWithImpl<$Res>
    implements _$MediaAssetCopyWith<$Res> {
  __$MediaAssetCopyWithImpl(this._self, this._then);

  final _MediaAsset _self;
  final $Res Function(_MediaAsset) _then;

/// Create a copy of MediaAsset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? caption = null,Object? altText = null,Object? width = freezed,Object? height = freezed,Object? order = null,Object? processingStatus = null,Object? thumbnailUrl = null,Object? displayUrl = null,Object? posterUrl = null,}) {
  return _then(_MediaAsset(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,altText: null == altText ? _self.altText : altText // ignore: cast_nullable_to_non_nullable
as String,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,processingStatus: null == processingStatus ? _self.processingStatus : processingStatus // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,displayUrl: null == displayUrl ? _self.displayUrl : displayUrl // ignore: cast_nullable_to_non_nullable
as String,posterUrl: null == posterUrl ? _self.posterUrl : posterUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
