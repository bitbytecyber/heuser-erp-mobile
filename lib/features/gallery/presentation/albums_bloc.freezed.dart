// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'albums_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AlbumsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AlbumsEvent()';
}


}

/// @nodoc
class $AlbumsEventCopyWith<$Res>  {
$AlbumsEventCopyWith(AlbumsEvent _, $Res Function(AlbumsEvent) __);
}


/// Adds pattern-matching-related methods to [AlbumsEvent].
extension AlbumsEventPatterns on AlbumsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AlbumsStarted value)?  started,TResult Function( AlbumsRefreshed value)?  refreshed,TResult Function( AlbumsSearched value)?  searched,TResult Function( AlbumsYearChanged value)?  yearChanged,TResult Function( AlbumsMoreRequested value)?  moreRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AlbumsStarted() when started != null:
return started(_that);case AlbumsRefreshed() when refreshed != null:
return refreshed(_that);case AlbumsSearched() when searched != null:
return searched(_that);case AlbumsYearChanged() when yearChanged != null:
return yearChanged(_that);case AlbumsMoreRequested() when moreRequested != null:
return moreRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AlbumsStarted value)  started,required TResult Function( AlbumsRefreshed value)  refreshed,required TResult Function( AlbumsSearched value)  searched,required TResult Function( AlbumsYearChanged value)  yearChanged,required TResult Function( AlbumsMoreRequested value)  moreRequested,}){
final _that = this;
switch (_that) {
case AlbumsStarted():
return started(_that);case AlbumsRefreshed():
return refreshed(_that);case AlbumsSearched():
return searched(_that);case AlbumsYearChanged():
return yearChanged(_that);case AlbumsMoreRequested():
return moreRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AlbumsStarted value)?  started,TResult? Function( AlbumsRefreshed value)?  refreshed,TResult? Function( AlbumsSearched value)?  searched,TResult? Function( AlbumsYearChanged value)?  yearChanged,TResult? Function( AlbumsMoreRequested value)?  moreRequested,}){
final _that = this;
switch (_that) {
case AlbumsStarted() when started != null:
return started(_that);case AlbumsRefreshed() when refreshed != null:
return refreshed(_that);case AlbumsSearched() when searched != null:
return searched(_that);case AlbumsYearChanged() when yearChanged != null:
return yearChanged(_that);case AlbumsMoreRequested() when moreRequested != null:
return moreRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( String query)?  searched,TResult Function( int? year)?  yearChanged,TResult Function()?  moreRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AlbumsStarted() when started != null:
return started();case AlbumsRefreshed() when refreshed != null:
return refreshed();case AlbumsSearched() when searched != null:
return searched(_that.query);case AlbumsYearChanged() when yearChanged != null:
return yearChanged(_that.year);case AlbumsMoreRequested() when moreRequested != null:
return moreRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( String query)  searched,required TResult Function( int? year)  yearChanged,required TResult Function()  moreRequested,}) {final _that = this;
switch (_that) {
case AlbumsStarted():
return started();case AlbumsRefreshed():
return refreshed();case AlbumsSearched():
return searched(_that.query);case AlbumsYearChanged():
return yearChanged(_that.year);case AlbumsMoreRequested():
return moreRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( String query)?  searched,TResult? Function( int? year)?  yearChanged,TResult? Function()?  moreRequested,}) {final _that = this;
switch (_that) {
case AlbumsStarted() when started != null:
return started();case AlbumsRefreshed() when refreshed != null:
return refreshed();case AlbumsSearched() when searched != null:
return searched(_that.query);case AlbumsYearChanged() when yearChanged != null:
return yearChanged(_that.year);case AlbumsMoreRequested() when moreRequested != null:
return moreRequested();case _:
  return null;

}
}

}

/// @nodoc


class AlbumsStarted implements AlbumsEvent {
  const AlbumsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AlbumsEvent.started()';
}


}




/// @nodoc


class AlbumsRefreshed implements AlbumsEvent {
  const AlbumsRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AlbumsEvent.refreshed()';
}


}




/// @nodoc


class AlbumsSearched implements AlbumsEvent {
  const AlbumsSearched(this.query);
  

 final  String query;

/// Create a copy of AlbumsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumsSearchedCopyWith<AlbumsSearched> get copyWith => _$AlbumsSearchedCopyWithImpl<AlbumsSearched>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsSearched&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'AlbumsEvent.searched(query: $query)';
}


}

/// @nodoc
abstract mixin class $AlbumsSearchedCopyWith<$Res> implements $AlbumsEventCopyWith<$Res> {
  factory $AlbumsSearchedCopyWith(AlbumsSearched value, $Res Function(AlbumsSearched) _then) = _$AlbumsSearchedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$AlbumsSearchedCopyWithImpl<$Res>
    implements $AlbumsSearchedCopyWith<$Res> {
  _$AlbumsSearchedCopyWithImpl(this._self, this._then);

  final AlbumsSearched _self;
  final $Res Function(AlbumsSearched) _then;

/// Create a copy of AlbumsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(AlbumsSearched(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AlbumsYearChanged implements AlbumsEvent {
  const AlbumsYearChanged(this.year);
  

 final  int? year;

/// Create a copy of AlbumsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumsYearChangedCopyWith<AlbumsYearChanged> get copyWith => _$AlbumsYearChangedCopyWithImpl<AlbumsYearChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsYearChanged&&(identical(other.year, year) || other.year == year));
}


@override
int get hashCode {
    return Object.hash(runtimeType,year);
}

@override
String toString() {
    return 'AlbumsEvent.yearChanged(year: $year)';
}


}

