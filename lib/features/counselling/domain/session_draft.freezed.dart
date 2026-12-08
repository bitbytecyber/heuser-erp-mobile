// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionDraft {

 SessionMode get mode; int? get student; String get studentLabel; String get kind; String get topic; DateTime? get heldOn; String get studentNote; String get privateNote; DateTime? get followUpOn; DateTime? get day; int? get hour; int? get minute; String get duration; String get place; bool get acknowledgeClash;
/// Create a copy of SessionDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionDraftCopyWith<SessionDraft> get copyWith => _$SessionDraftCopyWithImpl<SessionDraft>(this as SessionDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionDraft&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentLabel, _this.studentLabel) || other.studentLabel == _this.studentLabel)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.heldOn, _this.heldOn) || other.heldOn == _this.heldOn)&&(identical(other.studentNote, _this.studentNote) || other.studentNote == _this.studentNote)&&(identical(other.privateNote, _this.privateNote) || other.privateNote == _this.privateNote)&&(identical(other.followUpOn, _this.followUpOn) || other.followUpOn == _this.followUpOn)&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.hour, _this.hour) || other.hour == _this.hour)&&(identical(other.minute, _this.minute) || other.minute == _this.minute)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.acknowledgeClash, _this.acknowledgeClash) || other.acknowledgeClash == _this.acknowledgeClash));
}


@override
int get hashCode {
  final _this = this as SessionDraft;
  return Object.hash(runtimeType,_this.mode,_this.student,_this.studentLabel,_this.kind,_this.topic,_this.heldOn,_this.studentNote,_this.privateNote,_this.followUpOn,_this.day,_this.hour,_this.minute,_this.duration,_this.place,_this.acknowledgeClash);
}

@override
String toString() {
  final _this = this as SessionDraft;
  return 'SessionDraft(mode: ${_this.mode}, student: ${_this.student}, studentLabel: ${_this.studentLabel}, kind: ${_this.kind}, topic: ${_this.topic}, heldOn: ${_this.heldOn}, studentNote: ${_this.studentNote}, privateNote: ${_this.privateNote}, followUpOn: ${_this.followUpOn}, day: ${_this.day}, hour: ${_this.hour}, minute: ${_this.minute}, duration: ${_this.duration}, place: ${_this.place}, acknowledgeClash: ${_this.acknowledgeClash})';
}


}

