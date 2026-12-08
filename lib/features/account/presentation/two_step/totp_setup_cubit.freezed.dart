// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'totp_setup_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TotpSetupState {

 TotpStep get step; bool get loading; TotpSetup? get setup; Failure? get loadFailure; bool get activating;/// Why the code was refused (shown under the field).
 Failure? get codeFailure;/// Refused codes so far (the page clears the field for each).
 int get attempts;/// Ask the page to confirm the user ("confirm it's you").
 ReauthPrompt? get reauth;/// The codes to keep, once switched on (`null` when they could not be
/// read: Security shows them later).
 RecoveryCodes? get codes;
/// Create a copy of TotpSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotpSetupStateCopyWith<TotpSetupState> get copyWith => _$TotpSetupStateCopyWithImpl<TotpSetupState>(this as TotpSetupState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TotpSetupState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotpSetupState&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.setup, _this.setup) || other.setup == _this.setup)&&(identical(other.loadFailure, _this.loadFailure) || other.loadFailure == _this.loadFailure)&&(identical(other.activating, _this.activating) || other.activating == _this.activating)&&(identical(other.codeFailure, _this.codeFailure) || other.codeFailure == _this.codeFailure)&&(identical(other.attempts, _this.attempts) || other.attempts == _this.attempts)&&(identical(other.reauth, _this.reauth) || other.reauth == _this.reauth)&&(identical(other.codes, _this.codes) || other.codes == _this.codes));
}


@override
int get hashCode {
  final _this = this as TotpSetupState;
  return Object.hash(runtimeType,_this.step,_this.loading,_this.setup,_this.loadFailure,_this.activating,_this.codeFailure,_this.attempts,_this.reauth,_this.codes);
}

@override
String toString() {
  final _this = this as TotpSetupState;
  return 'TotpSetupState(step: ${_this.step}, loading: ${_this.loading}, setup: ${_this.setup}, loadFailure: ${_this.loadFailure}, activating: ${_this.activating}, codeFailure: ${_this.codeFailure}, attempts: ${_this.attempts}, reauth: ${_this.reauth}, codes: ${_this.codes})';
}


}

/// @nodoc
abstract mixin class $TotpSetupStateCopyWith<$Res>  {
  factory $TotpSetupStateCopyWith(TotpSetupState value, $Res Function(TotpSetupState) _then) = _$TotpSetupStateCopyWithImpl;
@useResult
$Res call({
 TotpStep step, bool loading, TotpSetup? setup, Failure? loadFailure, bool activating, Failure? codeFailure, int attempts, ReauthPrompt? reauth, RecoveryCodes? codes
});


$TotpSetupCopyWith<$Res>? get setup;$FailureCopyWith<$Res>? get loadFailure;$FailureCopyWith<$Res>? get codeFailure;$ReauthPromptCopyWith<$Res>? get reauth;$RecoveryCodesCopyWith<$Res>? get codes;

}
/// @nodoc
class _$TotpSetupStateCopyWithImpl<$Res>
    implements $TotpSetupStateCopyWith<$Res> {
  _$TotpSetupStateCopyWithImpl(this._self, this._then);

  final TotpSetupState _self;
  final $Res Function(TotpSetupState) _then;

/// Create a copy of TotpSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? loading = null,Object? setup = freezed,Object? loadFailure = freezed,Object? activating = null,Object? codeFailure = freezed,Object? attempts = null,Object? reauth = freezed,Object? codes = freezed,}) {
  return _then(TotpSetupState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as TotpStep,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,setup: freezed == setup ? _self.setup : setup // ignore: cast_nullable_to_non_nullable
as TotpSetup?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,activating: null == activating ? _self.activating : activating // ignore: cast_nullable_to_non_nullable
as bool,codeFailure: freezed == codeFailure ? _self.codeFailure : codeFailure // ignore: cast_nullable_to_non_nullable
as Failure?,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,reauth: freezed == reauth ? _self.reauth : reauth // ignore: cast_nullable_to_non_nullable
as ReauthPrompt?,codes: freezed == codes ? _self.codes : codes // ignore: cast_nullable_to_non_nullable
as RecoveryCodes?,
  ));
}
/// Create a copy of TotpSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotpSetupCopyWith<$Res>? get setup {
    if (_self.setup == null) {
    return null;
  }

  return $TotpSetupCopyWith<$Res>(_self.setup!, (value) {
    return _then(_self.copyWith(setup: value));
  });
}/// Create a copy of TotpSetupState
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
}/// Create a copy of TotpSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get codeFailure {
    if (_self.codeFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.codeFailure!, (value) {
    return _then(_self.copyWith(codeFailure: value));
  });
}/// Create a copy of TotpSetupState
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
}/// Create a copy of TotpSetupState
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
}
}


