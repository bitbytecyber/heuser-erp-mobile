// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'peer_join_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PeerJoinState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerJoinState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeerJoinState()';
}


}

/// @nodoc
class $PeerJoinStateCopyWith<$Res>  {
$PeerJoinStateCopyWith(PeerJoinState _, $Res Function(PeerJoinState) __);
}


/// Adds pattern-matching-related methods to [PeerJoinState].
extension PeerJoinStatePatterns on PeerJoinState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PeerJoinChecking value)?  checking,TResult Function( PeerJoinChecked value)?  checked,TResult Function( PeerJoinCheckFailed value)?  checkFailed,TResult Function( PeerJoinJoined value)?  joined,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PeerJoinChecking() when checking != null:
return checking(_that);case PeerJoinChecked() when checked != null:
return checked(_that);case PeerJoinCheckFailed() when checkFailed != null:
return checkFailed(_that);case PeerJoinJoined() when joined != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PeerJoinChecking value)  checking,required TResult Function( PeerJoinChecked value)  checked,required TResult Function( PeerJoinCheckFailed value)  checkFailed,required TResult Function( PeerJoinJoined value)  joined,}){
final _that = this;
switch (_that) {
case PeerJoinChecking():
return checking(_that);case PeerJoinChecked():
return checked(_that);case PeerJoinCheckFailed():
return checkFailed(_that);case PeerJoinJoined():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PeerJoinChecking value)?  checking,TResult? Function( PeerJoinChecked value)?  checked,TResult? Function( PeerJoinCheckFailed value)?  checkFailed,TResult? Function( PeerJoinJoined value)?  joined,}){
final _that = this;
switch (_that) {
case PeerJoinChecking() when checking != null:
return checking(_that);case PeerJoinChecked() when checked != null:
return checked(_that);case PeerJoinCheckFailed() when checkFailed != null:
return checkFailed(_that);case PeerJoinJoined() when joined != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  checking,TResult Function( PeerCheck check,  bool joining,  Failure? failure)?  checked,TResult Function( Failure failure)?  checkFailed,TResult Function( PeerClassRow row)?  joined,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PeerJoinChecking() when checking != null:
return checking();case PeerJoinChecked() when checked != null:
return checked(_that.check,_that.joining,_that.failure);case PeerJoinCheckFailed() when checkFailed != null:
return checkFailed(_that.failure);case PeerJoinJoined() when joined != null:
return joined(_that.row);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  checking,required TResult Function( PeerCheck check,  bool joining,  Failure? failure)  checked,required TResult Function( Failure failure)  checkFailed,required TResult Function( PeerClassRow row)  joined,}) {final _that = this;
switch (_that) {
case PeerJoinChecking():
return checking();case PeerJoinChecked():
return checked(_that.check,_that.joining,_that.failure);case PeerJoinCheckFailed():
return checkFailed(_that.failure);case PeerJoinJoined():
return joined(_that.row);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  checking,TResult? Function( PeerCheck check,  bool joining,  Failure? failure)?  checked,TResult? Function( Failure failure)?  checkFailed,TResult? Function( PeerClassRow row)?  joined,}) {final _that = this;
switch (_that) {
case PeerJoinChecking() when checking != null:
return checking();case PeerJoinChecked() when checked != null:
return checked(_that.check,_that.joining,_that.failure);case PeerJoinCheckFailed() when checkFailed != null:
return checkFailed(_that.failure);case PeerJoinJoined() when joined != null:
return joined(_that.row);case _:
  return null;

}
}

}

/// @nodoc


class PeerJoinChecking implements PeerJoinState {
  const PeerJoinChecking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerJoinChecking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeerJoinState.checking()';
}


}




/// @nodoc


class PeerJoinChecked implements PeerJoinState {
  const PeerJoinChecked(this.check, {this.joining = false, this.failure});
  

 final  PeerCheck check;
@JsonKey() final  bool joining;
 final  Failure? failure;

/// Create a copy of PeerJoinState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerJoinCheckedCopyWith<PeerJoinChecked> get copyWith => _$PeerJoinCheckedCopyWithImpl<PeerJoinChecked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerJoinChecked&&(identical(other.check, check) || other.check == check)&&(identical(other.joining, joining) || other.joining == joining)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,check,joining,failure);
}

