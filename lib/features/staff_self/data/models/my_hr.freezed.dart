// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_hr.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GateDay {

 String get date; String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'time_in_at') String? get timeInAt;@JsonKey(name: 'time_out_at') String? get timeOutAt;@JsonKey(name: 'late_minutes') int? get lateMinutes;@JsonKey(name: 'missing_checkout') bool get missingCheckout;
/// Create a copy of GateDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GateDayCopyWith<GateDay> get copyWith => _$GateDayCopyWithImpl<GateDay>(this as GateDay, _$identity);

  /// Serializes this GateDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GateDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GateDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.timeInAt, _this.timeInAt) || other.timeInAt == _this.timeInAt)&&(identical(other.timeOutAt, _this.timeOutAt) || other.timeOutAt == _this.timeOutAt)&&(identical(other.lateMinutes, _this.lateMinutes) || other.lateMinutes == _this.lateMinutes)&&(identical(other.missingCheckout, _this.missingCheckout) || other.missingCheckout == _this.missingCheckout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GateDay;
  return Object.hash(runtimeType,_this.date,_this.status,_this.statusLabel,_this.timeInAt,_this.timeOutAt,_this.lateMinutes,_this.missingCheckout);
}

@override
String toString() {
  final _this = this as GateDay;
  return 'GateDay(date: ${_this.date}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, timeInAt: ${_this.timeInAt}, timeOutAt: ${_this.timeOutAt}, lateMinutes: ${_this.lateMinutes}, missingCheckout: ${_this.missingCheckout})';
}


}

/// @nodoc
abstract mixin class $GateDayCopyWith<$Res>  {
  factory $GateDayCopyWith(GateDay value, $Res Function(GateDay) _then) = _$GateDayCopyWithImpl;
@useResult
$Res call({
 String date, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'time_in_at') String? timeInAt,@JsonKey(name: 'time_out_at') String? timeOutAt,@JsonKey(name: 'late_minutes') int? lateMinutes,@JsonKey(name: 'missing_checkout') bool missingCheckout
});




}
/// @nodoc
class _$GateDayCopyWithImpl<$Res>
    implements $GateDayCopyWith<$Res> {
  _$GateDayCopyWithImpl(this._self, this._then);

  final GateDay _self;
  final $Res Function(GateDay) _then;

/// Create a copy of GateDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? status = null,Object? statusLabel = null,Object? timeInAt = freezed,Object? timeOutAt = freezed,Object? lateMinutes = freezed,Object? missingCheckout = null,}) {
  return _then(GateDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,timeInAt: freezed == timeInAt ? _self.timeInAt : timeInAt // ignore: cast_nullable_to_non_nullable
as String?,timeOutAt: freezed == timeOutAt ? _self.timeOutAt : timeOutAt // ignore: cast_nullable_to_non_nullable
as String?,lateMinutes: freezed == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int?,missingCheckout: null == missingCheckout ? _self.missingCheckout : missingCheckout // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GateDay].
extension GateDayPatterns on GateDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GateDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GateDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GateDay value)  $default,){
final _that = this;
switch (_that) {
case _GateDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GateDay value)?  $default,){
final _that = this;
switch (_that) {
case _GateDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'time_in_at')  String? timeInAt, @JsonKey(name: 'time_out_at')  String? timeOutAt, @JsonKey(name: 'late_minutes')  int? lateMinutes, @JsonKey(name: 'missing_checkout')  bool missingCheckout)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GateDay() when $default != null:
return $default(_that.date,_that.status,_that.statusLabel,_that.timeInAt,_that.timeOutAt,_that.lateMinutes,_that.missingCheckout);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'time_in_at')  String? timeInAt, @JsonKey(name: 'time_out_at')  String? timeOutAt, @JsonKey(name: 'late_minutes')  int? lateMinutes, @JsonKey(name: 'missing_checkout')  bool missingCheckout)  $default,) {final _that = this;
switch (_that) {
case _GateDay():
return $default(_that.date,_that.status,_that.statusLabel,_that.timeInAt,_that.timeOutAt,_that.lateMinutes,_that.missingCheckout);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'time_in_at')  String? timeInAt, @JsonKey(name: 'time_out_at')  String? timeOutAt, @JsonKey(name: 'late_minutes')  int? lateMinutes, @JsonKey(name: 'missing_checkout')  bool missingCheckout)?  $default,) {final _that = this;
switch (_that) {
case _GateDay() when $default != null:
return $default(_that.date,_that.status,_that.statusLabel,_that.timeInAt,_that.timeOutAt,_that.lateMinutes,_that.missingCheckout);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GateDay implements GateDay {
  const _GateDay({required this.date, this.status = 'present', @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'time_in_at') this.timeInAt, @JsonKey(name: 'time_out_at') this.timeOutAt, @JsonKey(name: 'late_minutes') this.lateMinutes, @JsonKey(name: 'missing_checkout') this.missingCheckout = false});
  factory _GateDay.fromJson(Map<String, dynamic> json) => _$GateDayFromJson(json);

@override final  String date;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'time_in_at') final  String? timeInAt;
@override@JsonKey(name: 'time_out_at') final  String? timeOutAt;
@override@JsonKey(name: 'late_minutes') final  int? lateMinutes;
@override@JsonKey(name: 'missing_checkout') final  bool missingCheckout;

/// Create a copy of GateDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GateDayCopyWith<_GateDay> get copyWith => __$GateDayCopyWithImpl<_GateDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GateDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GateDay&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.timeInAt, timeInAt) || other.timeInAt == timeInAt)&&(identical(other.timeOutAt, timeOutAt) || other.timeOutAt == timeOutAt)&&(identical(other.lateMinutes, lateMinutes) || other.lateMinutes == lateMinutes)&&(identical(other.missingCheckout, missingCheckout) || other.missingCheckout == missingCheckout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,status,statusLabel,timeInAt,timeOutAt,lateMinutes,missingCheckout);
}

