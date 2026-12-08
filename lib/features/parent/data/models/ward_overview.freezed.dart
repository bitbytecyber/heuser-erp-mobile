// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ward_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardOverview {

 WardIdentity get student;@JsonKey(unknownEnumValue: WardAccess.unknown) WardAccess get access; String get campus; String? get year; String? get program; List<WardSubject> get subjects; WardStatus get banner;
/// Create a copy of WardOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardOverviewCopyWith<WardOverview> get copyWith => _$WardOverviewCopyWithImpl<WardOverview>(this as WardOverview, _$identity);

  /// Serializes this WardOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardOverview&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.access, _this.access) || other.access == _this.access)&&(identical(other.campus, _this.campus) || other.campus == _this.campus)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.program, _this.program) || other.program == _this.program)&&const DeepCollectionEquality().equals(other.subjects, _this.subjects)&&(identical(other.banner, _this.banner) || other.banner == _this.banner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardOverview;
  return Object.hash(runtimeType,_this.student,_this.access,_this.campus,_this.year,_this.program,const DeepCollectionEquality().hash(_this.subjects),_this.banner);
}

@override
String toString() {
  final _this = this as WardOverview;
  return 'WardOverview(student: ${_this.student}, access: ${_this.access}, campus: ${_this.campus}, year: ${_this.year}, program: ${_this.program}, subjects: ${_this.subjects}, banner: ${_this.banner})';
}


}

