// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_counselling.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentCounselling {

 String? get counsellor; List<CounsellingMeeting> get upcoming; List<CounsellingMeeting> get past; List<Commitment> get commitments;
/// Create a copy of StudentCounselling
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentCounsellingCopyWith<StudentCounselling> get copyWith => _$StudentCounsellingCopyWithImpl<StudentCounselling>(this as StudentCounselling, _$identity);

  /// Serializes this StudentCounselling to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentCounselling;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentCounselling&&(identical(other.counsellor, _this.counsellor) || other.counsellor == _this.counsellor)&&const DeepCollectionEquality().equals(other.upcoming, _this.upcoming)&&const DeepCollectionEquality().equals(other.past, _this.past)&&const DeepCollectionEquality().equals(other.commitments, _this.commitments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentCounselling;
  return Object.hash(runtimeType,_this.counsellor,const DeepCollectionEquality().hash(_this.upcoming),const DeepCollectionEquality().hash(_this.past),const DeepCollectionEquality().hash(_this.commitments));
}

@override
String toString() {
  final _this = this as StudentCounselling;
  return 'StudentCounselling(counsellor: ${_this.counsellor}, upcoming: ${_this.upcoming}, past: ${_this.past}, commitments: ${_this.commitments})';
}


}

/// @nodoc
abstract mixin class $StudentCounsellingCopyWith<$Res>  {
  factory $StudentCounsellingCopyWith(StudentCounselling value, $Res Function(StudentCounselling) _then) = _$StudentCounsellingCopyWithImpl;
@useResult
$Res call({
 String? counsellor, List<CounsellingMeeting> upcoming, List<CounsellingMeeting> past, List<Commitment> commitments
});




}
/// @nodoc
class _$StudentCounsellingCopyWithImpl<$Res>
    implements $StudentCounsellingCopyWith<$Res> {
  _$StudentCounsellingCopyWithImpl(this._self, this._then);

  final StudentCounselling _self;
  final $Res Function(StudentCounselling) _then;

/// Create a copy of StudentCounselling
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? counsellor = freezed,Object? upcoming = null,Object? past = null,Object? commitments = null,}) {
  return _then(StudentCounselling(
counsellor: freezed == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String?,upcoming: null == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<CounsellingMeeting>,past: null == past ? _self.past : past // ignore: cast_nullable_to_non_nullable
as List<CounsellingMeeting>,commitments: null == commitments ? _self.commitments : commitments // ignore: cast_nullable_to_non_nullable
as List<Commitment>,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentCounselling].
extension StudentCounsellingPatterns on StudentCounselling {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentCounselling value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentCounselling() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentCounselling value)  $default,){
final _that = this;
switch (_that) {
case _StudentCounselling():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentCounselling value)?  $default,){
final _that = this;
switch (_that) {
case _StudentCounselling() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? counsellor,  List<CounsellingMeeting> upcoming,  List<CounsellingMeeting> past,  List<Commitment> commitments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentCounselling() when $default != null:
return $default(_that.counsellor,_that.upcoming,_that.past,_that.commitments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? counsellor,  List<CounsellingMeeting> upcoming,  List<CounsellingMeeting> past,  List<Commitment> commitments)  $default,) {final _that = this;
switch (_that) {
case _StudentCounselling():
return $default(_that.counsellor,_that.upcoming,_that.past,_that.commitments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? counsellor,  List<CounsellingMeeting> upcoming,  List<CounsellingMeeting> past,  List<Commitment> commitments)?  $default,) {final _that = this;
switch (_that) {
case _StudentCounselling() when $default != null:
return $default(_that.counsellor,_that.upcoming,_that.past,_that.commitments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentCounselling implements StudentCounselling {
  const _StudentCounselling({this.counsellor,  List<CounsellingMeeting> upcoming = const <CounsellingMeeting>[],  List<CounsellingMeeting> past = const <CounsellingMeeting>[],  List<Commitment> commitments = const <Commitment>[]}): _upcoming = upcoming,_past = past,_commitments = commitments;
  factory _StudentCounselling.fromJson(Map<String, dynamic> json) => _$StudentCounsellingFromJson(json);

@override final  String? counsellor;
 final  List<CounsellingMeeting> _upcoming;
@override@JsonKey() List<CounsellingMeeting> get upcoming {
  if (_upcoming is EqualUnmodifiableListView) return _upcoming;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upcoming);
}

 final  List<CounsellingMeeting> _past;
@override@JsonKey() List<CounsellingMeeting> get past {
  if (_past is EqualUnmodifiableListView) return _past;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_past);
}

 final  List<Commitment> _commitments;
@override@JsonKey() List<Commitment> get commitments {
  if (_commitments is EqualUnmodifiableListView) return _commitments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commitments);
}


/// Create a copy of StudentCounselling
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentCounsellingCopyWith<_StudentCounselling> get copyWith => __$StudentCounsellingCopyWithImpl<_StudentCounselling>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentCounsellingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentCounselling&&(identical(other.counsellor, counsellor) || other.counsellor == counsellor)&&const DeepCollectionEquality().equals(other.upcoming, _upcoming)&&const DeepCollectionEquality().equals(other.past, _past)&&const DeepCollectionEquality().equals(other.commitments, _commitments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,counsellor,const DeepCollectionEquality().hash(_upcoming),const DeepCollectionEquality().hash(_past),const DeepCollectionEquality().hash(_commitments));
}

@override
String toString() {
    return 'StudentCounselling(counsellor: $counsellor, upcoming: $upcoming, past: $past, commitments: $commitments)';
}


}

/// @nodoc
abstract mixin class _$StudentCounsellingCopyWith<$Res> implements $StudentCounsellingCopyWith<$Res> {
  factory _$StudentCounsellingCopyWith(_StudentCounselling value, $Res Function(_StudentCounselling) _then) = __$StudentCounsellingCopyWithImpl;
@override @useResult
$Res call({
 String? counsellor, List<CounsellingMeeting> upcoming, List<CounsellingMeeting> past, List<Commitment> commitments
});




}
/// @nodoc
class __$StudentCounsellingCopyWithImpl<$Res>
    implements _$StudentCounsellingCopyWith<$Res> {
  __$StudentCounsellingCopyWithImpl(this._self, this._then);

  final _StudentCounselling _self;
  final $Res Function(_StudentCounselling) _then;

/// Create a copy of StudentCounselling
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? counsellor = freezed,Object? upcoming = null,Object? past = null,Object? commitments = null,}) {
  return _then(_StudentCounselling(
counsellor: freezed == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String?,upcoming: null == upcoming ? _self._upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<CounsellingMeeting>,past: null == past ? _self._past : past // ignore: cast_nullable_to_non_nullable
as List<CounsellingMeeting>,commitments: null == commitments ? _self._commitments : commitments // ignore: cast_nullable_to_non_nullable
as List<Commitment>,
  ));
}


}