@override
String toString() {
    return 'GateDay(date: $date, status: $status, statusLabel: $statusLabel, timeInAt: $timeInAt, timeOutAt: $timeOutAt, lateMinutes: $lateMinutes, missingCheckout: $missingCheckout)';
}


}

/// @nodoc
abstract mixin class _$GateDayCopyWith<$Res> implements $GateDayCopyWith<$Res> {
  factory _$GateDayCopyWith(_GateDay value, $Res Function(_GateDay) _then) = __$GateDayCopyWithImpl;
@override @useResult
$Res call({
 String date, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'time_in_at') String? timeInAt,@JsonKey(name: 'time_out_at') String? timeOutAt,@JsonKey(name: 'late_minutes') int? lateMinutes,@JsonKey(name: 'missing_checkout') bool missingCheckout
});




}
/// @nodoc
class __$GateDayCopyWithImpl<$Res>
    implements _$GateDayCopyWith<$Res> {
  __$GateDayCopyWithImpl(this._self, this._then);

  final _GateDay _self;
  final $Res Function(_GateDay) _then;

/// Create a copy of GateDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? status = null,Object? statusLabel = null,Object? timeInAt = freezed,Object? timeOutAt = freezed,Object? lateMinutes = freezed,Object? missingCheckout = null,}) {
  return _then(_GateDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,timeInAt: freezed == timeInAt ? _self.timeInAt : timeInAt // ignore: cast_nullable_to_non_nullable
as String?,timeOutAt: freezed == timeOutAt ? _self.timeOutAt : timeOutAt // ignore: cast_nullable_to_non_nullable
as String?,lateMinutes: freezed == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int?,missingCheckout: null == missingCheckout ? _self.missingCheckout : missingCheckout // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$HrMeeting {

 int get id; String get kind;@JsonKey(name: 'kind_label') String get kindLabel; String get purpose;@JsonKey(name: 'scheduled_at') String? get scheduledAt;@JsonKey(name: 'duration_minutes') int get durationMinutes; String get place;@JsonKey(name: 'participant_note') String get participantNote;@JsonKey(name: 'my_role') String? get myRole;
/// Create a copy of HrMeeting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HrMeetingCopyWith<HrMeeting> get copyWith => _$HrMeetingCopyWithImpl<HrMeeting>(this as HrMeeting, _$identity);

  /// Serializes this HrMeeting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HrMeeting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HrMeeting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.kindLabel, _this.kindLabel) || other.kindLabel == _this.kindLabel)&&(identical(other.purpose, _this.purpose) || other.purpose == _this.purpose)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.participantNote, _this.participantNote) || other.participantNote == _this.participantNote)&&(identical(other.myRole, _this.myRole) || other.myRole == _this.myRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HrMeeting;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.kindLabel,_this.purpose,_this.scheduledAt,_this.durationMinutes,_this.place,_this.participantNote,_this.myRole);
}

@override
String toString() {
  final _this = this as HrMeeting;
  return 'HrMeeting(id: ${_this.id}, kind: ${_this.kind}, kindLabel: ${_this.kindLabel}, purpose: ${_this.purpose}, scheduledAt: ${_this.scheduledAt}, durationMinutes: ${_this.durationMinutes}, place: ${_this.place}, participantNote: ${_this.participantNote}, myRole: ${_this.myRole})';
}


}