/// @nodoc
abstract mixin class $WardOverviewCopyWith<$Res>  {
  factory $WardOverviewCopyWith(WardOverview value, $Res Function(WardOverview) _then) = _$WardOverviewCopyWithImpl;
@useResult
$Res call({
 WardIdentity student,@JsonKey(unknownEnumValue: WardAccess.unknown) WardAccess access, String campus, String? year, String? program, List<WardSubject> subjects, WardStatus banner
});


$WardIdentityCopyWith<$Res> get student;$WardStatusCopyWith<$Res> get banner;

}
/// @nodoc
class _$WardOverviewCopyWithImpl<$Res>
    implements $WardOverviewCopyWith<$Res> {
  _$WardOverviewCopyWithImpl(this._self, this._then);

  final WardOverview _self;
  final $Res Function(WardOverview) _then;

/// Create a copy of WardOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? access = null,Object? campus = null,Object? year = freezed,Object? program = freezed,Object? subjects = null,Object? banner = null,}) {
  return _then(WardOverview(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as WardIdentity,access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as WardAccess,campus: null == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as String,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String?,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<WardSubject>,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as WardStatus,
  ));
}
/// Create a copy of WardOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardIdentityCopyWith<$Res> get student {
  
  return $WardIdentityCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of WardOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardStatusCopyWith<$Res> get banner {
  
  return $WardStatusCopyWith<$Res>(_self.banner, (value) {
    return _then(_self.copyWith(banner: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardOverview].
extension WardOverviewPatterns on WardOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardOverview value)  $default,){
final _that = this;
switch (_that) {
case _WardOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardOverview value)?  $default,){
final _that = this;
switch (_that) {
case _WardOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WardIdentity student, @JsonKey(unknownEnumValue: WardAccess.unknown)  WardAccess access,  String campus,  String? year,  String? program,  List<WardSubject> subjects,  WardStatus banner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardOverview() when $default != null:
return $default(_that.student,_that.access,_that.campus,_that.year,_that.program,_that.subjects,_that.banner);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WardIdentity student, @JsonKey(unknownEnumValue: WardAccess.unknown)  WardAccess access,  String campus,  String? year,  String? program,  List<WardSubject> subjects,  WardStatus banner)  $default,) {final _that = this;
switch (_that) {
case _WardOverview():
return $default(_that.student,_that.access,_that.campus,_that.year,_that.program,_that.subjects,_that.banner);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WardIdentity student, @JsonKey(unknownEnumValue: WardAccess.unknown)  WardAccess access,  String campus,  String? year,  String? program,  List<WardSubject> subjects,  WardStatus banner)?  $default,) {final _that = this;
switch (_that) {
case _WardOverview() when $default != null:
return $default(_that.student,_that.access,_that.campus,_that.year,_that.program,_that.subjects,_that.banner);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardOverview implements WardOverview {
  const _WardOverview({required this.student, @JsonKey(unknownEnumValue: WardAccess.unknown) this.access = WardAccess.full, this.campus = '', this.year, this.program,  List<WardSubject> subjects = const <WardSubject>[], this.banner = const WardStatus()}): _subjects = subjects;
  factory _WardOverview.fromJson(Map<String, dynamic> json) => _$WardOverviewFromJson(json);

@override final  WardIdentity student;
@override@JsonKey(unknownEnumValue: WardAccess.unknown) final  WardAccess access;
@override@JsonKey() final  String campus;
@override final  String? year;
@override final  String? program;
 final  List<WardSubject> _subjects;
@override@JsonKey() List<WardSubject> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

@override@JsonKey() final  WardStatus banner;

/// Create a copy of WardOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardOverviewCopyWith<_WardOverview> get copyWith => __$WardOverviewCopyWithImpl<_WardOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardOverview&&(identical(other.student, student) || other.student == student)&&(identical(other.access, access) || other.access == access)&&(identical(other.campus, campus) || other.campus == campus)&&(identical(other.year, year) || other.year == year)&&(identical(other.program, program) || other.program == program)&&const DeepCollectionEquality().equals(other.subjects, _subjects)&&(identical(other.banner, banner) || other.banner == banner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,access,campus,year,program,const DeepCollectionEquality().hash(_subjects),banner);
}

@override
String toString() {
    return 'WardOverview(student: $student, access: $access, campus: $campus, year: $year, program: $program, subjects: $subjects, banner: $banner)';
}


}

/// @nodoc
abstract mixin class _$WardOverviewCopyWith<$Res> implements $WardOverviewCopyWith<$Res> {
  factory _$WardOverviewCopyWith(_WardOverview value, $Res Function(_WardOverview) _then) = __$WardOverviewCopyWithImpl;
@override @useResult
$Res call({
 WardIdentity student,@JsonKey(unknownEnumValue: WardAccess.unknown) WardAccess access, String campus, String? year, String? program, List<WardSubject> subjects, WardStatus banner
});


@override $WardIdentityCopyWith<$Res> get student;@override $WardStatusCopyWith<$Res> get banner;

}
/// @nodoc
class __$WardOverviewCopyWithImpl<$Res>
    implements _$WardOverviewCopyWith<$Res> {
  __$WardOverviewCopyWithImpl(this._self, this._then);

  final _WardOverview _self;
  final $Res Function(_WardOverview) _then;

/// Create a copy of WardOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? access = null,Object? campus = null,Object? year = freezed,Object? program = freezed,Object? subjects = null,Object? banner = null,}) {
  return _then(_WardOverview(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as WardIdentity,access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as WardAccess,campus: null == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as String,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String?,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<WardSubject>,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as WardStatus,
  ));
}

/// Create a copy of WardOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardIdentityCopyWith<$Res> get student {
  
  return $WardIdentityCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of WardOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardStatusCopyWith<$Res> get banner {
  
  return $WardStatusCopyWith<$Res>(_self.banner, (value) {
    return _then(_self.copyWith(banner: value));
  });
}
}


/// @nodoc
mixin _$WardIdentity {

 int get id; String get name;@JsonKey(name: 'std_id') String get stdId;
/// Create a copy of WardIdentity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardIdentityCopyWith<WardIdentity> get copyWith => _$WardIdentityCopyWithImpl<WardIdentity>(this as WardIdentity, _$identity);

  /// Serializes this WardIdentity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardIdentity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardIdentity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardIdentity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.stdId);
}

@override
String toString() {
  final _this = this as WardIdentity;
  return 'WardIdentity(id: ${_this.id}, name: ${_this.name}, stdId: ${_this.stdId})';
}


}

/// @nodoc
abstract mixin class $WardIdentityCopyWith<$Res>  {
  factory $WardIdentityCopyWith(WardIdentity value, $Res Function(WardIdentity) _then) = _$WardIdentityCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'std_id') String stdId
});




}
/// @nodoc
class _$WardIdentityCopyWithImpl<$Res>
    implements $WardIdentityCopyWith<$Res> {
  _$WardIdentityCopyWithImpl(this._self, this._then);

  final WardIdentity _self;
  final $Res Function(WardIdentity) _then;

/// Create a copy of WardIdentity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? stdId = null,}) {
  return _then(WardIdentity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardIdentity].
extension WardIdentityPatterns on WardIdentity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardIdentity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardIdentity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardIdentity value)  $default,){
final _that = this;
switch (_that) {
case _WardIdentity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardIdentity value)?  $default,){
final _that = this;
switch (_that) {
case _WardIdentity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'std_id')  String stdId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardIdentity() when $default != null:
return $default(_that.id,_that.name,_that.stdId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'std_id')  String stdId)  $default,) {final _that = this;
switch (_that) {
case _WardIdentity():
return $default(_that.id,_that.name,_that.stdId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'std_id')  String stdId)?  $default,) {final _that = this;
switch (_that) {
case _WardIdentity() when $default != null:
return $default(_that.id,_that.name,_that.stdId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardIdentity implements WardIdentity {
  const _WardIdentity({required this.id, this.name = '', @JsonKey(name: 'std_id') this.stdId = ''});
  factory _WardIdentity.fromJson(Map<String, dynamic> json) => _$WardIdentityFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'std_id') final  String stdId;

/// Create a copy of WardIdentity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardIdentityCopyWith<_WardIdentity> get copyWith => __$WardIdentityCopyWithImpl<_WardIdentity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardIdentityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardIdentity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.stdId, stdId) || other.stdId == stdId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,stdId);
}

@override
String toString() {
    return 'WardIdentity(id: $id, name: $name, stdId: $stdId)';
}


}

/// @nodoc
abstract mixin class _$WardIdentityCopyWith<$Res> implements $WardIdentityCopyWith<$Res> {
  factory _$WardIdentityCopyWith(_WardIdentity value, $Res Function(_WardIdentity) _then) = __$WardIdentityCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'std_id') String stdId
});




}
/// @nodoc
class __$WardIdentityCopyWithImpl<$Res>
    implements _$WardIdentityCopyWith<$Res> {
  __$WardIdentityCopyWithImpl(this._self, this._then);

  final _WardIdentity _self;
  final $Res Function(_WardIdentity) _then;

/// Create a copy of WardIdentity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? stdId = null,}) {
  return _then(_WardIdentity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardSubject {

 int get course; String get name; String? get section;
/// Create a copy of WardSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardSubjectCopyWith<WardSubject> get copyWith => _$WardSubjectCopyWithImpl<WardSubject>(this as WardSubject, _$identity);

  /// Serializes this WardSubject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardSubject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardSubject&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.section, _this.section) || other.section == _this.section));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardSubject;
  return Object.hash(runtimeType,_this.course,_this.name,_this.section);
}

@override
String toString() {
  final _this = this as WardSubject;
  return 'WardSubject(course: ${_this.course}, name: ${_this.name}, section: ${_this.section})';
}


}

/// @nodoc
abstract mixin class $WardSubjectCopyWith<$Res>  {
  factory $WardSubjectCopyWith(WardSubject value, $Res Function(WardSubject) _then) = _$WardSubjectCopyWithImpl;
@useResult
$Res call({
 int course, String name, String? section
});




}
/// @nodoc
class _$WardSubjectCopyWithImpl<$Res>
    implements $WardSubjectCopyWith<$Res> {
  _$WardSubjectCopyWithImpl(this._self, this._then);

  final WardSubject _self;
  final $Res Function(WardSubject) _then;

/// Create a copy of WardSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,Object? name = null,Object? section = freezed,}) {
  return _then(WardSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardSubject].
extension WardSubjectPatterns on WardSubject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardSubject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardSubject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardSubject value)  $default,){
final _that = this;
switch (_that) {
case _WardSubject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardSubject value)?  $default,){
final _that = this;
switch (_that) {
case _WardSubject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int course,  String name,  String? section)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardSubject() when $default != null:
return $default(_that.course,_that.name,_that.section);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int course,  String name,  String? section)  $default,) {final _that = this;
switch (_that) {
case _WardSubject():
return $default(_that.course,_that.name,_that.section);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int course,  String name,  String? section)?  $default,) {final _that = this;
switch (_that) {
case _WardSubject() when $default != null:
return $default(_that.course,_that.name,_that.section);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardSubject implements WardSubject {
  const _WardSubject({required this.course, this.name = '', this.section});
  factory _WardSubject.fromJson(Map<String, dynamic> json) => _$WardSubjectFromJson(json);

@override final  int course;
@override@JsonKey() final  String name;
@override final  String? section;

/// Create a copy of WardSubject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardSubjectCopyWith<_WardSubject> get copyWith => __$WardSubjectCopyWithImpl<_WardSubject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardSubjectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardSubject&&(identical(other.course, course) || other.course == course)&&(identical(other.name, name) || other.name == name)&&(identical(other.section, section) || other.section == section));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,course,name,section);
}

@override
String toString() {
    return 'WardSubject(course: $course, name: $name, section: $section)';
}


}

/// @nodoc
abstract mixin class _$WardSubjectCopyWith<$Res> implements $WardSubjectCopyWith<$Res> {
  factory _$WardSubjectCopyWith(_WardSubject value, $Res Function(_WardSubject) _then) = __$WardSubjectCopyWithImpl;
@override @useResult
$Res call({
 int course, String name, String? section
});




}
/// @nodoc
class __$WardSubjectCopyWithImpl<$Res>
    implements _$WardSubjectCopyWith<$Res> {
  __$WardSubjectCopyWithImpl(this._self, this._then);

  final _WardSubject _self;
  final $Res Function(_WardSubject) _then;

/// Create a copy of WardSubject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? name = null,Object? section = freezed,}) {
  return _then(_WardSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
