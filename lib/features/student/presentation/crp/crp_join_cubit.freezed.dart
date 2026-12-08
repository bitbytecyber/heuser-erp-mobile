// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crp_join_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrpJoinState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpJoinState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CrpJoinState()';
}


}

/// @nodoc
class $CrpJoinStateCopyWith<$Res>  {
$CrpJoinStateCopyWith(CrpJoinState _, $Res Function(CrpJoinState) __);
}


/// Adds pattern-matching-related methods to [CrpJoinState].
extension CrpJoinStatePatterns on CrpJoinState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CrpJoinChecking value)?  checking,TResult Function( CrpJoinChecked value)?  checked,TResult Function( CrpJoinCheckFailed value)?  checkFailed,TResult Function( CrpJoinJoined value)?  joined,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CrpJoinChecking() when checking != null:
return checking(_that);case CrpJoinChecked() when checked != null:
return checked(_that);case CrpJoinCheckFailed() when checkFailed != null:
return checkFailed(_that);case CrpJoinJoined() when joined != null:
return joined(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CrpJoinChecking value)  checking,required TResult Function( CrpJoinChecked value)  checked,required TResult Function( CrpJoinCheckFailed value)  checkFailed,required TResult Function( CrpJoinJoined value)  joined,}){
final _that = this;
switch (_that) {
case CrpJoinChecking():
return checking(_that);case CrpJoinChecked():
return checked(_that);case CrpJoinCheckFailed():
return checkFailed(_that);case CrpJoinJoined():
return joined(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CrpJoinChecking value)?  checking,TResult? Function( CrpJoinChecked value)?  checked,TResult? Function( CrpJoinCheckFailed value)?  checkFailed,TResult? Function( CrpJoinJoined value)?  joined,}){
final _that = this;
switch (_that) {
case CrpJoinChecking() when checking != null:
return checking(_that);case CrpJoinChecked() when checked != null:
return checked(_that);case CrpJoinCheckFailed() when checkFailed != null:
return checkFailed(_that);case CrpJoinJoined() when joined != null:
return joined(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  checking,TResult Function( CrpCheck check,  bool joining,  Failure? failure)?  checked,TResult Function( Failure failure)?  checkFailed,TResult Function( CrpPlace place)?  joined,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CrpJoinChecking() when checking != null:
return checking();case CrpJoinChecked() when checked != null:
return checked(_that.check,_that.joining,_that.failure);case CrpJoinCheckFailed() when checkFailed != null:
return checkFailed(_that.failure);case CrpJoinJoined() when joined != null:
return joined(_that.place);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  checking,required TResult Function( CrpCheck check,  bool joining,  Failure? failure)  checked,required TResult Function( Failure failure)  checkFailed,required TResult Function( CrpPlace place)  joined,}) {final _that = this;
switch (_that) {
case CrpJoinChecking():
return checking();case CrpJoinChecked():
return checked(_that.check,_that.joining,_that.failure);case CrpJoinCheckFailed():
return checkFailed(_that.failure);case CrpJoinJoined():
return joined(_that.place);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  checking,TResult? Function( CrpCheck check,  bool joining,  Failure? failure)?  checked,TResult? Function( Failure failure)?  checkFailed,TResult? Function( CrpPlace place)?  joined,}) {final _that = this;
switch (_that) {
case CrpJoinChecking() when checking != null:
return checking();case CrpJoinChecked() when checked != null:
return checked(_that.check,_that.joining,_that.failure);case CrpJoinCheckFailed() when checkFailed != null:
return checkFailed(_that.failure);case CrpJoinJoined() when joined != null:
return joined(_that.place);case _:
  return null;

}
}

}

/// @nodoc


class CrpJoinChecking implements CrpJoinState {
  const CrpJoinChecking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpJoinChecking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CrpJoinState.checking()';
}


}




/// @nodoc


class CrpJoinChecked implements CrpJoinState {
  const CrpJoinChecked(this.check, {this.joining = false, this.failure});
  

 final  CrpCheck check;
@JsonKey() final  bool joining;
 final  Failure? failure;

/// Create a copy of CrpJoinState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpJoinCheckedCopyWith<CrpJoinChecked> get copyWith => _$CrpJoinCheckedCopyWithImpl<CrpJoinChecked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpJoinChecked&&(identical(other.check, check) || other.check == check)&&(identical(other.joining, joining) || other.joining == joining)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,check,joining,failure);
}

