// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_pick.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentPick {

 int get id;@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'std_id') String get stdId;
/// Create a copy of StudentPick
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentPickCopyWith<StudentPick> get copyWith => _$StudentPickCopyWithImpl<StudentPick>(this as StudentPick, _$identity);

  /// Serializes this StudentPick to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentPick;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentPick&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentPick;
  return Object.hash(runtimeType,_this.id,_this.fullName,_this.stdId);
}

@override
String toString() {
  final _this = this as StudentPick;
  return 'StudentPick(id: ${_this.id}, fullName: ${_this.fullName}, stdId: ${_this.stdId})';
}


}

/// @nodoc
abstract mixin class $StudentPickCopyWith<$Res>  {
  factory $StudentPickCopyWith(StudentPick value, $Res Function(StudentPick) _then) = _$StudentPickCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'std_id') String stdId
});




}
/// @nodoc
class _$StudentPickCopyWithImpl<$Res>
    implements $StudentPickCopyWith<$Res> {
  _$StudentPickCopyWithImpl(this._self, this._then);

  final StudentPick _self;
  final $Res Function(StudentPick) _then;

/// Create a copy of StudentPick
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? stdId = null,}) {
  return _then(StudentPick(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentPick].
extension StudentPickPatterns on StudentPick {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentPick value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentPick() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentPick value)  $default,){
final _that = this;
switch (_that) {
case _StudentPick():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentPick value)?  $default,){
final _that = this;
switch (_that) {
case _StudentPick() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'std_id')  String stdId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentPick() when $default != null:
return $default(_that.id,_that.fullName,_that.stdId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'std_id')  String stdId)  $default,) {final _that = this;
switch (_that) {
case _StudentPick():
return $default(_that.id,_that.fullName,_that.stdId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'std_id')  String stdId)?  $default,) {final _that = this;
switch (_that) {
case _StudentPick() when $default != null:
return $default(_that.id,_that.fullName,_that.stdId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentPick implements StudentPick {
  const _StudentPick({required this.id, @JsonKey(name: 'full_name') this.fullName = '', @JsonKey(name: 'std_id') this.stdId = ''});
  factory _StudentPick.fromJson(Map<String, dynamic> json) => _$StudentPickFromJson(json);

@override final  int id;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'std_id') final  String stdId;

/// Create a copy of StudentPick
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentPickCopyWith<_StudentPick> get copyWith => __$StudentPickCopyWithImpl<_StudentPick>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentPickToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentPick&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.stdId, stdId) || other.stdId == stdId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName,stdId);
}

@override
String toString() {
    return 'StudentPick(id: $id, fullName: $fullName, stdId: $stdId)';
}


}

/// @nodoc
abstract mixin class _$StudentPickCopyWith<$Res> implements $StudentPickCopyWith<$Res> {
  factory _$StudentPickCopyWith(_StudentPick value, $Res Function(_StudentPick) _then) = __$StudentPickCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'std_id') String stdId
});




}
/// @nodoc
class __$StudentPickCopyWithImpl<$Res>
    implements _$StudentPickCopyWith<$Res> {
  __$StudentPickCopyWithImpl(this._self, this._then);

  final _StudentPick _self;
  final $Res Function(_StudentPick) _then;

/// Create a copy of StudentPick
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? stdId = null,}) {
  return _then(_StudentPick(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
