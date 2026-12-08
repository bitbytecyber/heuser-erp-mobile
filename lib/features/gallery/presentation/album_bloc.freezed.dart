// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'album_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AlbumEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AlbumEvent()';
}


}

/// @nodoc
class $AlbumEventCopyWith<$Res>  {
$AlbumEventCopyWith(AlbumEvent _, $Res Function(AlbumEvent) __);
}


/// Adds pattern-matching-related methods to [AlbumEvent].
extension AlbumEventPatterns on AlbumEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AlbumStarted value)?  started,TResult Function( AlbumRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AlbumStarted() when started != null:
return started(_that);case AlbumRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AlbumStarted value)  started,required TResult Function( AlbumRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case AlbumStarted():
return started(_that);case AlbumRefreshed():
return refreshed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AlbumStarted value)?  started,TResult? Function( AlbumRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case AlbumStarted() when started != null:
return started(_that);case AlbumRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AlbumStarted() when started != null:
return started();case AlbumRefreshed() when refreshed != null:
return refreshed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case AlbumStarted():
return started();case AlbumRefreshed():
return refreshed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case AlbumStarted() when started != null:
return started();case AlbumRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class AlbumStarted implements AlbumEvent {
  const AlbumStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AlbumEvent.started()';
}


}




/// @nodoc


class AlbumRefreshed implements AlbumEvent {
  const AlbumRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AlbumEvent.refreshed()';
}


}




/// @nodoc
mixin _$AlbumState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AlbumState()';
}


}

/// @nodoc
class $AlbumStateCopyWith<$Res>  {
$AlbumStateCopyWith(AlbumState _, $Res Function(AlbumState) __);
}


/// Adds pattern-matching-related methods to [AlbumState].
extension AlbumStatePatterns on AlbumState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AlbumLoading value)?  loading,TResult Function( AlbumReady value)?  ready,TResult Function( AlbumFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AlbumLoading() when loading != null:
return loading(_that);case AlbumReady() when ready != null:
return ready(_that);case AlbumFailed() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AlbumLoading value)  loading,required TResult Function( AlbumReady value)  ready,required TResult Function( AlbumFailed value)  failure,}){
final _that = this;
switch (_that) {
case AlbumLoading():
return loading(_that);case AlbumReady():
return ready(_that);case AlbumFailed():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AlbumLoading value)?  loading,TResult? Function( AlbumReady value)?  ready,TResult? Function( AlbumFailed value)?  failure,}){
final _that = this;
switch (_that) {
case AlbumLoading() when loading != null:
return loading(_that);case AlbumReady() when ready != null:
return ready(_that);case AlbumFailed() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GalleryAlbum? summary)?  loading,TResult Function( GalleryAlbum album,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure,  GalleryAlbum? summary)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AlbumLoading() when loading != null:
return loading(_that.summary);case AlbumReady() when ready != null:
return ready(_that.album,_that.refreshing,_that.failure);case AlbumFailed() when failure != null:
return failure(_that.failure,_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GalleryAlbum? summary)  loading,required TResult Function( GalleryAlbum album,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure,  GalleryAlbum? summary)  failure,}) {final _that = this;
switch (_that) {
case AlbumLoading():
return loading(_that.summary);case AlbumReady():
return ready(_that.album,_that.refreshing,_that.failure);case AlbumFailed():
return failure(_that.failure,_that.summary);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GalleryAlbum? summary)?  loading,TResult? Function( GalleryAlbum album,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure,  GalleryAlbum? summary)?  failure,}) {final _that = this;
switch (_that) {
case AlbumLoading() when loading != null:
return loading(_that.summary);case AlbumReady() when ready != null:
return ready(_that.album,_that.refreshing,_that.failure);case AlbumFailed() when failure != null:
return failure(_that.failure,_that.summary);case _:
  return null;

}
}

}

/// @nodoc


class AlbumLoading implements AlbumState {
  const AlbumLoading({this.summary});
  

