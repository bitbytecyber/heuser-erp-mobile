// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChangeFormState {

 ChangeDraft get draft; bool get sending;/// Send was pressed before the form had what it needs.
 bool get incomplete;/// The server's refusal (`detail`, shown verbatim) or another failure.
 Failure? get failure;/// The request as created; the page closes with it.
 ChangeRequestRow? get sent;
/// Create a copy of ChangeFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeFormStateCopyWith<ChangeFormState> get copyWith => _$ChangeFormStateCopyWithImpl<ChangeFormState>(this as ChangeFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChangeFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeFormState&&(identical(other.draft, _this.draft) || other.draft == _this.draft)&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&(identical(other.incomplete, _this.incomplete) || other.incomplete == _this.incomplete)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.sent, _this.sent) || other.sent == _this.sent));
}


@override
int get hashCode {
  final _this = this as ChangeFormState;
  return Object.hash(runtimeType,_this.draft,_this.sending,_this.incomplete,_this.failure,_this.sent);
}

@override
String toString() {
  final _this = this as ChangeFormState;
  return 'ChangeFormState(draft: ${_this.draft}, sending: ${_this.sending}, incomplete: ${_this.incomplete}, failure: ${_this.failure}, sent: ${_this.sent})';
}


}

/// @nodoc
abstract mixin class $ChangeFormStateCopyWith<$Res>  {
  factory $ChangeFormStateCopyWith(ChangeFormState value, $Res Function(ChangeFormState) _then) = _$ChangeFormStateCopyWithImpl;
@useResult
$Res call({
 ChangeDraft draft, bool sending, bool incomplete, Failure? failure, ChangeRequestRow? sent
});


$ChangeDraftCopyWith<$Res> get draft;$FailureCopyWith<$Res>? get failure;$ChangeRequestRowCopyWith<$Res>? get sent;

}
/// @nodoc
class _$ChangeFormStateCopyWithImpl<$Res>
    implements $ChangeFormStateCopyWith<$Res> {
  _$ChangeFormStateCopyWithImpl(this._self, this._then);

  final ChangeFormState _self;
  final $Res Function(ChangeFormState) _then;

/// Create a copy of ChangeFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? sending = null,Object? incomplete = null,Object? failure = freezed,Object? sent = freezed,}) {
  return _then(ChangeFormState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as ChangeDraft,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,incomplete: null == incomplete ? _self.incomplete : incomplete // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as ChangeRequestRow?,
  ));
}
/// Create a copy of ChangeFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeDraftCopyWith<$Res> get draft {
  
  return $ChangeDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of ChangeFormState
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
}/// Create a copy of ChangeFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeRequestRowCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $ChangeRequestRowCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChangeFormState].
extension ChangeFormStatePatterns on ChangeFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeFormState value)  $default,){
final _that = this;
switch (_that) {
case _ChangeFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeFormState value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChangeDraft draft,  bool sending,  bool incomplete,  Failure? failure,  ChangeRequestRow? sent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeFormState() when $default != null:
return $default(_that.draft,_that.sending,_that.incomplete,_that.failure,_that.sent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChangeDraft draft,  bool sending,  bool incomplete,  Failure? failure,  ChangeRequestRow? sent)  $default,) {final _that = this;
switch (_that) {
case _ChangeFormState():
return $default(_that.draft,_that.sending,_that.incomplete,_that.failure,_that.sent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChangeDraft draft,  bool sending,  bool incomplete,  Failure? failure,  ChangeRequestRow? sent)?  $default,) {final _that = this;
switch (_that) {
case _ChangeFormState() when $default != null:
return $default(_that.draft,_that.sending,_that.incomplete,_that.failure,_that.sent);case _:
  return null;

}
}

}

/// @nodoc


class _ChangeFormState implements ChangeFormState {
  const _ChangeFormState({this.draft = const ChangeDraft(), this.sending = false, this.incomplete = false, this.failure, this.sent});
  

@override@JsonKey() final  ChangeDraft draft;
@override@JsonKey() final  bool sending;
/// Send was pressed before the form had what it needs.
@override@JsonKey() final  bool incomplete;
/// The server's refusal (`detail`, shown verbatim) or another failure.
@override final  Failure? failure;
/// The request as created; the page closes with it.
@override final  ChangeRequestRow? sent;

/// Create a copy of ChangeFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeFormStateCopyWith<_ChangeFormState> get copyWith => __$ChangeFormStateCopyWithImpl<_ChangeFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeFormState&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.incomplete, incomplete) || other.incomplete == incomplete)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.sent, sent) || other.sent == sent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft,sending,incomplete,failure,sent);
}

@override
String toString() {
    return 'ChangeFormState(draft: $draft, sending: $sending, incomplete: $incomplete, failure: $failure, sent: $sent)';
}


}

/// @nodoc
abstract mixin class _$ChangeFormStateCopyWith<$Res> implements $ChangeFormStateCopyWith<$Res> {
  factory _$ChangeFormStateCopyWith(_ChangeFormState value, $Res Function(_ChangeFormState) _then) = __$ChangeFormStateCopyWithImpl;
@override @useResult
$Res call({
 ChangeDraft draft, bool sending, bool incomplete, Failure? failure, ChangeRequestRow? sent
});


@override $ChangeDraftCopyWith<$Res> get draft;@override $FailureCopyWith<$Res>? get failure;@override $ChangeRequestRowCopyWith<$Res>? get sent;

}
/// @nodoc
class __$ChangeFormStateCopyWithImpl<$Res>
    implements _$ChangeFormStateCopyWith<$Res> {
  __$ChangeFormStateCopyWithImpl(this._self, this._then);

  final _ChangeFormState _self;
  final $Res Function(_ChangeFormState) _then;

/// Create a copy of ChangeFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? sending = null,Object? incomplete = null,Object? failure = freezed,Object? sent = freezed,}) {
  return _then(_ChangeFormState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as ChangeDraft,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,incomplete: null == incomplete ? _self.incomplete : incomplete // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as ChangeRequestRow?,
  ));
}

/// Create a copy of ChangeFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeDraftCopyWith<$Res> get draft {
  
  return $ChangeDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of ChangeFormState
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
}/// Create a copy of ChangeFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeRequestRowCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $ChangeRequestRowCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}

// dart format on
