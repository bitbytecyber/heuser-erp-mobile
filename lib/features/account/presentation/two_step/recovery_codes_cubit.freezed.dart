// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recovery_codes_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecoveryCodesState {

 bool get loading; RecoveryCodes? get codes;/// The read failed (a `404` means there are none yet).
 Failure? get loadFailure; bool get regenerating;/// Ask the page to confirm the user.
 ReauthPrompt? get reauth;/// The last regeneration failed; once per [noticeSeq].
 Failure? get actionFailure;/// Bumped after every regeneration (success or failure).
 int get noticeSeq;
/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecoveryCodesStateCopyWith<RecoveryCodesState> get copyWith => _$RecoveryCodesStateCopyWithImpl<RecoveryCodesState>(this as RecoveryCodesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecoveryCodesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecoveryCodesState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.codes, _this.codes) || other.codes == _this.codes)&&(identical(other.loadFailure, _this.loadFailure) || other.loadFailure == _this.loadFailure)&&(identical(other.regenerating, _this.regenerating) || other.regenerating == _this.regenerating)&&(identical(other.reauth, _this.reauth) || other.reauth == _this.reauth)&&(identical(other.actionFailure, _this.actionFailure) || other.actionFailure == _this.actionFailure)&&(identical(other.noticeSeq, _this.noticeSeq) || other.noticeSeq == _this.noticeSeq));
}


@override
int get hashCode {
  final _this = this as RecoveryCodesState;
  return Object.hash(runtimeType,_this.loading,_this.codes,_this.loadFailure,_this.regenerating,_this.reauth,_this.actionFailure,_this.noticeSeq);
}

@override
String toString() {
  final _this = this as RecoveryCodesState;
  return 'RecoveryCodesState(loading: ${_this.loading}, codes: ${_this.codes}, loadFailure: ${_this.loadFailure}, regenerating: ${_this.regenerating}, reauth: ${_this.reauth}, actionFailure: ${_this.actionFailure}, noticeSeq: ${_this.noticeSeq})';
}


}

/// @nodoc
abstract mixin class $RecoveryCodesStateCopyWith<$Res>  {
  factory $RecoveryCodesStateCopyWith(RecoveryCodesState value, $Res Function(RecoveryCodesState) _then) = _$RecoveryCodesStateCopyWithImpl;
@useResult
$Res call({
 bool loading, RecoveryCodes? codes, Failure? loadFailure, bool regenerating, ReauthPrompt? reauth, Failure? actionFailure, int noticeSeq
});


$RecoveryCodesCopyWith<$Res>? get codes;$FailureCopyWith<$Res>? get loadFailure;$ReauthPromptCopyWith<$Res>? get reauth;$FailureCopyWith<$Res>? get actionFailure;

}
/// @nodoc
class _$RecoveryCodesStateCopyWithImpl<$Res>
    implements $RecoveryCodesStateCopyWith<$Res> {
  _$RecoveryCodesStateCopyWithImpl(this._self, this._then);

  final RecoveryCodesState _self;
  final $Res Function(RecoveryCodesState) _then;

/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? codes = freezed,Object? loadFailure = freezed,Object? regenerating = null,Object? reauth = freezed,Object? actionFailure = freezed,Object? noticeSeq = null,}) {
  return _then(RecoveryCodesState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,codes: freezed == codes ? _self.codes : codes // ignore: cast_nullable_to_non_nullable
as RecoveryCodes?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,regenerating: null == regenerating ? _self.regenerating : regenerating // ignore: cast_nullable_to_non_nullable
as bool,reauth: freezed == reauth ? _self.reauth : reauth // ignore: cast_nullable_to_non_nullable
as ReauthPrompt?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,noticeSeq: null == noticeSeq ? _self.noticeSeq : noticeSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecoveryCodesCopyWith<$Res>? get codes {
    if (_self.codes == null) {
    return null;
  }

  return $RecoveryCodesCopyWith<$Res>(_self.codes!, (value) {
    return _then(_self.copyWith(codes: value));
  });
}/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReauthPromptCopyWith<$Res>? get reauth {
    if (_self.reauth == null) {
    return null;
  }

  return $ReauthPromptCopyWith<$Res>(_self.reauth!, (value) {
    return _then(_self.copyWith(reauth: value));
  });
}/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get actionFailure {
    if (_self.actionFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.actionFailure!, (value) {
    return _then(_self.copyWith(actionFailure: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecoveryCodesState].
extension RecoveryCodesStatePatterns on RecoveryCodesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecoveryCodesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecoveryCodesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecoveryCodesState value)  $default,){
final _that = this;
switch (_that) {
case _RecoveryCodesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecoveryCodesState value)?  $default,){
final _that = this;
switch (_that) {
case _RecoveryCodesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  RecoveryCodes? codes,  Failure? loadFailure,  bool regenerating,  ReauthPrompt? reauth,  Failure? actionFailure,  int noticeSeq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecoveryCodesState() when $default != null:
return $default(_that.loading,_that.codes,_that.loadFailure,_that.regenerating,_that.reauth,_that.actionFailure,_that.noticeSeq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  RecoveryCodes? codes,  Failure? loadFailure,  bool regenerating,  ReauthPrompt? reauth,  Failure? actionFailure,  int noticeSeq)  $default,) {final _that = this;
switch (_that) {
case _RecoveryCodesState():
return $default(_that.loading,_that.codes,_that.loadFailure,_that.regenerating,_that.reauth,_that.actionFailure,_that.noticeSeq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  RecoveryCodes? codes,  Failure? loadFailure,  bool regenerating,  ReauthPrompt? reauth,  Failure? actionFailure,  int noticeSeq)?  $default,) {final _that = this;
switch (_that) {
case _RecoveryCodesState() when $default != null:
return $default(_that.loading,_that.codes,_that.loadFailure,_that.regenerating,_that.reauth,_that.actionFailure,_that.noticeSeq);case _:
  return null;

}
}

}

/// @nodoc


class _RecoveryCodesState implements RecoveryCodesState {
  const _RecoveryCodesState({this.loading = true, this.codes, this.loadFailure, this.regenerating = false, this.reauth, this.actionFailure, this.noticeSeq = 0});
  

@override@JsonKey() final  bool loading;
@override final  RecoveryCodes? codes;
/// The read failed (a `404` means there are none yet).
@override final  Failure? loadFailure;
@override@JsonKey() final  bool regenerating;
/// Ask the page to confirm the user.
@override final  ReauthPrompt? reauth;
/// The last regeneration failed; once per [noticeSeq].
@override final  Failure? actionFailure;
/// Bumped after every regeneration (success or failure).
@override@JsonKey() final  int noticeSeq;

/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecoveryCodesStateCopyWith<_RecoveryCodesState> get copyWith => __$RecoveryCodesStateCopyWithImpl<_RecoveryCodesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecoveryCodesState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.codes, codes) || other.codes == codes)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure)&&(identical(other.regenerating, regenerating) || other.regenerating == regenerating)&&(identical(other.reauth, reauth) || other.reauth == reauth)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.noticeSeq, noticeSeq) || other.noticeSeq == noticeSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,codes,loadFailure,regenerating,reauth,actionFailure,noticeSeq);
}

