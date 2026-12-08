// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'decide_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DecideState {

 String get note; bool get checked;/// The answer last tried (`approve` or not), so a note required for
/// that answer alone (holding an offer) is asked for after it.
 bool get tried; bool get sending; Failure? get failure; String? get short;/// The decision the server took (`approve`), once it did.
 bool? get done;
/// Create a copy of DecideState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecideStateCopyWith<DecideState> get copyWith => _$DecideStateCopyWithImpl<DecideState>(this as DecideState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DecideState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DecideState&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.checked, _this.checked) || other.checked == _this.checked)&&(identical(other.tried, _this.tried) || other.tried == _this.tried)&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.short, _this.short) || other.short == _this.short)&&(identical(other.done, _this.done) || other.done == _this.done));
}


@override
int get hashCode {
  final _this = this as DecideState;
  return Object.hash(runtimeType,_this.note,_this.checked,_this.tried,_this.sending,_this.failure,_this.short,_this.done);
}

@override
String toString() {
  final _this = this as DecideState;
  return 'DecideState(note: ${_this.note}, checked: ${_this.checked}, tried: ${_this.tried}, sending: ${_this.sending}, failure: ${_this.failure}, short: ${_this.short}, done: ${_this.done})';
}


}

/// @nodoc
abstract mixin class $DecideStateCopyWith<$Res>  {
  factory $DecideStateCopyWith(DecideState value, $Res Function(DecideState) _then) = _$DecideStateCopyWithImpl;
@useResult
$Res call({
 String note, bool checked, bool tried, bool sending, Failure? failure, String? short, bool? done
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$DecideStateCopyWithImpl<$Res>
    implements $DecideStateCopyWith<$Res> {
  _$DecideStateCopyWithImpl(this._self, this._then);

  final DecideState _self;
  final $Res Function(DecideState) _then;

/// Create a copy of DecideState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? note = null,Object? checked = null,Object? tried = null,Object? sending = null,Object? failure = freezed,Object? short = freezed,Object? done = freezed,}) {
  return _then(DecideState(
note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,tried: null == tried ? _self.tried : tried // ignore: cast_nullable_to_non_nullable
as bool,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,short: freezed == short ? _self.short : short // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of DecideState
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


/// Adds pattern-matching-related methods to [DecideState].
extension DecideStatePatterns on DecideState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DecideState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DecideState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DecideState value)  $default,){
final _that = this;
switch (_that) {
case _DecideState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DecideState value)?  $default,){
final _that = this;
switch (_that) {
case _DecideState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String note,  bool checked,  bool tried,  bool sending,  Failure? failure,  String? short,  bool? done)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DecideState() when $default != null:
return $default(_that.note,_that.checked,_that.tried,_that.sending,_that.failure,_that.short,_that.done);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String note,  bool checked,  bool tried,  bool sending,  Failure? failure,  String? short,  bool? done)  $default,) {final _that = this;
switch (_that) {
case _DecideState():
return $default(_that.note,_that.checked,_that.tried,_that.sending,_that.failure,_that.short,_that.done);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String note,  bool checked,  bool tried,  bool sending,  Failure? failure,  String? short,  bool? done)?  $default,) {final _that = this;
switch (_that) {
case _DecideState() when $default != null:
return $default(_that.note,_that.checked,_that.tried,_that.sending,_that.failure,_that.short,_that.done);case _:
  return null;

}
}

}

/// @nodoc


class _DecideState implements DecideState {
  const _DecideState({this.note = '', this.checked = false, this.tried = true, this.sending = false, this.failure, this.short, this.done});
  

@override@JsonKey() final  String note;
@override@JsonKey() final  bool checked;
/// The answer last tried (`approve` or not), so a note required for
/// that answer alone (holding an offer) is asked for after it.
@override@JsonKey() final  bool tried;
@override@JsonKey() final  bool sending;
@override final  Failure? failure;
@override final  String? short;
/// The decision the server took (`approve`), once it did.
@override final  bool? done;

/// Create a copy of DecideState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DecideStateCopyWith<_DecideState> get copyWith => __$DecideStateCopyWithImpl<_DecideState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DecideState&&(identical(other.note, note) || other.note == note)&&(identical(other.checked, checked) || other.checked == checked)&&(identical(other.tried, tried) || other.tried == tried)&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.short, short) || other.short == short)&&(identical(other.done, done) || other.done == done));
}


@override
int get hashCode {
    return Object.hash(runtimeType,note,checked,tried,sending,failure,short,done);
}

@override
String toString() {
    return 'DecideState(note: $note, checked: $checked, tried: $tried, sending: $sending, failure: $failure, short: $short, done: $done)';
}


}

/// @nodoc
abstract mixin class _$DecideStateCopyWith<$Res> implements $DecideStateCopyWith<$Res> {
  factory _$DecideStateCopyWith(_DecideState value, $Res Function(_DecideState) _then) = __$DecideStateCopyWithImpl;
@override @useResult
$Res call({
 String note, bool checked, bool tried, bool sending, Failure? failure, String? short, bool? done
});


@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$DecideStateCopyWithImpl<$Res>
    implements _$DecideStateCopyWith<$Res> {
  __$DecideStateCopyWithImpl(this._self, this._then);

  final _DecideState _self;
  final $Res Function(_DecideState) _then;

/// Create a copy of DecideState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? note = null,Object? checked = null,Object? tried = null,Object? sending = null,Object? failure = freezed,Object? short = freezed,Object? done = freezed,}) {
  return _then(_DecideState(
note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,tried: null == tried ? _self.tried : tried // ignore: cast_nullable_to_non_nullable
as bool,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,short: freezed == short ? _self.short : short // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of DecideState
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
