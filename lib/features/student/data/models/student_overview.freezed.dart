// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentOverview {

 OverviewStudent get student; String get campus; String? get year; String? get program; List<OverviewSubject> get subjects;/// Called to an office.
 Map<String, dynamic>? get hold;/// Suspended today.
 Map<String, dynamic>? get suspension;/// Portal frozen by the counsellor.
 Map<String, dynamic>? get frozen;/// Portal blocked by a CRP Head.
@JsonKey(name: 'crp_block') Map<String, dynamic>? get crpBlock;
/// Create a copy of StudentOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentOverviewCopyWith<StudentOverview> get copyWith => _$StudentOverviewCopyWithImpl<StudentOverview>(this as StudentOverview, _$identity);

  /// Serializes this StudentOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentOverview&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.campus, _this.campus) || other.campus == _this.campus)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.program, _this.program) || other.program == _this.program)&&const DeepCollectionEquality().equals(other.subjects, _this.subjects)&&const DeepCollectionEquality().equals(other.hold, _this.hold)&&const DeepCollectionEquality().equals(other.suspension, _this.suspension)&&const DeepCollectionEquality().equals(other.frozen, _this.frozen)&&const DeepCollectionEquality().equals(other.crpBlock, _this.crpBlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentOverview;
  return Object.hash(runtimeType,_this.student,_this.campus,_this.year,_this.program,const DeepCollectionEquality().hash(_this.subjects),const DeepCollectionEquality().hash(_this.hold),const DeepCollectionEquality().hash(_this.suspension),const DeepCollectionEquality().hash(_this.frozen),const DeepCollectionEquality().hash(_this.crpBlock));
}

@override
String toString() {
  final _this = this as StudentOverview;
  return 'StudentOverview(student: ${_this.student}, campus: ${_this.campus}, year: ${_this.year}, program: ${_this.program}, subjects: ${_this.subjects}, hold: ${_this.hold}, suspension: ${_this.suspension}, frozen: ${_this.frozen}, crpBlock: ${_this.crpBlock})';
}


}