/// @nodoc
mixin _$CounsellingMeeting {

 int get id;/// `wellness`, `academic` or `career`.
@JsonKey(name: 'session_type') String get sessionType;@JsonKey(name: 'type_label') String get typeLabel;/// `proposed`, `held`, `missed` or `cancelled`.
 String get status;@JsonKey(name: 'status_label') String get statusLabel; String get topic;@JsonKey(name: 'scheduled_at') String? get scheduledAt; String get place;@JsonKey(name: 'held_on') String? get heldOn; String? get counsellor;/// What the counsellor wrote for the student (held sessions only).
@JsonKey(name: 'student_note') String get studentNote;
/// Create a copy of CounsellingMeeting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounsellingMeetingCopyWith<CounsellingMeeting> get copyWith => _$CounsellingMeetingCopyWithImpl<CounsellingMeeting>(this as CounsellingMeeting, _$identity);

  /// Serializes this CounsellingMeeting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CounsellingMeeting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingMeeting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sessionType, _this.sessionType) || other.sessionType == _this.sessionType)&&(identical(other.typeLabel, _this.typeLabel) || other.typeLabel == _this.typeLabel)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.heldOn, _this.heldOn) || other.heldOn == _this.heldOn)&&(identical(other.counsellor, _this.counsellor) || other.counsellor == _this.counsellor)&&(identical(other.studentNote, _this.studentNote) || other.studentNote == _this.studentNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CounsellingMeeting;
  return Object.hash(runtimeType,_this.id,_this.sessionType,_this.typeLabel,_this.status,_this.statusLabel,_this.topic,_this.scheduledAt,_this.place,_this.heldOn,_this.counsellor,_this.studentNote);
}

@override
String toString() {
  final _this = this as CounsellingMeeting;
  return 'CounsellingMeeting(id: ${_this.id}, sessionType: ${_this.sessionType}, typeLabel: ${_this.typeLabel}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, topic: ${_this.topic}, scheduledAt: ${_this.scheduledAt}, place: ${_this.place}, heldOn: ${_this.heldOn}, counsellor: ${_this.counsellor}, studentNote: ${_this.studentNote})';
}


}