/// @nodoc
abstract mixin class $HrMeetingCopyWith<$Res>  {
  factory $HrMeetingCopyWith(HrMeeting value, $Res Function(HrMeeting) _then) = _$HrMeetingCopyWithImpl;
@useResult
$Res call({
 int id, String kind,@JsonKey(name: 'kind_label') String kindLabel, String purpose,@JsonKey(name: 'scheduled_at') String? scheduledAt,@JsonKey(name: 'duration_minutes') int durationMinutes, String place,@JsonKey(name: 'participant_note') String participantNote,@JsonKey(name: 'my_role') String? myRole
});




}
/// @nodoc
class _$HrMeetingCopyWithImpl<$Res>
    implements $HrMeetingCopyWith<$Res> {
  _$HrMeetingCopyWithImpl(this._self, this._then);

  final HrMeeting _self;
  final $Res Function(HrMeeting) _then;

/// Create a copy of HrMeeting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? kindLabel = null,Object? purpose = null,Object? scheduledAt = freezed,Object? durationMinutes = null,Object? place = null,Object? participantNote = null,Object? myRole = freezed,}) {
  return _then(HrMeeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,participantNote: null == participantNote ? _self.participantNote : participantNote // ignore: cast_nullable_to_non_nullable
as String,myRole: freezed == myRole ? _self.myRole : myRole // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HrMeeting].
extension HrMeetingPatterns on HrMeeting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HrMeeting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HrMeeting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HrMeeting value)  $default,){
final _that = this;
switch (_that) {
case _HrMeeting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HrMeeting value)?  $default,){
final _that = this;
switch (_that) {
case _HrMeeting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String purpose, @JsonKey(name: 'scheduled_at')  String? scheduledAt, @JsonKey(name: 'duration_minutes')  int durationMinutes,  String place, @JsonKey(name: 'participant_note')  String participantNote, @JsonKey(name: 'my_role')  String? myRole)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HrMeeting() when $default != null:
return $default(_that.id,_that.kind,_that.kindLabel,_that.purpose,_that.scheduledAt,_that.durationMinutes,_that.place,_that.participantNote,_that.myRole);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String purpose, @JsonKey(name: 'scheduled_at')  String? scheduledAt, @JsonKey(name: 'duration_minutes')  int durationMinutes,  String place, @JsonKey(name: 'participant_note')  String participantNote, @JsonKey(name: 'my_role')  String? myRole)  $default,) {final _that = this;
switch (_that) {
case _HrMeeting():
return $default(_that.id,_that.kind,_that.kindLabel,_that.purpose,_that.scheduledAt,_that.durationMinutes,_that.place,_that.participantNote,_that.myRole);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String purpose, @JsonKey(name: 'scheduled_at')  String? scheduledAt, @JsonKey(name: 'duration_minutes')  int durationMinutes,  String place, @JsonKey(name: 'participant_note')  String participantNote, @JsonKey(name: 'my_role')  String? myRole)?  $default,) {final _that = this;
switch (_that) {
case _HrMeeting() when $default != null:
return $default(_that.id,_that.kind,_that.kindLabel,_that.purpose,_that.scheduledAt,_that.durationMinutes,_that.place,_that.participantNote,_that.myRole);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HrMeeting implements HrMeeting {
  const _HrMeeting({required this.id, this.kind = 'general', @JsonKey(name: 'kind_label') this.kindLabel = '', this.purpose = '', @JsonKey(name: 'scheduled_at') this.scheduledAt, @JsonKey(name: 'duration_minutes') this.durationMinutes = 30, this.place = '', @JsonKey(name: 'participant_note') this.participantNote = '', @JsonKey(name: 'my_role') this.myRole});
  factory _HrMeeting.fromJson(Map<String, dynamic> json) => _$HrMeetingFromJson(json);

@override final  int id;
@override@JsonKey() final  String kind;
@override@JsonKey(name: 'kind_label') final  String kindLabel;
@override@JsonKey() final  String purpose;
@override@JsonKey(name: 'scheduled_at') final  String? scheduledAt;
@override@JsonKey(name: 'duration_minutes') final  int durationMinutes;
@override@JsonKey() final  String place;
@override@JsonKey(name: 'participant_note') final  String participantNote;
@override@JsonKey(name: 'my_role') final  String? myRole;

/// Create a copy of HrMeeting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HrMeetingCopyWith<_HrMeeting> get copyWith => __$HrMeetingCopyWithImpl<_HrMeeting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HrMeetingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HrMeeting&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.kindLabel, kindLabel) || other.kindLabel == kindLabel)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.place, place) || other.place == place)&&(identical(other.participantNote, participantNote) || other.participantNote == participantNote)&&(identical(other.myRole, myRole) || other.myRole == myRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,kindLabel,purpose,scheduledAt,durationMinutes,place,participantNote,myRole);
}

@override
String toString() {
    return 'HrMeeting(id: $id, kind: $kind, kindLabel: $kindLabel, purpose: $purpose, scheduledAt: $scheduledAt, durationMinutes: $durationMinutes, place: $place, participantNote: $participantNote, myRole: $myRole)';
}


}

/// @nodoc
abstract mixin class _$HrMeetingCopyWith<$Res> implements $HrMeetingCopyWith<$Res> {
  factory _$HrMeetingCopyWith(_HrMeeting value, $Res Function(_HrMeeting) _then) = __$HrMeetingCopyWithImpl;
@override @useResult
$Res call({
 int id, String kind,@JsonKey(name: 'kind_label') String kindLabel, String purpose,@JsonKey(name: 'scheduled_at') String? scheduledAt,@JsonKey(name: 'duration_minutes') int durationMinutes, String place,@JsonKey(name: 'participant_note') String participantNote,@JsonKey(name: 'my_role') String? myRole
});




}
/// @nodoc
class __$HrMeetingCopyWithImpl<$Res>
    implements _$HrMeetingCopyWith<$Res> {
  __$HrMeetingCopyWithImpl(this._self, this._then);

  final _HrMeeting _self;
  final $Res Function(_HrMeeting) _then;

/// Create a copy of HrMeeting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? kindLabel = null,Object? purpose = null,Object? scheduledAt = freezed,Object? durationMinutes = null,Object? place = null,Object? participantNote = null,Object? myRole = freezed,}) {
  return _then(_HrMeeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,participantNote: null == participantNote ? _self.participantNote : participantNote // ignore: cast_nullable_to_non_nullable
as String,myRole: freezed == myRole ? _self.myRole : myRole // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$HrNotice {

 int get id; String get title; String get body;@JsonKey(name: 'sent_at') String? get sentAt; bool get read;
/// Create a copy of HrNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HrNoticeCopyWith<HrNotice> get copyWith => _$HrNoticeCopyWithImpl<HrNotice>(this as HrNotice, _$identity);

  /// Serializes this HrNotice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HrNotice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HrNotice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.sentAt, _this.sentAt) || other.sentAt == _this.sentAt)&&(identical(other.read, _this.read) || other.read == _this.read));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HrNotice;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,_this.sentAt,_this.read);
}

@override
String toString() {
  final _this = this as HrNotice;
  return 'HrNotice(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, sentAt: ${_this.sentAt}, read: ${_this.read})';
}


}

/// @nodoc
abstract mixin class $HrNoticeCopyWith<$Res>  {
  factory $HrNoticeCopyWith(HrNotice value, $Res Function(HrNotice) _then) = _$HrNoticeCopyWithImpl;
@useResult
$Res call({
 int id, String title, String body,@JsonKey(name: 'sent_at') String? sentAt, bool read
});




}
/// @nodoc
class _$HrNoticeCopyWithImpl<$Res>
    implements $HrNoticeCopyWith<$Res> {
  _$HrNoticeCopyWithImpl(this._self, this._then);

  final HrNotice _self;
  final $Res Function(HrNotice) _then;

/// Create a copy of HrNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? sentAt = freezed,Object? read = null,}) {
  return _then(HrNotice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HrNotice].
extension HrNoticePatterns on HrNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HrNotice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HrNotice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HrNotice value)  $default,){
final _that = this;
switch (_that) {
case _HrNotice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HrNotice value)?  $default,){
final _that = this;
switch (_that) {
case _HrNotice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String body, @JsonKey(name: 'sent_at')  String? sentAt,  bool read)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HrNotice() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.sentAt,_that.read);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String body, @JsonKey(name: 'sent_at')  String? sentAt,  bool read)  $default,) {final _that = this;
switch (_that) {
case _HrNotice():
return $default(_that.id,_that.title,_that.body,_that.sentAt,_that.read);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String body, @JsonKey(name: 'sent_at')  String? sentAt,  bool read)?  $default,) {final _that = this;
switch (_that) {
case _HrNotice() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.sentAt,_that.read);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HrNotice implements HrNotice {
  const _HrNotice({required this.id, this.title = '', this.body = '', @JsonKey(name: 'sent_at') this.sentAt, this.read = false});
  factory _HrNotice.fromJson(Map<String, dynamic> json) => _$HrNoticeFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String body;
@override@JsonKey(name: 'sent_at') final  String? sentAt;
@override@JsonKey() final  bool read;

/// Create a copy of HrNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HrNoticeCopyWith<_HrNotice> get copyWith => __$HrNoticeCopyWithImpl<_HrNotice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HrNoticeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HrNotice&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.read, read) || other.read == read));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,sentAt,read);
}

@override
String toString() {
    return 'HrNotice(id: $id, title: $title, body: $body, sentAt: $sentAt, read: $read)';
}


}

