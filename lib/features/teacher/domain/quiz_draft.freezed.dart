// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuizDraft {

 String get instrument; int? get course; Set<int> get groups; int? get cycle; DateTime? get date; String get maxMarks; String get title;
/// Create a copy of QuizDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizDraftCopyWith<QuizDraft> get copyWith => _$QuizDraftCopyWithImpl<QuizDraft>(this as QuizDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuizDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizDraft&&(identical(other.instrument, _this.instrument) || other.instrument == _this.instrument)&&(identical(other.course, _this.course) || other.course == _this.course)&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.maxMarks, _this.maxMarks) || other.maxMarks == _this.maxMarks)&&(identical(other.title, _this.title) || other.title == _this.title));
}


@override
int get hashCode {
  final _this = this as QuizDraft;
  return Object.hash(runtimeType,_this.instrument,_this.course,const DeepCollectionEquality().hash(_this.groups),_this.cycle,_this.date,_this.maxMarks,_this.title);
}

@override
String toString() {
  final _this = this as QuizDraft;
  return 'QuizDraft(instrument: ${_this.instrument}, course: ${_this.course}, groups: ${_this.groups}, cycle: ${_this.cycle}, date: ${_this.date}, maxMarks: ${_this.maxMarks}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $QuizDraftCopyWith<$Res>  {
  factory $QuizDraftCopyWith(QuizDraft value, $Res Function(QuizDraft) _then) = _$QuizDraftCopyWithImpl;
@useResult
$Res call({
 String instrument, int? course, Set<int> groups, int? cycle, DateTime? date, String maxMarks, String title
});




}
/// @nodoc
class _$QuizDraftCopyWithImpl<$Res>
    implements $QuizDraftCopyWith<$Res> {
  _$QuizDraftCopyWithImpl(this._self, this._then);

  final QuizDraft _self;
  final $Res Function(QuizDraft) _then;

/// Create a copy of QuizDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? instrument = null,Object? course = freezed,Object? groups = null,Object? cycle = freezed,Object? date = freezed,Object? maxMarks = null,Object? title = null,}) {
  return _then(QuizDraft(
instrument: null == instrument ? _self.instrument : instrument // ignore: cast_nullable_to_non_nullable
as String,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as Set<int>,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizDraft].
extension QuizDraftPatterns on QuizDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizDraft value)  $default,){
final _that = this;
switch (_that) {
case _QuizDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizDraft value)?  $default,){
final _that = this;
switch (_that) {
case _QuizDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String instrument,  int? course,  Set<int> groups,  int? cycle,  DateTime? date,  String maxMarks,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizDraft() when $default != null:
return $default(_that.instrument,_that.course,_that.groups,_that.cycle,_that.date,_that.maxMarks,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String instrument,  int? course,  Set<int> groups,  int? cycle,  DateTime? date,  String maxMarks,  String title)  $default,) {final _that = this;
switch (_that) {
case _QuizDraft():
return $default(_that.instrument,_that.course,_that.groups,_that.cycle,_that.date,_that.maxMarks,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String instrument,  int? course,  Set<int> groups,  int? cycle,  DateTime? date,  String maxMarks,  String title)?  $default,) {final _that = this;
switch (_that) {
case _QuizDraft() when $default != null:
return $default(_that.instrument,_that.course,_that.groups,_that.cycle,_that.date,_that.maxMarks,_that.title);case _:
  return null;

}
}

}

/// @nodoc


class _QuizDraft extends QuizDraft {
  const _QuizDraft({this.instrument = 'QUIZ', this.course,  Set<int> groups = const <int>{}, this.cycle, this.date, this.maxMarks = '', this.title = ''}): _groups = groups,super._();
  

@override@JsonKey() final  String instrument;
@override final  int? course;
 final  Set<int> _groups;
@override@JsonKey() Set<int> get groups {
  if (_groups is EqualUnmodifiableSetView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_groups);
}

@override final  int? cycle;
@override final  DateTime? date;
@override@JsonKey() final  String maxMarks;
@override@JsonKey() final  String title;

/// Create a copy of QuizDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizDraftCopyWith<_QuizDraft> get copyWith => __$QuizDraftCopyWithImpl<_QuizDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizDraft&&(identical(other.instrument, instrument) || other.instrument == instrument)&&(identical(other.course, course) || other.course == course)&&const DeepCollectionEquality().equals(other.groups, _groups)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.date, date) || other.date == date)&&(identical(other.maxMarks, maxMarks) || other.maxMarks == maxMarks)&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,instrument,course,const DeepCollectionEquality().hash(_groups),cycle,date,maxMarks,title);
}

@override
String toString() {
    return 'QuizDraft(instrument: $instrument, course: $course, groups: $groups, cycle: $cycle, date: $date, maxMarks: $maxMarks, title: $title)';
}


}

/// @nodoc
abstract mixin class _$QuizDraftCopyWith<$Res> implements $QuizDraftCopyWith<$Res> {
  factory _$QuizDraftCopyWith(_QuizDraft value, $Res Function(_QuizDraft) _then) = __$QuizDraftCopyWithImpl;
@override @useResult
$Res call({
 String instrument, int? course, Set<int> groups, int? cycle, DateTime? date, String maxMarks, String title
});




}
/// @nodoc
class __$QuizDraftCopyWithImpl<$Res>
    implements _$QuizDraftCopyWith<$Res> {
  __$QuizDraftCopyWithImpl(this._self, this._then);

  final _QuizDraft _self;
  final $Res Function(_QuizDraft) _then;

/// Create a copy of QuizDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? instrument = null,Object? course = freezed,Object? groups = null,Object? cycle = freezed,Object? date = freezed,Object? maxMarks = null,Object? title = null,}) {
  return _then(_QuizDraft(
instrument: null == instrument ? _self.instrument : instrument // ignore: cast_nullable_to_non_nullable
as String,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as Set<int>,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