/// @nodoc
abstract mixin class $CounsellingMeetingCopyWith<$Res>  {
  factory $CounsellingMeetingCopyWith(CounsellingMeeting value, $Res Function(CounsellingMeeting) _then) = _$CounsellingMeetingCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'session_type') String sessionType,@JsonKey(name: 'type_label') String typeLabel, String status,@JsonKey(name: 'status_label') String statusLabel, String topic,@JsonKey(name: 'scheduled_at') String? scheduledAt, String place,@JsonKey(name: 'held_on') String? heldOn, String? counsellor,@JsonKey(name: 'student_note') String studentNote
});




}
/// @nodoc
class _$CounsellingMeetingCopyWithImpl<$Res>
    implements $CounsellingMeetingCopyWith<$Res> {
  _$CounsellingMeetingCopyWithImpl(this._self, this._then);

  final CounsellingMeeting _self;
  final $Res Function(CounsellingMeeting) _then;

/// Create a copy of CounsellingMeeting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sessionType = null,Object? typeLabel = null,Object? status = null,Object? statusLabel = null,Object? topic = null,Object? scheduledAt = freezed,Object? place = null,Object? heldOn = freezed,Object? counsellor = freezed,Object? studentNote = null,}) {
  return _then(CounsellingMeeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sessionType: null == sessionType ? _self.sessionType : sessionType // ignore: cast_nullable_to_non_nullable
as String,typeLabel: null == typeLabel ? _self.typeLabel : typeLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as String?,counsellor: freezed == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String?,studentNote: null == studentNote ? _self.studentNote : studentNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CounsellingMeeting].
extension CounsellingMeetingPatterns on CounsellingMeeting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CounsellingMeeting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CounsellingMeeting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CounsellingMeeting value)  $default,){
final _that = this;
switch (_that) {
case _CounsellingMeeting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CounsellingMeeting value)?  $default,){
final _that = this;
switch (_that) {
case _CounsellingMeeting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'session_type')  String sessionType, @JsonKey(name: 'type_label')  String typeLabel,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String topic, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String place, @JsonKey(name: 'held_on')  String? heldOn,  String? counsellor, @JsonKey(name: 'student_note')  String studentNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CounsellingMeeting() when $default != null:
return $default(_that.id,_that.sessionType,_that.typeLabel,_that.status,_that.statusLabel,_that.topic,_that.scheduledAt,_that.place,_that.heldOn,_that.counsellor,_that.studentNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'session_type')  String sessionType, @JsonKey(name: 'type_label')  String typeLabel,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String topic, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String place, @JsonKey(name: 'held_on')  String? heldOn,  String? counsellor, @JsonKey(name: 'student_note')  String studentNote)  $default,) {final _that = this;
switch (_that) {
case _CounsellingMeeting():
return $default(_that.id,_that.sessionType,_that.typeLabel,_that.status,_that.statusLabel,_that.topic,_that.scheduledAt,_that.place,_that.heldOn,_that.counsellor,_that.studentNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'session_type')  String sessionType, @JsonKey(name: 'type_label')  String typeLabel,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String topic, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String place, @JsonKey(name: 'held_on')  String? heldOn,  String? counsellor, @JsonKey(name: 'student_note')  String studentNote)?  $default,) {final _that = this;
switch (_that) {
case _CounsellingMeeting() when $default != null:
return $default(_that.id,_that.sessionType,_that.typeLabel,_that.status,_that.statusLabel,_that.topic,_that.scheduledAt,_that.place,_that.heldOn,_that.counsellor,_that.studentNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CounsellingMeeting implements CounsellingMeeting {
  const _CounsellingMeeting({required this.id, @JsonKey(name: 'session_type') this.sessionType = '', @JsonKey(name: 'type_label') this.typeLabel = '', this.status = '', @JsonKey(name: 'status_label') this.statusLabel = '', this.topic = '', @JsonKey(name: 'scheduled_at') this.scheduledAt, this.place = '', @JsonKey(name: 'held_on') this.heldOn, this.counsellor, @JsonKey(name: 'student_note') this.studentNote = ''});
  factory _CounsellingMeeting.fromJson(Map<String, dynamic> json) => _$CounsellingMeetingFromJson(json);

@override final  int id;
/// `wellness`, `academic` or `career`.
@override@JsonKey(name: 'session_type') final  String sessionType;
@override@JsonKey(name: 'type_label') final  String typeLabel;
/// `proposed`, `held`, `missed` or `cancelled`.
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey() final  String topic;
@override@JsonKey(name: 'scheduled_at') final  String? scheduledAt;
@override@JsonKey() final  String place;
@override@JsonKey(name: 'held_on') final  String? heldOn;
@override final  String? counsellor;
/// What the counsellor wrote for the student (held sessions only).
@override@JsonKey(name: 'student_note') final  String studentNote;

/// Create a copy of CounsellingMeeting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CounsellingMeetingCopyWith<_CounsellingMeeting> get copyWith => __$CounsellingMeetingCopyWithImpl<_CounsellingMeeting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CounsellingMeetingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CounsellingMeeting&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionType, sessionType) || other.sessionType == sessionType)&&(identical(other.typeLabel, typeLabel) || other.typeLabel == typeLabel)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.place, place) || other.place == place)&&(identical(other.heldOn, heldOn) || other.heldOn == heldOn)&&(identical(other.counsellor, counsellor) || other.counsellor == counsellor)&&(identical(other.studentNote, studentNote) || other.studentNote == studentNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,sessionType,typeLabel,status,statusLabel,topic,scheduledAt,place,heldOn,counsellor,studentNote);
}

@override
String toString() {
    return 'CounsellingMeeting(id: $id, sessionType: $sessionType, typeLabel: $typeLabel, status: $status, statusLabel: $statusLabel, topic: $topic, scheduledAt: $scheduledAt, place: $place, heldOn: $heldOn, counsellor: $counsellor, studentNote: $studentNote)';
}


}

/// @nodoc
abstract mixin class _$CounsellingMeetingCopyWith<$Res> implements $CounsellingMeetingCopyWith<$Res> {
  factory _$CounsellingMeetingCopyWith(_CounsellingMeeting value, $Res Function(_CounsellingMeeting) _then) = __$CounsellingMeetingCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'session_type') String sessionType,@JsonKey(name: 'type_label') String typeLabel, String status,@JsonKey(name: 'status_label') String statusLabel, String topic,@JsonKey(name: 'scheduled_at') String? scheduledAt, String place,@JsonKey(name: 'held_on') String? heldOn, String? counsellor,@JsonKey(name: 'student_note') String studentNote
});




}
/// @nodoc
class __$CounsellingMeetingCopyWithImpl<$Res>
    implements _$CounsellingMeetingCopyWith<$Res> {
  __$CounsellingMeetingCopyWithImpl(this._self, this._then);

  final _CounsellingMeeting _self;
  final $Res Function(_CounsellingMeeting) _then;

/// Create a copy of CounsellingMeeting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sessionType = null,Object? typeLabel = null,Object? status = null,Object? statusLabel = null,Object? topic = null,Object? scheduledAt = freezed,Object? place = null,Object? heldOn = freezed,Object? counsellor = freezed,Object? studentNote = null,}) {
  return _then(_CounsellingMeeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sessionType: null == sessionType ? _self.sessionType : sessionType // ignore: cast_nullable_to_non_nullable
as String,typeLabel: null == typeLabel ? _self.typeLabel : typeLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as String?,counsellor: freezed == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String?,studentNote: null == studentNote ? _self.studentNote : studentNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Commitment {

 int get id; int? get session; String get what;@JsonKey(name: 'due_on') String? get dueOn; String get consequence;@JsonKey(unknownEnumValue: CommitmentStatus.unknown) CommitmentStatus get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'answer_by') String? get answerBy;@JsonKey(name: 'responded_at') String? get respondedAt;@JsonKey(name: 'reject_reason') String get rejectReason;@JsonKey(name: 'closed_at') String? get closedAt;@JsonKey(name: 'close_note') String get closeNote; int? get revises;/// The session it was agreed in. Absent from older cached payloads.
@JsonKey(name: 'session_info') CommitmentSession? get sessionInfo;
/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommitmentCopyWith<Commitment> get copyWith => _$CommitmentCopyWithImpl<Commitment>(this as Commitment, _$identity);

  /// Serializes this Commitment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Commitment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Commitment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.what, _this.what) || other.what == _this.what)&&(identical(other.dueOn, _this.dueOn) || other.dueOn == _this.dueOn)&&(identical(other.consequence, _this.consequence) || other.consequence == _this.consequence)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.answerBy, _this.answerBy) || other.answerBy == _this.answerBy)&&(identical(other.respondedAt, _this.respondedAt) || other.respondedAt == _this.respondedAt)&&(identical(other.rejectReason, _this.rejectReason) || other.rejectReason == _this.rejectReason)&&(identical(other.closedAt, _this.closedAt) || other.closedAt == _this.closedAt)&&(identical(other.closeNote, _this.closeNote) || other.closeNote == _this.closeNote)&&(identical(other.revises, _this.revises) || other.revises == _this.revises)&&(identical(other.sessionInfo, _this.sessionInfo) || other.sessionInfo == _this.sessionInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Commitment;
  return Object.hash(runtimeType,_this.id,_this.session,_this.what,_this.dueOn,_this.consequence,_this.status,_this.statusLabel,_this.answerBy,_this.respondedAt,_this.rejectReason,_this.closedAt,_this.closeNote,_this.revises,_this.sessionInfo);
}

@override
String toString() {
  final _this = this as Commitment;
  return 'Commitment(id: ${_this.id}, session: ${_this.session}, what: ${_this.what}, dueOn: ${_this.dueOn}, consequence: ${_this.consequence}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, answerBy: ${_this.answerBy}, respondedAt: ${_this.respondedAt}, rejectReason: ${_this.rejectReason}, closedAt: ${_this.closedAt}, closeNote: ${_this.closeNote}, revises: ${_this.revises}, sessionInfo: ${_this.sessionInfo})';
}


}

