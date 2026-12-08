// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_lookup.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentHit {

 int get student;@JsonKey(name: 'std_id') String get stdId;@JsonKey(name: 'full_name') String get fullName;/// The programme code (`AS`, `A2`).
 String get program;
/// Create a copy of StudentHit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentHitCopyWith<StudentHit> get copyWith => _$StudentHitCopyWithImpl<StudentHit>(this as StudentHit, _$identity);

  /// Serializes this StudentHit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentHit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHit&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.program, _this.program) || other.program == _this.program));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentHit;
  return Object.hash(runtimeType,_this.student,_this.stdId,_this.fullName,_this.program);
}

@override
String toString() {
  final _this = this as StudentHit;
  return 'StudentHit(student: ${_this.student}, stdId: ${_this.stdId}, fullName: ${_this.fullName}, program: ${_this.program})';
}


}

/// @nodoc
abstract mixin class $StudentHitCopyWith<$Res>  {
  factory $StudentHitCopyWith(StudentHit value, $Res Function(StudentHit) _then) = _$StudentHitCopyWithImpl;
@useResult
$Res call({
 int student,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'full_name') String fullName, String program
});




}
/// @nodoc
class _$StudentHitCopyWithImpl<$Res>
    implements $StudentHitCopyWith<$Res> {
  _$StudentHitCopyWithImpl(this._self, this._then);

  final StudentHit _self;
  final $Res Function(StudentHit) _then;

/// Create a copy of StudentHit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? stdId = null,Object? fullName = null,Object? program = null,}) {
  return _then(StudentHit(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,program: null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentHit].
extension StudentHitPatterns on StudentHit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentHit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentHit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentHit value)  $default,){
final _that = this;
switch (_that) {
case _StudentHit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentHit value)?  $default,){
final _that = this;
switch (_that) {
case _StudentHit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int student, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName,  String program)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentHit() when $default != null:
return $default(_that.student,_that.stdId,_that.fullName,_that.program);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int student, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName,  String program)  $default,) {final _that = this;
switch (_that) {
case _StudentHit():
return $default(_that.student,_that.stdId,_that.fullName,_that.program);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int student, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName,  String program)?  $default,) {final _that = this;
switch (_that) {
case _StudentHit() when $default != null:
return $default(_that.student,_that.stdId,_that.fullName,_that.program);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentHit implements StudentHit {
  const _StudentHit({required this.student, @JsonKey(name: 'std_id') this.stdId = '', @JsonKey(name: 'full_name') this.fullName = '', this.program = ''});
  factory _StudentHit.fromJson(Map<String, dynamic> json) => _$StudentHitFromJson(json);

@override final  int student;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey(name: 'full_name') final  String fullName;
/// The programme code (`AS`, `A2`).
@override@JsonKey() final  String program;

/// Create a copy of StudentHit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentHitCopyWith<_StudentHit> get copyWith => __$StudentHitCopyWithImpl<_StudentHit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentHitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentHit&&(identical(other.student, student) || other.student == student)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.program, program) || other.program == program));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,stdId,fullName,program);
}

@override
String toString() {
    return 'StudentHit(student: $student, stdId: $stdId, fullName: $fullName, program: $program)';
}


}

/// @nodoc
abstract mixin class _$StudentHitCopyWith<$Res> implements $StudentHitCopyWith<$Res> {
  factory _$StudentHitCopyWith(_StudentHit value, $Res Function(_StudentHit) _then) = __$StudentHitCopyWithImpl;
@override @useResult
$Res call({
 int student,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'full_name') String fullName, String program
});




}
/// @nodoc
class __$StudentHitCopyWithImpl<$Res>
    implements _$StudentHitCopyWith<$Res> {
  __$StudentHitCopyWithImpl(this._self, this._then);

  final _StudentHit _self;
  final $Res Function(_StudentHit) _then;

/// Create a copy of StudentHit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? stdId = null,Object? fullName = null,Object? program = null,}) {
  return _then(_StudentHit(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,program: null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