/// @nodoc
abstract mixin class $AlbumsYearChangedCopyWith<$Res> implements $AlbumsEventCopyWith<$Res> {
  factory $AlbumsYearChangedCopyWith(AlbumsYearChanged value, $Res Function(AlbumsYearChanged) _then) = _$AlbumsYearChangedCopyWithImpl;
@useResult
$Res call({
 int? year
});




}
/// @nodoc
class _$AlbumsYearChangedCopyWithImpl<$Res>
    implements $AlbumsYearChangedCopyWith<$Res> {
  _$AlbumsYearChangedCopyWithImpl(this._self, this._then);

  final AlbumsYearChanged _self;
  final $Res Function(AlbumsYearChanged) _then;

/// Create a copy of AlbumsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? year = freezed,}) {
  return _then(AlbumsYearChanged(
freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class AlbumsMoreRequested implements AlbumsEvent {
  const AlbumsMoreRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AlbumsEvent.moreRequested()';
}


}




/// @nodoc
mixin _$AlbumsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AlbumsState()';
}


}

/// @nodoc
class $AlbumsStateCopyWith<$Res>  {
$AlbumsStateCopyWith(AlbumsState _, $Res Function(AlbumsState) __);
}


/// Adds pattern-matching-related methods to [AlbumsState].
extension AlbumsStatePatterns on AlbumsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AlbumsLoading value)?  loading,TResult Function( AlbumsReady value)?  ready,TResult Function( AlbumsFailed value)?  failure,TResult Function( AlbumsRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AlbumsLoading() when loading != null:
return loading(_that);case AlbumsReady() when ready != null:
return ready(_that);case AlbumsFailed() when failure != null:
return failure(_that);case AlbumsRestricted() when restricted != null:
return restricted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AlbumsLoading value)  loading,required TResult Function( AlbumsReady value)  ready,required TResult Function( AlbumsFailed value)  failure,required TResult Function( AlbumsRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case AlbumsLoading():
return loading(_that);case AlbumsReady():
return ready(_that);case AlbumsFailed():
return failure(_that);case AlbumsRestricted():
return restricted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AlbumsLoading value)?  loading,TResult? Function( AlbumsReady value)?  ready,TResult? Function( AlbumsFailed value)?  failure,TResult? Function( AlbumsRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case AlbumsLoading() when loading != null:
return loading(_that);case AlbumsReady() when ready != null:
return ready(_that);case AlbumsFailed() when failure != null:
return failure(_that);case AlbumsRestricted() when restricted != null:
return restricted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AlbumFilter filter)?  loading,TResult Function( List<GalleryAlbum> albums,  int count,  AlbumFilter filter,  bool refreshing,  bool loadingMore,  Failure? failure)?  ready,TResult Function( Failure failure,  AlbumFilter filter)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AlbumsLoading() when loading != null:
return loading(_that.filter);case AlbumsReady() when ready != null:
return ready(_that.albums,_that.count,_that.filter,_that.refreshing,_that.loadingMore,_that.failure);case AlbumsFailed() when failure != null:
return failure(_that.failure,_that.filter);case AlbumsRestricted() when restricted != null:
return restricted(_that.restriction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AlbumFilter filter)  loading,required TResult Function( List<GalleryAlbum> albums,  int count,  AlbumFilter filter,  bool refreshing,  bool loadingMore,  Failure? failure)  ready,required TResult Function( Failure failure,  AlbumFilter filter)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case AlbumsLoading():
return loading(_that.filter);case AlbumsReady():
return ready(_that.albums,_that.count,_that.filter,_that.refreshing,_that.loadingMore,_that.failure);case AlbumsFailed():
return failure(_that.failure,_that.filter);case AlbumsRestricted():
return restricted(_that.restriction);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AlbumFilter filter)?  loading,TResult? Function( List<GalleryAlbum> albums,  int count,  AlbumFilter filter,  bool refreshing,  bool loadingMore,  Failure? failure)?  ready,TResult? Function( Failure failure,  AlbumFilter filter)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case AlbumsLoading() when loading != null:
return loading(_that.filter);case AlbumsReady() when ready != null:
return ready(_that.albums,_that.count,_that.filter,_that.refreshing,_that.loadingMore,_that.failure);case AlbumsFailed() when failure != null:
return failure(_that.failure,_that.filter);case AlbumsRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class AlbumsLoading implements AlbumsState {
  const AlbumsLoading({this.filter = const (search: '', year: null)});
  

@JsonKey() final  AlbumFilter filter;

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumsLoadingCopyWith<AlbumsLoading> get copyWith => _$AlbumsLoadingCopyWithImpl<AlbumsLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsLoading&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString() {
    return 'AlbumsState.loading(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $AlbumsLoadingCopyWith<$Res> implements $AlbumsStateCopyWith<$Res> {
  factory $AlbumsLoadingCopyWith(AlbumsLoading value, $Res Function(AlbumsLoading) _then) = _$AlbumsLoadingCopyWithImpl;
@useResult
$Res call({
 AlbumFilter filter
});




}
/// @nodoc
class _$AlbumsLoadingCopyWithImpl<$Res>
    implements $AlbumsLoadingCopyWith<$Res> {
  _$AlbumsLoadingCopyWithImpl(this._self, this._then);

  final AlbumsLoading _self;
  final $Res Function(AlbumsLoading) _then;

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(AlbumsLoading(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as AlbumFilter,
  ));
}


}

