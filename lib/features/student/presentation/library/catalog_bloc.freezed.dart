// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent()';
}


}

/// @nodoc
class $CatalogEventCopyWith<$Res>  {
$CatalogEventCopyWith(CatalogEvent _, $Res Function(CatalogEvent) __);
}


/// Adds pattern-matching-related methods to [CatalogEvent].
extension CatalogEventPatterns on CatalogEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CatalogStarted value)?  started,TResult Function( CatalogSearched value)?  searched,TResult Function( CatalogMoreRequested value)?  moreRequested,TResult Function( CatalogRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CatalogStarted() when started != null:
return started(_that);case CatalogSearched() when searched != null:
return searched(_that);case CatalogMoreRequested() when moreRequested != null:
return moreRequested(_that);case CatalogRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CatalogStarted value)  started,required TResult Function( CatalogSearched value)  searched,required TResult Function( CatalogMoreRequested value)  moreRequested,required TResult Function( CatalogRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case CatalogStarted():
return started(_that);case CatalogSearched():
return searched(_that);case CatalogMoreRequested():
return moreRequested(_that);case CatalogRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CatalogStarted value)?  started,TResult? Function( CatalogSearched value)?  searched,TResult? Function( CatalogMoreRequested value)?  moreRequested,TResult? Function( CatalogRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case CatalogStarted() when started != null:
return started(_that);case CatalogSearched() when searched != null:
return searched(_that);case CatalogMoreRequested() when moreRequested != null:
return moreRequested(_that);case CatalogRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String query)?  searched,TResult Function()?  moreRequested,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CatalogStarted() when started != null:
return started();case CatalogSearched() when searched != null:
return searched(_that.query);case CatalogMoreRequested() when moreRequested != null:
return moreRequested();case CatalogRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String query)  searched,required TResult Function()  moreRequested,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case CatalogStarted():
return started();case CatalogSearched():
return searched(_that.query);case CatalogMoreRequested():
return moreRequested();case CatalogRefreshed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String query)?  searched,TResult? Function()?  moreRequested,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case CatalogStarted() when started != null:
return started();case CatalogSearched() when searched != null:
return searched(_that.query);case CatalogMoreRequested() when moreRequested != null:
return moreRequested();case CatalogRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class CatalogStarted implements CatalogEvent {
  const CatalogStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent.started()';
}


}




/// @nodoc


class CatalogSearched implements CatalogEvent {
  const CatalogSearched(this.query);
  

 final  String query;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogSearchedCopyWith<CatalogSearched> get copyWith => _$CatalogSearchedCopyWithImpl<CatalogSearched>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogSearched&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CatalogEvent.searched(query: $query)';
}


}

/// @nodoc
abstract mixin class $CatalogSearchedCopyWith<$Res> implements $CatalogEventCopyWith<$Res> {
  factory $CatalogSearchedCopyWith(CatalogSearched value, $Res Function(CatalogSearched) _then) = _$CatalogSearchedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CatalogSearchedCopyWithImpl<$Res>
    implements $CatalogSearchedCopyWith<$Res> {
  _$CatalogSearchedCopyWithImpl(this._self, this._then);

  final CatalogSearched _self;
  final $Res Function(CatalogSearched) _then;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(CatalogSearched(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CatalogMoreRequested implements CatalogEvent {
  const CatalogMoreRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent.moreRequested()';
}


}




/// @nodoc


class CatalogRefreshed implements CatalogEvent {
  const CatalogRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent.refreshed()';
}


}




/// @nodoc
mixin _$CatalogState {

 String get query;
/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogStateCopyWith<CatalogState> get copyWith => _$CatalogStateCopyWithImpl<CatalogState>(this as CatalogState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogState&&(identical(other.query, _this.query) || other.query == _this.query));
}


@override
int get hashCode {
  final _this = this as CatalogState;
  return Object.hash(runtimeType,_this.query);
}

@override
String toString() {
  final _this = this as CatalogState;
  return 'CatalogState(query: ${_this.query})';
}


}

/// @nodoc
abstract mixin class $CatalogStateCopyWith<$Res>  {
  factory $CatalogStateCopyWith(CatalogState value, $Res Function(CatalogState) _then) = _$CatalogStateCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CatalogStateCopyWithImpl<$Res>
    implements $CatalogStateCopyWith<$Res> {
  _$CatalogStateCopyWithImpl(this._self, this._then);

  final CatalogState _self;
  final $Res Function(CatalogState) _then;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogState].
extension CatalogStatePatterns on CatalogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CatalogLoading value)?  loading,TResult Function( CatalogReady value)?  ready,TResult Function( CatalogFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CatalogLoading() when loading != null:
return loading(_that);case CatalogReady() when ready != null:
return ready(_that);case CatalogFailed() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CatalogLoading value)  loading,required TResult Function( CatalogReady value)  ready,required TResult Function( CatalogFailed value)  failure,}){
final _that = this;
switch (_that) {
case CatalogLoading():
return loading(_that);case CatalogReady():
return ready(_that);case CatalogFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CatalogLoading value)?  loading,TResult? Function( CatalogReady value)?  ready,TResult? Function( CatalogFailed value)?  failure,}){
final _that = this;
switch (_that) {
case CatalogLoading() when loading != null:
return loading(_that);case CatalogReady() when ready != null:
return ready(_that);case CatalogFailed() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String query)?  loading,TResult Function( List<CatalogBook> books,  int count,  String query,  bool loadingMore,  Failure? failure)?  ready,TResult Function( Failure failure,  String query)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CatalogLoading() when loading != null:
return loading(_that.query);case CatalogReady() when ready != null:
return ready(_that.books,_that.count,_that.query,_that.loadingMore,_that.failure);case CatalogFailed() when failure != null:
return failure(_that.failure,_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String query)  loading,required TResult Function( List<CatalogBook> books,  int count,  String query,  bool loadingMore,  Failure? failure)  ready,required TResult Function( Failure failure,  String query)  failure,}) {final _that = this;
switch (_that) {
case CatalogLoading():
return loading(_that.query);case CatalogReady():
return ready(_that.books,_that.count,_that.query,_that.loadingMore,_that.failure);case CatalogFailed():
return failure(_that.failure,_that.query);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String query)?  loading,TResult? Function( List<CatalogBook> books,  int count,  String query,  bool loadingMore,  Failure? failure)?  ready,TResult? Function( Failure failure,  String query)?  failure,}) {final _that = this;
switch (_that) {
case CatalogLoading() when loading != null:
return loading(_that.query);case CatalogReady() when ready != null:
return ready(_that.books,_that.count,_that.query,_that.loadingMore,_that.failure);case CatalogFailed() when failure != null:
return failure(_that.failure,_that.query);case _:
  return null;

}
}

}

