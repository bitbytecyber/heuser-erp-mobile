// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_homework.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeworkGroup {

 int get id; String get name; String get subject; String get code; String get level; String get kind; String? get teacher; int get students;@JsonKey(name: 'can_set') bool get canSet;
/// Create a copy of HomeworkGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkGroupCopyWith<HomeworkGroup> get copyWith => _$HomeworkGroupCopyWithImpl<HomeworkGroup>(this as HomeworkGroup, _$identity);

  /// Serializes this HomeworkGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkGroup&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.teacher, _this.teacher) || other.teacher == _this.teacher)&&(identical(other.students, _this.students) || other.students == _this.students)&&(identical(other.canSet, _this.canSet) || other.canSet == _this.canSet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkGroup;
  return Object.hash(runtimeType,_this.id,_this.name,_this.subject,_this.code,_this.level,_this.kind,_this.teacher,_this.students,_this.canSet);
}

@override
String toString() {
  final _this = this as HomeworkGroup;
  return 'HomeworkGroup(id: ${_this.id}, name: ${_this.name}, subject: ${_this.subject}, code: ${_this.code}, level: ${_this.level}, kind: ${_this.kind}, teacher: ${_this.teacher}, students: ${_this.students}, canSet: ${_this.canSet})';
}


}

/// @nodoc
abstract mixin class $HomeworkGroupCopyWith<$Res>  {
  factory $HomeworkGroupCopyWith(HomeworkGroup value, $Res Function(HomeworkGroup) _then) = _$HomeworkGroupCopyWithImpl;
@useResult
$Res call({
 int id, String name, String subject, String code, String level, String kind, String? teacher, int students,@JsonKey(name: 'can_set') bool canSet
});




}
/// @nodoc
class _$HomeworkGroupCopyWithImpl<$Res>
    implements $HomeworkGroupCopyWith<$Res> {
  _$HomeworkGroupCopyWithImpl(this._self, this._then);

  final HomeworkGroup _self;
  final $Res Function(HomeworkGroup) _then;

/// Create a copy of HomeworkGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? subject = null,Object? code = null,Object? level = null,Object? kind = null,Object? teacher = freezed,Object? students = null,Object? canSet = null,}) {
  return _then(HomeworkGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as int,canSet: null == canSet ? _self.canSet : canSet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkGroup].
extension HomeworkGroupPatterns on HomeworkGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkGroup value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkGroup value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String subject,  String code,  String level,  String kind,  String? teacher,  int students, @JsonKey(name: 'can_set')  bool canSet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkGroup() when $default != null:
return $default(_that.id,_that.name,_that.subject,_that.code,_that.level,_that.kind,_that.teacher,_that.students,_that.canSet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String subject,  String code,  String level,  String kind,  String? teacher,  int students, @JsonKey(name: 'can_set')  bool canSet)  $default,) {final _that = this;
switch (_that) {
case _HomeworkGroup():
return $default(_that.id,_that.name,_that.subject,_that.code,_that.level,_that.kind,_that.teacher,_that.students,_that.canSet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String subject,  String code,  String level,  String kind,  String? teacher,  int students, @JsonKey(name: 'can_set')  bool canSet)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkGroup() when $default != null:
return $default(_that.id,_that.name,_that.subject,_that.code,_that.level,_that.kind,_that.teacher,_that.students,_that.canSet);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkGroup implements HomeworkGroup {
  const _HomeworkGroup({required this.id, this.name = '', this.subject = '', this.code = '', this.level = '', this.kind = '', this.teacher, this.students = 0, @JsonKey(name: 'can_set') this.canSet = false});
  factory _HomeworkGroup.fromJson(Map<String, dynamic> json) => _$HomeworkGroupFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String code;
@override@JsonKey() final  String level;
@override@JsonKey() final  String kind;
@override final  String? teacher;
@override@JsonKey() final  int students;
@override@JsonKey(name: 'can_set') final  bool canSet;

/// Create a copy of HomeworkGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkGroupCopyWith<_HomeworkGroup> get copyWith => __$HomeworkGroupCopyWithImpl<_HomeworkGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.code, code) || other.code == code)&&(identical(other.level, level) || other.level == level)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.students, students) || other.students == students)&&(identical(other.canSet, canSet) || other.canSet == canSet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,subject,code,level,kind,teacher,students,canSet);
}

@override
String toString() {
    return 'HomeworkGroup(id: $id, name: $name, subject: $subject, code: $code, level: $level, kind: $kind, teacher: $teacher, students: $students, canSet: $canSet)';
}


}

/// @nodoc
abstract mixin class _$HomeworkGroupCopyWith<$Res> implements $HomeworkGroupCopyWith<$Res> {
  factory _$HomeworkGroupCopyWith(_HomeworkGroup value, $Res Function(_HomeworkGroup) _then) = __$HomeworkGroupCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String subject, String code, String level, String kind, String? teacher, int students,@JsonKey(name: 'can_set') bool canSet
});




}
/// @nodoc
class __$HomeworkGroupCopyWithImpl<$Res>
    implements _$HomeworkGroupCopyWith<$Res> {
  __$HomeworkGroupCopyWithImpl(this._self, this._then);

  final _HomeworkGroup _self;
  final $Res Function(_HomeworkGroup) _then;

/// Create a copy of HomeworkGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? subject = null,Object? code = null,Object? level = null,Object? kind = null,Object? teacher = freezed,Object? students = null,Object? canSet = null,}) {
  return _then(_HomeworkGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as int,canSet: null == canSet ? _self.canSet : canSet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$HomeworkType {

 String get value; String get label;
/// Create a copy of HomeworkType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkTypeCopyWith<HomeworkType> get copyWith => _$HomeworkTypeCopyWithImpl<HomeworkType>(this as HomeworkType, _$identity);

  /// Serializes this HomeworkType to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkType;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkType&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkType;
  return Object.hash(runtimeType,_this.value,_this.label);
}

@override
String toString() {
  final _this = this as HomeworkType;
  return 'HomeworkType(value: ${_this.value}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $HomeworkTypeCopyWith<$Res>  {
  factory $HomeworkTypeCopyWith(HomeworkType value, $Res Function(HomeworkType) _then) = _$HomeworkTypeCopyWithImpl;
@useResult
$Res call({
 String value, String label
});




}
/// @nodoc
class _$HomeworkTypeCopyWithImpl<$Res>
    implements $HomeworkTypeCopyWith<$Res> {
  _$HomeworkTypeCopyWithImpl(this._self, this._then);

  final HomeworkType _self;
  final $Res Function(HomeworkType) _then;

/// Create a copy of HomeworkType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? label = null,}) {
  return _then(HomeworkType(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkType].
extension HomeworkTypePatterns on HomeworkType {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkType() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkType value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkType():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkType value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkType() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String value,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkType() when $default != null:
return $default(_that.value,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String value,  String label)  $default,) {final _that = this;
switch (_that) {
case _HomeworkType():
return $default(_that.value,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String value,  String label)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkType() when $default != null:
return $default(_that.value,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkType implements HomeworkType {
  const _HomeworkType({required this.value, this.label = ''});
  factory _HomeworkType.fromJson(Map<String, dynamic> json) => _$HomeworkTypeFromJson(json);

@override final  String value;
@override@JsonKey() final  String label;

/// Create a copy of HomeworkType
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkTypeCopyWith<_HomeworkType> get copyWith => __$HomeworkTypeCopyWithImpl<_HomeworkType>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkTypeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkType&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,label);
}

@override
String toString() {
    return 'HomeworkType(value: $value, label: $label)';
}


}

/// @nodoc
abstract mixin class _$HomeworkTypeCopyWith<$Res> implements $HomeworkTypeCopyWith<$Res> {
  factory _$HomeworkTypeCopyWith(_HomeworkType value, $Res Function(_HomeworkType) _then) = __$HomeworkTypeCopyWithImpl;
@override @useResult
$Res call({
 String value, String label
});




}
/// @nodoc
class __$HomeworkTypeCopyWithImpl<$Res>
    implements _$HomeworkTypeCopyWith<$Res> {
  __$HomeworkTypeCopyWithImpl(this._self, this._then);

  final _HomeworkType _self;
  final $Res Function(_HomeworkType) _then;

/// Create a copy of HomeworkType
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? label = null,}) {
  return _then(_HomeworkType(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TeacherFile {

 int get id; String get filename; String? get url; int? get size;
/// Create a copy of TeacherFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherFileCopyWith<TeacherFile> get copyWith => _$TeacherFileCopyWithImpl<TeacherFile>(this as TeacherFile, _$identity);

  /// Serializes this TeacherFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TeacherFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherFile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.size, _this.size) || other.size == _this.size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TeacherFile;
  return Object.hash(runtimeType,_this.id,_this.filename,_this.url,_this.size);
}

@override
String toString() {
  final _this = this as TeacherFile;
  return 'TeacherFile(id: ${_this.id}, filename: ${_this.filename}, url: ${_this.url}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $TeacherFileCopyWith<$Res>  {
  factory $TeacherFileCopyWith(TeacherFile value, $Res Function(TeacherFile) _then) = _$TeacherFileCopyWithImpl;
@useResult
$Res call({
 int id, String filename, String? url, int? size
});




}
/// @nodoc
class _$TeacherFileCopyWithImpl<$Res>
    implements $TeacherFileCopyWith<$Res> {
  _$TeacherFileCopyWithImpl(this._self, this._then);

  final TeacherFile _self;
  final $Res Function(TeacherFile) _then;

/// Create a copy of TeacherFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? filename = null,Object? url = freezed,Object? size = freezed,}) {
  return _then(TeacherFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TeacherFile].
extension TeacherFilePatterns on TeacherFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeacherFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeacherFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeacherFile value)  $default,){
final _that = this;
switch (_that) {
case _TeacherFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeacherFile value)?  $default,){
final _that = this;
switch (_that) {
case _TeacherFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String filename,  String? url,  int? size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeacherFile() when $default != null:
return $default(_that.id,_that.filename,_that.url,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String filename,  String? url,  int? size)  $default,) {final _that = this;
switch (_that) {
case _TeacherFile():
return $default(_that.id,_that.filename,_that.url,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String filename,  String? url,  int? size)?  $default,) {final _that = this;
switch (_that) {
case _TeacherFile() when $default != null:
return $default(_that.id,_that.filename,_that.url,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeacherFile implements TeacherFile {
  const _TeacherFile({required this.id, this.filename = '', this.url, this.size});
  factory _TeacherFile.fromJson(Map<String, dynamic> json) => _$TeacherFileFromJson(json);

@override final  int id;
@override@JsonKey() final  String filename;
@override final  String? url;
@override final  int? size;

/// Create a copy of TeacherFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherFileCopyWith<_TeacherFile> get copyWith => __$TeacherFileCopyWithImpl<_TeacherFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeacherFile&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.url, url) || other.url == url)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,filename,url,size);
}

@override
String toString() {
    return 'TeacherFile(id: $id, filename: $filename, url: $url, size: $size)';
}


}

/// @nodoc
abstract mixin class _$TeacherFileCopyWith<$Res> implements $TeacherFileCopyWith<$Res> {
  factory _$TeacherFileCopyWith(_TeacherFile value, $Res Function(_TeacherFile) _then) = __$TeacherFileCopyWithImpl;
@override @useResult
$Res call({
 int id, String filename, String? url, int? size
});




}
/// @nodoc
class __$TeacherFileCopyWithImpl<$Res>
    implements _$TeacherFileCopyWith<$Res> {
  __$TeacherFileCopyWithImpl(this._self, this._then);

  final _TeacherFile _self;
  final $Res Function(_TeacherFile) _then;

/// Create a copy of TeacherFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? filename = null,Object? url = freezed,Object? size = freezed,}) {
  return _then(_TeacherFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TeacherHomework {

 String get id; int get group;@JsonKey(name: 'group_name') String get groupName; String get subject; String get code; String get title; String get description;@JsonKey(name: 'assignment_type') String get type;@JsonKey(name: 'assigned_date') String? get assignedDate;@JsonKey(name: 'due_date') String? get dueDate;@JsonKey(name: 'max_marks') int? get maxMarks;@JsonKey(name: 'set_by') String? get setBy; List<TeacherFile> get attachments; int? get students;@JsonKey(name: 'handed_in') int? get handedIn; int? get graded;
/// Create a copy of TeacherHomework
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherHomeworkCopyWith<TeacherHomework> get copyWith => _$TeacherHomeworkCopyWithImpl<TeacherHomework>(this as TeacherHomework, _$identity);

  /// Serializes this TeacherHomework to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TeacherHomework;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherHomework&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.groupName, _this.groupName) || other.groupName == _this.groupName)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.assignedDate, _this.assignedDate) || other.assignedDate == _this.assignedDate)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.maxMarks, _this.maxMarks) || other.maxMarks == _this.maxMarks)&&(identical(other.setBy, _this.setBy) || other.setBy == _this.setBy)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.students, _this.students) || other.students == _this.students)&&(identical(other.handedIn, _this.handedIn) || other.handedIn == _this.handedIn)&&(identical(other.graded, _this.graded) || other.graded == _this.graded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TeacherHomework;
  return Object.hash(runtimeType,_this.id,_this.group,_this.groupName,_this.subject,_this.code,_this.title,_this.description,_this.type,_this.assignedDate,_this.dueDate,_this.maxMarks,_this.setBy,const DeepCollectionEquality().hash(_this.attachments),_this.students,_this.handedIn,_this.graded);
}

@override
String toString() {
  final _this = this as TeacherHomework;
  return 'TeacherHomework(id: ${_this.id}, group: ${_this.group}, groupName: ${_this.groupName}, subject: ${_this.subject}, code: ${_this.code}, title: ${_this.title}, description: ${_this.description}, type: ${_this.type}, assignedDate: ${_this.assignedDate}, dueDate: ${_this.dueDate}, maxMarks: ${_this.maxMarks}, setBy: ${_this.setBy}, attachments: ${_this.attachments}, students: ${_this.students}, handedIn: ${_this.handedIn}, graded: ${_this.graded})';
}


}

/// @nodoc
abstract mixin class $TeacherHomeworkCopyWith<$Res>  {
  factory $TeacherHomeworkCopyWith(TeacherHomework value, $Res Function(TeacherHomework) _then) = _$TeacherHomeworkCopyWithImpl;
@useResult
$Res call({
 String id, int group,@JsonKey(name: 'group_name') String groupName, String subject, String code, String title, String description,@JsonKey(name: 'assignment_type') String type,@JsonKey(name: 'assigned_date') String? assignedDate,@JsonKey(name: 'due_date') String? dueDate,@JsonKey(name: 'max_marks') int? maxMarks,@JsonKey(name: 'set_by') String? setBy, List<TeacherFile> attachments, int? students,@JsonKey(name: 'handed_in') int? handedIn, int? graded
});




}
/// @nodoc
class _$TeacherHomeworkCopyWithImpl<$Res>
    implements $TeacherHomeworkCopyWith<$Res> {
  _$TeacherHomeworkCopyWithImpl(this._self, this._then);

  final TeacherHomework _self;
  final $Res Function(TeacherHomework) _then;

/// Create a copy of TeacherHomework
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? group = null,Object? groupName = null,Object? subject = null,Object? code = null,Object? title = null,Object? description = null,Object? type = null,Object? assignedDate = freezed,Object? dueDate = freezed,Object? maxMarks = freezed,Object? setBy = freezed,Object? attachments = null,Object? students = freezed,Object? handedIn = freezed,Object? graded = freezed,}) {
  return _then(TeacherHomework(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as int,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,assignedDate: freezed == assignedDate ? _self.assignedDate : assignedDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,maxMarks: freezed == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as int?,setBy: freezed == setBy ? _self.setBy : setBy // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<TeacherFile>,students: freezed == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as int?,handedIn: freezed == handedIn ? _self.handedIn : handedIn // ignore: cast_nullable_to_non_nullable
as int?,graded: freezed == graded ? _self.graded : graded // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TeacherHomework].
extension TeacherHomeworkPatterns on TeacherHomework {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeacherHomework value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeacherHomework() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeacherHomework value)  $default,){
final _that = this;
switch (_that) {
case _TeacherHomework():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeacherHomework value)?  $default,){
final _that = this;
switch (_that) {
case _TeacherHomework() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int group, @JsonKey(name: 'group_name')  String groupName,  String subject,  String code,  String title,  String description, @JsonKey(name: 'assignment_type')  String type, @JsonKey(name: 'assigned_date')  String? assignedDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'max_marks')  int? maxMarks, @JsonKey(name: 'set_by')  String? setBy,  List<TeacherFile> attachments,  int? students, @JsonKey(name: 'handed_in')  int? handedIn,  int? graded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeacherHomework() when $default != null:
return $default(_that.id,_that.group,_that.groupName,_that.subject,_that.code,_that.title,_that.description,_that.type,_that.assignedDate,_that.dueDate,_that.maxMarks,_that.setBy,_that.attachments,_that.students,_that.handedIn,_that.graded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int group, @JsonKey(name: 'group_name')  String groupName,  String subject,  String code,  String title,  String description, @JsonKey(name: 'assignment_type')  String type, @JsonKey(name: 'assigned_date')  String? assignedDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'max_marks')  int? maxMarks, @JsonKey(name: 'set_by')  String? setBy,  List<TeacherFile> attachments,  int? students, @JsonKey(name: 'handed_in')  int? handedIn,  int? graded)  $default,) {final _that = this;
switch (_that) {
case _TeacherHomework():
return $default(_that.id,_that.group,_that.groupName,_that.subject,_that.code,_that.title,_that.description,_that.type,_that.assignedDate,_that.dueDate,_that.maxMarks,_that.setBy,_that.attachments,_that.students,_that.handedIn,_that.graded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int group, @JsonKey(name: 'group_name')  String groupName,  String subject,  String code,  String title,  String description, @JsonKey(name: 'assignment_type')  String type, @JsonKey(name: 'assigned_date')  String? assignedDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'max_marks')  int? maxMarks, @JsonKey(name: 'set_by')  String? setBy,  List<TeacherFile> attachments,  int? students, @JsonKey(name: 'handed_in')  int? handedIn,  int? graded)?  $default,) {final _that = this;
switch (_that) {
case _TeacherHomework() when $default != null:
return $default(_that.id,_that.group,_that.groupName,_that.subject,_that.code,_that.title,_that.description,_that.type,_that.assignedDate,_that.dueDate,_that.maxMarks,_that.setBy,_that.attachments,_that.students,_that.handedIn,_that.graded);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeacherHomework extends TeacherHomework {
  const _TeacherHomework({required this.id, required this.group, @JsonKey(name: 'group_name') this.groupName = '', this.subject = '', this.code = '', this.title = '', this.description = '', @JsonKey(name: 'assignment_type') this.type = 'homework', @JsonKey(name: 'assigned_date') this.assignedDate, @JsonKey(name: 'due_date') this.dueDate, @JsonKey(name: 'max_marks') this.maxMarks, @JsonKey(name: 'set_by') this.setBy,  List<TeacherFile> attachments = const <TeacherFile>[], this.students, @JsonKey(name: 'handed_in') this.handedIn, this.graded}): _attachments = attachments,super._();
  factory _TeacherHomework.fromJson(Map<String, dynamic> json) => _$TeacherHomeworkFromJson(json);

@override final  String id;
@override final  int group;
@override@JsonKey(name: 'group_name') final  String groupName;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String code;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'assignment_type') final  String type;
@override@JsonKey(name: 'assigned_date') final  String? assignedDate;
@override@JsonKey(name: 'due_date') final  String? dueDate;
@override@JsonKey(name: 'max_marks') final  int? maxMarks;
@override@JsonKey(name: 'set_by') final  String? setBy;
 final  List<TeacherFile> _attachments;
@override@JsonKey() List<TeacherFile> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

@override final  int? students;
@override@JsonKey(name: 'handed_in') final  int? handedIn;
@override final  int? graded;

/// Create a copy of TeacherHomework
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherHomeworkCopyWith<_TeacherHomework> get copyWith => __$TeacherHomeworkCopyWithImpl<_TeacherHomework>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherHomeworkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeacherHomework&&(identical(other.id, id) || other.id == id)&&(identical(other.group, group) || other.group == group)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.code, code) || other.code == code)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.assignedDate, assignedDate) || other.assignedDate == assignedDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.maxMarks, maxMarks) || other.maxMarks == maxMarks)&&(identical(other.setBy, setBy) || other.setBy == setBy)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.students, students) || other.students == students)&&(identical(other.handedIn, handedIn) || other.handedIn == handedIn)&&(identical(other.graded, graded) || other.graded == graded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,group,groupName,subject,code,title,description,type,assignedDate,dueDate,maxMarks,setBy,const DeepCollectionEquality().hash(_attachments),students,handedIn,graded);
}

@override
String toString() {
    return 'TeacherHomework(id: $id, group: $group, groupName: $groupName, subject: $subject, code: $code, title: $title, description: $description, type: $type, assignedDate: $assignedDate, dueDate: $dueDate, maxMarks: $maxMarks, setBy: $setBy, attachments: $attachments, students: $students, handedIn: $handedIn, graded: $graded)';
}


}

/// @nodoc
abstract mixin class _$TeacherHomeworkCopyWith<$Res> implements $TeacherHomeworkCopyWith<$Res> {
  factory _$TeacherHomeworkCopyWith(_TeacherHomework value, $Res Function(_TeacherHomework) _then) = __$TeacherHomeworkCopyWithImpl;
@override @useResult
$Res call({
 String id, int group,@JsonKey(name: 'group_name') String groupName, String subject, String code, String title, String description,@JsonKey(name: 'assignment_type') String type,@JsonKey(name: 'assigned_date') String? assignedDate,@JsonKey(name: 'due_date') String? dueDate,@JsonKey(name: 'max_marks') int? maxMarks,@JsonKey(name: 'set_by') String? setBy, List<TeacherFile> attachments, int? students,@JsonKey(name: 'handed_in') int? handedIn, int? graded
});




}
/// @nodoc
class __$TeacherHomeworkCopyWithImpl<$Res>
    implements _$TeacherHomeworkCopyWith<$Res> {
  __$TeacherHomeworkCopyWithImpl(this._self, this._then);

  final _TeacherHomework _self;
  final $Res Function(_TeacherHomework) _then;

/// Create a copy of TeacherHomework
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? group = null,Object? groupName = null,Object? subject = null,Object? code = null,Object? title = null,Object? description = null,Object? type = null,Object? assignedDate = freezed,Object? dueDate = freezed,Object? maxMarks = freezed,Object? setBy = freezed,Object? attachments = null,Object? students = freezed,Object? handedIn = freezed,Object? graded = freezed,}) {
  return _then(_TeacherHomework(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as int,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,assignedDate: freezed == assignedDate ? _self.assignedDate : assignedDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,maxMarks: freezed == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as int?,setBy: freezed == setBy ? _self.setBy : setBy // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<TeacherFile>,students: freezed == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as int?,handedIn: freezed == handedIn ? _self.handedIn : handedIn // ignore: cast_nullable_to_non_nullable
as int?,graded: freezed == graded ? _self.graded : graded // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$HomeworkBoard {

 List<HomeworkGroup> get groups; List<TeacherHomework> get homework; List<HomeworkType> get types;
/// Create a copy of HomeworkBoard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkBoardCopyWith<HomeworkBoard> get copyWith => _$HomeworkBoardCopyWithImpl<HomeworkBoard>(this as HomeworkBoard, _$identity);

  /// Serializes this HomeworkBoard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkBoard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkBoard&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&const DeepCollectionEquality().equals(other.homework, _this.homework)&&const DeepCollectionEquality().equals(other.types, _this.types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkBoard;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.groups),const DeepCollectionEquality().hash(_this.homework),const DeepCollectionEquality().hash(_this.types));
}

@override
String toString() {
  final _this = this as HomeworkBoard;
  return 'HomeworkBoard(groups: ${_this.groups}, homework: ${_this.homework}, types: ${_this.types})';
}


}

/// @nodoc
abstract mixin class $HomeworkBoardCopyWith<$Res>  {
  factory $HomeworkBoardCopyWith(HomeworkBoard value, $Res Function(HomeworkBoard) _then) = _$HomeworkBoardCopyWithImpl;
@useResult
$Res call({
 List<HomeworkGroup> groups, List<TeacherHomework> homework, List<HomeworkType> types
});




}
/// @nodoc
class _$HomeworkBoardCopyWithImpl<$Res>
    implements $HomeworkBoardCopyWith<$Res> {
  _$HomeworkBoardCopyWithImpl(this._self, this._then);

  final HomeworkBoard _self;
  final $Res Function(HomeworkBoard) _then;

/// Create a copy of HomeworkBoard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? groups = null,Object? homework = null,Object? types = null,}) {
  return _then(HomeworkBoard(
groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<HomeworkGroup>,homework: null == homework ? _self.homework : homework // ignore: cast_nullable_to_non_nullable
as List<TeacherHomework>,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<HomeworkType>,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkBoard].
extension HomeworkBoardPatterns on HomeworkBoard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkBoard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkBoard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkBoard value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkBoard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkBoard value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkBoard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HomeworkGroup> groups,  List<TeacherHomework> homework,  List<HomeworkType> types)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkBoard() when $default != null:
return $default(_that.groups,_that.homework,_that.types);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HomeworkGroup> groups,  List<TeacherHomework> homework,  List<HomeworkType> types)  $default,) {final _that = this;
switch (_that) {
case _HomeworkBoard():
return $default(_that.groups,_that.homework,_that.types);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HomeworkGroup> groups,  List<TeacherHomework> homework,  List<HomeworkType> types)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkBoard() when $default != null:
return $default(_that.groups,_that.homework,_that.types);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkBoard implements HomeworkBoard {
  const _HomeworkBoard({ List<HomeworkGroup> groups = const <HomeworkGroup>[],  List<TeacherHomework> homework = const <TeacherHomework>[],  List<HomeworkType> types = const <HomeworkType>[]}): _groups = groups,_homework = homework,_types = types;
  factory _HomeworkBoard.fromJson(Map<String, dynamic> json) => _$HomeworkBoardFromJson(json);

 final  List<HomeworkGroup> _groups;
@override@JsonKey() List<HomeworkGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

 final  List<TeacherHomework> _homework;
@override@JsonKey() List<TeacherHomework> get homework {
  if (_homework is EqualUnmodifiableListView) return _homework;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_homework);
}

 final  List<HomeworkType> _types;
@override@JsonKey() List<HomeworkType> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}


/// Create a copy of HomeworkBoard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkBoardCopyWith<_HomeworkBoard> get copyWith => __$HomeworkBoardCopyWithImpl<_HomeworkBoard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkBoardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkBoard&&const DeepCollectionEquality().equals(other.groups, _groups)&&const DeepCollectionEquality().equals(other.homework, _homework)&&const DeepCollectionEquality().equals(other.types, _types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_groups),const DeepCollectionEquality().hash(_homework),const DeepCollectionEquality().hash(_types));
}

@override
String toString() {
    return 'HomeworkBoard(groups: $groups, homework: $homework, types: $types)';
}


}

/// @nodoc
abstract mixin class _$HomeworkBoardCopyWith<$Res> implements $HomeworkBoardCopyWith<$Res> {
  factory _$HomeworkBoardCopyWith(_HomeworkBoard value, $Res Function(_HomeworkBoard) _then) = __$HomeworkBoardCopyWithImpl;
@override @useResult
$Res call({
 List<HomeworkGroup> groups, List<TeacherHomework> homework, List<HomeworkType> types
});




}
/// @nodoc
class __$HomeworkBoardCopyWithImpl<$Res>
    implements _$HomeworkBoardCopyWith<$Res> {
  __$HomeworkBoardCopyWithImpl(this._self, this._then);

  final _HomeworkBoard _self;
  final $Res Function(_HomeworkBoard) _then;

/// Create a copy of HomeworkBoard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? groups = null,Object? homework = null,Object? types = null,}) {
  return _then(_HomeworkBoard(
groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<HomeworkGroup>,homework: null == homework ? _self._homework : homework // ignore: cast_nullable_to_non_nullable
as List<TeacherHomework>,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<HomeworkType>,
  ));
}


}

// dart format on
