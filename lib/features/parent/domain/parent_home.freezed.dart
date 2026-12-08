// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parent_home.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParentHome {

 WardToday get today; WardStatus get status; AttendanceStanding? get standing; List<WardStep> get steps; List<WardMeeting> get meetings; StudentLeave? get leave;
/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParentHomeCopyWith<ParentHome> get copyWith => _$ParentHomeCopyWithImpl<ParentHome>(this as ParentHome, _$identity);

  /// Serializes this ParentHome to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParentHome;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParentHome&&(identical(other.today, _this.today) || other.today == _this.today)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.standing, _this.standing) || other.standing == _this.standing)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&const DeepCollectionEquality().equals(other.meetings, _this.meetings)&&(identical(other.leave, _this.leave) || other.leave == _this.leave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParentHome;
  return Object.hash(runtimeType,_this.today,_this.status,_this.standing,const DeepCollectionEquality().hash(_this.steps),const DeepCollectionEquality().hash(_this.meetings),_this.leave);
}

@override
String toString() {
  final _this = this as ParentHome;
  return 'ParentHome(today: ${_this.today}, status: ${_this.status}, standing: ${_this.standing}, steps: ${_this.steps}, meetings: ${_this.meetings}, leave: ${_this.leave})';
}


}

/// @nodoc
abstract mixin class $ParentHomeCopyWith<$Res>  {
  factory $ParentHomeCopyWith(ParentHome value, $Res Function(ParentHome) _then) = _$ParentHomeCopyWithImpl;
@useResult
$Res call({
 WardToday today, WardStatus status, AttendanceStanding? standing, List<WardStep> steps, List<WardMeeting> meetings, StudentLeave? leave
});


$WardTodayCopyWith<$Res> get today;$WardStatusCopyWith<$Res> get status;$AttendanceStandingCopyWith<$Res>? get standing;$StudentLeaveCopyWith<$Res>? get leave;

}
/// @nodoc
class _$ParentHomeCopyWithImpl<$Res>
    implements $ParentHomeCopyWith<$Res> {
  _$ParentHomeCopyWithImpl(this._self, this._then);

  final ParentHome _self;
  final $Res Function(ParentHome) _then;

/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? status = null,Object? standing = freezed,Object? steps = null,Object? meetings = null,Object? leave = freezed,}) {
  return _then(ParentHome(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as WardToday,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WardStatus,standing: freezed == standing ? _self.standing : standing // ignore: cast_nullable_to_non_nullable
as AttendanceStanding?,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<WardStep>,meetings: null == meetings ? _self.meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<WardMeeting>,leave: freezed == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as StudentLeave?,
  ));
}
/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardTodayCopyWith<$Res> get today {
  
  return $WardTodayCopyWith<$Res>(_self.today, (value) {
    return _then(_self.copyWith(today: value));
  });
}/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardStatusCopyWith<$Res> get status {
  
  return $WardStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceStandingCopyWith<$Res>? get standing {
    if (_self.standing == null) {
    return null;
  }

  return $AttendanceStandingCopyWith<$Res>(_self.standing!, (value) {
    return _then(_self.copyWith(standing: value));
  });
}/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentLeaveCopyWith<$Res>? get leave {
    if (_self.leave == null) {
    return null;
  }

  return $StudentLeaveCopyWith<$Res>(_self.leave!, (value) {
    return _then(_self.copyWith(leave: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParentHome].
extension ParentHomePatterns on ParentHome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParentHome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParentHome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParentHome value)  $default,){
final _that = this;
switch (_that) {
case _ParentHome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParentHome value)?  $default,){
final _that = this;
switch (_that) {
case _ParentHome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WardToday today,  WardStatus status,  AttendanceStanding? standing,  List<WardStep> steps,  List<WardMeeting> meetings,  StudentLeave? leave)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParentHome() when $default != null:
return $default(_that.today,_that.status,_that.standing,_that.steps,_that.meetings,_that.leave);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WardToday today,  WardStatus status,  AttendanceStanding? standing,  List<WardStep> steps,  List<WardMeeting> meetings,  StudentLeave? leave)  $default,) {final _that = this;
switch (_that) {
case _ParentHome():
return $default(_that.today,_that.status,_that.standing,_that.steps,_that.meetings,_that.leave);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WardToday today,  WardStatus status,  AttendanceStanding? standing,  List<WardStep> steps,  List<WardMeeting> meetings,  StudentLeave? leave)?  $default,) {final _that = this;
switch (_that) {
case _ParentHome() when $default != null:
return $default(_that.today,_that.status,_that.standing,_that.steps,_that.meetings,_that.leave);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParentHome implements ParentHome {
  const _ParentHome({required this.today, this.status = const WardStatus(), this.standing,  List<WardStep> steps = const <WardStep>[],  List<WardMeeting> meetings = const <WardMeeting>[], this.leave}): _steps = steps,_meetings = meetings;
  factory _ParentHome.fromJson(Map<String, dynamic> json) => _$ParentHomeFromJson(json);

@override final  WardToday today;
@override@JsonKey() final  WardStatus status;
@override final  AttendanceStanding? standing;
 final  List<WardStep> _steps;
@override@JsonKey() List<WardStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

 final  List<WardMeeting> _meetings;
@override@JsonKey() List<WardMeeting> get meetings {
  if (_meetings is EqualUnmodifiableListView) return _meetings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meetings);
}

@override final  StudentLeave? leave;

/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParentHomeCopyWith<_ParentHome> get copyWith => __$ParentHomeCopyWithImpl<_ParentHome>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParentHomeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParentHome&&(identical(other.today, today) || other.today == today)&&(identical(other.status, status) || other.status == status)&&(identical(other.standing, standing) || other.standing == standing)&&const DeepCollectionEquality().equals(other.steps, _steps)&&const DeepCollectionEquality().equals(other.meetings, _meetings)&&(identical(other.leave, leave) || other.leave == leave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,today,status,standing,const DeepCollectionEquality().hash(_steps),const DeepCollectionEquality().hash(_meetings),leave);
}

@override
String toString() {
    return 'ParentHome(today: $today, status: $status, standing: $standing, steps: $steps, meetings: $meetings, leave: $leave)';
}


}

/// @nodoc
abstract mixin class _$ParentHomeCopyWith<$Res> implements $ParentHomeCopyWith<$Res> {
  factory _$ParentHomeCopyWith(_ParentHome value, $Res Function(_ParentHome) _then) = __$ParentHomeCopyWithImpl;
@override @useResult
$Res call({
 WardToday today, WardStatus status, AttendanceStanding? standing, List<WardStep> steps, List<WardMeeting> meetings, StudentLeave? leave
});


@override $WardTodayCopyWith<$Res> get today;@override $WardStatusCopyWith<$Res> get status;@override $AttendanceStandingCopyWith<$Res>? get standing;@override $StudentLeaveCopyWith<$Res>? get leave;

}
/// @nodoc
class __$ParentHomeCopyWithImpl<$Res>
    implements _$ParentHomeCopyWith<$Res> {
  __$ParentHomeCopyWithImpl(this._self, this._then);

  final _ParentHome _self;
  final $Res Function(_ParentHome) _then;

/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? status = null,Object? standing = freezed,Object? steps = null,Object? meetings = null,Object? leave = freezed,}) {
  return _then(_ParentHome(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as WardToday,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WardStatus,standing: freezed == standing ? _self.standing : standing // ignore: cast_nullable_to_non_nullable
as AttendanceStanding?,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<WardStep>,meetings: null == meetings ? _self._meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<WardMeeting>,leave: freezed == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as StudentLeave?,
  ));
}

/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardTodayCopyWith<$Res> get today {
  
  return $WardTodayCopyWith<$Res>(_self.today, (value) {
    return _then(_self.copyWith(today: value));
  });
}/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardStatusCopyWith<$Res> get status {
  
  return $WardStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceStandingCopyWith<$Res>? get standing {
    if (_self.standing == null) {
    return null;
  }

  return $AttendanceStandingCopyWith<$Res>(_self.standing!, (value) {
    return _then(_self.copyWith(standing: value));
  });
}/// Create a copy of ParentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentLeaveCopyWith<$Res>? get leave {
    if (_self.leave == null) {
    return null;
  }

  return $StudentLeaveCopyWith<$Res>(_self.leave!, (value) {
    return _then(_self.copyWith(leave: value));
  });
}
}

// dart format on
