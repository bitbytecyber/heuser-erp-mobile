// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'draft_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DraftFormState<D,R> {

 D get draft; bool get checked; bool get sending; Failure? get failure; R? get done;
/// Create a copy of DraftFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DraftFormStateCopyWith<D, R, DraftFormState<D, R>> get copyWith => _$DraftFormStateCopyWithImpl<D, R, DraftFormState<D, R>>(this as DraftFormState<D, R>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DraftFormState<D, R>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftFormState<D, R>&&const DeepCollectionEquality().equals(other.draft, _this.draft)&&(identical(other.checked, _this.checked) || other.checked == _this.checked)&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&const DeepCollectionEquality().equals(other.done, _this.done));
}


@override
int get hashCode {
  final _this = this as DraftFormState<D, R>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.draft),_this.checked,_this.sending,_this.failure,const DeepCollectionEquality().hash(_this.done));
}

@override
String toString() {
  final _this = this as DraftFormState<D, R>;
  return 'DraftFormState<$D, $R>(draft: ${_this.draft}, checked: ${_this.checked}, sending: ${_this.sending}, failure: ${_this.failure}, done: ${_this.done})';
}


}

/// @nodoc
abstract mixin class $DraftFormStateCopyWith<D,R,$Res>  {
  factory $DraftFormStateCopyWith(DraftFormState<D, R> value, $Res Function(DraftFormState<D, R>) _then) = _$DraftFormStateCopyWithImpl;
@useResult
$Res call({
 D draft, bool checked, bool sending, Failure? failure, R? done
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$DraftFormStateCopyWithImpl<D,R,$Res>
    implements $DraftFormStateCopyWith<D, R, $Res> {
  _$DraftFormStateCopyWithImpl(this._self, this._then);

  final DraftFormState<D, R> _self;
  final $Res Function(DraftFormState<D, R>) _then;

/// Create a copy of DraftFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = freezed,Object? checked = null,Object? sending = null,Object? failure = freezed,Object? done = freezed,}) {
  return _then(DraftFormState(
draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as D,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as R?,
  ));
}
/// Create a copy of DraftFormState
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


/// Adds pattern-matching-related methods to [DraftFormState].
extension DraftFormStatePatterns<D,R> on DraftFormState<D, R> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DraftFormState<D, R> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DraftFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DraftFormState<D, R> value)  $default,){
final _that = this;
switch (_that) {
case _DraftFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DraftFormState<D, R> value)?  $default,){
final _that = this;
switch (_that) {
case _DraftFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( D draft,  bool checked,  bool sending,  Failure? failure,  R? done)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DraftFormState() when $default != null:
return $default(_that.draft,_that.checked,_that.sending,_that.failure,_that.done);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( D draft,  bool checked,  bool sending,  Failure? failure,  R? done)  $default,) {final _that = this;
switch (_that) {
case _DraftFormState():
return $default(_that.draft,_that.checked,_that.sending,_that.failure,_that.done);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( D draft,  bool checked,  bool sending,  Failure? failure,  R? done)?  $default,) {final _that = this;
switch (_that) {
case _DraftFormState() when $default != null:
return $default(_that.draft,_that.checked,_that.sending,_that.failure,_that.done);case _:
  return null;

}
}

}

/// @nodoc


class _DraftFormState<D,R> implements DraftFormState<D, R> {
  const _DraftFormState({required this.draft, this.checked = false, this.sending = false, this.failure, this.done});
  

@override final  D draft;
@override@JsonKey() final  bool checked;
@override@JsonKey() final  bool sending;
@override final  Failure? failure;
@override final  R? done;

/// Create a copy of DraftFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DraftFormStateCopyWith<D, R, _DraftFormState<D, R>> get copyWith => __$DraftFormStateCopyWithImpl<D, R, _DraftFormState<D, R>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DraftFormState<D, R>&&const DeepCollectionEquality().equals(other.draft, draft)&&(identical(other.checked, checked) || other.checked == checked)&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.failure, failure) || other.failure == failure)&&const DeepCollectionEquality().equals(other.done, done));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(draft),checked,sending,failure,const DeepCollectionEquality().hash(done));
}

@override
String toString() {
    return 'DraftFormState<$D, $R>(draft: $draft, checked: $checked, sending: $sending, failure: $failure, done: $done)';
}


}

/// @nodoc
abstract mixin class _$DraftFormStateCopyWith<D,R,$Res> implements $DraftFormStateCopyWith<D, R, $Res> {
  factory _$DraftFormStateCopyWith(_DraftFormState<D, R> value, $Res Function(_DraftFormState<D, R>) _then) = __$DraftFormStateCopyWithImpl;
@override @useResult
$Res call({
 D draft, bool checked, bool sending, Failure? failure, R? done
});


@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$DraftFormStateCopyWithImpl<D,R,$Res>
    implements _$DraftFormStateCopyWith<D, R, $Res> {
  __$DraftFormStateCopyWithImpl(this._self, this._then);

  final _DraftFormState<D, R> _self;
  final $Res Function(_DraftFormState<D, R>) _then;

/// Create a copy of DraftFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = freezed,Object? checked = null,Object? sending = null,Object? failure = freezed,Object? done = freezed,}) {
  return _then(_DraftFormState<D, R>(
draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as D,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as R?,
  ));
}

/// Create a copy of DraftFormState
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
