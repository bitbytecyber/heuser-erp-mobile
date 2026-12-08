// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gate_month_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GateMonthState {

 String get month; String get thisMonth; ReadState<MyHr> get read;
/// Create a copy of GateMonthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GateMonthStateCopyWith<GateMonthState> get copyWith => _$GateMonthStateCopyWithImpl<GateMonthState>(this as GateMonthState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GateMonthState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GateMonthState&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.thisMonth, _this.thisMonth) || other.thisMonth == _this.thisMonth)&&(identical(other.read, _this.read) || other.read == _this.read));
}


@override
int get hashCode {
  final _this = this as GateMonthState;
  return Object.hash(runtimeType,_this.month,_this.thisMonth,_this.read);
}

@override
String toString() {
  final _this = this as GateMonthState;
  return 'GateMonthState(month: ${_this.month}, thisMonth: ${_this.thisMonth}, read: ${_this.read})';
}


}

/// @nodoc
abstract mixin class $GateMonthStateCopyWith<$Res>  {
  factory $GateMonthStateCopyWith(GateMonthState value, $Res Function(GateMonthState) _then) = _$GateMonthStateCopyWithImpl;
@useResult
$Res call({
 String month, String thisMonth, ReadState<MyHr> read
});


$ReadStateCopyWith<MyHr, $Res> get read;

}
/// @nodoc
class _$GateMonthStateCopyWithImpl<$Res>
    implements $GateMonthStateCopyWith<$Res> {
  _$GateMonthStateCopyWithImpl(this._self, this._then);

  final GateMonthState _self;
  final $Res Function(GateMonthState) _then;

/// Create a copy of GateMonthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? thisMonth = null,Object? read = null,}) {
  return _then(GateMonthState(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,thisMonth: null == thisMonth ? _self.thisMonth : thisMonth // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as ReadState<MyHr>,
  ));
}
/// Create a copy of GateMonthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadStateCopyWith<MyHr, $Res> get read {
  
  return $ReadStateCopyWith<MyHr, $Res>(_self.read, (value) {
    return _then(_self.copyWith(read: value));
  });
}
}


/// Adds pattern-matching-related methods to [GateMonthState].
extension GateMonthStatePatterns on GateMonthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GateMonthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GateMonthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GateMonthState value)  $default,){
final _that = this;
switch (_that) {
case _GateMonthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GateMonthState value)?  $default,){
final _that = this;
switch (_that) {
case _GateMonthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month,  String thisMonth,  ReadState<MyHr> read)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GateMonthState() when $default != null:
return $default(_that.month,_that.thisMonth,_that.read);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month,  String thisMonth,  ReadState<MyHr> read)  $default,) {final _that = this;
switch (_that) {
case _GateMonthState():
return $default(_that.month,_that.thisMonth,_that.read);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month,  String thisMonth,  ReadState<MyHr> read)?  $default,) {final _that = this;
switch (_that) {
case _GateMonthState() when $default != null:
return $default(_that.month,_that.thisMonth,_that.read);case _:
  return null;

}
}

}

/// @nodoc


class _GateMonthState extends GateMonthState {
  const _GateMonthState({required this.month, required this.thisMonth, this.read = const ReadState<MyHr>.loading()}): super._();
  

@override final  String month;
@override final  String thisMonth;
@override@JsonKey() final  ReadState<MyHr> read;

/// Create a copy of GateMonthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GateMonthStateCopyWith<_GateMonthState> get copyWith => __$GateMonthStateCopyWithImpl<_GateMonthState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GateMonthState&&(identical(other.month, month) || other.month == month)&&(identical(other.thisMonth, thisMonth) || other.thisMonth == thisMonth)&&(identical(other.read, read) || other.read == read));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,thisMonth,read);
}

@override
String toString() {
    return 'GateMonthState(month: $month, thisMonth: $thisMonth, read: $read)';
}


}

/// @nodoc
abstract mixin class _$GateMonthStateCopyWith<$Res> implements $GateMonthStateCopyWith<$Res> {
  factory _$GateMonthStateCopyWith(_GateMonthState value, $Res Function(_GateMonthState) _then) = __$GateMonthStateCopyWithImpl;
@override @useResult
$Res call({
 String month, String thisMonth, ReadState<MyHr> read
});


@override $ReadStateCopyWith<MyHr, $Res> get read;

}
/// @nodoc
class __$GateMonthStateCopyWithImpl<$Res>
    implements _$GateMonthStateCopyWith<$Res> {
  __$GateMonthStateCopyWithImpl(this._self, this._then);

  final _GateMonthState _self;
  final $Res Function(_GateMonthState) _then;

/// Create a copy of GateMonthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? thisMonth = null,Object? read = null,}) {
  return _then(_GateMonthState(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,thisMonth: null == thisMonth ? _self.thisMonth : thisMonth // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as ReadState<MyHr>,
  ));
}

/// Create a copy of GateMonthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadStateCopyWith<MyHr, $Res> get read {
  
  return $ReadStateCopyWith<MyHr, $Res>(_self.read, (value) {
    return _then(_self.copyWith(read: value));
  });
}
}

// dart format on