/// @nodoc


class AlbumsReady implements AlbumsState {
  const AlbumsReady({required  List<GalleryAlbum> albums, required this.count, this.filter = const (search: '', year: null), this.refreshing = false, this.loadingMore = false, this.failure}): _albums = albums;
  

 final  List<GalleryAlbum> _albums;
 List<GalleryAlbum> get albums {
  if (_albums is EqualUnmodifiableListView) return _albums;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_albums);
}

 final  int count;
@JsonKey() final  AlbumFilter filter;
@JsonKey() final  bool refreshing;
@JsonKey() final  bool loadingMore;
 final  Failure? failure;

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumsReadyCopyWith<AlbumsReady> get copyWith => _$AlbumsReadyCopyWithImpl<AlbumsReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsReady&&const DeepCollectionEquality().equals(other.albums, _albums)&&(identical(other.count, count) || other.count == count)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_albums),count,filter,refreshing,loadingMore,failure);
}

@override
String toString() {
    return 'AlbumsState.ready(albums: $albums, count: $count, filter: $filter, refreshing: $refreshing, loadingMore: $loadingMore, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AlbumsReadyCopyWith<$Res> implements $AlbumsStateCopyWith<$Res> {
  factory $AlbumsReadyCopyWith(AlbumsReady value, $Res Function(AlbumsReady) _then) = _$AlbumsReadyCopyWithImpl;
@useResult
$Res call({
 List<GalleryAlbum> albums, int count, AlbumFilter filter, bool refreshing, bool loadingMore, Failure? failure
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$AlbumsReadyCopyWithImpl<$Res>
    implements $AlbumsReadyCopyWith<$Res> {
  _$AlbumsReadyCopyWithImpl(this._self, this._then);

  final AlbumsReady _self;
  final $Res Function(AlbumsReady) _then;

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? albums = null,Object? count = null,Object? filter = null,Object? refreshing = null,Object? loadingMore = null,Object? failure = freezed,}) {
  return _then(AlbumsReady(
albums: null == albums ? _self._albums : albums // ignore: cast_nullable_to_non_nullable
as List<GalleryAlbum>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as AlbumFilter,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of AlbumsState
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


class AlbumsFailed implements AlbumsState {
  const AlbumsFailed(this.failure, {this.filter = const (search: '', year: null)});
  

 final  Failure failure;
@JsonKey() final  AlbumFilter filter;

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumsFailedCopyWith<AlbumsFailed> get copyWith => _$AlbumsFailedCopyWithImpl<AlbumsFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsFailed&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure,filter);
}

@override
String toString() {
    return 'AlbumsState.failure(failure: $failure, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $AlbumsFailedCopyWith<$Res> implements $AlbumsStateCopyWith<$Res> {
  factory $AlbumsFailedCopyWith(AlbumsFailed value, $Res Function(AlbumsFailed) _then) = _$AlbumsFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure, AlbumFilter filter
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AlbumsFailedCopyWithImpl<$Res>
    implements $AlbumsFailedCopyWith<$Res> {
  _$AlbumsFailedCopyWithImpl(this._self, this._then);

  final AlbumsFailed _self;
  final $Res Function(AlbumsFailed) _then;

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? filter = null,}) {
  return _then(AlbumsFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as AlbumFilter,
  ));
}

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class AlbumsRestricted implements AlbumsState {
  const AlbumsRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumsRestrictedCopyWith<AlbumsRestricted> get copyWith => _$AlbumsRestrictedCopyWithImpl<AlbumsRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumsRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'AlbumsState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $AlbumsRestrictedCopyWith<$Res> implements $AlbumsStateCopyWith<$Res> {
  factory $AlbumsRestrictedCopyWith(AlbumsRestricted value, $Res Function(AlbumsRestricted) _then) = _$AlbumsRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$AlbumsRestrictedCopyWithImpl<$Res>
    implements $AlbumsRestrictedCopyWith<$Res> {
  _$AlbumsRestrictedCopyWithImpl(this._self, this._then);

  final AlbumsRestricted _self;
  final $Res Function(AlbumsRestricted) _then;

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(AlbumsRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of AlbumsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RestrictionCopyWith<$Res> get restriction {
  
  return $RestrictionCopyWith<$Res>(_self.restriction, (value) {
    return _then(_self.copyWith(restriction: value));
  });
}
}

// dart format on
