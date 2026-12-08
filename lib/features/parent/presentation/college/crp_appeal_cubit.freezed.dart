// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crp_appeal_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrpAppealState {

 int? get busyId; bool get sent; Failure? get failure; int get seq;
/// Create a copy of CrpAppealState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpAppealStateCopyWith<CrpAppealState> get copyWith => _$CrpAppealStateCopyWithImpl<CrpAppealState>(this as CrpAppealState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrpAppealState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpAppealState&&(identical(other.busyId, _this.busyId) || other.busyId == _this.busyId)&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.seq, _this.seq) || other.seq == _this.seq));
}


@override
int get hashCode {
  final _this = this as CrpAppealState;
  return Object.hash(runtimeType,_this.busyId,_this.sent,_this.failure,_this.seq);
}

@override
String toString() {
  final _this = this as CrpAppealState;
  return 'CrpAppealState(busyId: ${_this.busyId}, sent: ${_this.sent}, failure: ${_this.failure}, seq: ${_this.seq})';
}


}

/// @nodoc
abstract mixin class $CrpAppealStateCopyWith<$Res>  {
  factory $CrpAppealStateCopyWith(CrpAppealState value, $Res Function(CrpAppealState) _then) = _$CrpAppealStateCopyWithImpl;
@useResult
$Res call({
 int? busyId, bool sent, Failure? failure, int seq
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$CrpAppealStateCopyWithImpl<$Res>
    implements $CrpAppealStateCopyWith<$Res> {
  _$CrpAppealStateCopyWithImpl(this._self, this._then);

  final CrpAppealState _self;
  final $Res Function(CrpAppealState) _then;

/// Create a copy of CrpAppealState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busyId = freezed,Object? sent = null,Object? failure = freezed,Object? seq = null,}) {
  return _then(CrpAppealState(
busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as int?,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of CrpAppealState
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


/// Adds pattern-matching-related methods to [CrpAppealState].
extension CrpAppealStatePatterns on CrpAppealState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrpAppealState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrpAppealState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrpAppealState value)  $default,){
final _that = this;
switch (_that) {
case _CrpAppealState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrpAppealState value)?  $default,){
final _that = this;
switch (_that) {
case _CrpAppealState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? busyId,  bool sent,  Failure? failure,  int seq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrpAppealState() when $default != null:
return $default(_that.busyId,_that.sent,_that.failure,_that.seq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? busyId,  bool sent,  Failure? failure,  int seq)  $default,) {final _that = this;
switch (_that) {
case _CrpAppealState():
return $default(_that.busyId,_that.sent,_that.failure,_that.seq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? busyId,  bool sent,  Failure? failure,  int seq)?  $default,) {final _that = this;
switch (_that) {
case _CrpAppealState() when $default != null:
return $default(_that.busyId,_that.sent,_that.failure,_that.seq);case _:
  return null;

}
}

}

/// @nodoc


class _CrpAppealState implements CrpAppealState {
  const _CrpAppealState({this.busyId, this.sent = false, this.failure, this.seq = 0});
  

@override final  int? busyId;
@override@JsonKey() final  bool sent;
@override final  Failure? failure;
@override@JsonKey() final  int seq;

/// Create a copy of CrpAppealState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrpAppealStateCopyWith<_CrpAppealState> get copyWith => __$CrpAppealStateCopyWithImpl<_CrpAppealState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrpAppealState&&(identical(other.busyId, busyId) || other.busyId == busyId)&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,busyId,sent,failure,seq);
}

@override
String toString() {
    return 'CrpAppealState(busyId: $busyId, sent: $sent, failure: $failure, seq: $seq)';
}


}

/// @nodoc
abstract mixin class _$CrpAppealStateCopyWith<$Res> implements $CrpAppealStateCopyWith<$Res> {
  factory _$CrpAppealStateCopyWith(_CrpAppealState value, $Res Function(_CrpAppealState) _then) = __$CrpAppealStateCopyWithImpl;
@override @useResult
$Res call({
 int? busyId, bool sent, Failure? failure, int seq
});


@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$CrpAppealStateCopyWithImpl<$Res>
    implements _$CrpAppealStateCopyWith<$Res> {
  __$CrpAppealStateCopyWithImpl(this._self, this._then);

  final _CrpAppealState _self;
  final $Res Function(_CrpAppealState) _then;

/// Create a copy of CrpAppealState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busyId = freezed,Object? sent = null,Object? failure = freezed,Object? seq = null,}) {
  return _then(_CrpAppealState(
busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as int?,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CrpAppealState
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
