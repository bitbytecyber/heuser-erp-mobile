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

 ChangeCategory get category; int? get dropCourse; int? get addCourse; int? get addCourse2;/// For a teacher change: the subject, then the section to move to.
 int? get teacherSubject; int? get toGroup; String get reason;
/// Create a copy of ChangeDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeDraftCopyWith<ChangeDraft> get copyWith => _$ChangeDraftCopyWithImpl<ChangeDraft>(this as ChangeDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChangeDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeDraft&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.dropCourse, _this.dropCourse) || other.dropCourse == _this.dropCourse)&&(identical(other.addCourse, _this.addCourse) || other.addCourse == _this.addCourse)&&(identical(other.addCourse2, _this.addCourse2) || other.addCourse2 == _this.addCourse2)&&(identical(other.teacherSubject, _this.teacherSubject) || other.teacherSubject == _this.teacherSubject)&&(identical(other.toGroup, _this.toGroup) || other.toGroup == _this.toGroup)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as ChangeDraft;
  return Object.hash(runtimeType,_this.category,_this.dropCourse,_this.addCourse,_this.addCourse2,_this.teacherSubject,_this.toGroup,_this.reason);
}

@override
String toString() {
  final _this = this as ChangeDraft;
  return 'ChangeDraft(category: ${_this.category}, dropCourse: ${_this.dropCourse}, addCourse: ${_this.addCourse}, addCourse2: ${_this.addCourse2}, teacherSubject: ${_this.teacherSubject}, toGroup: ${_this.toGroup}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ChangeDraftCopyWith<$Res>  {
  factory $ChangeDraftCopyWith(ChangeDraft value, $Res Function(ChangeDraft) _then) = _$ChangeDraftCopyWithImpl;
@useResult
$Res call({
 ChangeCategory category, int? dropCourse, int? addCourse, int? addCourse2, int? teacherSubject, int? toGroup, String reason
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
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? dropCourse = freezed,Object? addCourse = freezed,Object? addCourse2 = freezed,Object? teacherSubject = freezed,Object? toGroup = freezed,Object? reason = null,}) {
  return _then(ChangeDraft(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ChangeCategory,dropCourse: freezed == dropCourse ? _self.dropCourse : dropCourse // ignore: cast_nullable_to_non_nullable
as int?,addCourse: freezed == addCourse ? _self.addCourse : addCourse // ignore: cast_nullable_to_non_nullable
as int?,addCourse2: freezed == addCourse2 ? _self.addCourse2 : addCourse2 // ignore: cast_nullable_to_non_nullable
as int?,teacherSubject: freezed == teacherSubject ? _self.teacherSubject : teacherSubject // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChangeCategory category,  int? dropCourse,  int? addCourse,  int? addCourse2,  int? teacherSubject,  int? toGroup,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeDraft() when $default != null:
return $default(_that.category,_that.dropCourse,_that.addCourse,_that.addCourse2,_that.teacherSubject,_that.toGroup,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChangeCategory category,  int? dropCourse,  int? addCourse,  int? addCourse2,  int? teacherSubject,  int? toGroup,  String reason)  $default,) {final _that = this;
switch (_that) {
case _ChangeDraft():
return $default(_that.category,_that.dropCourse,_that.addCourse,_that.addCourse2,_that.teacherSubject,_that.toGroup,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChangeCategory category,  int? dropCourse,  int? addCourse,  int? addCourse2,  int? teacherSubject,  int? toGroup,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _ChangeDraft() when $default != null:
return $default(_that.category,_that.dropCourse,_that.addCourse,_that.addCourse2,_that.teacherSubject,_that.toGroup,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _ChangeDraft extends ChangeDraft {
  const _ChangeDraft({this.category = ChangeCategory.add, this.dropCourse, this.addCourse, this.addCourse2, this.teacherSubject, this.toGroup, this.reason = ''}): super._();
  

@override@JsonKey() final  ChangeCategory category;
@override final  int? dropCourse;
@override final  int? addCourse;
@override final  int? addCourse2;
/// For a teacher change: the subject, then the section to move to.
@override final  int? teacherSubject;
@override final  int? toGroup;
@override@JsonKey() final  String reason;

/// Create a copy of ChangeDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeDraftCopyWith<_ChangeDraft> get copyWith => __$ChangeDraftCopyWithImpl<_ChangeDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeDraft&&(identical(other.category, category) || other.category == category)&&(identical(other.dropCourse, dropCourse) || other.dropCourse == dropCourse)&&(identical(other.addCourse, addCourse) || other.addCourse == addCourse)&&(identical(other.addCourse2, addCourse2) || other.addCourse2 == addCourse2)&&(identical(other.teacherSubject, teacherSubject) || other.teacherSubject == teacherSubject)&&(identical(other.toGroup, toGroup) || other.toGroup == toGroup)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,category,dropCourse,addCourse,addCourse2,teacherSubject,toGroup,reason);
}

@override
String toString() {
    return 'ChangeDraft(category: $category, dropCourse: $dropCourse, addCourse: $addCourse, addCourse2: $addCourse2, teacherSubject: $teacherSubject, toGroup: $toGroup, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ChangeDraftCopyWith<$Res> implements $ChangeDraftCopyWith<$Res> {
  factory _$ChangeDraftCopyWith(_ChangeDraft value, $Res Function(_ChangeDraft) _then) = __$ChangeDraftCopyWithImpl;
@override @useResult
$Res call({
 ChangeCategory category, int? dropCourse, int? addCourse, int? addCourse2, int? teacherSubject, int? toGroup, String reason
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
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? dropCourse = freezed,Object? addCourse = freezed,Object? addCourse2 = freezed,Object? teacherSubject = freezed,Object? toGroup = freezed,Object? reason = null,}) {
  return _then(_ChangeDraft(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ChangeCategory,dropCourse: freezed == dropCourse ? _self.dropCourse : dropCourse // ignore: cast_nullable_to_non_nullable
as int?,addCourse: freezed == addCourse ? _self.addCourse : addCourse // ignore: cast_nullable_to_non_nullable
as int?,addCourse2: freezed == addCourse2 ? _self.addCourse2 : addCourse2 // ignore: cast_nullable_to_non_nullable
as int?,teacherSubject: freezed == teacherSubject ? _self.teacherSubject : teacherSubject // ignore: cast_nullable_to_non_nullable
as int?,toGroup: freezed == toGroup ? _self.toGroup : toGroup // ignore: cast_nullable_to_non_nullable
as int?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