/// @nodoc
abstract mixin class _$HrNoticeCopyWith<$Res> implements $HrNoticeCopyWith<$Res> {
  factory _$HrNoticeCopyWith(_HrNotice value, $Res Function(_HrNotice) _then) = __$HrNoticeCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String body,@JsonKey(name: 'sent_at') String? sentAt, bool read
});




}
/// @nodoc
class __$HrNoticeCopyWithImpl<$Res>
    implements _$HrNoticeCopyWith<$Res> {
  __$HrNoticeCopyWithImpl(this._self, this._then);

  final _HrNotice _self;
  final $Res Function(_HrNotice) _then;

/// Create a copy of HrNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? sentAt = freezed,Object? read = null,}) {
  return _then(_HrNotice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MyHr {

 bool get employee; String get from; String get to;@JsonKey(name: 'missing_checkouts') int get missingCheckouts; List<GateDay> get days; List<HrMeeting> get meetings; List<HrNotice> get notices;
/// Create a copy of MyHr
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyHrCopyWith<MyHr> get copyWith => _$MyHrCopyWithImpl<MyHr>(this as MyHr, _$identity);

  /// Serializes this MyHr to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyHr;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyHr&&(identical(other.employee, _this.employee) || other.employee == _this.employee)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.missingCheckouts, _this.missingCheckouts) || other.missingCheckouts == _this.missingCheckouts)&&const DeepCollectionEquality().equals(other.days, _this.days)&&const DeepCollectionEquality().equals(other.meetings, _this.meetings)&&const DeepCollectionEquality().equals(other.notices, _this.notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyHr;
  return Object.hash(runtimeType,_this.employee,_this.from,_this.to,_this.missingCheckouts,const DeepCollectionEquality().hash(_this.days),const DeepCollectionEquality().hash(_this.meetings),const DeepCollectionEquality().hash(_this.notices));
}

@override
String toString() {
  final _this = this as MyHr;
  return 'MyHr(employee: ${_this.employee}, from: ${_this.from}, to: ${_this.to}, missingCheckouts: ${_this.missingCheckouts}, days: ${_this.days}, meetings: ${_this.meetings}, notices: ${_this.notices})';
}


}

/// @nodoc
abstract mixin class $MyHrCopyWith<$Res>  {
  factory $MyHrCopyWith(MyHr value, $Res Function(MyHr) _then) = _$MyHrCopyWithImpl;
@useResult
$Res call({
 bool employee, String from, String to,@JsonKey(name: 'missing_checkouts') int missingCheckouts, List<GateDay> days, List<HrMeeting> meetings, List<HrNotice> notices
});




}
/// @nodoc
class _$MyHrCopyWithImpl<$Res>
    implements $MyHrCopyWith<$Res> {
  _$MyHrCopyWithImpl(this._self, this._then);

  final MyHr _self;
  final $Res Function(MyHr) _then;

/// Create a copy of MyHr
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employee = null,Object? from = null,Object? to = null,Object? missingCheckouts = null,Object? days = null,Object? meetings = null,Object? notices = null,}) {
  return _then(MyHr(
employee: null == employee ? _self.employee : employee // ignore: cast_nullable_to_non_nullable
as bool,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,missingCheckouts: null == missingCheckouts ? _self.missingCheckouts : missingCheckouts // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<GateDay>,meetings: null == meetings ? _self.meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<HrMeeting>,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<HrNotice>,
  ));
}

}


