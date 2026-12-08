// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'applications_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApplicationsState {

 String get query; String? get status; ReadState<ApplicationRowsPage> get read; bool get loadingMore; Failure? get moreFailure;
/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationsStateCopyWith<ApplicationsState> get copyWith => _$ApplicationsStateCopyWithImpl<ApplicationsState>(this as ApplicationsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ApplicationsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationsState&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.moreFailure, _this.moreFailure) || other.moreFailure == _this.moreFailure));
}


@override
int get hashCode {
  final _this = this as ApplicationsState;
  return Object.hash(runtimeType,_this.query,_this.status,_this.read,_this.loadingMore,_this.moreFailure);
}

@override
String toString() {
  final _this = this as ApplicationsState;
  return 'ApplicationsState(query: ${_this.query}, status: ${_this.status}, read: ${_this.read}, loadingMore: ${_this.loadingMore}, moreFailure: ${_this.moreFailure})';
}


}

/// @nodoc
abstract mixin class $ApplicationsStateCopyWith<$Res>  {
  factory $ApplicationsStateCopyWith(ApplicationsState value, $Res Function(ApplicationsState) _then) = _$ApplicationsStateCopyWithImpl;
@useResult
$Res call({
 String query, String? status, ReadState<ApplicationRowsPage> read, bool loadingMore, Failure? moreFailure
});


$ReadStateCopyWith<ApplicationRowsPage, $Res> get read;$FailureCopyWith<$Res>? get moreFailure;

}
/// @nodoc
class _$ApplicationsStateCopyWithImpl<$Res>
    implements $ApplicationsStateCopyWith<$Res> {
  _$ApplicationsStateCopyWithImpl(this._self, this._then);

  final ApplicationsState _self;
  final $Res Function(ApplicationsState) _then;

/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? status = freezed,Object? read = null,Object? loadingMore = null,Object? moreFailure = freezed,}) {
  return _then(ApplicationsState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as ReadState<ApplicationRowsPage>,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreFailure: freezed == moreFailure ? _self.moreFailure : moreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadStateCopyWith<ApplicationRowsPage, $Res> get read {
  
  return $ReadStateCopyWith<ApplicationRowsPage, $Res>(_self.read, (value) {
    return _then(_self.copyWith(read: value));
  });
}/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get moreFailure {
    if (_self.moreFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.moreFailure!, (value) {
    return _then(_self.copyWith(moreFailure: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApplicationsState].
extension ApplicationsStatePatterns on ApplicationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationsState value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationsState value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  String? status,  ReadState<ApplicationRowsPage> read,  bool loadingMore,  Failure? moreFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicationsState() when $default != null:
return $default(_that.query,_that.status,_that.read,_that.loadingMore,_that.moreFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  String? status,  ReadState<ApplicationRowsPage> read,  bool loadingMore,  Failure? moreFailure)  $default,) {final _that = this;
switch (_that) {
case _ApplicationsState():
return $default(_that.query,_that.status,_that.read,_that.loadingMore,_that.moreFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  String? status,  ReadState<ApplicationRowsPage> read,  bool loadingMore,  Failure? moreFailure)?  $default,) {final _that = this;
switch (_that) {
case _ApplicationsState() when $default != null:
return $default(_that.query,_that.status,_that.read,_that.loadingMore,_that.moreFailure);case _:
  return null;

}
}

}

/// @nodoc


class _ApplicationsState implements ApplicationsState {
  const _ApplicationsState({this.query = '', this.status, this.read = const ReadState<ApplicationRowsPage>.loading(), this.loadingMore = false, this.moreFailure});
  

@override@JsonKey() final  String query;
@override final  String? status;
@override@JsonKey() final  ReadState<ApplicationRowsPage> read;
@override@JsonKey() final  bool loadingMore;
@override final  Failure? moreFailure;

/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationsStateCopyWith<_ApplicationsState> get copyWith => __$ApplicationsStateCopyWithImpl<_ApplicationsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicationsState&&(identical(other.query, query) || other.query == query)&&(identical(other.status, status) || other.status == status)&&(identical(other.read, read) || other.read == read)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.moreFailure, moreFailure) || other.moreFailure == moreFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,status,read,loadingMore,moreFailure);
}

@override
String toString() {
    return 'ApplicationsState(query: $query, status: $status, read: $read, loadingMore: $loadingMore, moreFailure: $moreFailure)';
}


}

/// @nodoc
abstract mixin class _$ApplicationsStateCopyWith<$Res> implements $ApplicationsStateCopyWith<$Res> {
  factory _$ApplicationsStateCopyWith(_ApplicationsState value, $Res Function(_ApplicationsState) _then) = __$ApplicationsStateCopyWithImpl;
@override @useResult
$Res call({
 String query, String? status, ReadState<ApplicationRowsPage> read, bool loadingMore, Failure? moreFailure
});


@override $ReadStateCopyWith<ApplicationRowsPage, $Res> get read;@override $FailureCopyWith<$Res>? get moreFailure;

}
/// @nodoc
class __$ApplicationsStateCopyWithImpl<$Res>
    implements _$ApplicationsStateCopyWith<$Res> {
  __$ApplicationsStateCopyWithImpl(this._self, this._then);

  final _ApplicationsState _self;
  final $Res Function(_ApplicationsState) _then;

/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? status = freezed,Object? read = null,Object? loadingMore = null,Object? moreFailure = freezed,}) {
  return _then(_ApplicationsState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as ReadState<ApplicationRowsPage>,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreFailure: freezed == moreFailure ? _self.moreFailure : moreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadStateCopyWith<ApplicationRowsPage, $Res> get read {
  
  return $ReadStateCopyWith<ApplicationRowsPage, $Res>(_self.read, (value) {
    return _then(_self.copyWith(read: value));
  });
}/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get moreFailure {
    if (_self.moreFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.moreFailure!, (value) {
    return _then(_self.copyWith(moreFailure: value));
  });
}
}

// dart format on