/// @nodoc
abstract mixin class $CommitmentCopyWith<$Res>  {
  factory $CommitmentCopyWith(Commitment value, $Res Function(Commitment) _then) = _$CommitmentCopyWithImpl;
@useResult
$Res call({
 int id, int? session, String what,@JsonKey(name: 'due_on') String? dueOn, String consequence,@JsonKey(unknownEnumValue: CommitmentStatus.unknown) CommitmentStatus status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'answer_by') String? answerBy,@JsonKey(name: 'responded_at') String? respondedAt,@JsonKey(name: 'reject_reason') String rejectReason,@JsonKey(name: 'closed_at') String? closedAt,@JsonKey(name: 'close_note') String closeNote, int? revises,@JsonKey(name: 'session_info') CommitmentSession? sessionInfo
});


$CommitmentSessionCopyWith<$Res>? get sessionInfo;

}
/// @nodoc
class _$CommitmentCopyWithImpl<$Res>
    implements $CommitmentCopyWith<$Res> {
  _$CommitmentCopyWithImpl(this._self, this._then);

  final Commitment _self;
  final $Res Function(Commitment) _then;

/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? session = freezed,Object? what = null,Object? dueOn = freezed,Object? consequence = null,Object? status = null,Object? statusLabel = null,Object? answerBy = freezed,Object? respondedAt = freezed,Object? rejectReason = null,Object? closedAt = freezed,Object? closeNote = null,Object? revises = freezed,Object? sessionInfo = freezed,}) {
  return _then(Commitment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as int?,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,dueOn: freezed == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as String?,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommitmentStatus,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,answerBy: freezed == answerBy ? _self.answerBy : answerBy // ignore: cast_nullable_to_non_nullable
as String?,respondedAt: freezed == respondedAt ? _self.respondedAt : respondedAt // ignore: cast_nullable_to_non_nullable
as String?,rejectReason: null == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as String?,closeNote: null == closeNote ? _self.closeNote : closeNote // ignore: cast_nullable_to_non_nullable
as String,revises: freezed == revises ? _self.revises : revises // ignore: cast_nullable_to_non_nullable
as int?,sessionInfo: freezed == sessionInfo ? _self.sessionInfo : sessionInfo // ignore: cast_nullable_to_non_nullable
as CommitmentSession?,
  ));
}
/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommitmentSessionCopyWith<$Res>? get sessionInfo {
    if (_self.sessionInfo == null) {
    return null;
  }

  return $CommitmentSessionCopyWith<$Res>(_self.sessionInfo!, (value) {
    return _then(_self.copyWith(sessionInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [Commitment].
extension CommitmentPatterns on Commitment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Commitment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Commitment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Commitment value)  $default,){
final _that = this;
switch (_that) {
case _Commitment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Commitment value)?  $default,){
final _that = this;
switch (_that) {
case _Commitment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? session,  String what, @JsonKey(name: 'due_on')  String? dueOn,  String consequence, @JsonKey(unknownEnumValue: CommitmentStatus.unknown)  CommitmentStatus status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'answer_by')  String? answerBy, @JsonKey(name: 'responded_at')  String? respondedAt, @JsonKey(name: 'reject_reason')  String rejectReason, @JsonKey(name: 'closed_at')  String? closedAt, @JsonKey(name: 'close_note')  String closeNote,  int? revises, @JsonKey(name: 'session_info')  CommitmentSession? sessionInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Commitment() when $default != null:
return $default(_that.id,_that.session,_that.what,_that.dueOn,_that.consequence,_that.status,_that.statusLabel,_that.answerBy,_that.respondedAt,_that.rejectReason,_that.closedAt,_that.closeNote,_that.revises,_that.sessionInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? session,  String what, @JsonKey(name: 'due_on')  String? dueOn,  String consequence, @JsonKey(unknownEnumValue: CommitmentStatus.unknown)  CommitmentStatus status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'answer_by')  String? answerBy, @JsonKey(name: 'responded_at')  String? respondedAt, @JsonKey(name: 'reject_reason')  String rejectReason, @JsonKey(name: 'closed_at')  String? closedAt, @JsonKey(name: 'close_note')  String closeNote,  int? revises, @JsonKey(name: 'session_info')  CommitmentSession? sessionInfo)  $default,) {final _that = this;
switch (_that) {
case _Commitment():
return $default(_that.id,_that.session,_that.what,_that.dueOn,_that.consequence,_that.status,_that.statusLabel,_that.answerBy,_that.respondedAt,_that.rejectReason,_that.closedAt,_that.closeNote,_that.revises,_that.sessionInfo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? session,  String what, @JsonKey(name: 'due_on')  String? dueOn,  String consequence, @JsonKey(unknownEnumValue: CommitmentStatus.unknown)  CommitmentStatus status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'answer_by')  String? answerBy, @JsonKey(name: 'responded_at')  String? respondedAt, @JsonKey(name: 'reject_reason')  String rejectReason, @JsonKey(name: 'closed_at')  String? closedAt, @JsonKey(name: 'close_note')  String closeNote,  int? revises, @JsonKey(name: 'session_info')  CommitmentSession? sessionInfo)?  $default,) {final _that = this;
switch (_that) {
case _Commitment() when $default != null:
return $default(_that.id,_that.session,_that.what,_that.dueOn,_that.consequence,_that.status,_that.statusLabel,_that.answerBy,_that.respondedAt,_that.rejectReason,_that.closedAt,_that.closeNote,_that.revises,_that.sessionInfo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Commitment implements Commitment {
  const _Commitment({required this.id, this.session, this.what = '', @JsonKey(name: 'due_on') this.dueOn, this.consequence = '', @JsonKey(unknownEnumValue: CommitmentStatus.unknown) this.status = CommitmentStatus.awaiting, @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'answer_by') this.answerBy, @JsonKey(name: 'responded_at') this.respondedAt, @JsonKey(name: 'reject_reason') this.rejectReason = '', @JsonKey(name: 'closed_at') this.closedAt, @JsonKey(name: 'close_note') this.closeNote = '', this.revises, @JsonKey(name: 'session_info') this.sessionInfo});
  factory _Commitment.fromJson(Map<String, dynamic> json) => _$CommitmentFromJson(json);

@override final  int id;
@override final  int? session;
@override@JsonKey() final  String what;
@override@JsonKey(name: 'due_on') final  String? dueOn;
@override@JsonKey() final  String consequence;
@override@JsonKey(unknownEnumValue: CommitmentStatus.unknown) final  CommitmentStatus status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'answer_by') final  String? answerBy;
@override@JsonKey(name: 'responded_at') final  String? respondedAt;
@override@JsonKey(name: 'reject_reason') final  String rejectReason;
@override@JsonKey(name: 'closed_at') final  String? closedAt;
@override@JsonKey(name: 'close_note') final  String closeNote;
@override final  int? revises;
/// The session it was agreed in. Absent from older cached payloads.
@override@JsonKey(name: 'session_info') final  CommitmentSession? sessionInfo;

/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommitmentCopyWith<_Commitment> get copyWith => __$CommitmentCopyWithImpl<_Commitment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommitmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Commitment&&(identical(other.id, id) || other.id == id)&&(identical(other.session, session) || other.session == session)&&(identical(other.what, what) || other.what == what)&&(identical(other.dueOn, dueOn) || other.dueOn == dueOn)&&(identical(other.consequence, consequence) || other.consequence == consequence)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.answerBy, answerBy) || other.answerBy == answerBy)&&(identical(other.respondedAt, respondedAt) || other.respondedAt == respondedAt)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&(identical(other.closeNote, closeNote) || other.closeNote == closeNote)&&(identical(other.revises, revises) || other.revises == revises)&&(identical(other.sessionInfo, sessionInfo) || other.sessionInfo == sessionInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,session,what,dueOn,consequence,status,statusLabel,answerBy,respondedAt,rejectReason,closedAt,closeNote,revises,sessionInfo);
}

@override
String toString() {
    return 'Commitment(id: $id, session: $session, what: $what, dueOn: $dueOn, consequence: $consequence, status: $status, statusLabel: $statusLabel, answerBy: $answerBy, respondedAt: $respondedAt, rejectReason: $rejectReason, closedAt: $closedAt, closeNote: $closeNote, revises: $revises, sessionInfo: $sessionInfo)';
}


}

