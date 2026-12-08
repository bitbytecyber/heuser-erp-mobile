// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exemption_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExemptionDraft {

 int? get department; int? get category; String get note; DateTime? get date;/// Minutes after midnight.
 int? get startsAt; int? get endsAt; List<ExemptStudent> get students; bool get offCampus;/// The issuer saw the assessment clashes and goes ahead.
 bool get acknowledgeClashes;
/// Create a copy of ExemptionDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExemptionDraftCopyWith<ExemptionDraft> get copyWith => _$ExemptionDraftCopyWithImpl<ExemptionDraft>(this as ExemptionDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExemptionDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExemptionDraft&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&const DeepCollectionEquality().equals(other.students, _this.students)&&(identical(other.offCampus, _this.offCampus) || other.offCampus == _this.offCampus)&&(identical(other.acknowledgeClashes, _this.acknowledgeClashes) || other.acknowledgeClashes == _this.acknowledgeClashes));
}


@override
int get hashCode {
  final _this = this as ExemptionDraft;
  return Object.hash(runtimeType,_this.department,_this.category,_this.note,_this.date,_this.startsAt,_this.endsAt,const DeepCollectionEquality().hash(_this.students),_this.offCampus,_this.acknowledgeClashes);
}

@override
String toString() {
  final _this = this as ExemptionDraft;
  return 'ExemptionDraft(department: ${_this.department}, category: ${_this.category}, note: ${_this.note}, date: ${_this.date}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, students: ${_this.students}, offCampus: ${_this.offCampus}, acknowledgeClashes: ${_this.acknowledgeClashes})';
}


}

/// @nodoc
abstract mixin class $ExemptionDraftCopyWith<$Res>  {
  factory $ExemptionDraftCopyWith(ExemptionDraft value, $Res Function(ExemptionDraft) _then) = _$ExemptionDraftCopyWithImpl;
@useResult
$Res call({
 int? department, int? category, String note, DateTime? date, int? startsAt, int? endsAt, List<ExemptStudent> students, bool offCampus, bool acknowledgeClashes
});




}
/// @nodoc
class _$ExemptionDraftCopyWithImpl<$Res>
    implements $ExemptionDraftCopyWith<$Res> {
  _$ExemptionDraftCopyWithImpl(this._self, this._then);

  final ExemptionDraft _self;
  final $Res Function(ExemptionDraft) _then;

/// Create a copy of ExemptionDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? department = freezed,Object? category = freezed,Object? note = null,Object? date = freezed,Object? startsAt = freezed,Object? endsAt = freezed,Object? students = null,Object? offCampus = null,Object? acknowledgeClashes = null,}) {
  return _then(ExemptionDraft(
department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as int?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as int?,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as List<ExemptStudent>,offCampus: null == offCampus ? _self.offCampus : offCampus // ignore: cast_nullable_to_non_nullable
as bool,acknowledgeClashes: null == acknowledgeClashes ? _self.acknowledgeClashes : acknowledgeClashes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ExemptionDraft].
extension ExemptionDraftPatterns on ExemptionDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExemptionDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExemptionDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExemptionDraft value)  $default,){
final _that = this;
switch (_that) {
case _ExemptionDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExemptionDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ExemptionDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? department,  int? category,  String note,  DateTime? date,  int? startsAt,  int? endsAt,  List<ExemptStudent> students,  bool offCampus,  bool acknowledgeClashes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExemptionDraft() when $default != null:
return $default(_that.department,_that.category,_that.note,_that.date,_that.startsAt,_that.endsAt,_that.students,_that.offCampus,_that.acknowledgeClashes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? department,  int? category,  String note,  DateTime? date,  int? startsAt,  int? endsAt,  List<ExemptStudent> students,  bool offCampus,  bool acknowledgeClashes)  $default,) {final _that = this;
switch (_that) {
case _ExemptionDraft():
return $default(_that.department,_that.category,_that.note,_that.date,_that.startsAt,_that.endsAt,_that.students,_that.offCampus,_that.acknowledgeClashes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? department,  int? category,  String note,  DateTime? date,  int? startsAt,  int? endsAt,  List<ExemptStudent> students,  bool offCampus,  bool acknowledgeClashes)?  $default,) {final _that = this;
switch (_that) {
case _ExemptionDraft() when $default != null:
return $default(_that.department,_that.category,_that.note,_that.date,_that.startsAt,_that.endsAt,_that.students,_that.offCampus,_that.acknowledgeClashes);case _:
  return null;

}
}

}

/// @nodoc


class _ExemptionDraft extends ExemptionDraft {
  const _ExemptionDraft({this.department, this.category, this.note = '', this.date, this.startsAt, this.endsAt,  List<ExemptStudent> students = const <ExemptStudent>[], this.offCampus = false, this.acknowledgeClashes = false}): _students = students,super._();
  

@override final  int? department;
@override final  int? category;
@override@JsonKey() final  String note;
@override final  DateTime? date;
/// Minutes after midnight.
@override final  int? startsAt;
@override final  int? endsAt;
 final  List<ExemptStudent> _students;
@override@JsonKey() List<ExemptStudent> get students {
  if (_students is EqualUnmodifiableListView) return _students;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_students);
}

@override@JsonKey() final  bool offCampus;
/// The issuer saw the assessment clashes and goes ahead.
@override@JsonKey() final  bool acknowledgeClashes;

/// Create a copy of ExemptionDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExemptionDraftCopyWith<_ExemptionDraft> get copyWith => __$ExemptionDraftCopyWithImpl<_ExemptionDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExemptionDraft&&(identical(other.department, department) || other.department == department)&&(identical(other.category, category) || other.category == category)&&(identical(other.note, note) || other.note == note)&&(identical(other.date, date) || other.date == date)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&const DeepCollectionEquality().equals(other.students, _students)&&(identical(other.offCampus, offCampus) || other.offCampus == offCampus)&&(identical(other.acknowledgeClashes, acknowledgeClashes) || other.acknowledgeClashes == acknowledgeClashes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,department,category,note,date,startsAt,endsAt,const DeepCollectionEquality().hash(_students),offCampus,acknowledgeClashes);
}

