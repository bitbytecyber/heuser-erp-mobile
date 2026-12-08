// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leave_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LeaveDraft {

 String? get leaveType; DateTime? get from; DateTime? get to; bool get halfDay; String get reason;
/// Create a copy of LeaveDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveDraftCopyWith<LeaveDraft> get copyWith => _$LeaveDraftCopyWithImpl<LeaveDraft>(this as LeaveDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LeaveDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveDraft&&(identical(other.leaveType, _this.leaveType) || other.leaveType == _this.leaveType)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.halfDay, _this.halfDay) || other.halfDay == _this.halfDay)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as LeaveDraft;
  return Object.hash(runtimeType,_this.leaveType,_this.from,_this.to,_this.halfDay,_this.reason);
}

@override
String toString() {
  final _this = this as LeaveDraft;
  return 'LeaveDraft(leaveType: ${_this.leaveType}, from: ${_this.from}, to: ${_this.to}, halfDay: ${_this.halfDay}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $LeaveDraftCopyWith<$Res>  {
  factory $LeaveDraftCopyWith(LeaveDraft value, $Res Function(LeaveDraft) _then) = _$LeaveDraftCopyWithImpl;
@useResult
$Res call({
 String? leaveType, DateTime? from, DateTime? to, bool halfDay, String reason
});




}
/// @nodoc
class _$LeaveDraftCopyWithImpl<$Res>
    implements $LeaveDraftCopyWith<$Res> {
  _$LeaveDraftCopyWithImpl(this._self, this._then);

  final LeaveDraft _self;
  final $Res Function(LeaveDraft) _then;

/// Create a copy of LeaveDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leaveType = freezed,Object? from = freezed,Object? to = freezed,Object? halfDay = null,Object? reason = null,}) {
  return _then(LeaveDraft(
leaveType: freezed == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveDraft].
extension LeaveDraftPatterns on LeaveDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveDraft value)  $default,){
final _that = this;
switch (_that) {
case _LeaveDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveDraft value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? leaveType,  DateTime? from,  DateTime? to,  bool halfDay,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveDraft() when $default != null:
return $default(_that.leaveType,_that.from,_that.to,_that.halfDay,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? leaveType,  DateTime? from,  DateTime? to,  bool halfDay,  String reason)  $default,) {final _that = this;
switch (_that) {
case _LeaveDraft():
return $default(_that.leaveType,_that.from,_that.to,_that.halfDay,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? leaveType,  DateTime? from,  DateTime? to,  bool halfDay,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _LeaveDraft() when $default != null:
return $default(_that.leaveType,_that.from,_that.to,_that.halfDay,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _LeaveDraft extends LeaveDraft {
  const _LeaveDraft({this.leaveType, this.from, this.to, this.halfDay = false, this.reason = ''}): super._();
  

@override final  String? leaveType;
@override final  DateTime? from;
@override final  DateTime? to;
@override@JsonKey() final  bool halfDay;
@override@JsonKey() final  String reason;

/// Create a copy of LeaveDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveDraftCopyWith<_LeaveDraft> get copyWith => __$LeaveDraftCopyWithImpl<_LeaveDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveDraft&&(identical(other.leaveType, leaveType) || other.leaveType == leaveType)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.halfDay, halfDay) || other.halfDay == halfDay)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,leaveType,from,to,halfDay,reason);
}

@override
String toString() {
    return 'LeaveDraft(leaveType: $leaveType, from: $from, to: $to, halfDay: $halfDay, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$LeaveDraftCopyWith<$Res> implements $LeaveDraftCopyWith<$Res> {
  factory _$LeaveDraftCopyWith(_LeaveDraft value, $Res Function(_LeaveDraft) _then) = __$LeaveDraftCopyWithImpl;
@override @useResult
$Res call({
 String? leaveType, DateTime? from, DateTime? to, bool halfDay, String reason
});




}
/// @nodoc
class __$LeaveDraftCopyWithImpl<$Res>
    implements _$LeaveDraftCopyWith<$Res> {
  __$LeaveDraftCopyWithImpl(this._self, this._then);

  final _LeaveDraft _self;
  final $Res Function(_LeaveDraft) _then;

/// Create a copy of LeaveDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaveType = freezed,Object? from = freezed,Object? to = freezed,Object? halfDay = null,Object? reason = null,}) {
  return _then(_LeaveDraft(
leaveType: freezed == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