/// Adds pattern-matching-related methods to [TotpSetupState].
extension TotpSetupStatePatterns on TotpSetupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotpSetupState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotpSetupState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotpSetupState value)  $default,){
final _that = this;
switch (_that) {
case _TotpSetupState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotpSetupState value)?  $default,){
final _that = this;
switch (_that) {
case _TotpSetupState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TotpStep step,  bool loading,  TotpSetup? setup,  Failure? loadFailure,  bool activating,  Failure? codeFailure,  int attempts,  ReauthPrompt? reauth,  RecoveryCodes? codes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotpSetupState() when $default != null:
return $default(_that.step,_that.loading,_that.setup,_that.loadFailure,_that.activating,_that.codeFailure,_that.attempts,_that.reauth,_that.codes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TotpStep step,  bool loading,  TotpSetup? setup,  Failure? loadFailure,  bool activating,  Failure? codeFailure,  int attempts,  ReauthPrompt? reauth,  RecoveryCodes? codes)  $default,) {final _that = this;
switch (_that) {
case _TotpSetupState():
return $default(_that.step,_that.loading,_that.setup,_that.loadFailure,_that.activating,_that.codeFailure,_that.attempts,_that.reauth,_that.codes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TotpStep step,  bool loading,  TotpSetup? setup,  Failure? loadFailure,  bool activating,  Failure? codeFailure,  int attempts,  ReauthPrompt? reauth,  RecoveryCodes? codes)?  $default,) {final _that = this;
switch (_that) {
case _TotpSetupState() when $default != null:
return $default(_that.step,_that.loading,_that.setup,_that.loadFailure,_that.activating,_that.codeFailure,_that.attempts,_that.reauth,_that.codes);case _:
  return null;

}
}

}

/// @nodoc


class _TotpSetupState implements TotpSetupState {
  const _TotpSetupState({this.step = TotpStep.pair, this.loading = true, this.setup, this.loadFailure, this.activating = false, this.codeFailure, this.attempts = 0, this.reauth, this.codes});
  

@override@JsonKey() final  TotpStep step;
@override@JsonKey() final  bool loading;
@override final  TotpSetup? setup;
@override final  Failure? loadFailure;
@override@JsonKey() final  bool activating;
/// Why the code was refused (shown under the field).
@override final  Failure? codeFailure;
/// Refused codes so far (the page clears the field for each).
@override@JsonKey() final  int attempts;
/// Ask the page to confirm the user ("confirm it's you").
@override final  ReauthPrompt? reauth;
/// The codes to keep, once switched on (`null` when they could not be
/// read: Security shows them later).
@override final  RecoveryCodes? codes;

/// Create a copy of TotpSetupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotpSetupStateCopyWith<_TotpSetupState> get copyWith => __$TotpSetupStateCopyWithImpl<_TotpSetupState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotpSetupState&&(identical(other.step, step) || other.step == step)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.setup, setup) || other.setup == setup)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure)&&(identical(other.activating, activating) || other.activating == activating)&&(identical(other.codeFailure, codeFailure) || other.codeFailure == codeFailure)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.reauth, reauth) || other.reauth == reauth)&&(identical(other.codes, codes) || other.codes == codes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,loading,setup,loadFailure,activating,codeFailure,attempts,reauth,codes);
}

@override
String toString() {
    return 'TotpSetupState(step: $step, loading: $loading, setup: $setup, loadFailure: $loadFailure, activating: $activating, codeFailure: $codeFailure, attempts: $attempts, reauth: $reauth, codes: $codes)';
}


}

/// @nodoc
abstract mixin class _$TotpSetupStateCopyWith<$Res> implements $TotpSetupStateCopyWith<$Res> {
  factory _$TotpSetupStateCopyWith(_TotpSetupState value, $Res Function(_TotpSetupState) _then) = __$TotpSetupStateCopyWithImpl;
@override @useResult
$Res call({
 TotpStep step, bool loading, TotpSetup? setup, Failure? loadFailure, bool activating, Failure? codeFailure, int attempts, ReauthPrompt? reauth, RecoveryCodes? codes
});


@override $TotpSetupCopyWith<$Res>? get setup;@override $FailureCopyWith<$Res>? get loadFailure;@override $FailureCopyWith<$Res>? get codeFailure;@override $ReauthPromptCopyWith<$Res>? get reauth;@override $RecoveryCodesCopyWith<$Res>? get codes;

}
/// @nodoc
class __$TotpSetupStateCopyWithImpl<$Res>
    implements _$TotpSetupStateCopyWith<$Res> {
  __$TotpSetupStateCopyWithImpl(this._self, this._then);

  final _TotpSetupState _self;
  final $Res Function(_TotpSetupState) _then;

/// Create a copy of TotpSetupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? loading = null,Object? setup = freezed,Object? loadFailure = freezed,Object? activating = null,Object? codeFailure = freezed,Object? attempts = null,Object? reauth = freezed,Object? codes = freezed,}) {
  return _then(_TotpSetupState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as TotpStep,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,setup: freezed == setup ? _self.setup : setup // ignore: cast_nullable_to_non_nullable
as TotpSetup?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,activating: null == activating ? _self.activating : activating // ignore: cast_nullable_to_non_nullable
as bool,codeFailure: freezed == codeFailure ? _self.codeFailure : codeFailure // ignore: cast_nullable_to_non_nullable
as Failure?,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,reauth: freezed == reauth ? _self.reauth : reauth // ignore: cast_nullable_to_non_nullable
as ReauthPrompt?,codes: freezed == codes ? _self.codes : codes // ignore: cast_nullable_to_non_nullable
as RecoveryCodes?,
  ));
}

/// Create a copy of TotpSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotpSetupCopyWith<$Res>? get setup {
    if (_self.setup == null) {
    return null;
  }

  return $TotpSetupCopyWith<$Res>(_self.setup!, (value) {
    return _then(_self.copyWith(setup: value));
  });
}/// Create a copy of TotpSetupState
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
}/// Create a copy of TotpSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get codeFailure {
    if (_self.codeFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.codeFailure!, (value) {
    return _then(_self.copyWith(codeFailure: value));
  });
}/// Create a copy of TotpSetupState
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
}/// Create a copy of TotpSetupState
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
}
}

// dart format on
