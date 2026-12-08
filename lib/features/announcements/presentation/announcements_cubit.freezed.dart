// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'announcements_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnnouncementsState {

 String? get status; ReadState<AnnouncementsPage> get read; bool get loadingMore; Failure? get moreFailure;
/// Create a copy of AnnouncementsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementsStateCopyWith<AnnouncementsState> get copyWith => _$AnnouncementsStateCopyWithImpl<AnnouncementsState>(this as AnnouncementsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AnnouncementsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnnouncementsState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.moreFailure, _this.moreFailure) || other.moreFailure == _this.moreFailure));
}


@override
int get hashCode {
  final _this = this as AnnouncementsState;
  return Object.hash(runtimeType,_this.status,_this.read,_this.loadingMore,_this.moreFailure);
}

@override
String toString() {
  final _this = this as AnnouncementsState;
  return 'AnnouncementsState(status: ${_this.status}, read: ${_this.read}, loadingMore: ${_this.loadingMore}, moreFailure: ${_this.moreFailure})';
}


}

/// @nodoc
abstract mixin class $AnnouncementsStateCopyWith<$Res>  {
  factory $AnnouncementsStateCopyWith(AnnouncementsState value, $Res Function(AnnouncementsState) _then) = _$AnnouncementsStateCopyWithImpl;
@useResult
$Res call({
 String? status, ReadState<AnnouncementsPage> read, bool loadingMore, Failure? moreFailure
});


$ReadStateCopyWith<AnnouncementsPage, $Res> get read;$FailureCopyWith<$Res>? get moreFailure;

}
/// @nodoc
class _$AnnouncementsStateCopyWithImpl<$Res>
    implements $AnnouncementsStateCopyWith<$Res> {
  _$AnnouncementsStateCopyWithImpl(this._self, this._then);

  final AnnouncementsState _self;
  final $Res Function(AnnouncementsState) _then;

/// Create a copy of AnnouncementsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? read = null,Object? loadingMore = null,Object? moreFailure = freezed,}) {
  return _then(AnnouncementsState(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as ReadState<AnnouncementsPage>,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreFailure: freezed == moreFailure ? _self.moreFailure : moreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of AnnouncementsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadStateCopyWith<AnnouncementsPage, $Res> get read {
  
  return $ReadStateCopyWith<AnnouncementsPage, $Res>(_self.read, (value) {
    return _then(_self.copyWith(read: value));
  });
}/// Create a copy of AnnouncementsState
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


/// Adds pattern-matching-related methods to [AnnouncementsState].
extension AnnouncementsStatePatterns on AnnouncementsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnnouncementsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnnouncementsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnnouncementsState value)  $default,){
final _that = this;
switch (_that) {
case _AnnouncementsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnnouncementsState value)?  $default,){
final _that = this;
switch (_that) {
case _AnnouncementsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? status,  ReadState<AnnouncementsPage> read,  bool loadingMore,  Failure? moreFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnnouncementsState() when $default != null:
return $default(_that.status,_that.read,_that.loadingMore,_that.moreFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? status,  ReadState<AnnouncementsPage> read,  bool loadingMore,  Failure? moreFailure)  $default,) {final _that = this;
switch (_that) {
case _AnnouncementsState():
return $default(_that.status,_that.read,_that.loadingMore,_that.moreFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? status,  ReadState<AnnouncementsPage> read,  bool loadingMore,  Failure? moreFailure)?  $default,) {final _that = this;
switch (_that) {
case _AnnouncementsState() when $default != null:
return $default(_that.status,_that.read,_that.loadingMore,_that.moreFailure);case _:
  return null;

}
}

}

/// @nodoc


class _AnnouncementsState implements AnnouncementsState {
  const _AnnouncementsState({this.status, this.read = const ReadState<AnnouncementsPage>.loading(), this.loadingMore = false, this.moreFailure});
  

@override final  String? status;
@override@JsonKey() final  ReadState<AnnouncementsPage> read;
@override@JsonKey() final  bool loadingMore;
@override final  Failure? moreFailure;

/// Create a copy of AnnouncementsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementsStateCopyWith<_AnnouncementsState> get copyWith => __$AnnouncementsStateCopyWithImpl<_AnnouncementsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnnouncementsState&&(identical(other.status, status) || other.status == status)&&(identical(other.read, read) || other.read == read)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.moreFailure, moreFailure) || other.moreFailure == moreFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,read,loadingMore,moreFailure);
}

@override
String toString() {
    return 'AnnouncementsState(status: $status, read: $read, loadingMore: $loadingMore, moreFailure: $moreFailure)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementsStateCopyWith<$Res> implements $AnnouncementsStateCopyWith<$Res> {
  factory _$AnnouncementsStateCopyWith(_AnnouncementsState value, $Res Function(_AnnouncementsState) _then) = __$AnnouncementsStateCopyWithImpl;
@override @useResult
$Res call({
 String? status, ReadState<AnnouncementsPage> read, bool loadingMore, Failure? moreFailure
});


@override $ReadStateCopyWith<AnnouncementsPage, $Res> get read;@override $FailureCopyWith<$Res>? get moreFailure;

}
/// @nodoc
class __$AnnouncementsStateCopyWithImpl<$Res>
    implements _$AnnouncementsStateCopyWith<$Res> {
  __$AnnouncementsStateCopyWithImpl(this._self, this._then);

  final _AnnouncementsState _self;
  final $Res Function(_AnnouncementsState) _then;

/// Create a copy of AnnouncementsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? read = null,Object? loadingMore = null,Object? moreFailure = freezed,}) {
  return _then(_AnnouncementsState(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as ReadState<AnnouncementsPage>,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreFailure: freezed == moreFailure ? _self.moreFailure : moreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of AnnouncementsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadStateCopyWith<AnnouncementsPage, $Res> get read {
  
  return $ReadStateCopyWith<AnnouncementsPage, $Res>(_self.read, (value) {
    return _then(_self.copyWith(read: value));
  });
}/// Create a copy of AnnouncementsState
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