/// @nodoc
abstract mixin class $StudentOverviewCopyWith<$Res>  {
  factory $StudentOverviewCopyWith(StudentOverview value, $Res Function(StudentOverview) _then) = _$StudentOverviewCopyWithImpl;
@useResult
$Res call({
 OverviewStudent student, String campus, String? year, String? program, List<OverviewSubject> subjects, Map<String, dynamic>? hold, Map<String, dynamic>? suspension, Map<String, dynamic>? frozen,@JsonKey(name: 'crp_block') Map<String, dynamic>? crpBlock
});


$OverviewStudentCopyWith<$Res> get student;

}
/// @nodoc
class _$StudentOverviewCopyWithImpl<$Res>
    implements $StudentOverviewCopyWith<$Res> {
  _$StudentOverviewCopyWithImpl(this._self, this._then);

  final StudentOverview _self;
  final $Res Function(StudentOverview) _then;

/// Create a copy of StudentOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? campus = null,Object? year = freezed,Object? program = freezed,Object? subjects = null,Object? hold = freezed,Object? suspension = freezed,Object? frozen = freezed,Object? crpBlock = freezed,}) {
  return _then(StudentOverview(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as OverviewStudent,campus: null == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as String,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String?,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<OverviewSubject>,hold: freezed == hold ? _self.hold : hold // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,suspension: freezed == suspension ? _self.suspension : suspension // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,frozen: freezed == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,crpBlock: freezed == crpBlock ? _self.crpBlock : crpBlock // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of StudentOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewStudentCopyWith<$Res> get student {
  
  return $OverviewStudentCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}
}


/// Adds pattern-matching-related methods to [StudentOverview].
extension StudentOverviewPatterns on StudentOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentOverview value)  $default,){
final _that = this;
switch (_that) {
case _StudentOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentOverview value)?  $default,){
final _that = this;
switch (_that) {
case _StudentOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OverviewStudent student,  String campus,  String? year,  String? program,  List<OverviewSubject> subjects,  Map<String, dynamic>? hold,  Map<String, dynamic>? suspension,  Map<String, dynamic>? frozen, @JsonKey(name: 'crp_block')  Map<String, dynamic>? crpBlock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentOverview() when $default != null:
return $default(_that.student,_that.campus,_that.year,_that.program,_that.subjects,_that.hold,_that.suspension,_that.frozen,_that.crpBlock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OverviewStudent student,  String campus,  String? year,  String? program,  List<OverviewSubject> subjects,  Map<String, dynamic>? hold,  Map<String, dynamic>? suspension,  Map<String, dynamic>? frozen, @JsonKey(name: 'crp_block')  Map<String, dynamic>? crpBlock)  $default,) {final _that = this;
switch (_that) {
case _StudentOverview():
return $default(_that.student,_that.campus,_that.year,_that.program,_that.subjects,_that.hold,_that.suspension,_that.frozen,_that.crpBlock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OverviewStudent student,  String campus,  String? year,  String? program,  List<OverviewSubject> subjects,  Map<String, dynamic>? hold,  Map<String, dynamic>? suspension,  Map<String, dynamic>? frozen, @JsonKey(name: 'crp_block')  Map<String, dynamic>? crpBlock)?  $default,) {final _that = this;
switch (_that) {
case _StudentOverview() when $default != null:
return $default(_that.student,_that.campus,_that.year,_that.program,_that.subjects,_that.hold,_that.suspension,_that.frozen,_that.crpBlock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentOverview extends StudentOverview {
  const _StudentOverview({required this.student, this.campus = '', this.year, this.program,  List<OverviewSubject> subjects = const <OverviewSubject>[],  Map<String, dynamic>? hold,  Map<String, dynamic>? suspension,  Map<String, dynamic>? frozen, @JsonKey(name: 'crp_block')  Map<String, dynamic>? crpBlock}): _subjects = subjects,_hold = hold,_suspension = suspension,_frozen = frozen,_crpBlock = crpBlock,super._();
  factory _StudentOverview.fromJson(Map<String, dynamic> json) => _$StudentOverviewFromJson(json);

@override final  OverviewStudent student;
@override@JsonKey() final  String campus;
@override final  String? year;
@override final  String? program;
 final  List<OverviewSubject> _subjects;
@override@JsonKey() List<OverviewSubject> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

/// Called to an office.
 final  Map<String, dynamic>? _hold;
/// Called to an office.
@override Map<String, dynamic>? get hold {
  final value = _hold;
  if (value == null) return null;
  if (_hold is EqualUnmodifiableMapView) return _hold;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Suspended today.
 final  Map<String, dynamic>? _suspension;
/// Suspended today.
@override Map<String, dynamic>? get suspension {
  final value = _suspension;
  if (value == null) return null;
  if (_suspension is EqualUnmodifiableMapView) return _suspension;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Portal frozen by the counsellor.
 final  Map<String, dynamic>? _frozen;
/// Portal frozen by the counsellor.
@override Map<String, dynamic>? get frozen {
  final value = _frozen;
  if (value == null) return null;
  if (_frozen is EqualUnmodifiableMapView) return _frozen;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Portal blocked by a CRP Head.
 final  Map<String, dynamic>? _crpBlock;
/// Portal blocked by a CRP Head.
@override@JsonKey(name: 'crp_block') Map<String, dynamic>? get crpBlock {
  final value = _crpBlock;
  if (value == null) return null;
  if (_crpBlock is EqualUnmodifiableMapView) return _crpBlock;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of StudentOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentOverviewCopyWith<_StudentOverview> get copyWith => __$StudentOverviewCopyWithImpl<_StudentOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentOverview&&(identical(other.student, student) || other.student == student)&&(identical(other.campus, campus) || other.campus == campus)&&(identical(other.year, year) || other.year == year)&&(identical(other.program, program) || other.program == program)&&const DeepCollectionEquality().equals(other.subjects, _subjects)&&const DeepCollectionEquality().equals(other.hold, _hold)&&const DeepCollectionEquality().equals(other.suspension, _suspension)&&const DeepCollectionEquality().equals(other.frozen, _frozen)&&const DeepCollectionEquality().equals(other.crpBlock, _crpBlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,campus,year,program,const DeepCollectionEquality().hash(_subjects),const DeepCollectionEquality().hash(_hold),const DeepCollectionEquality().hash(_suspension),const DeepCollectionEquality().hash(_frozen),const DeepCollectionEquality().hash(_crpBlock));
}

@override
String toString() {
    return 'StudentOverview(student: $student, campus: $campus, year: $year, program: $program, subjects: $subjects, hold: $hold, suspension: $suspension, frozen: $frozen, crpBlock: $crpBlock)';
}


}

/// @nodoc
abstract mixin class _$StudentOverviewCopyWith<$Res> implements $StudentOverviewCopyWith<$Res> {
  factory _$StudentOverviewCopyWith(_StudentOverview value, $Res Function(_StudentOverview) _then) = __$StudentOverviewCopyWithImpl;
@override @useResult
$Res call({
 OverviewStudent student, String campus, String? year, String? program, List<OverviewSubject> subjects, Map<String, dynamic>? hold, Map<String, dynamic>? suspension, Map<String, dynamic>? frozen,@JsonKey(name: 'crp_block') Map<String, dynamic>? crpBlock
});


@override $OverviewStudentCopyWith<$Res> get student;

}
/// @nodoc
class __$StudentOverviewCopyWithImpl<$Res>
    implements _$StudentOverviewCopyWith<$Res> {
  __$StudentOverviewCopyWithImpl(this._self, this._then);

  final _StudentOverview _self;
  final $Res Function(_StudentOverview) _then;

/// Create a copy of StudentOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? campus = null,Object? year = freezed,Object? program = freezed,Object? subjects = null,Object? hold = freezed,Object? suspension = freezed,Object? frozen = freezed,Object? crpBlock = freezed,}) {
  return _then(_StudentOverview(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as OverviewStudent,campus: null == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as String,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String?,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<OverviewSubject>,hold: freezed == hold ? _self._hold : hold // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,suspension: freezed == suspension ? _self._suspension : suspension // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,frozen: freezed == frozen ? _self._frozen : frozen // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,crpBlock: freezed == crpBlock ? _self._crpBlock : crpBlock // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of StudentOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewStudentCopyWith<$Res> get student {
  
  return $OverviewStudentCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}
}


/// @nodoc
mixin _$OverviewStudent {

 String get name;@JsonKey(name: 'std_id') String get stdId;
/// Create a copy of OverviewStudent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewStudentCopyWith<OverviewStudent> get copyWith => _$OverviewStudentCopyWithImpl<OverviewStudent>(this as OverviewStudent, _$identity);

  /// Serializes this OverviewStudent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OverviewStudent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewStudent&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OverviewStudent;
  return Object.hash(runtimeType,_this.name,_this.stdId);
}

@override
String toString() {
  final _this = this as OverviewStudent;
  return 'OverviewStudent(name: ${_this.name}, stdId: ${_this.stdId})';
}


}

/// @nodoc
abstract mixin class $OverviewStudentCopyWith<$Res>  {
  factory $OverviewStudentCopyWith(OverviewStudent value, $Res Function(OverviewStudent) _then) = _$OverviewStudentCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'std_id') String stdId
});




}
/// @nodoc
class _$OverviewStudentCopyWithImpl<$Res>
    implements $OverviewStudentCopyWith<$Res> {
  _$OverviewStudentCopyWithImpl(this._self, this._then);

  final OverviewStudent _self;
  final $Res Function(OverviewStudent) _then;

/// Create a copy of OverviewStudent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? stdId = null,}) {
  return _then(OverviewStudent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewStudent].
extension OverviewStudentPatterns on OverviewStudent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewStudent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewStudent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewStudent value)  $default,){
final _that = this;
switch (_that) {
case _OverviewStudent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewStudent value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewStudent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'std_id')  String stdId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewStudent() when $default != null:
return $default(_that.name,_that.stdId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'std_id')  String stdId)  $default,) {final _that = this;
switch (_that) {
case _OverviewStudent():
return $default(_that.name,_that.stdId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'std_id')  String stdId)?  $default,) {final _that = this;
switch (_that) {
case _OverviewStudent() when $default != null:
return $default(_that.name,_that.stdId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewStudent implements OverviewStudent {
  const _OverviewStudent({this.name = '', @JsonKey(name: 'std_id') this.stdId = ''});
  factory _OverviewStudent.fromJson(Map<String, dynamic> json) => _$OverviewStudentFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey(name: 'std_id') final  String stdId;

/// Create a copy of OverviewStudent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewStudentCopyWith<_OverviewStudent> get copyWith => __$OverviewStudentCopyWithImpl<_OverviewStudent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewStudentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewStudent&&(identical(other.name, name) || other.name == name)&&(identical(other.stdId, stdId) || other.stdId == stdId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,stdId);
}

@override
String toString() {
    return 'OverviewStudent(name: $name, stdId: $stdId)';
}


}

/// @nodoc
abstract mixin class _$OverviewStudentCopyWith<$Res> implements $OverviewStudentCopyWith<$Res> {
  factory _$OverviewStudentCopyWith(_OverviewStudent value, $Res Function(_OverviewStudent) _then) = __$OverviewStudentCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'std_id') String stdId
});




}
/// @nodoc
class __$OverviewStudentCopyWithImpl<$Res>
    implements _$OverviewStudentCopyWith<$Res> {
  __$OverviewStudentCopyWithImpl(this._self, this._then);

  final _OverviewStudent _self;
  final $Res Function(_OverviewStudent) _then;

/// Create a copy of OverviewStudent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? stdId = null,}) {
  return _then(_OverviewStudent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OverviewSubject {

 int get course; String get name; String? get section;@JsonKey(name: 'lab_group') String? get labGroup;
/// Create a copy of OverviewSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewSubjectCopyWith<OverviewSubject> get copyWith => _$OverviewSubjectCopyWithImpl<OverviewSubject>(this as OverviewSubject, _$identity);

  /// Serializes this OverviewSubject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OverviewSubject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewSubject&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.labGroup, _this.labGroup) || other.labGroup == _this.labGroup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OverviewSubject;
  return Object.hash(runtimeType,_this.course,_this.name,_this.section,_this.labGroup);
}

@override
String toString() {
  final _this = this as OverviewSubject;
  return 'OverviewSubject(course: ${_this.course}, name: ${_this.name}, section: ${_this.section}, labGroup: ${_this.labGroup})';
}


}

/// @nodoc
abstract mixin class $OverviewSubjectCopyWith<$Res>  {
  factory $OverviewSubjectCopyWith(OverviewSubject value, $Res Function(OverviewSubject) _then) = _$OverviewSubjectCopyWithImpl;
@useResult
$Res call({
 int course, String name, String? section,@JsonKey(name: 'lab_group') String? labGroup
});




}
/// @nodoc
class _$OverviewSubjectCopyWithImpl<$Res>
    implements $OverviewSubjectCopyWith<$Res> {
  _$OverviewSubjectCopyWithImpl(this._self, this._then);

  final OverviewSubject _self;
  final $Res Function(OverviewSubject) _then;

/// Create a copy of OverviewSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,Object? name = null,Object? section = freezed,Object? labGroup = freezed,}) {
  return _then(OverviewSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,labGroup: freezed == labGroup ? _self.labGroup : labGroup // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewSubject].
extension OverviewSubjectPatterns on OverviewSubject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewSubject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewSubject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewSubject value)  $default,){
final _that = this;
switch (_that) {
case _OverviewSubject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewSubject value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewSubject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int course,  String name,  String? section, @JsonKey(name: 'lab_group')  String? labGroup)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewSubject() when $default != null:
return $default(_that.course,_that.name,_that.section,_that.labGroup);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int course,  String name,  String? section, @JsonKey(name: 'lab_group')  String? labGroup)  $default,) {final _that = this;
switch (_that) {
case _OverviewSubject():
return $default(_that.course,_that.name,_that.section,_that.labGroup);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int course,  String name,  String? section, @JsonKey(name: 'lab_group')  String? labGroup)?  $default,) {final _that = this;
switch (_that) {
case _OverviewSubject() when $default != null:
return $default(_that.course,_that.name,_that.section,_that.labGroup);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewSubject extends OverviewSubject {
  const _OverviewSubject({required this.course, this.name = '', this.section, @JsonKey(name: 'lab_group') this.labGroup}): super._();
  factory _OverviewSubject.fromJson(Map<String, dynamic> json) => _$OverviewSubjectFromJson(json);

@override final  int course;
@override@JsonKey() final  String name;
@override final  String? section;
@override@JsonKey(name: 'lab_group') final  String? labGroup;

/// Create a copy of OverviewSubject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewSubjectCopyWith<_OverviewSubject> get copyWith => __$OverviewSubjectCopyWithImpl<_OverviewSubject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewSubjectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewSubject&&(identical(other.course, course) || other.course == course)&&(identical(other.name, name) || other.name == name)&&(identical(other.section, section) || other.section == section)&&(identical(other.labGroup, labGroup) || other.labGroup == labGroup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,course,name,section,labGroup);
}

@override
String toString() {
    return 'OverviewSubject(course: $course, name: $name, section: $section, labGroup: $labGroup)';
}


}

/// @nodoc
abstract mixin class _$OverviewSubjectCopyWith<$Res> implements $OverviewSubjectCopyWith<$Res> {
  factory _$OverviewSubjectCopyWith(_OverviewSubject value, $Res Function(_OverviewSubject) _then) = __$OverviewSubjectCopyWithImpl;
@override @useResult
$Res call({
 int course, String name, String? section,@JsonKey(name: 'lab_group') String? labGroup
});




}
/// @nodoc
class __$OverviewSubjectCopyWithImpl<$Res>
    implements _$OverviewSubjectCopyWith<$Res> {
  __$OverviewSubjectCopyWithImpl(this._self, this._then);

  final _OverviewSubject _self;
  final $Res Function(_OverviewSubject) _then;

/// Create a copy of OverviewSubject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? name = null,Object? section = freezed,Object? labGroup = freezed,}) {
  return _then(_OverviewSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,labGroup: freezed == labGroup ? _self.labGroup : labGroup // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProfileContact {

 String get email; String get phone; String get address; String get emergencyContact; String get emergencyRelation; String get firstName; String get lastName;/// The display name (`person.full_name`).
 String get fullName;
/// Create a copy of ProfileContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileContactCopyWith<ProfileContact> get copyWith => _$ProfileContactCopyWithImpl<ProfileContact>(this as ProfileContact, _$identity);

  /// Serializes this ProfileContact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileContact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileContact&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.emergencyContact, _this.emergencyContact) || other.emergencyContact == _this.emergencyContact)&&(identical(other.emergencyRelation, _this.emergencyRelation) || other.emergencyRelation == _this.emergencyRelation)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileContact;
  return Object.hash(runtimeType,_this.email,_this.phone,_this.address,_this.emergencyContact,_this.emergencyRelation,_this.firstName,_this.lastName,_this.fullName);
}

@override
String toString() {
  final _this = this as ProfileContact;
  return 'ProfileContact(email: ${_this.email}, phone: ${_this.phone}, address: ${_this.address}, emergencyContact: ${_this.emergencyContact}, emergencyRelation: ${_this.emergencyRelation}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, fullName: ${_this.fullName})';
}


}

/// @nodoc
abstract mixin class $ProfileContactCopyWith<$Res>  {
  factory $ProfileContactCopyWith(ProfileContact value, $Res Function(ProfileContact) _then) = _$ProfileContactCopyWithImpl;
@useResult
$Res call({
 String email, String phone, String address, String emergencyContact, String emergencyRelation, String firstName, String lastName, String fullName
});




}
/// @nodoc
class _$ProfileContactCopyWithImpl<$Res>
    implements $ProfileContactCopyWith<$Res> {
  _$ProfileContactCopyWithImpl(this._self, this._then);

  final ProfileContact _self;
  final $Res Function(ProfileContact) _then;

/// Create a copy of ProfileContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? phone = null,Object? address = null,Object? emergencyContact = null,Object? emergencyRelation = null,Object? firstName = null,Object? lastName = null,Object? fullName = null,}) {
  return _then(ProfileContact(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,emergencyContact: null == emergencyContact ? _self.emergencyContact : emergencyContact // ignore: cast_nullable_to_non_nullable
as String,emergencyRelation: null == emergencyRelation ? _self.emergencyRelation : emergencyRelation // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileContact].
extension ProfileContactPatterns on ProfileContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileContact value)  $default,){
final _that = this;
switch (_that) {
case _ProfileContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileContact value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String phone,  String address,  String emergencyContact,  String emergencyRelation,  String firstName,  String lastName,  String fullName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileContact() when $default != null:
return $default(_that.email,_that.phone,_that.address,_that.emergencyContact,_that.emergencyRelation,_that.firstName,_that.lastName,_that.fullName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String phone,  String address,  String emergencyContact,  String emergencyRelation,  String firstName,  String lastName,  String fullName)  $default,) {final _that = this;
switch (_that) {
case _ProfileContact():
return $default(_that.email,_that.phone,_that.address,_that.emergencyContact,_that.emergencyRelation,_that.firstName,_that.lastName,_that.fullName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String phone,  String address,  String emergencyContact,  String emergencyRelation,  String firstName,  String lastName,  String fullName)?  $default,) {final _that = this;
switch (_that) {
case _ProfileContact() when $default != null:
return $default(_that.email,_that.phone,_that.address,_that.emergencyContact,_that.emergencyRelation,_that.firstName,_that.lastName,_that.fullName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileContact implements ProfileContact {
  const _ProfileContact({this.email = '', this.phone = '', this.address = '', this.emergencyContact = '', this.emergencyRelation = '', this.firstName = '', this.lastName = '', this.fullName = ''});
  factory _ProfileContact.fromJson(Map<String, dynamic> json) => _$ProfileContactFromJson(json);

@override@JsonKey() final  String email;
@override@JsonKey() final  String phone;
@override@JsonKey() final  String address;
@override@JsonKey() final  String emergencyContact;
@override@JsonKey() final  String emergencyRelation;
@override@JsonKey() final  String firstName;
@override@JsonKey() final  String lastName;
/// The display name (`person.full_name`).
@override@JsonKey() final  String fullName;

/// Create a copy of ProfileContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileContactCopyWith<_ProfileContact> get copyWith => __$ProfileContactCopyWithImpl<_ProfileContact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileContactToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileContact&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.emergencyContact, emergencyContact) || other.emergencyContact == emergencyContact)&&(identical(other.emergencyRelation, emergencyRelation) || other.emergencyRelation == emergencyRelation)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.fullName, fullName) || other.fullName == fullName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,email,phone,address,emergencyContact,emergencyRelation,firstName,lastName,fullName);
}

@override
String toString() {
    return 'ProfileContact(email: $email, phone: $phone, address: $address, emergencyContact: $emergencyContact, emergencyRelation: $emergencyRelation, firstName: $firstName, lastName: $lastName, fullName: $fullName)';
}


}

/// @nodoc
abstract mixin class _$ProfileContactCopyWith<$Res> implements $ProfileContactCopyWith<$Res> {
  factory _$ProfileContactCopyWith(_ProfileContact value, $Res Function(_ProfileContact) _then) = __$ProfileContactCopyWithImpl;
@override @useResult
$Res call({
 String email, String phone, String address, String emergencyContact, String emergencyRelation, String firstName, String lastName, String fullName
});




}
/// @nodoc
class __$ProfileContactCopyWithImpl<$Res>
    implements _$ProfileContactCopyWith<$Res> {
  __$ProfileContactCopyWithImpl(this._self, this._then);

  final _ProfileContact _self;
  final $Res Function(_ProfileContact) _then;

/// Create a copy of ProfileContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? phone = null,Object? address = null,Object? emergencyContact = null,Object? emergencyRelation = null,Object? firstName = null,Object? lastName = null,Object? fullName = null,}) {
  return _then(_ProfileContact(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,emergencyContact: null == emergencyContact ? _self.emergencyContact : emergencyContact // ignore: cast_nullable_to_non_nullable
as String,emergencyRelation: null == emergencyRelation ? _self.emergencyRelation : emergencyRelation // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OverviewBundle {

 StudentOverview get overview; ProfileContact? get contact;
/// Create a copy of OverviewBundle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewBundleCopyWith<OverviewBundle> get copyWith => _$OverviewBundleCopyWithImpl<OverviewBundle>(this as OverviewBundle, _$identity);

  /// Serializes this OverviewBundle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OverviewBundle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewBundle&&(identical(other.overview, _this.overview) || other.overview == _this.overview)&&(identical(other.contact, _this.contact) || other.contact == _this.contact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OverviewBundle;
  return Object.hash(runtimeType,_this.overview,_this.contact);
}

@override
String toString() {
  final _this = this as OverviewBundle;
  return 'OverviewBundle(overview: ${_this.overview}, contact: ${_this.contact})';
}


}

/// @nodoc
abstract mixin class $OverviewBundleCopyWith<$Res>  {
  factory $OverviewBundleCopyWith(OverviewBundle value, $Res Function(OverviewBundle) _then) = _$OverviewBundleCopyWithImpl;
@useResult
$Res call({
 StudentOverview overview, ProfileContact? contact
});


$StudentOverviewCopyWith<$Res> get overview;$ProfileContactCopyWith<$Res>? get contact;

}
/// @nodoc
class _$OverviewBundleCopyWithImpl<$Res>
    implements $OverviewBundleCopyWith<$Res> {
  _$OverviewBundleCopyWithImpl(this._self, this._then);

  final OverviewBundle _self;
  final $Res Function(OverviewBundle) _then;

/// Create a copy of OverviewBundle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? overview = null,Object? contact = freezed,}) {
  return _then(OverviewBundle(
overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as StudentOverview,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as ProfileContact?,
  ));
}
/// Create a copy of OverviewBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentOverviewCopyWith<$Res> get overview {
  
  return $StudentOverviewCopyWith<$Res>(_self.overview, (value) {
    return _then(_self.copyWith(overview: value));
  });
}/// Create a copy of OverviewBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileContactCopyWith<$Res>? get contact {
    if (_self.contact == null) {
    return null;
  }

  return $ProfileContactCopyWith<$Res>(_self.contact!, (value) {
    return _then(_self.copyWith(contact: value));
  });
}
}


/// Adds pattern-matching-related methods to [OverviewBundle].
extension OverviewBundlePatterns on OverviewBundle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewBundle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewBundle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewBundle value)  $default,){
final _that = this;
switch (_that) {
case _OverviewBundle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewBundle value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewBundle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StudentOverview overview,  ProfileContact? contact)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewBundle() when $default != null:
return $default(_that.overview,_that.contact);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StudentOverview overview,  ProfileContact? contact)  $default,) {final _that = this;
switch (_that) {
case _OverviewBundle():
return $default(_that.overview,_that.contact);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StudentOverview overview,  ProfileContact? contact)?  $default,) {final _that = this;
switch (_that) {
case _OverviewBundle() when $default != null:
return $default(_that.overview,_that.contact);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewBundle implements OverviewBundle {
  const _OverviewBundle({required this.overview, this.contact});
  factory _OverviewBundle.fromJson(Map<String, dynamic> json) => _$OverviewBundleFromJson(json);

@override final  StudentOverview overview;
@override final  ProfileContact? contact;

/// Create a copy of OverviewBundle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewBundleCopyWith<_OverviewBundle> get copyWith => __$OverviewBundleCopyWithImpl<_OverviewBundle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewBundleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewBundle&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.contact, contact) || other.contact == contact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,overview,contact);
}

@override
String toString() {
    return 'OverviewBundle(overview: $overview, contact: $contact)';
}


}

/// @nodoc
abstract mixin class _$OverviewBundleCopyWith<$Res> implements $OverviewBundleCopyWith<$Res> {
  factory _$OverviewBundleCopyWith(_OverviewBundle value, $Res Function(_OverviewBundle) _then) = __$OverviewBundleCopyWithImpl;
@override @useResult
$Res call({
 StudentOverview overview, ProfileContact? contact
});


@override $StudentOverviewCopyWith<$Res> get overview;@override $ProfileContactCopyWith<$Res>? get contact;

}
/// @nodoc
class __$OverviewBundleCopyWithImpl<$Res>
    implements _$OverviewBundleCopyWith<$Res> {
  __$OverviewBundleCopyWithImpl(this._self, this._then);

  final _OverviewBundle _self;
  final $Res Function(_OverviewBundle) _then;

/// Create a copy of OverviewBundle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? overview = null,Object? contact = freezed,}) {
  return _then(_OverviewBundle(
overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as StudentOverview,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as ProfileContact?,
  ));
}

/// Create a copy of OverviewBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentOverviewCopyWith<$Res> get overview {
  
  return $StudentOverviewCopyWith<$Res>(_self.overview, (value) {
    return _then(_self.copyWith(overview: value));
  });
}/// Create a copy of OverviewBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileContactCopyWith<$Res>? get contact {
    if (_self.contact == null) {
    return null;
  }

  return $ProfileContactCopyWith<$Res>(_self.contact!, (value) {
    return _then(_self.copyWith(contact: value));
  });
}
}

// dart format on