/// @nodoc
abstract mixin class _$CommitmentCopyWith<$Res> implements $CommitmentCopyWith<$Res> {
  factory _$CommitmentCopyWith(_Commitment value, $Res Function(_Commitment) _then) = __$CommitmentCopyWithImpl;
@override @useResult
$Res call({
 int id, int? session, String what,@JsonKey(name: 'due_on') String? dueOn, String consequence,@JsonKey(unknownEnumValue: CommitmentStatus.unknown) CommitmentStatus status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'answer_by') String? answerBy,@JsonKey(name: 'responded_at') String? respondedAt,@JsonKey(name: 'reject_reason') String rejectReason,@JsonKey(name: 'closed_at') String? closedAt,@JsonKey(name: 'close_note') String closeNote, int? revises,@JsonKey(name: 'session_info') CommitmentSession? sessionInfo
});


@override $CommitmentSessionCopyWith<$Res>? get sessionInfo;

}
/// @nodoc
class __$CommitmentCopyWithImpl<$Res>
    implements _$CommitmentCopyWith<$Res> {
  __$CommitmentCopyWithImpl(this._self, this._then);

  final _Commitment _self;
  final $Res Function(_Commitment) _then;

/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? session = freezed,Object? what = null,Object? dueOn = freezed,Object? consequence = null,Object? status = null,Object? statusLabel = null,Object? answerBy = freezed,Object? respondedAt = freezed,Object? rejectReason = null,Object? closedAt = freezed,Object? closeNote = null,Object? revises = freezed,Object? sessionInfo = freezed,}) {
  return _then(_Commitment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as int?,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,dueOn: freezed == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as String?,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommitmentStatus,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,answerBy: freezed == answerBy ? _self.answerBy : answerBy // ignore: cast_nullable_to_non_nullable
as String?,respondedAt: freezed == respondedAt ? _self.respondedAt : respondedAt // ignore: cast_nullable_to_non_nullable
as String?,rejectReason: null == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as String?,closeNote: null == closeNote ? _self.closeNote : closeNote // ignore: cast_nullable_to_non_nullable
as String,revises: freezed == revises ? _self.revises : revises // ignore: cast_nullable_to_non_nullable
as int?,sessionInfo: freezed == sessionInfo ? _self.sessionInfo : sessionInfo // ignore: cast_nullable_to_non_nullable
as CommitmentSession?,
  ));
}