/// Adds pattern-matching-related methods to [MyHr].
extension MyHrPatterns on MyHr {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyHr value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyHr() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyHr value)  $default,){
final _that = this;
switch (_that) {
case _MyHr():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyHr value)?  $default,){
final _that = this;
switch (_that) {
case _MyHr() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool employee,  String from,  String to, @JsonKey(name: 'missing_checkouts')  int missingCheckouts,  List<GateDay> days,  List<HrMeeting> meetings,  List<HrNotice> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyHr() when $default != null:
return $default(_that.employee,_that.from,_that.to,_that.missingCheckouts,_that.days,_that.meetings,_that.notices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool employee,  String from,  String to, @JsonKey(name: 'missing_checkouts')  int missingCheckouts,  List<GateDay> days,  List<HrMeeting> meetings,  List<HrNotice> notices)  $default,) {final _that = this;
switch (_that) {
case _MyHr():
return $default(_that.employee,_that.from,_that.to,_that.missingCheckouts,_that.days,_that.meetings,_that.notices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool employee,  String from,  String to, @JsonKey(name: 'missing_checkouts')  int missingCheckouts,  List<GateDay> days,  List<HrMeeting> meetings,  List<HrNotice> notices)?  $default,) {final _that = this;
switch (_that) {
case _MyHr() when $default != null:
return $default(_that.employee,_that.from,_that.to,_that.missingCheckouts,_that.days,_that.meetings,_that.notices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyHr implements MyHr {
  const _MyHr({this.employee = false, this.from = '', this.to = '', @JsonKey(name: 'missing_checkouts') this.missingCheckouts = 0,  List<GateDay> days = const <GateDay>[],  List<HrMeeting> meetings = const <HrMeeting>[],  List<HrNotice> notices = const <HrNotice>[]}): _days = days,_meetings = meetings,_notices = notices;
  factory _MyHr.fromJson(Map<String, dynamic> json) => _$MyHrFromJson(json);

@override@JsonKey() final  bool employee;
@override@JsonKey() final  String from;
@override@JsonKey() final  String to;
@override@JsonKey(name: 'missing_checkouts') final  int missingCheckouts;
 final  List<GateDay> _days;
@override@JsonKey() List<GateDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<HrMeeting> _meetings;
@override@JsonKey() List<HrMeeting> get meetings {
  if (_meetings is EqualUnmodifiableListView) return _meetings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meetings);
}

 final  List<HrNotice> _notices;
@override@JsonKey() List<HrNotice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}


/// Create a copy of MyHr
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyHrCopyWith<_MyHr> get copyWith => __$MyHrCopyWithImpl<_MyHr>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyHrToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyHr&&(identical(other.employee, employee) || other.employee == employee)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.missingCheckouts, missingCheckouts) || other.missingCheckouts == missingCheckouts)&&const DeepCollectionEquality().equals(other.days, _days)&&const DeepCollectionEquality().equals(other.meetings, _meetings)&&const DeepCollectionEquality().equals(other.notices, _notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employee,from,to,missingCheckouts,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_meetings),const DeepCollectionEquality().hash(_notices));
}

