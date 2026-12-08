// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'read_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReadState<T> {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadState<$T>()';
}


}

/// @nodoc
class $ReadStateCopyWith<T,$Res>  {
$ReadStateCopyWith(ReadState<T> _, $Res Function(ReadState<T>) __);
}


/// Adds pattern-matching-related methods to [ReadState].
extension ReadStatePatterns<T> on ReadState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReadLoading<T> value)?  loading,TResult Function( ReadReady<T> value)?  ready,TResult Function( ReadFailed<T> value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReadLoading() when loading != null:
return loading(_that);case ReadReady() when ready != null:
return ready(_that);case ReadFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReadLoading<T> value)  loading,required TResult Function( ReadReady<T> value)  ready,required TResult Function( ReadFailed<T> value)  failed,}){
final _that = this;
switch (_that) {
case ReadLoading():
return loading(_that);case ReadReady():
return ready(_that);case ReadFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReadLoading<T> value)?  loading,TResult? Function( ReadReady<T> value)?  ready,TResult? Function( ReadFailed<T> value)?  failed,}){
final _that = this;
switch (_that) {
case ReadLoading() when loading != null:
return loading(_that);case ReadReady() when ready != null:
return ready(_that);case ReadFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( T value,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReadLoading() when loading != null:
return loading();case ReadReady() when ready != null:
return ready(_that.value,_that.refreshing,_that.failure);case ReadFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( T value,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case ReadLoading():
return loading();case ReadReady():
return ready(_that.value,_that.refreshing,_that.failure);case ReadFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( T value,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case ReadLoading() when loading != null:
return loading();case ReadReady() when ready != null:
return ready(_that.value,_that.refreshing,_that.failure);case ReadFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class ReadLoading<T> implements ReadState<T> {
  const ReadLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadState<$T>.loading()';
}


}




/// @nodoc


class ReadReady<T> implements ReadState<T> {
  const ReadReady(this.value, {this.refreshing = false, this.failure});
  

 final  T value;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of ReadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadReadyCopyWith<T, ReadReady<T>> get copyWith => _$ReadReadyCopyWithImpl<T, ReadReady<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadReady<T>&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(value),refreshing,failure);
}

@override
String toString() {
    return 'ReadState<$T>.ready(value: $value, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ReadReadyCopyWith<T,$Res> implements $ReadStateCopyWith<T, $Res> {
  factory $ReadReadyCopyWith(ReadReady<T> value, $Res Function(ReadReady<T>) _then) = _$ReadReadyCopyWithImpl;
@useResult
$Res call({
 T value, bool refreshing, Failure? failure
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$ReadReadyCopyWithImpl<T,$Res>
    implements $ReadReadyCopyWith<T, $Res> {
  _$ReadReadyCopyWithImpl(this._self, this._then);

  final ReadReady<T> _self;
  final $Res Function(ReadReady<T>) _then;

/// Create a copy of ReadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(ReadReady<T>(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of ReadState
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


class ReadFailed<T> implements ReadState<T> {
  const ReadFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of ReadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadFailedCopyWith<T, ReadFailed<T>> get copyWith => _$ReadFailedCopyWithImpl<T, ReadFailed<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadFailed<T>&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ReadState<$T>.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ReadFailedCopyWith<T,$Res> implements $ReadStateCopyWith<T, $Res> {
  factory $ReadFailedCopyWith(ReadFailed<T> value, $Res Function(ReadFailed<T>) _then) = _$ReadFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ReadFailedCopyWithImpl<T,$Res>
    implements $ReadFailedCopyWith<T, $Res> {
  _$ReadFailedCopyWithImpl(this._self, this._then);

  final ReadFailed<T> _self;
  final $Res Function(ReadFailed<T>) _then;

/// Create a copy of ReadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ReadFailed<T>(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ReadState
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