/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommitmentSessionCopyWith<$Res>? get sessionInfo {
    if (_self.sessionInfo == null) {
    return null;
  }

  return $CommitmentSessionCopyWith<$Res>(_self.sessionInfo!, (value) {
    return _then(_self.copyWith(sessionInfo: value));
  });
}
}


/// @nodoc
mixin _$CommitmentSession {

@JsonKey(name: 'session_type') String get sessionType;@JsonKey(name: 'type_label') String get typeLabel; String get topic;@JsonKey(name: 'held_on') String? get heldOn;@JsonKey(name: 'scheduled_at') String? get scheduledAt;
/// Create a copy of CommitmentSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommitmentSessionCopyWith<CommitmentSession> get copyWith => _$CommitmentSessionCopyWithImpl<CommitmentSession>(this as CommitmentSession, _$identity);

  /// Serializes this CommitmentSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommitmentSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommitmentSession&&(identical(other.sessionType, _this.sessionType) || other.sessionType == _this.sessionType)&&(identical(other.typeLabel, _this.typeLabel) || other.typeLabel == _this.typeLabel)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.heldOn, _this.heldOn) || other.heldOn == _this.heldOn)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommitmentSession;
  return Object.hash(runtimeType,_this.sessionType,_this.typeLabel,_this.topic,_this.heldOn,_this.scheduledAt);
}

