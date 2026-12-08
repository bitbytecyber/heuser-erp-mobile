// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_cubits.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PdfOpenState {

 bool get busy; Failure? get failure; int get seq;
/// Create a copy of PdfOpenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PdfOpenStateCopyWith<PdfOpenState> get copyWith => _$PdfOpenStateCopyWithImpl<PdfOpenState>(this as PdfOpenState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PdfOpenState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PdfOpenState&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.seq, _this.seq) || other.seq == _this.seq));
}


@override
int get hashCode {
  final _this = this as PdfOpenState;
  return Object.hash(runtimeType,_this.busy,_this.failure,_this.seq);
}

@override
String toString() {
  final _this = this as PdfOpenState;
  return 'PdfOpenState(busy: ${_this.busy}, failure: ${_this.failure}, seq: ${_this.seq})';
}


}

/// @nodoc
abstract mixin class $PdfOpenStateCopyWith<$Res>  {
  factory $PdfOpenStateCopyWith(PdfOpenState value, $Res Function(PdfOpenState) _then) = _$PdfOpenStateCopyWithImpl;
@useResult
$Res call({
 bool busy, Failure? failure, int seq
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$PdfOpenStateCopyWithImpl<$Res>
    implements $PdfOpenStateCopyWith<$Res> {
  _$PdfOpenStateCopyWithImpl(this._self, this._then);

  final PdfOpenState _self;
  final $Res Function(PdfOpenState) _then;

/// Create a copy of PdfOpenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busy = null,Object? failure = freezed,Object? seq = null,}) {
  return _then(PdfOpenState(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of PdfOpenState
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


/// Adds pattern-matching-related methods to [PdfOpenState].
extension PdfOpenStatePatterns on PdfOpenState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PdfOpenState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PdfOpenState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PdfOpenState value)  $default,){
final _that = this;
switch (_that) {
case _PdfOpenState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PdfOpenState value)?  $default,){
final _that = this;
switch (_that) {
case _PdfOpenState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool busy,  Failure? failure,  int seq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PdfOpenState() when $default != null:
return $default(_that.busy,_that.failure,_that.seq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool busy,  Failure? failure,  int seq)  $default,) {final _that = this;
switch (_that) {
case _PdfOpenState():
return $default(_that.busy,_that.failure,_that.seq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool busy,  Failure? failure,  int seq)?  $default,) {final _that = this;
switch (_that) {
case _PdfOpenState() when $default != null:
return $default(_that.busy,_that.failure,_that.seq);case _:
  return null;

}
}

}

/// @nodoc


class _PdfOpenState implements PdfOpenState {
  const _PdfOpenState({this.busy = false, this.failure, this.seq = 0});
  

@override@JsonKey() final  bool busy;
@override final  Failure? failure;
@override@JsonKey() final  int seq;

/// Create a copy of PdfOpenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PdfOpenStateCopyWith<_PdfOpenState> get copyWith => __$PdfOpenStateCopyWithImpl<_PdfOpenState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PdfOpenState&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,busy,failure,seq);
}

@override
String toString() {
    return 'PdfOpenState(busy: $busy, failure: $failure, seq: $seq)';
}


}

/// @nodoc
abstract mixin class _$PdfOpenStateCopyWith<$Res> implements $PdfOpenStateCopyWith<$Res> {
  factory _$PdfOpenStateCopyWith(_PdfOpenState value, $Res Function(_PdfOpenState) _then) = __$PdfOpenStateCopyWithImpl;
@override @useResult
$Res call({
 bool busy, Failure? failure, int seq
});


@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$PdfOpenStateCopyWithImpl<$Res>
    implements _$PdfOpenStateCopyWith<$Res> {
  __$PdfOpenStateCopyWithImpl(this._self, this._then);

  final _PdfOpenState _self;
  final $Res Function(_PdfOpenState) _then;

/// Create a copy of PdfOpenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? failure = freezed,Object? seq = null,}) {
  return _then(_PdfOpenState(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of PdfOpenState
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
