// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActionState<T> {

 bool get busy; Failure? get failure; T? get result; int get done;
/// Create a copy of ActionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionStateCopyWith<T, ActionState<T>> get copyWith => _$ActionStateCopyWithImpl<T, ActionState<T>>(this as ActionState<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActionState<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionState<T>&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&const DeepCollectionEquality().equals(other.result, _this.result)&&(identical(other.done, _this.done) || other.done == _this.done));
}


@override
int get hashCode {
  final _this = this as ActionState<T>;
  return Object.hash(runtimeType,_this.busy,_this.failure,const DeepCollectionEquality().hash(_this.result),_this.done);
}

@override
String toString() {
  final _this = this as ActionState<T>;
  return 'ActionState<$T>(busy: ${_this.busy}, failure: ${_this.failure}, result: ${_this.result}, done: ${_this.done})';
}


}

/// @nodoc
abstract mixin class $ActionStateCopyWith<T,$Res>  {
  factory $ActionStateCopyWith(ActionState<T> value, $Res Function(ActionState<T>) _then) = _$ActionStateCopyWithImpl;
@useResult
$Res call({
 bool busy, Failure? failure, T? result, int done
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$ActionStateCopyWithImpl<T,$Res>
    implements $ActionStateCopyWith<T, $Res> {
  _$ActionStateCopyWithImpl(this._self, this._then);

  final ActionState<T> _self;
  final $Res Function(ActionState<T>) _then;

/// Create a copy of ActionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busy = null,Object? failure = freezed,Object? result = freezed,Object? done = null,}) {
  return _then(ActionState(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as T?,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ActionState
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


/// Adds pattern-matching-related methods to [ActionState].
extension ActionStatePatterns<T> on ActionState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionState<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionState<T> value)  $default,){
final _that = this;
switch (_that) {
case _ActionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionState<T> value)?  $default,){
final _that = this;
switch (_that) {
case _ActionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool busy,  Failure? failure,  T? result,  int done)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionState() when $default != null:
return $default(_that.busy,_that.failure,_that.result,_that.done);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool busy,  Failure? failure,  T? result,  int done)  $default,) {final _that = this;
switch (_that) {
case _ActionState():
return $default(_that.busy,_that.failure,_that.result,_that.done);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool busy,  Failure? failure,  T? result,  int done)?  $default,) {final _that = this;
switch (_that) {
case _ActionState() when $default != null:
return $default(_that.busy,_that.failure,_that.result,_that.done);case _:
  return null;

}
}

}

/// @nodoc


class _ActionState<T> implements ActionState<T> {
  const _ActionState({this.busy = false, this.failure, this.result, this.done = 0});
  

@override@JsonKey() final  bool busy;
@override final  Failure? failure;
@override final  T? result;
@override@JsonKey() final  int done;

/// Create a copy of ActionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionStateCopyWith<T, _ActionState<T>> get copyWith => __$ActionStateCopyWithImpl<T, _ActionState<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionState<T>&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.failure, failure) || other.failure == failure)&&const DeepCollectionEquality().equals(other.result, result)&&(identical(other.done, done) || other.done == done));
}


@override
int get hashCode {
    return Object.hash(runtimeType,busy,failure,const DeepCollectionEquality().hash(result),done);
}

@override
String toString() {
    return 'ActionState<$T>(busy: $busy, failure: $failure, result: $result, done: $done)';
}


}

/// @nodoc
abstract mixin class _$ActionStateCopyWith<T,$Res> implements $ActionStateCopyWith<T, $Res> {
  factory _$ActionStateCopyWith(_ActionState<T> value, $Res Function(_ActionState<T>) _then) = __$ActionStateCopyWithImpl;
@override @useResult
$Res call({
 bool busy, Failure? failure, T? result, int done
});


@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$ActionStateCopyWithImpl<T,$Res>
    implements _$ActionStateCopyWith<T, $Res> {
  __$ActionStateCopyWithImpl(this._self, this._then);

  final _ActionState<T> _self;
  final $Res Function(_ActionState<T>) _then;

/// Create a copy of ActionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? failure = freezed,Object? result = freezed,Object? done = null,}) {
  return _then(_ActionState<T>(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as T?,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ActionState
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

// dart format on
