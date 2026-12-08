// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discipline_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DisciplineDraft {

 int? get student; String get studentLabel; DateTime? get date; String get category; String get severity; String get visibility; String get points; String get description; String get actionTaken;
/// Create a copy of DisciplineDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineDraftCopyWith<DisciplineDraft> get copyWith => _$DisciplineDraftCopyWithImpl<DisciplineDraft>(this as DisciplineDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DisciplineDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineDraft&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentLabel, _this.studentLabel) || other.studentLabel == _this.studentLabel)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.points, _this.points) || other.points == _this.points)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.actionTaken, _this.actionTaken) || other.actionTaken == _this.actionTaken));
}


@override
int get hashCode {
  final _this = this as DisciplineDraft;
  return Object.hash(runtimeType,_this.student,_this.studentLabel,_this.date,_this.category,_this.severity,_this.visibility,_this.points,_this.description,_this.actionTaken);
}

@override
String toString() {
  final _this = this as DisciplineDraft;
  return 'DisciplineDraft(student: ${_this.student}, studentLabel: ${_this.studentLabel}, date: ${_this.date}, category: ${_this.category}, severity: ${_this.severity}, visibility: ${_this.visibility}, points: ${_this.points}, description: ${_this.description}, actionTaken: ${_this.actionTaken})';
}


}

/// @nodoc
abstract mixin class $DisciplineDraftCopyWith<$Res>  {
  factory $DisciplineDraftCopyWith(DisciplineDraft value, $Res Function(DisciplineDraft) _then) = _$DisciplineDraftCopyWithImpl;
@useResult
$Res call({
 int? student, String studentLabel, DateTime? date, String category, String severity, String visibility, String points, String description, String actionTaken
});




}
/// @nodoc
class _$DisciplineDraftCopyWithImpl<$Res>
    implements $DisciplineDraftCopyWith<$Res> {
  _$DisciplineDraftCopyWithImpl(this._self, this._then);

  final DisciplineDraft _self;
  final $Res Function(DisciplineDraft) _then;

/// Create a copy of DisciplineDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = freezed,Object? studentLabel = null,Object? date = freezed,Object? category = null,Object? severity = null,Object? visibility = null,Object? points = null,Object? description = null,Object? actionTaken = null,}) {
  return _then(DisciplineDraft(
student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,studentLabel: null == studentLabel ? _self.studentLabel : studentLabel // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,actionTaken: null == actionTaken ? _self.actionTaken : actionTaken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DisciplineDraft].
extension DisciplineDraftPatterns on DisciplineDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisciplineDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisciplineDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisciplineDraft value)  $default,){
final _that = this;
switch (_that) {
case _DisciplineDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisciplineDraft value)?  $default,){
final _that = this;
switch (_that) {
case _DisciplineDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? student,  String studentLabel,  DateTime? date,  String category,  String severity,  String visibility,  String points,  String description,  String actionTaken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisciplineDraft() when $default != null:
return $default(_that.student,_that.studentLabel,_that.date,_that.category,_that.severity,_that.visibility,_that.points,_that.description,_that.actionTaken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? student,  String studentLabel,  DateTime? date,  String category,  String severity,  String visibility,  String points,  String description,  String actionTaken)  $default,) {final _that = this;
switch (_that) {
case _DisciplineDraft():
return $default(_that.student,_that.studentLabel,_that.date,_that.category,_that.severity,_that.visibility,_that.points,_that.description,_that.actionTaken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? student,  String studentLabel,  DateTime? date,  String category,  String severity,  String visibility,  String points,  String description,  String actionTaken)?  $default,) {final _that = this;
switch (_that) {
case _DisciplineDraft() when $default != null:
return $default(_that.student,_that.studentLabel,_that.date,_that.category,_that.severity,_that.visibility,_that.points,_that.description,_that.actionTaken);case _:
  return null;

}
}

}

/// @nodoc


class _DisciplineDraft extends DisciplineDraft {
  const _DisciplineDraft({this.student, this.studentLabel = '', this.date, this.category = 'other', this.severity = 'minor', this.visibility = 'internal', this.points = '0', this.description = '', this.actionTaken = ''}): super._();
  

@override final  int? student;
@override@JsonKey() final  String studentLabel;
@override final  DateTime? date;
@override@JsonKey() final  String category;
@override@JsonKey() final  String severity;
@override@JsonKey() final  String visibility;
@override@JsonKey() final  String points;
@override@JsonKey() final  String description;
@override@JsonKey() final  String actionTaken;

/// Create a copy of DisciplineDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisciplineDraftCopyWith<_DisciplineDraft> get copyWith => __$DisciplineDraftCopyWithImpl<_DisciplineDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisciplineDraft&&(identical(other.student, student) || other.student == student)&&(identical(other.studentLabel, studentLabel) || other.studentLabel == studentLabel)&&(identical(other.date, date) || other.date == date)&&(identical(other.category, category) || other.category == category)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.points, points) || other.points == points)&&(identical(other.description, description) || other.description == description)&&(identical(other.actionTaken, actionTaken) || other.actionTaken == actionTaken));
}


@override
int get hashCode {
    return Object.hash(runtimeType,student,studentLabel,date,category,severity,visibility,points,description,actionTaken);
}

@override
String toString() {
    return 'DisciplineDraft(student: $student, studentLabel: $studentLabel, date: $date, category: $category, severity: $severity, visibility: $visibility, points: $points, description: $description, actionTaken: $actionTaken)';
}


}

/// @nodoc
abstract mixin class _$DisciplineDraftCopyWith<$Res> implements $DisciplineDraftCopyWith<$Res> {
  factory _$DisciplineDraftCopyWith(_DisciplineDraft value, $Res Function(_DisciplineDraft) _then) = __$DisciplineDraftCopyWithImpl;
@override @useResult
$Res call({
 int? student, String studentLabel, DateTime? date, String category, String severity, String visibility, String points, String description, String actionTaken
});




}
/// @nodoc
class __$DisciplineDraftCopyWithImpl<$Res>
    implements _$DisciplineDraftCopyWith<$Res> {
  __$DisciplineDraftCopyWithImpl(this._self, this._then);

  final _DisciplineDraft _self;
  final $Res Function(_DisciplineDraft) _then;

/// Create a copy of DisciplineDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = freezed,Object? studentLabel = null,Object? date = freezed,Object? category = null,Object? severity = null,Object? visibility = null,Object? points = null,Object? description = null,Object? actionTaken = null,}) {
  return _then(_DisciplineDraft(
student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,studentLabel: null == studentLabel ? _self.studentLabel : studentLabel // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,actionTaken: null == actionTaken ? _self.actionTaken : actionTaken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