@override
String toString() {
    return 'ExemptionDraft(department: $department, category: $category, note: $note, date: $date, startsAt: $startsAt, endsAt: $endsAt, students: $students, offCampus: $offCampus, acknowledgeClashes: $acknowledgeClashes)';
}


}

/// @nodoc
abstract mixin class _$ExemptionDraftCopyWith<$Res> implements $ExemptionDraftCopyWith<$Res> {
  factory _$ExemptionDraftCopyWith(_ExemptionDraft value, $Res Function(_ExemptionDraft) _then) = __$ExemptionDraftCopyWithImpl;
@override @useResult
$Res call({
 int? department, int? category, String note, DateTime? date, int? startsAt, int? endsAt, List<ExemptStudent> students, bool offCampus, bool acknowledgeClashes
});




}
/// @nodoc
class __$ExemptionDraftCopyWithImpl<$Res>
    implements _$ExemptionDraftCopyWith<$Res> {
  __$ExemptionDraftCopyWithImpl(this._self, this._then);

  final _ExemptionDraft _self;
  final $Res Function(_ExemptionDraft) _then;

/// Create a copy of ExemptionDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? department = freezed,Object? category = freezed,Object? note = null,Object? date = freezed,Object? startsAt = freezed,Object? endsAt = freezed,Object? students = null,Object? offCampus = null,Object? acknowledgeClashes = null,}) {
  return _then(_ExemptionDraft(
department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as int?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as int?,students: null == students ? _self._students : students // ignore: cast_nullable_to_non_nullable
as List<ExemptStudent>,offCampus: null == offCampus ? _self.offCampus : offCampus // ignore: cast_nullable_to_non_nullable
as bool,acknowledgeClashes: null == acknowledgeClashes ? _self.acknowledgeClashes : acknowledgeClashes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
