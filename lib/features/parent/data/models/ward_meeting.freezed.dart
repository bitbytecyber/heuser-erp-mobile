// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ward_meeting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardMeetings {

 List<WardMeeting> get meetings;
/// Create a copy of WardMeetings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardMeetingsCopyWith<WardMeetings> get copyWith => _$WardMeetingsCopyWithImpl<WardMeetings>(this as WardMeetings, _$identity);

  /// Serializes this WardMeetings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardMeetings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardMeetings&&const DeepCollectionEquality().equals(other.meetings, _this.meetings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardMeetings;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.meetings));
}

@override
String toString() {
  final _this = this as WardMeetings;
  return 'WardMeetings(meetings: ${_this.meetings})';
}


}

/// @nodoc
abstract mixin class $WardMeetingsCopyWith<$Res>  {
  factory $WardMeetingsCopyWith(WardMeetings value, $Res Function(WardMeetings) _then) = _$WardMeetingsCopyWithImpl;
@useResult
$Res call({
 List<WardMeeting> meetings
});




}
/// @nodoc
class _$WardMeetingsCopyWithImpl<$Res>
    implements $WardMeetingsCopyWith<$Res> {
  _$WardMeetingsCopyWithImpl(this._self, this._then);

  final WardMeetings _self;
  final $Res Function(WardMeetings) _then;

/// Create a copy of WardMeetings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meetings = null,}) {
  return _then(WardMeetings(
meetings: null == meetings ? _self.meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<WardMeeting>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardMeetings].
extension WardMeetingsPatterns on WardMeetings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardMeetings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardMeetings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardMeetings value)  $default,){
final _that = this;
switch (_that) {
case _WardMeetings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardMeetings value)?  $default,){
final _that = this;
switch (_that) {
case _WardMeetings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardMeeting> meetings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardMeetings() when $default != null:
return $default(_that.meetings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardMeeting> meetings)  $default,) {final _that = this;
switch (_that) {
case _WardMeetings():
return $default(_that.meetings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardMeeting> meetings)?  $default,) {final _that = this;
switch (_that) {
case _WardMeetings() when $default != null:
return $default(_that.meetings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardMeetings implements WardMeetings {
  const _WardMeetings({ List<WardMeeting> meetings = const <WardMeeting>[]}): _meetings = meetings;
  factory _WardMeetings.fromJson(Map<String, dynamic> json) => _$WardMeetingsFromJson(json);

 final  List<WardMeeting> _meetings;
@override@JsonKey() List<WardMeeting> get meetings {
  if (_meetings is EqualUnmodifiableListView) return _meetings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meetings);
}


/// Create a copy of WardMeetings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardMeetingsCopyWith<_WardMeetings> get copyWith => __$WardMeetingsCopyWithImpl<_WardMeetings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardMeetingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardMeetings&&const DeepCollectionEquality().equals(other.meetings, _meetings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_meetings));
}

@override
String toString() {
    return 'WardMeetings(meetings: $meetings)';
}


}

/// @nodoc
abstract mixin class _$WardMeetingsCopyWith<$Res> implements $WardMeetingsCopyWith<$Res> {
  factory _$WardMeetingsCopyWith(_WardMeetings value, $Res Function(_WardMeetings) _then) = __$WardMeetingsCopyWithImpl;
@override @useResult
$Res call({
 List<WardMeeting> meetings
});




}
/// @nodoc
class __$WardMeetingsCopyWithImpl<$Res>
    implements _$WardMeetingsCopyWith<$Res> {
  __$WardMeetingsCopyWithImpl(this._self, this._then);

  final _WardMeetings _self;
  final $Res Function(_WardMeetings) _then;

/// Create a copy of WardMeetings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meetings = null,}) {
  return _then(_WardMeetings(
meetings: null == meetings ? _self._meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<WardMeeting>,
  ));
}


}


/// @nodoc
mixin _$WardMeeting {

 int get id; String get kind;@JsonKey(name: 'kind_label') String get kindLabel; String get purpose; String get rule;/// `to_schedule`, `scheduled`, `held`, `missed`, `cancelled`.
 String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'scheduled_for') String? get scheduledFor;@JsonKey(name: 'held_at') String? get heldAt;@JsonKey(name: 'undertaking_required') bool get undertakingRequired;@JsonKey(name: 'undertaking_signed') bool get undertakingSigned; bool get upcoming;
/// Create a copy of WardMeeting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardMeetingCopyWith<WardMeeting> get copyWith => _$WardMeetingCopyWithImpl<WardMeeting>(this as WardMeeting, _$identity);

  /// Serializes this WardMeeting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardMeeting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardMeeting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.kindLabel, _this.kindLabel) || other.kindLabel == _this.kindLabel)&&(identical(other.purpose, _this.purpose) || other.purpose == _this.purpose)&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.scheduledFor, _this.scheduledFor) || other.scheduledFor == _this.scheduledFor)&&(identical(other.heldAt, _this.heldAt) || other.heldAt == _this.heldAt)&&(identical(other.undertakingRequired, _this.undertakingRequired) || other.undertakingRequired == _this.undertakingRequired)&&(identical(other.undertakingSigned, _this.undertakingSigned) || other.undertakingSigned == _this.undertakingSigned)&&(identical(other.upcoming, _this.upcoming) || other.upcoming == _this.upcoming));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardMeeting;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.kindLabel,_this.purpose,_this.rule,_this.status,_this.statusLabel,_this.scheduledFor,_this.heldAt,_this.undertakingRequired,_this.undertakingSigned,_this.upcoming);
}

@override
String toString() {
  final _this = this as WardMeeting;
  return 'WardMeeting(id: ${_this.id}, kind: ${_this.kind}, kindLabel: ${_this.kindLabel}, purpose: ${_this.purpose}, rule: ${_this.rule}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, scheduledFor: ${_this.scheduledFor}, heldAt: ${_this.heldAt}, undertakingRequired: ${_this.undertakingRequired}, undertakingSigned: ${_this.undertakingSigned}, upcoming: ${_this.upcoming})';
}


}