@override
String toString() {
  final _this = this as CommitmentSession;
  return 'CommitmentSession(sessionType: ${_this.sessionType}, typeLabel: ${_this.typeLabel}, topic: ${_this.topic}, heldOn: ${_this.heldOn}, scheduledAt: ${_this.scheduledAt})';
}


}

/// @nodoc
abstract mixin class $CommitmentSessionCopyWith<$Res>  {
  factory $CommitmentSessionCopyWith(CommitmentSession value, $Res Function(CommitmentSession) _then) = _$CommitmentSessionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'session_type') String sessionType,@JsonKey(name: 'type_label') String typeLabel, String topic,@JsonKey(name: 'held_on') String? heldOn,@JsonKey(name: 'scheduled_at') String? scheduledAt
});




}
/// @nodoc
class _$CommitmentSessionCopyWithImpl<$Res>
    implements $CommitmentSessionCopyWith<$Res> {
  _$CommitmentSessionCopyWithImpl(this._self, this._then);

  final CommitmentSession _self;
  final $Res Function(CommitmentSession) _then;

/// Create a copy of CommitmentSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionType = null,Object? typeLabel = null,Object? topic = null,Object? heldOn = freezed,Object? scheduledAt = freezed,}) {
  return _then(CommitmentSession(
sessionType: null == sessionType ? _self.sessionType : sessionType // ignore: cast_nullable_to_non_nullable
as String,typeLabel: null == typeLabel ? _self.typeLabel : typeLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommitmentSession].
extension CommitmentSessionPatterns on CommitmentSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommitmentSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommitmentSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommitmentSession value)  $default,){
final _that = this;
switch (_that) {
case _CommitmentSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommitmentSession value)?  $default,){
final _that = this;
switch (_that) {
case _CommitmentSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'session_type')  String sessionType, @JsonKey(name: 'type_label')  String typeLabel,  String topic, @JsonKey(name: 'held_on')  String? heldOn, @JsonKey(name: 'scheduled_at')  String? scheduledAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommitmentSession() when $default != null:
return $default(_that.sessionType,_that.typeLabel,_that.topic,_that.heldOn,_that.scheduledAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'session_type')  String sessionType, @JsonKey(name: 'type_label')  String typeLabel,  String topic, @JsonKey(name: 'held_on')  String? heldOn, @JsonKey(name: 'scheduled_at')  String? scheduledAt)  $default,) {final _that = this;
switch (_that) {
case _CommitmentSession():
return $default(_that.sessionType,_that.typeLabel,_that.topic,_that.heldOn,_that.scheduledAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'session_type')  String sessionType, @JsonKey(name: 'type_label')  String typeLabel,  String topic, @JsonKey(name: 'held_on')  String? heldOn, @JsonKey(name: 'scheduled_at')  String? scheduledAt)?  $default,) {final _that = this;
switch (_that) {
case _CommitmentSession() when $default != null:
return $default(_that.sessionType,_that.typeLabel,_that.topic,_that.heldOn,_that.scheduledAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommitmentSession implements CommitmentSession {
  const _CommitmentSession({@JsonKey(name: 'session_type') this.sessionType = '', @JsonKey(name: 'type_label') this.typeLabel = '', this.topic = '', @JsonKey(name: 'held_on') this.heldOn, @JsonKey(name: 'scheduled_at') this.scheduledAt});
  factory _CommitmentSession.fromJson(Map<String, dynamic> json) => _$CommitmentSessionFromJson(json);

@override@JsonKey(name: 'session_type') final  String sessionType;
@override@JsonKey(name: 'type_label') final  String typeLabel;
@override@JsonKey() final  String topic;
@override@JsonKey(name: 'held_on') final  String? heldOn;
@override@JsonKey(name: 'scheduled_at') final  String? scheduledAt;

/// Create a copy of CommitmentSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommitmentSessionCopyWith<_CommitmentSession> get copyWith => __$CommitmentSessionCopyWithImpl<_CommitmentSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommitmentSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommitmentSession&&(identical(other.sessionType, sessionType) || other.sessionType == sessionType)&&(identical(other.typeLabel, typeLabel) || other.typeLabel == typeLabel)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.heldOn, heldOn) || other.heldOn == heldOn)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessionType,typeLabel,topic,heldOn,scheduledAt);
}

@override
String toString() {
    return 'CommitmentSession(sessionType: $sessionType, typeLabel: $typeLabel, topic: $topic, heldOn: $heldOn, scheduledAt: $scheduledAt)';
}


}

/// @nodoc
abstract mixin class _$CommitmentSessionCopyWith<$Res> implements $CommitmentSessionCopyWith<$Res> {
  factory _$CommitmentSessionCopyWith(_CommitmentSession value, $Res Function(_CommitmentSession) _then) = __$CommitmentSessionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'session_type') String sessionType,@JsonKey(name: 'type_label') String typeLabel, String topic,@JsonKey(name: 'held_on') String? heldOn,@JsonKey(name: 'scheduled_at') String? scheduledAt
});




}
/// @nodoc
class __$CommitmentSessionCopyWithImpl<$Res>
    implements _$CommitmentSessionCopyWith<$Res> {
  __$CommitmentSessionCopyWithImpl(this._self, this._then);

  final _CommitmentSession _self;
  final $Res Function(_CommitmentSession) _then;

/// Create a copy of CommitmentSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionType = null,Object? typeLabel = null,Object? topic = null,Object? heldOn = freezed,Object? scheduledAt = freezed,}) {
  return _then(_CommitmentSession(
sessionType: null == sessionType ? _self.sessionType : sessionType // ignore: cast_nullable_to_non_nullable
as String,typeLabel: null == typeLabel ? _self.typeLabel : typeLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