/// @nodoc


class CatalogLoading implements CatalogState {
  const CatalogLoading({this.query = ''});
  

@override@JsonKey() final  String query;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogLoadingCopyWith<CatalogLoading> get copyWith => _$CatalogLoadingCopyWithImpl<CatalogLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogLoading&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CatalogState.loading(query: $query)';
}


}

/// @nodoc
abstract mixin class $CatalogLoadingCopyWith<$Res> implements $CatalogStateCopyWith<$Res> {
  factory $CatalogLoadingCopyWith(CatalogLoading value, $Res Function(CatalogLoading) _then) = _$CatalogLoadingCopyWithImpl;
@override @useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CatalogLoadingCopyWithImpl<$Res>
    implements $CatalogLoadingCopyWith<$Res> {
  _$CatalogLoadingCopyWithImpl(this._self, this._then);

  final CatalogLoading _self;
  final $Res Function(CatalogLoading) _then;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(CatalogLoading(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CatalogReady implements CatalogState {
  const CatalogReady({required  List<CatalogBook> books, required this.count, this.query = '', this.loadingMore = false, this.failure}): _books = books;
  

 final  List<CatalogBook> _books;
 List<CatalogBook> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

 final  int count;
@override@JsonKey() final  String query;
@JsonKey() final  bool loadingMore;
 final  Failure? failure;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogReadyCopyWith<CatalogReady> get copyWith => _$CatalogReadyCopyWithImpl<CatalogReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogReady&&const DeepCollectionEquality().equals(other.books, _books)&&(identical(other.count, count) || other.count == count)&&(identical(other.query, query) || other.query == query)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_books),count,query,loadingMore,failure);
}

@override
String toString() {
    return 'CatalogState.ready(books: $books, count: $count, query: $query, loadingMore: $loadingMore, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CatalogReadyCopyWith<$Res> implements $CatalogStateCopyWith<$Res> {
  factory $CatalogReadyCopyWith(CatalogReady value, $Res Function(CatalogReady) _then) = _$CatalogReadyCopyWithImpl;
@override @useResult
$Res call({
 List<CatalogBook> books, int count, String query, bool loadingMore, Failure? failure
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$CatalogReadyCopyWithImpl<$Res>
    implements $CatalogReadyCopyWith<$Res> {
  _$CatalogReadyCopyWithImpl(this._self, this._then);

  final CatalogReady _self;
  final $Res Function(CatalogReady) _then;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? books = null,Object? count = null,Object? query = null,Object? loadingMore = null,Object? failure = freezed,}) {
  return _then(CatalogReady(
books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<CatalogBook>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of CatalogState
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


class CatalogFailed implements CatalogState {
  const CatalogFailed(this.failure, {this.query = ''});
  

 final  Failure failure;
@override@JsonKey() final  String query;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFailedCopyWith<CatalogFailed> get copyWith => _$CatalogFailedCopyWithImpl<CatalogFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFailed&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure,query);
}

@override
String toString() {
    return 'CatalogState.failure(failure: $failure, query: $query)';
}


}

/// @nodoc
abstract mixin class $CatalogFailedCopyWith<$Res> implements $CatalogStateCopyWith<$Res> {
  factory $CatalogFailedCopyWith(CatalogFailed value, $Res Function(CatalogFailed) _then) = _$CatalogFailedCopyWithImpl;
@override @useResult
$Res call({
 Failure failure, String query
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CatalogFailedCopyWithImpl<$Res>
    implements $CatalogFailedCopyWith<$Res> {
  _$CatalogFailedCopyWithImpl(this._self, this._then);

  final CatalogFailed _self;
  final $Res Function(CatalogFailed) _then;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? query = null,}) {
  return _then(CatalogFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