/// @nodoc
abstract mixin class $SessionDraftCopyWith<$Res>  {
  factory $SessionDraftCopyWith(SessionDraft value, $Res Function(SessionDraft) _then) = _$SessionDraftCopyWithImpl;
@useResult
$Res call({
 SessionMode mode, int? student, String studentLabel, String kind, String topic, DateTime? heldOn, String studentNote, String privateNote, DateTime? followUpOn, DateTime? day, int? hour, int? minute, String duration, String place, bool acknowledgeClash
});




}
/// @nodoc
class _$SessionDraftCopyWithImpl<$Res>
    implements $SessionDraftCopyWith<$Res> {
  _$SessionDraftCopyWithImpl(this._self, this._then);

  final SessionDraft _self;
  final $Res Function(SessionDraft) _then;

/// Create a copy of SessionDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? student = freezed,Object? studentLabel = null,Object? kind = null,Object? topic = null,Object? heldOn = freezed,Object? studentNote = null,Object? privateNote = null,Object? followUpOn = freezed,Object? day = freezed,Object? hour = freezed,Object? minute = freezed,Object? duration = null,Object? place = null,Object? acknowledgeClash = null,}) {
  return _then(SessionDraft(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SessionMode,student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,studentLabel: null == studentLabel ? _self.studentLabel : studentLabel // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as DateTime?,studentNote: null == studentNote ? _self.studentNote : studentNote // ignore: cast_nullable_to_non_nullable
as String,privateNote: null == privateNote ? _self.privateNote : privateNote // ignore: cast_nullable_to_non_nullable
as String,followUpOn: freezed == followUpOn ? _self.followUpOn : followUpOn // ignore: cast_nullable_to_non_nullable
as DateTime?,day: freezed == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime?,hour: freezed == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,acknowledgeClash: null == acknowledgeClash ? _self.acknowledgeClash : acknowledgeClash // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionDraft].
extension SessionDraftPatterns on SessionDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionDraft value)  $default,){
final _that = this;
switch (_that) {
case _SessionDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionDraft value)?  $default,){
final _that = this;
switch (_that) {
case _SessionDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SessionMode mode,  int? student,  String studentLabel,  String kind,  String topic,  DateTime? heldOn,  String studentNote,  String privateNote,  DateTime? followUpOn,  DateTime? day,  int? hour,  int? minute,  String duration,  String place,  bool acknowledgeClash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionDraft() when $default != null:
return $default(_that.mode,_that.student,_that.studentLabel,_that.kind,_that.topic,_that.heldOn,_that.studentNote,_that.privateNote,_that.followUpOn,_that.day,_that.hour,_that.minute,_that.duration,_that.place,_that.acknowledgeClash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SessionMode mode,  int? student,  String studentLabel,  String kind,  String topic,  DateTime? heldOn,  String studentNote,  String privateNote,  DateTime? followUpOn,  DateTime? day,  int? hour,  int? minute,  String duration,  String place,  bool acknowledgeClash)  $default,) {final _that = this;
switch (_that) {
case _SessionDraft():
return $default(_that.mode,_that.student,_that.studentLabel,_that.kind,_that.topic,_that.heldOn,_that.studentNote,_that.privateNote,_that.followUpOn,_that.day,_that.hour,_that.minute,_that.duration,_that.place,_that.acknowledgeClash);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SessionMode mode,  int? student,  String studentLabel,  String kind,  String topic,  DateTime? heldOn,  String studentNote,  String privateNote,  DateTime? followUpOn,  DateTime? day,  int? hour,  int? minute,  String duration,  String place,  bool acknowledgeClash)?  $default,) {final _that = this;
switch (_that) {
case _SessionDraft() when $default != null:
return $default(_that.mode,_that.student,_that.studentLabel,_that.kind,_that.topic,_that.heldOn,_that.studentNote,_that.privateNote,_that.followUpOn,_that.day,_that.hour,_that.minute,_that.duration,_that.place,_that.acknowledgeClash);case _:
  return null;

}
}

}

/// @nodoc


class _SessionDraft extends SessionDraft {
  const _SessionDraft({required this.mode, this.student, this.studentLabel = '', this.kind = 'academic', this.topic = '', this.heldOn, this.studentNote = '', this.privateNote = '', this.followUpOn, this.day, this.hour, this.minute, this.duration = '30', this.place = '', this.acknowledgeClash = false}): super._();
  

@override final  SessionMode mode;
@override final  int? student;
@override@JsonKey() final  String studentLabel;
@override@JsonKey() final  String kind;
@override@JsonKey() final  String topic;
@override final  DateTime? heldOn;
@override@JsonKey() final  String studentNote;
@override@JsonKey() final  String privateNote;
@override final  DateTime? followUpOn;
@override final  DateTime? day;
@override final  int? hour;
@override final  int? minute;
@override@JsonKey() final  String duration;
@override@JsonKey() final  String place;
@override@JsonKey() final  bool acknowledgeClash;

/// Create a copy of SessionDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionDraftCopyWith<_SessionDraft> get copyWith => __$SessionDraftCopyWithImpl<_SessionDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionDraft&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.student, student) || other.student == student)&&(identical(other.studentLabel, studentLabel) || other.studentLabel == studentLabel)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.heldOn, heldOn) || other.heldOn == heldOn)&&(identical(other.studentNote, studentNote) || other.studentNote == studentNote)&&(identical(other.privateNote, privateNote) || other.privateNote == privateNote)&&(identical(other.followUpOn, followUpOn) || other.followUpOn == followUpOn)&&(identical(other.day, day) || other.day == day)&&(identical(other.hour, hour) || other.hour == hour)&&(identical(other.minute, minute) || other.minute == minute)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.place, place) || other.place == place)&&(identical(other.acknowledgeClash, acknowledgeClash) || other.acknowledgeClash == acknowledgeClash));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode,student,studentLabel,kind,topic,heldOn,studentNote,privateNote,followUpOn,day,hour,minute,duration,place,acknowledgeClash);
}

@override
String toString() {
    return 'SessionDraft(mode: $mode, student: $student, studentLabel: $studentLabel, kind: $kind, topic: $topic, heldOn: $heldOn, studentNote: $studentNote, privateNote: $privateNote, followUpOn: $followUpOn, day: $day, hour: $hour, minute: $minute, duration: $duration, place: $place, acknowledgeClash: $acknowledgeClash)';
}


}

/// @nodoc
abstract mixin class _$SessionDraftCopyWith<$Res> implements $SessionDraftCopyWith<$Res> {
  factory _$SessionDraftCopyWith(_SessionDraft value, $Res Function(_SessionDraft) _then) = __$SessionDraftCopyWithImpl;
@override @useResult
$Res call({
 SessionMode mode, int? student, String studentLabel, String kind, String topic, DateTime? heldOn, String studentNote, String privateNote, DateTime? followUpOn, DateTime? day, int? hour, int? minute, String duration, String place, bool acknowledgeClash
});




}
/// @nodoc
class __$SessionDraftCopyWithImpl<$Res>
    implements _$SessionDraftCopyWith<$Res> {
  __$SessionDraftCopyWithImpl(this._self, this._then);

  final _SessionDraft _self;
  final $Res Function(_SessionDraft) _then;

/// Create a copy of SessionDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? student = freezed,Object? studentLabel = null,Object? kind = null,Object? topic = null,Object? heldOn = freezed,Object? studentNote = null,Object? privateNote = null,Object? followUpOn = freezed,Object? day = freezed,Object? hour = freezed,Object? minute = freezed,Object? duration = null,Object? place = null,Object? acknowledgeClash = null,}) {
  return _then(_SessionDraft(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SessionMode,student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,studentLabel: null == studentLabel ? _self.studentLabel : studentLabel // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as DateTime?,studentNote: null == studentNote ? _self.studentNote : studentNote // ignore: cast_nullable_to_non_nullable
as String,privateNote: null == privateNote ? _self.privateNote : privateNote // ignore: cast_nullable_to_non_nullable
as String,followUpOn: freezed == followUpOn ? _self.followUpOn : followUpOn // ignore: cast_nullable_to_non_nullable
as DateTime?,day: freezed == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime?,hour: freezed == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,acknowledgeClash: null == acknowledgeClash ? _self.acknowledgeClash : acknowledgeClash // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