/// @nodoc
abstract mixin class $WardMeetingCopyWith<$Res>  {
  factory $WardMeetingCopyWith(WardMeeting value, $Res Function(WardMeeting) _then) = _$WardMeetingCopyWithImpl;
@useResult
$Res call({
 int id, String kind,@JsonKey(name: 'kind_label') String kindLabel, String purpose, String rule, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'scheduled_for') String? scheduledFor,@JsonKey(name: 'held_at') String? heldAt,@JsonKey(name: 'undertaking_required') bool undertakingRequired,@JsonKey(name: 'undertaking_signed') bool undertakingSigned, bool upcoming
});




}
/// @nodoc
class _$WardMeetingCopyWithImpl<$Res>
    implements $WardMeetingCopyWith<$Res> {
  _$WardMeetingCopyWithImpl(this._self, this._then);

  final WardMeeting _self;
  final $Res Function(WardMeeting) _then;

/// Create a copy of WardMeeting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? kindLabel = null,Object? purpose = null,Object? rule = null,Object? status = null,Object? statusLabel = null,Object? scheduledFor = freezed,Object? heldAt = freezed,Object? undertakingRequired = null,Object? undertakingSigned = null,Object? upcoming = null,}) {
  return _then(WardMeeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,scheduledFor: freezed == scheduledFor ? _self.scheduledFor : scheduledFor // ignore: cast_nullable_to_non_nullable
as String?,heldAt: freezed == heldAt ? _self.heldAt : heldAt // ignore: cast_nullable_to_non_nullable
as String?,undertakingRequired: null == undertakingRequired ? _self.undertakingRequired : undertakingRequired // ignore: cast_nullable_to_non_nullable
as bool,undertakingSigned: null == undertakingSigned ? _self.undertakingSigned : undertakingSigned // ignore: cast_nullable_to_non_nullable
as bool,upcoming: null == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardMeeting].
extension WardMeetingPatterns on WardMeeting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardMeeting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardMeeting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardMeeting value)  $default,){
final _that = this;
switch (_that) {
case _WardMeeting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardMeeting value)?  $default,){
final _that = this;
switch (_that) {
case _WardMeeting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String purpose,  String rule,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'scheduled_for')  String? scheduledFor, @JsonKey(name: 'held_at')  String? heldAt, @JsonKey(name: 'undertaking_required')  bool undertakingRequired, @JsonKey(name: 'undertaking_signed')  bool undertakingSigned,  bool upcoming)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardMeeting() when $default != null:
return $default(_that.id,_that.kind,_that.kindLabel,_that.purpose,_that.rule,_that.status,_that.statusLabel,_that.scheduledFor,_that.heldAt,_that.undertakingRequired,_that.undertakingSigned,_that.upcoming);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String purpose,  String rule,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'scheduled_for')  String? scheduledFor, @JsonKey(name: 'held_at')  String? heldAt, @JsonKey(name: 'undertaking_required')  bool undertakingRequired, @JsonKey(name: 'undertaking_signed')  bool undertakingSigned,  bool upcoming)  $default,) {final _that = this;
switch (_that) {
case _WardMeeting():
return $default(_that.id,_that.kind,_that.kindLabel,_that.purpose,_that.rule,_that.status,_that.statusLabel,_that.scheduledFor,_that.heldAt,_that.undertakingRequired,_that.undertakingSigned,_that.upcoming);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String purpose,  String rule,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'scheduled_for')  String? scheduledFor, @JsonKey(name: 'held_at')  String? heldAt, @JsonKey(name: 'undertaking_required')  bool undertakingRequired, @JsonKey(name: 'undertaking_signed')  bool undertakingSigned,  bool upcoming)?  $default,) {final _that = this;
switch (_that) {
case _WardMeeting() when $default != null:
return $default(_that.id,_that.kind,_that.kindLabel,_that.purpose,_that.rule,_that.status,_that.statusLabel,_that.scheduledFor,_that.heldAt,_that.undertakingRequired,_that.undertakingSigned,_that.upcoming);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardMeeting extends WardMeeting {
  const _WardMeeting({required this.id, this.kind = '', @JsonKey(name: 'kind_label') this.kindLabel = '', this.purpose = '', this.rule = '', this.status = '', @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'scheduled_for') this.scheduledFor, @JsonKey(name: 'held_at') this.heldAt, @JsonKey(name: 'undertaking_required') this.undertakingRequired = false, @JsonKey(name: 'undertaking_signed') this.undertakingSigned = false, this.upcoming = false}): super._();
  factory _WardMeeting.fromJson(Map<String, dynamic> json) => _$WardMeetingFromJson(json);

@override final  int id;
@override@JsonKey() final  String kind;
@override@JsonKey(name: 'kind_label') final  String kindLabel;
@override@JsonKey() final  String purpose;
@override@JsonKey() final  String rule;
/// `to_schedule`, `scheduled`, `held`, `missed`, `cancelled`.
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'scheduled_for') final  String? scheduledFor;
@override@JsonKey(name: 'held_at') final  String? heldAt;
@override@JsonKey(name: 'undertaking_required') final  bool undertakingRequired;
@override@JsonKey(name: 'undertaking_signed') final  bool undertakingSigned;
@override@JsonKey() final  bool upcoming;

/// Create a copy of WardMeeting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardMeetingCopyWith<_WardMeeting> get copyWith => __$WardMeetingCopyWithImpl<_WardMeeting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardMeetingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardMeeting&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.kindLabel, kindLabel) || other.kindLabel == kindLabel)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.scheduledFor, scheduledFor) || other.scheduledFor == scheduledFor)&&(identical(other.heldAt, heldAt) || other.heldAt == heldAt)&&(identical(other.undertakingRequired, undertakingRequired) || other.undertakingRequired == undertakingRequired)&&(identical(other.undertakingSigned, undertakingSigned) || other.undertakingSigned == undertakingSigned)&&(identical(other.upcoming, upcoming) || other.upcoming == upcoming));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,kindLabel,purpose,rule,status,statusLabel,scheduledFor,heldAt,undertakingRequired,undertakingSigned,upcoming);
}