@override
String toString() {
    return 'MyHr(employee: $employee, from: $from, to: $to, missingCheckouts: $missingCheckouts, days: $days, meetings: $meetings, notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$MyHrCopyWith<$Res> implements $MyHrCopyWith<$Res> {
  factory _$MyHrCopyWith(_MyHr value, $Res Function(_MyHr) _then) = __$MyHrCopyWithImpl;
@override @useResult
$Res call({
 bool employee, String from, String to,@JsonKey(name: 'missing_checkouts') int missingCheckouts, List<GateDay> days, List<HrMeeting> meetings, List<HrNotice> notices
});




}
/// @nodoc
class __$MyHrCopyWithImpl<$Res>
    implements _$MyHrCopyWith<$Res> {
  __$MyHrCopyWithImpl(this._self, this._then);

  final _MyHr _self;
  final $Res Function(_MyHr) _then;

/// Create a copy of MyHr
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employee = null,Object? from = null,Object? to = null,Object? missingCheckouts = null,Object? days = null,Object? meetings = null,Object? notices = null,}) {
  return _then(_MyHr(
employee: null == employee ? _self.employee : employee // ignore: cast_nullable_to_non_nullable
as bool,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,missingCheckouts: null == missingCheckouts ? _self.missingCheckouts : missingCheckouts // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<GateDay>,meetings: null == meetings ? _self._meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<HrMeeting>,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<HrNotice>,
  ));
}


}

// dart format on