@override
String toString() {
    return 'RecoveryCodesState(loading: $loading, codes: $codes, loadFailure: $loadFailure, regenerating: $regenerating, reauth: $reauth, actionFailure: $actionFailure, noticeSeq: $noticeSeq)';
}


}

/// @nodoc
abstract mixin class _$RecoveryCodesStateCopyWith<$Res> implements $RecoveryCodesStateCopyWith<$Res> {
  factory _$RecoveryCodesStateCopyWith(_RecoveryCodesState value, $Res Function(_RecoveryCodesState) _then) = __$RecoveryCodesStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, RecoveryCodes? codes, Failure? loadFailure, bool regenerating, ReauthPrompt? reauth, Failure? actionFailure, int noticeSeq
});


@override $RecoveryCodesCopyWith<$Res>? get codes;@override $FailureCopyWith<$Res>? get loadFailure;@override $ReauthPromptCopyWith<$Res>? get reauth;@override $FailureCopyWith<$Res>? get actionFailure;

}
/// @nodoc
class __$RecoveryCodesStateCopyWithImpl<$Res>
    implements _$RecoveryCodesStateCopyWith<$Res> {
  __$RecoveryCodesStateCopyWithImpl(this._self, this._then);

  final _RecoveryCodesState _self;
  final $Res Function(_RecoveryCodesState) _then;

/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? codes = freezed,Object? loadFailure = freezed,Object? regenerating = null,Object? reauth = freezed,Object? actionFailure = freezed,Object? noticeSeq = null,}) {
  return _then(_RecoveryCodesState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,codes: freezed == codes ? _self.codes : codes // ignore: cast_nullable_to_non_nullable
as RecoveryCodes?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,regenerating: null == regenerating ? _self.regenerating : regenerating // ignore: cast_nullable_to_non_nullable
as bool,reauth: freezed == reauth ? _self.reauth : reauth // ignore: cast_nullable_to_non_nullable
as ReauthPrompt?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,noticeSeq: null == noticeSeq ? _self.noticeSeq : noticeSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecoveryCodesCopyWith<$Res>? get codes {
    if (_self.codes == null) {
    return null;
  }

  return $RecoveryCodesCopyWith<$Res>(_self.codes!, (value) {
    return _then(_self.copyWith(codes: value));
  });
}/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReauthPromptCopyWith<$Res>? get reauth {
    if (_self.reauth == null) {
    return null;
  }

  return $ReauthPromptCopyWith<$Res>(_self.reauth!, (value) {
    return _then(_self.copyWith(reauth: value));
  });
}/// Create a copy of RecoveryCodesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get actionFailure {
    if (_self.actionFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.actionFailure!, (value) {
    return _then(_self.copyWith(actionFailure: value));
  });
}
}

// dart format on
