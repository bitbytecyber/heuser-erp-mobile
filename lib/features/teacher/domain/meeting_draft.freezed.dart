// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meeting_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MeetingDraft {

 int? get student; String get studentLabel;/// Guardians to invite (all of the student's when the form opens).
 Set<int> get guardians; String get action; String get subject; String get message;/// A proposed time, or none.
 DateTime? get at;
/// Create a copy of MeetingDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingDraftCopyWith<MeetingDraft> get copyWith => _$MeetingDraftCopyWithImpl<MeetingDraft>(this as MeetingDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MeetingDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingDraft&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentLabel, _this.studentLabel) || other.studentLabel == _this.studentLabel)&&const DeepCollectionEquality().equals(other.guardians, _this.guardians)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.at, _this.at) || other.at == _this.at));
}


@override
int get hashCode {
  final _this = this as MeetingDraft;
  return Object.hash(runtimeType,_this.student,_this.studentLabel,const DeepCollectionEquality().hash(_this.guardians),_this.action,_this.subject,_this.message,_this.at);
}

@override
String toString() {
  final _this = this as MeetingDraft;
  return 'MeetingDraft(student: ${_this.student}, studentLabel: ${_this.studentLabel}, guardians: ${_this.guardians}, action: ${_this.action}, subject: ${_this.subject}, message: ${_this.message}, at: ${_this.at})';
}


}

/// @nodoc
abstract mixin class $MeetingDraftCopyWith<$Res>  {
  factory $MeetingDraftCopyWith(MeetingDraft value, $Res Function(MeetingDraft) _then) = _$MeetingDraftCopyWithImpl;
@useResult
$Res call({
 int? student, String studentLabel, Set<int> guardians, String action, String subject, String message, DateTime? at
});




}
/// @nodoc
class _$MeetingDraftCopyWithImpl<$Res>
    implements $MeetingDraftCopyWith<$Res> {
  _$MeetingDraftCopyWithImpl(this._self, this._then);

  final MeetingDraft _self;
  final $Res Function(MeetingDraft) _then;

/// Create a copy of MeetingDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = freezed,Object? studentLabel = null,Object? guardians = null,Object? action = null,Object? subject = null,Object? message = null,Object? at = freezed,}) {
  return _then(MeetingDraft(
student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,studentLabel: null == studentLabel ? _self.studentLabel : studentLabel // ignore: cast_nullable_to_non_nullable
as String,guardians: null == guardians ? _self.guardians : guardians // ignore: cast_nullable_to_non_nullable
as Set<int>,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeetingDraft].
extension MeetingDraftPatterns on MeetingDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingDraft value)  $default,){
final _that = this;
switch (_that) {
case _MeetingDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingDraft value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? student,  String studentLabel,  Set<int> guardians,  String action,  String subject,  String message,  DateTime? at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingDraft() when $default != null:
return $default(_that.student,_that.studentLabel,_that.guardians,_that.action,_that.subject,_that.message,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? student,  String studentLabel,  Set<int> guardians,  String action,  String subject,  String message,  DateTime? at)  $default,) {final _that = this;
switch (_that) {
case _MeetingDraft():
return $default(_that.student,_that.studentLabel,_that.guardians,_that.action,_that.subject,_that.message,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? student,  String studentLabel,  Set<int> guardians,  String action,  String subject,  String message,  DateTime? at)?  $default,) {final _that = this;
switch (_that) {
case _MeetingDraft() when $default != null:
return $default(_that.student,_that.studentLabel,_that.guardians,_that.action,_that.subject,_that.message,_that.at);case _:
  return null;

}
}

}

/// @nodoc


class _MeetingDraft extends MeetingDraft {
  const _MeetingDraft({this.student, this.studentLabel = '',  Set<int> guardians = const <int>{}, this.action = 'general_update', this.subject = '', this.message = '', this.at}): _guardians = guardians,super._();
  

@override final  int? student;
@override@JsonKey() final  String studentLabel;
/// Guardians to invite (all of the student's when the form opens).
 final  Set<int> _guardians;
/// Guardians to invite (all of the student's when the form opens).
@override@JsonKey() Set<int> get guardians {
  if (_guardians is EqualUnmodifiableSetView) return _guardians;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_guardians);
}

@override@JsonKey() final  String action;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String message;
/// A proposed time, or none.
@override final  DateTime? at;

/// Create a copy of MeetingDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingDraftCopyWith<_MeetingDraft> get copyWith => __$MeetingDraftCopyWithImpl<_MeetingDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingDraft&&(identical(other.student, student) || other.student == student)&&(identical(other.studentLabel, studentLabel) || other.studentLabel == studentLabel)&&const DeepCollectionEquality().equals(other.guardians, _guardians)&&(identical(other.action, action) || other.action == action)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.message, message) || other.message == message)&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode {
    return Object.hash(runtimeType,student,studentLabel,const DeepCollectionEquality().hash(_guardians),action,subject,message,at);
}

@override
String toString() {
    return 'MeetingDraft(student: $student, studentLabel: $studentLabel, guardians: $guardians, action: $action, subject: $subject, message: $message, at: $at)';
}


}

/// @nodoc
abstract mixin class _$MeetingDraftCopyWith<$Res> implements $MeetingDraftCopyWith<$Res> {
  factory _$MeetingDraftCopyWith(_MeetingDraft value, $Res Function(_MeetingDraft) _then) = __$MeetingDraftCopyWithImpl;
@override @useResult
$Res call({
 int? student, String studentLabel, Set<int> guardians, String action, String subject, String message, DateTime? at
});




}
/// @nodoc
class __$MeetingDraftCopyWithImpl<$Res>
    implements _$MeetingDraftCopyWith<$Res> {
  __$MeetingDraftCopyWithImpl(this._self, this._then);

  final _MeetingDraft _self;
  final $Res Function(_MeetingDraft) _then;

/// Create a copy of MeetingDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = freezed,Object? studentLabel = null,Object? guardians = null,Object? action = null,Object? subject = null,Object? message = null,Object? at = freezed,}) {
  return _then(_MeetingDraft(
student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,studentLabel: null == studentLabel ? _self.studentLabel : studentLabel // ignore: cast_nullable_to_non_nullable
as String,guardians: null == guardians ? _self._guardians : guardians // ignore: cast_nullable_to_non_nullable
as Set<int>,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
