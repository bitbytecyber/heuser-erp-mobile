// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChangeDraft {

 int? get student; String get studentLabel; String get category; int? get course; int? get toGroup; String get reason;
/// Create a copy of ChangeDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeDraftCopyWith<ChangeDraft> get copyWith => _$ChangeDraftCopyWithImpl<ChangeDraft>(this as ChangeDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChangeDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeDraft&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentLabel, _this.studentLabel) || other.studentLabel == _this.studentLabel)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.toGroup, _this.toGroup) || other.toGroup == _this.toGroup)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as ChangeDraft;
  return Object.hash(runtimeType,_this.student,_this.studentLabel,_this.category,_this.course,_this.toGroup,_this.reason);
}

@override
String toString() {
  final _this = this as ChangeDraft;
  return 'ChangeDraft(student: ${_this.student}, studentLabel: ${_this.studentLabel}, category: ${_this.category}, course: ${_this.course}, toGroup: ${_this.toGroup}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ChangeDraftCopyWith<$Res>  {
  factory $ChangeDraftCopyWith(ChangeDraft value, $Res Function(ChangeDraft) _then) = _$ChangeDraftCopyWithImpl;
@useResult
$Res call({
 int? student, String studentLabel, String category, int? course, int? toGroup, String reason
});




}
/// @nodoc
class _$ChangeDraftCopyWithImpl<$Res>
    implements $ChangeDraftCopyWith<$Res> {
  _$ChangeDraftCopyWithImpl(this._self, this._then);

  final ChangeDraft _self;
  final $Res Function(ChangeDraft) _then;

/// Create a copy of ChangeDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = freezed,Object? studentLabel = null,Object? category = null,Object? course = freezed,Object? toGroup = freezed,Object? reason = null,}) {
  return _then(ChangeDraft(
student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,studentLabel: null == studentLabel ? _self.studentLabel : studentLabel // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,toGroup: freezed == toGroup ? _self.toGroup : toGroup // ignore: cast_nullable_to_non_nullable
as int?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeDraft].
extension ChangeDraftPatterns on ChangeDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeDraft value)  $default,){
final _that = this;
switch (_that) {
case _ChangeDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? student,  String studentLabel,  String category,  int? course,  int? toGroup,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeDraft() when $default != null:
return $default(_that.student,_that.studentLabel,_that.category,_that.course,_that.toGroup,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? student,  String studentLabel,  String category,  int? course,  int? toGroup,  String reason)  $default,) {final _that = this;
switch (_that) {
case _ChangeDraft():
return $default(_that.student,_that.studentLabel,_that.category,_that.course,_that.toGroup,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? student,  String studentLabel,  String category,  int? course,  int? toGroup,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _ChangeDraft() when $default != null:
return $default(_that.student,_that.studentLabel,_that.category,_that.course,_that.toGroup,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _ChangeDraft extends ChangeDraft {
  const _ChangeDraft({this.student, this.studentLabel = '', this.category = 'drop', this.course, this.toGroup, this.reason = ''}): super._();
  

@override final  int? student;
@override@JsonKey() final  String studentLabel;
@override@JsonKey() final  String category;
@override final  int? course;
@override final  int? toGroup;
@override@JsonKey() final  String reason;

/// Create a copy of ChangeDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeDraftCopyWith<_ChangeDraft> get copyWith => __$ChangeDraftCopyWithImpl<_ChangeDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeDraft&&(identical(other.student, student) || other.student == student)&&(identical(other.studentLabel, studentLabel) || other.studentLabel == studentLabel)&&(identical(other.category, category) || other.category == category)&&(identical(other.course, course) || other.course == course)&&(identical(other.toGroup, toGroup) || other.toGroup == toGroup)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,student,studentLabel,category,course,toGroup,reason);
}

@override
String toString() {
    return 'ChangeDraft(student: $student, studentLabel: $studentLabel, category: $category, course: $course, toGroup: $toGroup, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ChangeDraftCopyWith<$Res> implements $ChangeDraftCopyWith<$Res> {
  factory _$ChangeDraftCopyWith(_ChangeDraft value, $Res Function(_ChangeDraft) _then) = __$ChangeDraftCopyWithImpl;
@override @useResult
$Res call({
 int? student, String studentLabel, String category, int? course, int? toGroup, String reason
});




}
/// @nodoc
class __$ChangeDraftCopyWithImpl<$Res>
    implements _$ChangeDraftCopyWith<$Res> {
  __$ChangeDraftCopyWithImpl(this._self, this._then);

  final _ChangeDraft _self;
  final $Res Function(_ChangeDraft) _then;

/// Create a copy of ChangeDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = freezed,Object? studentLabel = null,Object? category = null,Object? course = freezed,Object? toGroup = freezed,Object? reason = null,}) {
  return _then(_ChangeDraft(
student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,studentLabel: null == studentLabel ? _self.studentLabel : studentLabel // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,toGroup: freezed == toGroup ? _self.toGroup : toGroup // ignore: cast_nullable_to_non_nullable
as int?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