@override
String toString() {
    return 'WardMeeting(id: $id, kind: $kind, kindLabel: $kindLabel, purpose: $purpose, rule: $rule, status: $status, statusLabel: $statusLabel, scheduledFor: $scheduledFor, heldAt: $heldAt, undertakingRequired: $undertakingRequired, undertakingSigned: $undertakingSigned, upcoming: $upcoming)';
}


}

/// @nodoc
abstract mixin class _$WardMeetingCopyWith<$Res> implements $WardMeetingCopyWith<$Res> {
  factory _$WardMeetingCopyWith(_WardMeeting value, $Res Function(_WardMeeting) _then) = __$WardMeetingCopyWithImpl;
@override @useResult
$Res call({
 int id, String kind,@JsonKey(name: 'kind_label') String kindLabel, String purpose, String rule, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'scheduled_for') String? scheduledFor,@JsonKey(name: 'held_at') String? heldAt,@JsonKey(name: 'undertaking_required') bool undertakingRequired,@JsonKey(name: 'undertaking_signed') bool undertakingSigned, bool upcoming
});




}
/// @nodoc
class __$WardMeetingCopyWithImpl<$Res>
    implements _$WardMeetingCopyWith<$Res> {
  __$WardMeetingCopyWithImpl(this._self, this._then);

  final _WardMeeting _self;
  final $Res Function(_WardMeeting) _then;

/// Create a copy of WardMeeting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? kindLabel = null,Object? purpose = null,Object? rule = null,Object? status = null,Object? statusLabel = null,Object? scheduledFor = freezed,Object? heldAt = freezed,Object? undertakingRequired = null,Object? undertakingSigned = null,Object? upcoming = null,}) {
  return _then(_WardMeeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,scheduledFor: freezed == scheduledFor ? _self.scheduledFor : scheduledFor // ignore: cast_nullable_to_non_nullable
as String?,heldAt: freezed == heldAt ? _self.heldAt : heldAt // ignore: cast_nullable_to_non_nullable
as String?,undertakingRequired: null == undertakingRequired ? _self.undertakingRequired : undertakingRequired // ignore: cast_nullable_to_non_nullable
as bool,undertakingSigned: null == undertakingSigned ? _self.undertakingSigned : undertakingSigned // ignore: cast_nullable_to_non_nullable
as bool,upcoming: null == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
