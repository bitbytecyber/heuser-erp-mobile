// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'absence_documents_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AbsenceDocumentsState {

 int? get sendingId; AbsenceRow? get sent; Failure? get failure; int get seq;
/// Create a copy of AbsenceDocumentsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsenceDocumentsStateCopyWith<AbsenceDocumentsState> get copyWith => _$AbsenceDocumentsStateCopyWithImpl<AbsenceDocumentsState>(this as AbsenceDocumentsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AbsenceDocumentsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsenceDocumentsState&&(identical(other.sendingId, _this.sendingId) || other.sendingId == _this.sendingId)&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.seq, _this.seq) || other.seq == _this.seq));
}


@override
int get hashCode {
  final _this = this as AbsenceDocumentsState;
  return Object.hash(runtimeType,_this.sendingId,_this.sent,_this.failure,_this.seq);
}

@override
String toString() {
  final _this = this as AbsenceDocumentsState;
  return 'AbsenceDocumentsState(sendingId: ${_this.sendingId}, sent: ${_this.sent}, failure: ${_this.failure}, seq: ${_this.seq})';
}


}

/// @nodoc
abstract mixin class $AbsenceDocumentsStateCopyWith<$Res>  {
  factory $AbsenceDocumentsStateCopyWith(AbsenceDocumentsState value, $Res Function(AbsenceDocumentsState) _then) = _$AbsenceDocumentsStateCopyWithImpl;
@useResult
$Res call({
 int? sendingId, AbsenceRow? sent, Failure? failure, int seq
});


$AbsenceRowCopyWith<$Res>? get sent;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$AbsenceDocumentsStateCopyWithImpl<$Res>
    implements $AbsenceDocumentsStateCopyWith<$Res> {
  _$AbsenceDocumentsStateCopyWithImpl(this._self, this._then);

  final AbsenceDocumentsState _self;
  final $Res Function(AbsenceDocumentsState) _then;

/// Create a copy of AbsenceDocumentsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sendingId = freezed,Object? sent = freezed,Object? failure = freezed,Object? seq = null,}) {
  return _then(AbsenceDocumentsState(
sendingId: freezed == sendingId ? _self.sendingId : sendingId // ignore: cast_nullable_to_non_nullable
as int?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as AbsenceRow?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AbsenceDocumentsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsenceRowCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $AbsenceRowCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}/// Create a copy of AbsenceDocumentsState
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


/// Adds pattern-matching-related methods to [AbsenceDocumentsState].
extension AbsenceDocumentsStatePatterns on AbsenceDocumentsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsenceDocumentsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsenceDocumentsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsenceDocumentsState value)  $default,){
final _that = this;
switch (_that) {
case _AbsenceDocumentsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsenceDocumentsState value)?  $default,){
final _that = this;
switch (_that) {
case _AbsenceDocumentsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? sendingId,  AbsenceRow? sent,  Failure? failure,  int seq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsenceDocumentsState() when $default != null:
return $default(_that.sendingId,_that.sent,_that.failure,_that.seq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? sendingId,  AbsenceRow? sent,  Failure? failure,  int seq)  $default,) {final _that = this;
switch (_that) {
case _AbsenceDocumentsState():
return $default(_that.sendingId,_that.sent,_that.failure,_that.seq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? sendingId,  AbsenceRow? sent,  Failure? failure,  int seq)?  $default,) {final _that = this;
switch (_that) {
case _AbsenceDocumentsState() when $default != null:
return $default(_that.sendingId,_that.sent,_that.failure,_that.seq);case _:
  return null;

}
}

}

/// @nodoc


class _AbsenceDocumentsState implements AbsenceDocumentsState {
  const _AbsenceDocumentsState({this.sendingId, this.sent, this.failure, this.seq = 0});
  

@override final  int? sendingId;
@override final  AbsenceRow? sent;
@override final  Failure? failure;
@override@JsonKey() final  int seq;

/// Create a copy of AbsenceDocumentsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsenceDocumentsStateCopyWith<_AbsenceDocumentsState> get copyWith => __$AbsenceDocumentsStateCopyWithImpl<_AbsenceDocumentsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsenceDocumentsState&&(identical(other.sendingId, sendingId) || other.sendingId == sendingId)&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sendingId,sent,failure,seq);
}

@override
String toString() {
    return 'AbsenceDocumentsState(sendingId: $sendingId, sent: $sent, failure: $failure, seq: $seq)';
}


}

/// @nodoc
abstract mixin class _$AbsenceDocumentsStateCopyWith<$Res> implements $AbsenceDocumentsStateCopyWith<$Res> {
  factory _$AbsenceDocumentsStateCopyWith(_AbsenceDocumentsState value, $Res Function(_AbsenceDocumentsState) _then) = __$AbsenceDocumentsStateCopyWithImpl;
@override @useResult
$Res call({
 int? sendingId, AbsenceRow? sent, Failure? failure, int seq
});


@override $AbsenceRowCopyWith<$Res>? get sent;@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$AbsenceDocumentsStateCopyWithImpl<$Res>
    implements _$AbsenceDocumentsStateCopyWith<$Res> {
  __$AbsenceDocumentsStateCopyWithImpl(this._self, this._then);

  final _AbsenceDocumentsState _self;
  final $Res Function(_AbsenceDocumentsState) _then;

/// Create a copy of AbsenceDocumentsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sendingId = freezed,Object? sent = freezed,Object? failure = freezed,Object? seq = null,}) {
  return _then(_AbsenceDocumentsState(
sendingId: freezed == sendingId ? _self.sendingId : sendingId // ignore: cast_nullable_to_non_nullable
as int?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as AbsenceRow?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AbsenceDocumentsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsenceRowCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $AbsenceRowCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}/// Create a copy of AbsenceDocumentsState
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