@override
String toString() {
    return 'CrpJoinState.checked(check: $check, joining: $joining, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CrpJoinCheckedCopyWith<$Res> implements $CrpJoinStateCopyWith<$Res> {
  factory $CrpJoinCheckedCopyWith(CrpJoinChecked value, $Res Function(CrpJoinChecked) _then) = _$CrpJoinCheckedCopyWithImpl;
@useResult
$Res call({
 CrpCheck check, bool joining, Failure? failure
});


$CrpCheckCopyWith<$Res> get check;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$CrpJoinCheckedCopyWithImpl<$Res>
    implements $CrpJoinCheckedCopyWith<$Res> {
  _$CrpJoinCheckedCopyWithImpl(this._self, this._then);

  final CrpJoinChecked _self;
  final $Res Function(CrpJoinChecked) _then;

/// Create a copy of CrpJoinState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? check = null,Object? joining = null,Object? failure = freezed,}) {
  return _then(CrpJoinChecked(
null == check ? _self.check : check // ignore: cast_nullable_to_non_nullable
as CrpCheck,joining: null == joining ? _self.joining : joining // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of CrpJoinState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrpCheckCopyWith<$Res> get check {
  
  return $CrpCheckCopyWith<$Res>(_self.check, (value) {
    return _then(_self.copyWith(check: value));
  });
}/// Create a copy of CrpJoinState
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


class CrpJoinCheckFailed implements CrpJoinState {
  const CrpJoinCheckFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of CrpJoinState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpJoinCheckFailedCopyWith<CrpJoinCheckFailed> get copyWith => _$CrpJoinCheckFailedCopyWithImpl<CrpJoinCheckFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpJoinCheckFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CrpJoinState.checkFailed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CrpJoinCheckFailedCopyWith<$Res> implements $CrpJoinStateCopyWith<$Res> {
  factory $CrpJoinCheckFailedCopyWith(CrpJoinCheckFailed value, $Res Function(CrpJoinCheckFailed) _then) = _$CrpJoinCheckFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CrpJoinCheckFailedCopyWithImpl<$Res>
    implements $CrpJoinCheckFailedCopyWith<$Res> {
  _$CrpJoinCheckFailedCopyWithImpl(this._self, this._then);

  final CrpJoinCheckFailed _self;
  final $Res Function(CrpJoinCheckFailed) _then;

/// Create a copy of CrpJoinState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CrpJoinCheckFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CrpJoinState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class CrpJoinJoined implements CrpJoinState {
  const CrpJoinJoined(this.place);
  

 final  CrpPlace place;

/// Create a copy of CrpJoinState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpJoinJoinedCopyWith<CrpJoinJoined> get copyWith => _$CrpJoinJoinedCopyWithImpl<CrpJoinJoined>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpJoinJoined&&(identical(other.place, place) || other.place == place));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place);
}

@override
String toString() {
    return 'CrpJoinState.joined(place: $place)';
}


}

/// @nodoc
abstract mixin class $CrpJoinJoinedCopyWith<$Res> implements $CrpJoinStateCopyWith<$Res> {
  factory $CrpJoinJoinedCopyWith(CrpJoinJoined value, $Res Function(CrpJoinJoined) _then) = _$CrpJoinJoinedCopyWithImpl;
@useResult
$Res call({
 CrpPlace place
});


$CrpPlaceCopyWith<$Res> get place;

}
/// @nodoc
class _$CrpJoinJoinedCopyWithImpl<$Res>
    implements $CrpJoinJoinedCopyWith<$Res> {
  _$CrpJoinJoinedCopyWithImpl(this._self, this._then);

  final CrpJoinJoined _self;
  final $Res Function(CrpJoinJoined) _then;

/// Create a copy of CrpJoinState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? place = null,}) {
  return _then(CrpJoinJoined(
null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as CrpPlace,
  ));
}

/// Create a copy of CrpJoinState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrpPlaceCopyWith<$Res> get place {
  
  return $CrpPlaceCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

// dart format on