 final  GalleryAlbum? summary;

/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumLoadingCopyWith<AlbumLoading> get copyWith => _$AlbumLoadingCopyWithImpl<AlbumLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumLoading&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary);
}

@override
String toString() {
    return 'AlbumState.loading(summary: $summary)';
}


}

/// @nodoc
abstract mixin class $AlbumLoadingCopyWith<$Res> implements $AlbumStateCopyWith<$Res> {
  factory $AlbumLoadingCopyWith(AlbumLoading value, $Res Function(AlbumLoading) _then) = _$AlbumLoadingCopyWithImpl;
@useResult
$Res call({
 GalleryAlbum? summary
});


$GalleryAlbumCopyWith<$Res>? get summary;

}
/// @nodoc
class _$AlbumLoadingCopyWithImpl<$Res>
    implements $AlbumLoadingCopyWith<$Res> {
  _$AlbumLoadingCopyWithImpl(this._self, this._then);

  final AlbumLoading _self;
  final $Res Function(AlbumLoading) _then;

/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = freezed,}) {
  return _then(AlbumLoading(
summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as GalleryAlbum?,
  ));
}

/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GalleryAlbumCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $GalleryAlbumCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

/// @nodoc


class AlbumReady implements AlbumState {
  const AlbumReady({required this.album, this.refreshing = false, this.failure});
  

 final  GalleryAlbum album;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumReadyCopyWith<AlbumReady> get copyWith => _$AlbumReadyCopyWithImpl<AlbumReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumReady&&(identical(other.album, album) || other.album == album)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,album,refreshing,failure);
}

@override
String toString() {
    return 'AlbumState.ready(album: $album, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AlbumReadyCopyWith<$Res> implements $AlbumStateCopyWith<$Res> {
  factory $AlbumReadyCopyWith(AlbumReady value, $Res Function(AlbumReady) _then) = _$AlbumReadyCopyWithImpl;
@useResult
$Res call({
 GalleryAlbum album, bool refreshing, Failure? failure
});


$GalleryAlbumCopyWith<$Res> get album;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$AlbumReadyCopyWithImpl<$Res>
    implements $AlbumReadyCopyWith<$Res> {
  _$AlbumReadyCopyWithImpl(this._self, this._then);

  final AlbumReady _self;
  final $Res Function(AlbumReady) _then;

/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? album = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(AlbumReady(
album: null == album ? _self.album : album // ignore: cast_nullable_to_non_nullable
as GalleryAlbum,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GalleryAlbumCopyWith<$Res> get album {
  
  return $GalleryAlbumCopyWith<$Res>(_self.album, (value) {
    return _then(_self.copyWith(album: value));
  });
}/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class AlbumFailed implements AlbumState {
  const AlbumFailed(this.failure, {this.summary});
  

 final  Failure failure;
 final  GalleryAlbum? summary;

/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumFailedCopyWith<AlbumFailed> get copyWith => _$AlbumFailedCopyWithImpl<AlbumFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumFailed&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure,summary);
}

@override
String toString() {
    return 'AlbumState.failure(failure: $failure, summary: $summary)';
}


}

/// @nodoc
abstract mixin class $AlbumFailedCopyWith<$Res> implements $AlbumStateCopyWith<$Res> {
  factory $AlbumFailedCopyWith(AlbumFailed value, $Res Function(AlbumFailed) _then) = _$AlbumFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure, GalleryAlbum? summary
});


$FailureCopyWith<$Res> get failure;$GalleryAlbumCopyWith<$Res>? get summary;

}
/// @nodoc
class _$AlbumFailedCopyWithImpl<$Res>
    implements $AlbumFailedCopyWith<$Res> {
  _$AlbumFailedCopyWithImpl(this._self, this._then);

  final AlbumFailed _self;
  final $Res Function(AlbumFailed) _then;

/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? summary = freezed,}) {
  return _then(AlbumFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as GalleryAlbum?,
  ));
}

/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of AlbumState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GalleryAlbumCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $GalleryAlbumCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