@override
String toString() {
    return 'PeerJoinState.checked(check: $check, joining: $joining, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PeerJoinCheckedCopyWith<$Res> implements $PeerJoinStateCopyWith<$Res> {
  factory $PeerJoinCheckedCopyWith(PeerJoinChecked value, $Res Function(PeerJoinChecked) _then) = _$PeerJoinCheckedCopyWithImpl;
@useResult
$Res call({
 PeerCheck check, bool joining, Failure? failure
});


$PeerCheckCopyWith<$Res> get check;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$PeerJoinCheckedCopyWithImpl<$Res>
    implements $PeerJoinCheckedCopyWith<$Res> {
  _$PeerJoinCheckedCopyWithImpl(this._self, this._then);

  final PeerJoinChecked _self;
  final $Res Function(PeerJoinChecked) _then;

/// Create a copy of PeerJoinState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? check = null,Object? joining = null,Object? failure = freezed,}) {
  return _then(PeerJoinChecked(
null == check ? _self.check : check // ignore: cast_nullable_to_non_nullable
as PeerCheck,joining: null == joining ? _self.joining : joining // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of PeerJoinState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerCheckCopyWith<$Res> get check {
  
  return $PeerCheckCopyWith<$Res>(_self.check, (value) {
    return _then(_self.copyWith(check: value));
  });
}/// Create a copy of PeerJoinState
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


class PeerJoinCheckFailed implements PeerJoinState {
  const PeerJoinCheckFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of PeerJoinState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerJoinCheckFailedCopyWith<PeerJoinCheckFailed> get copyWith => _$PeerJoinCheckFailedCopyWithImpl<PeerJoinCheckFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerJoinCheckFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PeerJoinState.checkFailed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PeerJoinCheckFailedCopyWith<$Res> implements $PeerJoinStateCopyWith<$Res> {
  factory $PeerJoinCheckFailedCopyWith(PeerJoinCheckFailed value, $Res Function(PeerJoinCheckFailed) _then) = _$PeerJoinCheckFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PeerJoinCheckFailedCopyWithImpl<$Res>
    implements $PeerJoinCheckFailedCopyWith<$Res> {
  _$PeerJoinCheckFailedCopyWithImpl(this._self, this._then);

  final PeerJoinCheckFailed _self;
  final $Res Function(PeerJoinCheckFailed) _then;

/// Create a copy of PeerJoinState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PeerJoinCheckFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of PeerJoinState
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


class PeerJoinJoined implements PeerJoinState {
  const PeerJoinJoined(this.row);
  

 final  PeerClassRow row;

/// Create a copy of PeerJoinState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerJoinJoinedCopyWith<PeerJoinJoined> get copyWith => _$PeerJoinJoinedCopyWithImpl<PeerJoinJoined>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerJoinJoined&&(identical(other.row, row) || other.row == row));
}


@override
int get hashCode {
    return Object.hash(runtimeType,row);
}

@override
String toString() {
    return 'PeerJoinState.joined(row: $row)';
}


}

/// @nodoc
abstract mixin class $PeerJoinJoinedCopyWith<$Res> implements $PeerJoinStateCopyWith<$Res> {
  factory $PeerJoinJoinedCopyWith(PeerJoinJoined value, $Res Function(PeerJoinJoined) _then) = _$PeerJoinJoinedCopyWithImpl;
@useResult
$Res call({
 PeerClassRow row
});


$PeerClassRowCopyWith<$Res> get row;

}
/// @nodoc
class _$PeerJoinJoinedCopyWithImpl<$Res>
    implements $PeerJoinJoinedCopyWith<$Res> {
  _$PeerJoinJoinedCopyWithImpl(this._self, this._then);

  final PeerJoinJoined _self;
  final $Res Function(PeerJoinJoined) _then;

/// Create a copy of PeerJoinState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? row = null,}) {
  return _then(PeerJoinJoined(
null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as PeerClassRow,
  ));
}

/// Create a copy of PeerJoinState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerClassRowCopyWith<$Res> get row {
  
  return $PeerClassRowCopyWith<$Res>(_self.row, (value) {
    return _then(_self.copyWith(row: value));
  });
}
}

// dart format on
