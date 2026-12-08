// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exemption.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Named {

 int get id; String get name;@JsonKey(name: 'hidden_from_student') bool get hidden;
/// Create a copy of Named
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedCopyWith<Named> get copyWith => _$NamedCopyWithImpl<Named>(this as Named, _$identity);

  /// Serializes this Named to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Named;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Named&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Named;
  return Object.hash(runtimeType,_this.id,_this.name,_this.hidden);
}

@override
String toString() {
  final _this = this as Named;
  return 'Named(id: ${_this.id}, name: ${_this.name}, hidden: ${_this.hidden})';
}


}

/// @nodoc
abstract mixin class $NamedCopyWith<$Res>  {
  factory $NamedCopyWith(Named value, $Res Function(Named) _then) = _$NamedCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'hidden_from_student') bool hidden
});




}
/// @nodoc
class _$NamedCopyWithImpl<$Res>
    implements $NamedCopyWith<$Res> {
  _$NamedCopyWithImpl(this._self, this._then);

  final Named _self;
  final $Res Function(Named) _then;

/// Create a copy of Named
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? hidden = null,}) {
  return _then(Named(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Named].
extension NamedPatterns on Named {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Named value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Named() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Named value)  $default,){
final _that = this;
switch (_that) {
case _Named():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Named value)?  $default,){
final _that = this;
switch (_that) {
case _Named() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'hidden_from_student')  bool hidden)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Named() when $default != null:
return $default(_that.id,_that.name,_that.hidden);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'hidden_from_student')  bool hidden)  $default,) {final _that = this;
switch (_that) {
case _Named():
return $default(_that.id,_that.name,_that.hidden);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'hidden_from_student')  bool hidden)?  $default,) {final _that = this;
switch (_that) {
case _Named() when $default != null:
return $default(_that.id,_that.name,_that.hidden);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Named implements Named {
  const _Named({required this.id, this.name = '', @JsonKey(name: 'hidden_from_student') this.hidden = false});
  factory _Named.fromJson(Map<String, dynamic> json) => _$NamedFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'hidden_from_student') final  bool hidden;

/// Create a copy of Named
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamedCopyWith<_Named> get copyWith => __$NamedCopyWithImpl<_Named>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NamedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Named&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.hidden, hidden) || other.hidden == hidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,hidden);
}

@override
String toString() {
    return 'Named(id: $id, name: $name, hidden: $hidden)';
}


}

/// @nodoc
abstract mixin class _$NamedCopyWith<$Res> implements $NamedCopyWith<$Res> {
  factory _$NamedCopyWith(_Named value, $Res Function(_Named) _then) = __$NamedCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'hidden_from_student') bool hidden
});




}
/// @nodoc
class __$NamedCopyWithImpl<$Res>
    implements _$NamedCopyWith<$Res> {
  __$NamedCopyWithImpl(this._self, this._then);

  final _Named _self;
  final $Res Function(_Named) _then;

/// Create a copy of Named
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? hidden = null,}) {
  return _then(_Named(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ExemptStudent {

 int get student; String get name;@JsonKey(name: 'std_id') String get stdId;@JsonKey(name: 'released_at') String? get releasedAt;
/// Create a copy of ExemptStudent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExemptStudentCopyWith<ExemptStudent> get copyWith => _$ExemptStudentCopyWithImpl<ExemptStudent>(this as ExemptStudent, _$identity);

  /// Serializes this ExemptStudent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExemptStudent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExemptStudent&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.releasedAt, _this.releasedAt) || other.releasedAt == _this.releasedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExemptStudent;
  return Object.hash(runtimeType,_this.student,_this.name,_this.stdId,_this.releasedAt);
}

@override
String toString() {
  final _this = this as ExemptStudent;
  return 'ExemptStudent(student: ${_this.student}, name: ${_this.name}, stdId: ${_this.stdId}, releasedAt: ${_this.releasedAt})';
}


}

/// @nodoc
abstract mixin class $ExemptStudentCopyWith<$Res>  {
  factory $ExemptStudentCopyWith(ExemptStudent value, $Res Function(ExemptStudent) _then) = _$ExemptStudentCopyWithImpl;
@useResult
$Res call({
 int student, String name,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'released_at') String? releasedAt
});




}
/// @nodoc
class _$ExemptStudentCopyWithImpl<$Res>
    implements $ExemptStudentCopyWith<$Res> {
  _$ExemptStudentCopyWithImpl(this._self, this._then);

  final ExemptStudent _self;
  final $Res Function(ExemptStudent) _then;

/// Create a copy of ExemptStudent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? name = null,Object? stdId = null,Object? releasedAt = freezed,}) {
  return _then(ExemptStudent(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,releasedAt: freezed == releasedAt ? _self.releasedAt : releasedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExemptStudent].
extension ExemptStudentPatterns on ExemptStudent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExemptStudent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExemptStudent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExemptStudent value)  $default,){
final _that = this;
switch (_that) {
case _ExemptStudent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExemptStudent value)?  $default,){
final _that = this;
switch (_that) {
case _ExemptStudent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int student,  String name, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'released_at')  String? releasedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExemptStudent() when $default != null:
return $default(_that.student,_that.name,_that.stdId,_that.releasedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int student,  String name, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'released_at')  String? releasedAt)  $default,) {final _that = this;
switch (_that) {
case _ExemptStudent():
return $default(_that.student,_that.name,_that.stdId,_that.releasedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int student,  String name, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'released_at')  String? releasedAt)?  $default,) {final _that = this;
switch (_that) {
case _ExemptStudent() when $default != null:
return $default(_that.student,_that.name,_that.stdId,_that.releasedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExemptStudent implements ExemptStudent {
  const _ExemptStudent({required this.student, this.name = '', @JsonKey(name: 'std_id') this.stdId = '', @JsonKey(name: 'released_at') this.releasedAt});
  factory _ExemptStudent.fromJson(Map<String, dynamic> json) => _$ExemptStudentFromJson(json);

@override final  int student;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey(name: 'released_at') final  String? releasedAt;

/// Create a copy of ExemptStudent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExemptStudentCopyWith<_ExemptStudent> get copyWith => __$ExemptStudentCopyWithImpl<_ExemptStudent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExemptStudentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExemptStudent&&(identical(other.student, student) || other.student == student)&&(identical(other.name, name) || other.name == name)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.releasedAt, releasedAt) || other.releasedAt == releasedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,name,stdId,releasedAt);
}

@override
String toString() {
    return 'ExemptStudent(student: $student, name: $name, stdId: $stdId, releasedAt: $releasedAt)';
}


}

/// @nodoc
abstract mixin class _$ExemptStudentCopyWith<$Res> implements $ExemptStudentCopyWith<$Res> {
  factory _$ExemptStudentCopyWith(_ExemptStudent value, $Res Function(_ExemptStudent) _then) = __$ExemptStudentCopyWithImpl;
@override @useResult
$Res call({
 int student, String name,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'released_at') String? releasedAt
});




}
/// @nodoc
class __$ExemptStudentCopyWithImpl<$Res>
    implements _$ExemptStudentCopyWith<$Res> {
  __$ExemptStudentCopyWithImpl(this._self, this._then);

  final _ExemptStudent _self;
  final $Res Function(_ExemptStudent) _then;

/// Create a copy of ExemptStudent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? name = null,Object? stdId = null,Object? releasedAt = freezed,}) {
  return _then(_ExemptStudent(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,releasedAt: freezed == releasedAt ? _self.releasedAt : releasedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Exemption {

 int get id; String get date;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt; Named? get department; Named? get category; String get note; String get label;@JsonKey(name: 'off_campus') bool get offCampus;@JsonKey(name: 'issued_by') String? get issuedBy;@JsonKey(name: 'cancelled_at') String? get cancelledAt; String get status; List<ExemptStudent> get students;@JsonKey(name: 'can_manage') bool get canManage;
/// Create a copy of Exemption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExemptionCopyWith<Exemption> get copyWith => _$ExemptionCopyWithImpl<Exemption>(this as Exemption, _$identity);

  /// Serializes this Exemption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Exemption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Exemption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.offCampus, _this.offCampus) || other.offCampus == _this.offCampus)&&(identical(other.issuedBy, _this.issuedBy) || other.issuedBy == _this.issuedBy)&&(identical(other.cancelledAt, _this.cancelledAt) || other.cancelledAt == _this.cancelledAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.students, _this.students)&&(identical(other.canManage, _this.canManage) || other.canManage == _this.canManage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Exemption;
  return Object.hash(runtimeType,_this.id,_this.date,_this.startsAt,_this.endsAt,_this.department,_this.category,_this.note,_this.label,_this.offCampus,_this.issuedBy,_this.cancelledAt,_this.status,const DeepCollectionEquality().hash(_this.students),_this.canManage);
}

@override
String toString() {
  final _this = this as Exemption;
  return 'Exemption(id: ${_this.id}, date: ${_this.date}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, department: ${_this.department}, category: ${_this.category}, note: ${_this.note}, label: ${_this.label}, offCampus: ${_this.offCampus}, issuedBy: ${_this.issuedBy}, cancelledAt: ${_this.cancelledAt}, status: ${_this.status}, students: ${_this.students}, canManage: ${_this.canManage})';
}


}

/// @nodoc
abstract mixin class $ExemptionCopyWith<$Res>  {
  factory $ExemptionCopyWith(Exemption value, $Res Function(Exemption) _then) = _$ExemptionCopyWithImpl;
@useResult
$Res call({
 int id, String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, Named? department, Named? category, String note, String label,@JsonKey(name: 'off_campus') bool offCampus,@JsonKey(name: 'issued_by') String? issuedBy,@JsonKey(name: 'cancelled_at') String? cancelledAt, String status, List<ExemptStudent> students,@JsonKey(name: 'can_manage') bool canManage
});


$NamedCopyWith<$Res>? get department;$NamedCopyWith<$Res>? get category;

}
/// @nodoc
class _$ExemptionCopyWithImpl<$Res>
    implements $ExemptionCopyWith<$Res> {
  _$ExemptionCopyWithImpl(this._self, this._then);

  final Exemption _self;
  final $Res Function(Exemption) _then;

/// Create a copy of Exemption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? department = freezed,Object? category = freezed,Object? note = null,Object? label = null,Object? offCampus = null,Object? issuedBy = freezed,Object? cancelledAt = freezed,Object? status = null,Object? students = null,Object? canManage = null,}) {
  return _then(Exemption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as Named?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Named?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,offCampus: null == offCampus ? _self.offCampus : offCampus // ignore: cast_nullable_to_non_nullable
as bool,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as List<ExemptStudent>,canManage: null == canManage ? _self.canManage : canManage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Exemption
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedCopyWith<$Res>? get department {
    if (_self.department == null) {
    return null;
  }

  return $NamedCopyWith<$Res>(_self.department!, (value) {
    return _then(_self.copyWith(department: value));
  });
}/// Create a copy of Exemption
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $NamedCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [Exemption].
extension ExemptionPatterns on Exemption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Exemption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Exemption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Exemption value)  $default,){
final _that = this;
switch (_that) {
case _Exemption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Exemption value)?  $default,){
final _that = this;
switch (_that) {
case _Exemption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  Named? department,  Named? category,  String note,  String label, @JsonKey(name: 'off_campus')  bool offCampus, @JsonKey(name: 'issued_by')  String? issuedBy, @JsonKey(name: 'cancelled_at')  String? cancelledAt,  String status,  List<ExemptStudent> students, @JsonKey(name: 'can_manage')  bool canManage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Exemption() when $default != null:
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.department,_that.category,_that.note,_that.label,_that.offCampus,_that.issuedBy,_that.cancelledAt,_that.status,_that.students,_that.canManage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  Named? department,  Named? category,  String note,  String label, @JsonKey(name: 'off_campus')  bool offCampus, @JsonKey(name: 'issued_by')  String? issuedBy, @JsonKey(name: 'cancelled_at')  String? cancelledAt,  String status,  List<ExemptStudent> students, @JsonKey(name: 'can_manage')  bool canManage)  $default,) {final _that = this;
switch (_that) {
case _Exemption():
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.department,_that.category,_that.note,_that.label,_that.offCampus,_that.issuedBy,_that.cancelledAt,_that.status,_that.students,_that.canManage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  Named? department,  Named? category,  String note,  String label, @JsonKey(name: 'off_campus')  bool offCampus, @JsonKey(name: 'issued_by')  String? issuedBy, @JsonKey(name: 'cancelled_at')  String? cancelledAt,  String status,  List<ExemptStudent> students, @JsonKey(name: 'can_manage')  bool canManage)?  $default,) {final _that = this;
switch (_that) {
case _Exemption() when $default != null:
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.department,_that.category,_that.note,_that.label,_that.offCampus,_that.issuedBy,_that.cancelledAt,_that.status,_that.students,_that.canManage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Exemption implements Exemption {
  const _Exemption({required this.id, this.date = '', @JsonKey(name: 'starts_at') this.startsAt = '', @JsonKey(name: 'ends_at') this.endsAt = '', this.department, this.category, this.note = '', this.label = '', @JsonKey(name: 'off_campus') this.offCampus = false, @JsonKey(name: 'issued_by') this.issuedBy, @JsonKey(name: 'cancelled_at') this.cancelledAt, this.status = 'active',  List<ExemptStudent> students = const <ExemptStudent>[], @JsonKey(name: 'can_manage') this.canManage = false}): _students = students;
  factory _Exemption.fromJson(Map<String, dynamic> json) => _$ExemptionFromJson(json);

@override final  int id;
@override@JsonKey() final  String date;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
@override final  Named? department;
@override final  Named? category;
@override@JsonKey() final  String note;
@override@JsonKey() final  String label;
@override@JsonKey(name: 'off_campus') final  bool offCampus;
@override@JsonKey(name: 'issued_by') final  String? issuedBy;
@override@JsonKey(name: 'cancelled_at') final  String? cancelledAt;
@override@JsonKey() final  String status;
 final  List<ExemptStudent> _students;
@override@JsonKey() List<ExemptStudent> get students {
  if (_students is EqualUnmodifiableListView) return _students;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_students);
}

@override@JsonKey(name: 'can_manage') final  bool canManage;

/// Create a copy of Exemption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExemptionCopyWith<_Exemption> get copyWith => __$ExemptionCopyWithImpl<_Exemption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExemptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Exemption&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.department, department) || other.department == department)&&(identical(other.category, category) || other.category == category)&&(identical(other.note, note) || other.note == note)&&(identical(other.label, label) || other.label == label)&&(identical(other.offCampus, offCampus) || other.offCampus == offCampus)&&(identical(other.issuedBy, issuedBy) || other.issuedBy == issuedBy)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.students, _students)&&(identical(other.canManage, canManage) || other.canManage == canManage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,startsAt,endsAt,department,category,note,label,offCampus,issuedBy,cancelledAt,status,const DeepCollectionEquality().hash(_students),canManage);
}

@override
String toString() {
    return 'Exemption(id: $id, date: $date, startsAt: $startsAt, endsAt: $endsAt, department: $department, category: $category, note: $note, label: $label, offCampus: $offCampus, issuedBy: $issuedBy, cancelledAt: $cancelledAt, status: $status, students: $students, canManage: $canManage)';
}


}

/// @nodoc
abstract mixin class _$ExemptionCopyWith<$Res> implements $ExemptionCopyWith<$Res> {
  factory _$ExemptionCopyWith(_Exemption value, $Res Function(_Exemption) _then) = __$ExemptionCopyWithImpl;
@override @useResult
$Res call({
 int id, String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, Named? department, Named? category, String note, String label,@JsonKey(name: 'off_campus') bool offCampus,@JsonKey(name: 'issued_by') String? issuedBy,@JsonKey(name: 'cancelled_at') String? cancelledAt, String status, List<ExemptStudent> students,@JsonKey(name: 'can_manage') bool canManage
});


@override $NamedCopyWith<$Res>? get department;@override $NamedCopyWith<$Res>? get category;

}
/// @nodoc
class __$ExemptionCopyWithImpl<$Res>
    implements _$ExemptionCopyWith<$Res> {
  __$ExemptionCopyWithImpl(this._self, this._then);

  final _Exemption _self;
  final $Res Function(_Exemption) _then;

/// Create a copy of Exemption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? department = freezed,Object? category = freezed,Object? note = null,Object? label = null,Object? offCampus = null,Object? issuedBy = freezed,Object? cancelledAt = freezed,Object? status = null,Object? students = null,Object? canManage = null,}) {
  return _then(_Exemption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as Named?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Named?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,offCampus: null == offCampus ? _self.offCampus : offCampus // ignore: cast_nullable_to_non_nullable
as bool,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,students: null == students ? _self._students : students // ignore: cast_nullable_to_non_nullable
as List<ExemptStudent>,canManage: null == canManage ? _self.canManage : canManage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Exemption
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedCopyWith<$Res>? get department {
    if (_self.department == null) {
    return null;
  }

  return $NamedCopyWith<$Res>(_self.department!, (value) {
    return _then(_self.copyWith(department: value));
  });
}/// Create a copy of Exemption
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $NamedCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// @nodoc
mixin _$ExemptionList {

 List<Exemption> get exemptions;
/// Create a copy of ExemptionList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExemptionListCopyWith<ExemptionList> get copyWith => _$ExemptionListCopyWithImpl<ExemptionList>(this as ExemptionList, _$identity);

  /// Serializes this ExemptionList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExemptionList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExemptionList&&const DeepCollectionEquality().equals(other.exemptions, _this.exemptions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExemptionList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.exemptions));
}

@override
String toString() {
  final _this = this as ExemptionList;
  return 'ExemptionList(exemptions: ${_this.exemptions})';
}


}

/// @nodoc
abstract mixin class $ExemptionListCopyWith<$Res>  {
  factory $ExemptionListCopyWith(ExemptionList value, $Res Function(ExemptionList) _then) = _$ExemptionListCopyWithImpl;
@useResult
$Res call({
 List<Exemption> exemptions
});




}
/// @nodoc
class _$ExemptionListCopyWithImpl<$Res>
    implements $ExemptionListCopyWith<$Res> {
  _$ExemptionListCopyWithImpl(this._self, this._then);

  final ExemptionList _self;
  final $Res Function(ExemptionList) _then;

/// Create a copy of ExemptionList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? exemptions = null,}) {
  return _then(ExemptionList(
exemptions: null == exemptions ? _self.exemptions : exemptions // ignore: cast_nullable_to_non_nullable
as List<Exemption>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExemptionList].
extension ExemptionListPatterns on ExemptionList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExemptionList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExemptionList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExemptionList value)  $default,){
final _that = this;
switch (_that) {
case _ExemptionList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExemptionList value)?  $default,){
final _that = this;
switch (_that) {
case _ExemptionList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Exemption> exemptions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExemptionList() when $default != null:
return $default(_that.exemptions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Exemption> exemptions)  $default,) {final _that = this;
switch (_that) {
case _ExemptionList():
return $default(_that.exemptions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Exemption> exemptions)?  $default,) {final _that = this;
switch (_that) {
case _ExemptionList() when $default != null:
return $default(_that.exemptions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExemptionList implements ExemptionList {
  const _ExemptionList({ List<Exemption> exemptions = const <Exemption>[]}): _exemptions = exemptions;
  factory _ExemptionList.fromJson(Map<String, dynamic> json) => _$ExemptionListFromJson(json);

 final  List<Exemption> _exemptions;
@override@JsonKey() List<Exemption> get exemptions {
  if (_exemptions is EqualUnmodifiableListView) return _exemptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exemptions);
}


/// Create a copy of ExemptionList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExemptionListCopyWith<_ExemptionList> get copyWith => __$ExemptionListCopyWithImpl<_ExemptionList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExemptionListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExemptionList&&const DeepCollectionEquality().equals(other.exemptions, _exemptions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_exemptions));
}

@override
String toString() {
    return 'ExemptionList(exemptions: $exemptions)';
}


}

/// @nodoc
abstract mixin class _$ExemptionListCopyWith<$Res> implements $ExemptionListCopyWith<$Res> {
  factory _$ExemptionListCopyWith(_ExemptionList value, $Res Function(_ExemptionList) _then) = __$ExemptionListCopyWithImpl;
@override @useResult
$Res call({
 List<Exemption> exemptions
});




}
/// @nodoc
class __$ExemptionListCopyWithImpl<$Res>
    implements _$ExemptionListCopyWith<$Res> {
  __$ExemptionListCopyWithImpl(this._self, this._then);

  final _ExemptionList _self;
  final $Res Function(_ExemptionList) _then;

/// Create a copy of ExemptionList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exemptions = null,}) {
  return _then(_ExemptionList(
exemptions: null == exemptions ? _self._exemptions : exemptions // ignore: cast_nullable_to_non_nullable
as List<Exemption>,
  ));
}


}


/// @nodoc
mixin _$IssuerDepartment {

 int get id; String get name; List<Named> get categories;
/// Create a copy of IssuerDepartment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssuerDepartmentCopyWith<IssuerDepartment> get copyWith => _$IssuerDepartmentCopyWithImpl<IssuerDepartment>(this as IssuerDepartment, _$identity);

  /// Serializes this IssuerDepartment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IssuerDepartment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssuerDepartment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.categories, _this.categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IssuerDepartment;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.categories));
}

@override
String toString() {
  final _this = this as IssuerDepartment;
  return 'IssuerDepartment(id: ${_this.id}, name: ${_this.name}, categories: ${_this.categories})';
}


}

/// @nodoc
abstract mixin class $IssuerDepartmentCopyWith<$Res>  {
  factory $IssuerDepartmentCopyWith(IssuerDepartment value, $Res Function(IssuerDepartment) _then) = _$IssuerDepartmentCopyWithImpl;
@useResult
$Res call({
 int id, String name, List<Named> categories
});




}
/// @nodoc
class _$IssuerDepartmentCopyWithImpl<$Res>
    implements $IssuerDepartmentCopyWith<$Res> {
  _$IssuerDepartmentCopyWithImpl(this._self, this._then);

  final IssuerDepartment _self;
  final $Res Function(IssuerDepartment) _then;

/// Create a copy of IssuerDepartment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? categories = null,}) {
  return _then(IssuerDepartment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Named>,
  ));
}

}


/// Adds pattern-matching-related methods to [IssuerDepartment].
extension IssuerDepartmentPatterns on IssuerDepartment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssuerDepartment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssuerDepartment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssuerDepartment value)  $default,){
final _that = this;
switch (_that) {
case _IssuerDepartment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssuerDepartment value)?  $default,){
final _that = this;
switch (_that) {
case _IssuerDepartment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  List<Named> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssuerDepartment() when $default != null:
return $default(_that.id,_that.name,_that.categories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  List<Named> categories)  $default,) {final _that = this;
switch (_that) {
case _IssuerDepartment():
return $default(_that.id,_that.name,_that.categories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  List<Named> categories)?  $default,) {final _that = this;
switch (_that) {
case _IssuerDepartment() when $default != null:
return $default(_that.id,_that.name,_that.categories);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IssuerDepartment implements IssuerDepartment {
  const _IssuerDepartment({required this.id, this.name = '',  List<Named> categories = const <Named>[]}): _categories = categories;
  factory _IssuerDepartment.fromJson(Map<String, dynamic> json) => _$IssuerDepartmentFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
 final  List<Named> _categories;
@override@JsonKey() List<Named> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of IssuerDepartment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssuerDepartmentCopyWith<_IssuerDepartment> get copyWith => __$IssuerDepartmentCopyWithImpl<_IssuerDepartment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IssuerDepartmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssuerDepartment&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.categories, _categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_categories));
}

@override
String toString() {
    return 'IssuerDepartment(id: $id, name: $name, categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$IssuerDepartmentCopyWith<$Res> implements $IssuerDepartmentCopyWith<$Res> {
  factory _$IssuerDepartmentCopyWith(_IssuerDepartment value, $Res Function(_IssuerDepartment) _then) = __$IssuerDepartmentCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, List<Named> categories
});




}
/// @nodoc
class __$IssuerDepartmentCopyWithImpl<$Res>
    implements _$IssuerDepartmentCopyWith<$Res> {
  __$IssuerDepartmentCopyWithImpl(this._self, this._then);

  final _IssuerDepartment _self;
  final $Res Function(_IssuerDepartment) _then;

/// Create a copy of IssuerDepartment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? categories = null,}) {
  return _then(_IssuerDepartment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Named>,
  ));
}


}


/// @nodoc
mixin _$ExemptionOptions {

@JsonKey(name: 'can_issue') bool get canIssue;@JsonKey(name: 'can_off_campus') bool get canOffCampus; List<IssuerDepartment> get departments; String? get today;
/// Create a copy of ExemptionOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExemptionOptionsCopyWith<ExemptionOptions> get copyWith => _$ExemptionOptionsCopyWithImpl<ExemptionOptions>(this as ExemptionOptions, _$identity);

  /// Serializes this ExemptionOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExemptionOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExemptionOptions&&(identical(other.canIssue, _this.canIssue) || other.canIssue == _this.canIssue)&&(identical(other.canOffCampus, _this.canOffCampus) || other.canOffCampus == _this.canOffCampus)&&const DeepCollectionEquality().equals(other.departments, _this.departments)&&(identical(other.today, _this.today) || other.today == _this.today));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExemptionOptions;
  return Object.hash(runtimeType,_this.canIssue,_this.canOffCampus,const DeepCollectionEquality().hash(_this.departments),_this.today);
}

@override
String toString() {
  final _this = this as ExemptionOptions;
  return 'ExemptionOptions(canIssue: ${_this.canIssue}, canOffCampus: ${_this.canOffCampus}, departments: ${_this.departments}, today: ${_this.today})';
}


}

/// @nodoc
abstract mixin class $ExemptionOptionsCopyWith<$Res>  {
  factory $ExemptionOptionsCopyWith(ExemptionOptions value, $Res Function(ExemptionOptions) _then) = _$ExemptionOptionsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'can_issue') bool canIssue,@JsonKey(name: 'can_off_campus') bool canOffCampus, List<IssuerDepartment> departments, String? today
});




}
/// @nodoc
class _$ExemptionOptionsCopyWithImpl<$Res>
    implements $ExemptionOptionsCopyWith<$Res> {
  _$ExemptionOptionsCopyWithImpl(this._self, this._then);

  final ExemptionOptions _self;
  final $Res Function(ExemptionOptions) _then;

/// Create a copy of ExemptionOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? canIssue = null,Object? canOffCampus = null,Object? departments = null,Object? today = freezed,}) {
  return _then(ExemptionOptions(
canIssue: null == canIssue ? _self.canIssue : canIssue // ignore: cast_nullable_to_non_nullable
as bool,canOffCampus: null == canOffCampus ? _self.canOffCampus : canOffCampus // ignore: cast_nullable_to_non_nullable
as bool,departments: null == departments ? _self.departments : departments // ignore: cast_nullable_to_non_nullable
as List<IssuerDepartment>,today: freezed == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExemptionOptions].
extension ExemptionOptionsPatterns on ExemptionOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExemptionOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExemptionOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExemptionOptions value)  $default,){
final _that = this;
switch (_that) {
case _ExemptionOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExemptionOptions value)?  $default,){
final _that = this;
switch (_that) {
case _ExemptionOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'can_issue')  bool canIssue, @JsonKey(name: 'can_off_campus')  bool canOffCampus,  List<IssuerDepartment> departments,  String? today)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExemptionOptions() when $default != null:
return $default(_that.canIssue,_that.canOffCampus,_that.departments,_that.today);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'can_issue')  bool canIssue, @JsonKey(name: 'can_off_campus')  bool canOffCampus,  List<IssuerDepartment> departments,  String? today)  $default,) {final _that = this;
switch (_that) {
case _ExemptionOptions():
return $default(_that.canIssue,_that.canOffCampus,_that.departments,_that.today);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'can_issue')  bool canIssue, @JsonKey(name: 'can_off_campus')  bool canOffCampus,  List<IssuerDepartment> departments,  String? today)?  $default,) {final _that = this;
switch (_that) {
case _ExemptionOptions() when $default != null:
return $default(_that.canIssue,_that.canOffCampus,_that.departments,_that.today);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExemptionOptions implements ExemptionOptions {
  const _ExemptionOptions({@JsonKey(name: 'can_issue') this.canIssue = false, @JsonKey(name: 'can_off_campus') this.canOffCampus = false,  List<IssuerDepartment> departments = const <IssuerDepartment>[], this.today}): _departments = departments;
  factory _ExemptionOptions.fromJson(Map<String, dynamic> json) => _$ExemptionOptionsFromJson(json);

@override@JsonKey(name: 'can_issue') final  bool canIssue;
@override@JsonKey(name: 'can_off_campus') final  bool canOffCampus;
 final  List<IssuerDepartment> _departments;
@override@JsonKey() List<IssuerDepartment> get departments {
  if (_departments is EqualUnmodifiableListView) return _departments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_departments);
}

@override final  String? today;

/// Create a copy of ExemptionOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExemptionOptionsCopyWith<_ExemptionOptions> get copyWith => __$ExemptionOptionsCopyWithImpl<_ExemptionOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExemptionOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExemptionOptions&&(identical(other.canIssue, canIssue) || other.canIssue == canIssue)&&(identical(other.canOffCampus, canOffCampus) || other.canOffCampus == canOffCampus)&&const DeepCollectionEquality().equals(other.departments, _departments)&&(identical(other.today, today) || other.today == today));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,canIssue,canOffCampus,const DeepCollectionEquality().hash(_departments),today);
}

@override
String toString() {
    return 'ExemptionOptions(canIssue: $canIssue, canOffCampus: $canOffCampus, departments: $departments, today: $today)';
}


}

/// @nodoc
abstract mixin class _$ExemptionOptionsCopyWith<$Res> implements $ExemptionOptionsCopyWith<$Res> {
  factory _$ExemptionOptionsCopyWith(_ExemptionOptions value, $Res Function(_ExemptionOptions) _then) = __$ExemptionOptionsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'can_issue') bool canIssue,@JsonKey(name: 'can_off_campus') bool canOffCampus, List<IssuerDepartment> departments, String? today
});




}
/// @nodoc
class __$ExemptionOptionsCopyWithImpl<$Res>
    implements _$ExemptionOptionsCopyWith<$Res> {
  __$ExemptionOptionsCopyWithImpl(this._self, this._then);

  final _ExemptionOptions _self;
  final $Res Function(_ExemptionOptions) _then;

/// Create a copy of ExemptionOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? canIssue = null,Object? canOffCampus = null,Object? departments = null,Object? today = freezed,}) {
  return _then(_ExemptionOptions(
canIssue: null == canIssue ? _self.canIssue : canIssue // ignore: cast_nullable_to_non_nullable
as bool,canOffCampus: null == canOffCampus ? _self.canOffCampus : canOffCampus // ignore: cast_nullable_to_non_nullable
as bool,departments: null == departments ? _self._departments : departments // ignore: cast_nullable_to_non_nullable
as List<IssuerDepartment>,today: freezed == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ExemptGroup {

 int get id; String get name; String get subject;@JsonKey(name: 'type_label') String get typeLabel;
/// Create a copy of ExemptGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExemptGroupCopyWith<ExemptGroup> get copyWith => _$ExemptGroupCopyWithImpl<ExemptGroup>(this as ExemptGroup, _$identity);

  /// Serializes this ExemptGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExemptGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExemptGroup&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.typeLabel, _this.typeLabel) || other.typeLabel == _this.typeLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExemptGroup;
  return Object.hash(runtimeType,_this.id,_this.name,_this.subject,_this.typeLabel);
}

@override
String toString() {
  final _this = this as ExemptGroup;
  return 'ExemptGroup(id: ${_this.id}, name: ${_this.name}, subject: ${_this.subject}, typeLabel: ${_this.typeLabel})';
}


}

/// @nodoc
abstract mixin class $ExemptGroupCopyWith<$Res>  {
  factory $ExemptGroupCopyWith(ExemptGroup value, $Res Function(ExemptGroup) _then) = _$ExemptGroupCopyWithImpl;
@useResult
$Res call({
 int id, String name, String subject,@JsonKey(name: 'type_label') String typeLabel
});




}
/// @nodoc
class _$ExemptGroupCopyWithImpl<$Res>
    implements $ExemptGroupCopyWith<$Res> {
  _$ExemptGroupCopyWithImpl(this._self, this._then);

  final ExemptGroup _self;
  final $Res Function(ExemptGroup) _then;

/// Create a copy of ExemptGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? subject = null,Object? typeLabel = null,}) {
  return _then(ExemptGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,typeLabel: null == typeLabel ? _self.typeLabel : typeLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExemptGroup].
extension ExemptGroupPatterns on ExemptGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExemptGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExemptGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExemptGroup value)  $default,){
final _that = this;
switch (_that) {
case _ExemptGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExemptGroup value)?  $default,){
final _that = this;
switch (_that) {
case _ExemptGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String subject, @JsonKey(name: 'type_label')  String typeLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExemptGroup() when $default != null:
return $default(_that.id,_that.name,_that.subject,_that.typeLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String subject, @JsonKey(name: 'type_label')  String typeLabel)  $default,) {final _that = this;
switch (_that) {
case _ExemptGroup():
return $default(_that.id,_that.name,_that.subject,_that.typeLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String subject, @JsonKey(name: 'type_label')  String typeLabel)?  $default,) {final _that = this;
switch (_that) {
case _ExemptGroup() when $default != null:
return $default(_that.id,_that.name,_that.subject,_that.typeLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExemptGroup implements ExemptGroup {
  const _ExemptGroup({required this.id, this.name = '', this.subject = '', @JsonKey(name: 'type_label') this.typeLabel = ''});
  factory _ExemptGroup.fromJson(Map<String, dynamic> json) => _$ExemptGroupFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String subject;
@override@JsonKey(name: 'type_label') final  String typeLabel;

/// Create a copy of ExemptGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExemptGroupCopyWith<_ExemptGroup> get copyWith => __$ExemptGroupCopyWithImpl<_ExemptGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExemptGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExemptGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.typeLabel, typeLabel) || other.typeLabel == typeLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,subject,typeLabel);
}

@override
String toString() {
    return 'ExemptGroup(id: $id, name: $name, subject: $subject, typeLabel: $typeLabel)';
}


}

/// @nodoc
abstract mixin class _$ExemptGroupCopyWith<$Res> implements $ExemptGroupCopyWith<$Res> {
  factory _$ExemptGroupCopyWith(_ExemptGroup value, $Res Function(_ExemptGroup) _then) = __$ExemptGroupCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String subject,@JsonKey(name: 'type_label') String typeLabel
});




}
/// @nodoc
class __$ExemptGroupCopyWithImpl<$Res>
    implements _$ExemptGroupCopyWith<$Res> {
  __$ExemptGroupCopyWithImpl(this._self, this._then);

  final _ExemptGroup _self;
  final $Res Function(_ExemptGroup) _then;

/// Create a copy of ExemptGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? subject = null,Object? typeLabel = null,}) {
  return _then(_ExemptGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,typeLabel: null == typeLabel ? _self.typeLabel : typeLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ExemptClash {

 int get student; String get name; String? get subject; String? get reason;
/// Create a copy of ExemptClash
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExemptClashCopyWith<ExemptClash> get copyWith => _$ExemptClashCopyWithImpl<ExemptClash>(this as ExemptClash, _$identity);

  /// Serializes this ExemptClash to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExemptClash;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExemptClash&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExemptClash;
  return Object.hash(runtimeType,_this.student,_this.name,_this.subject,_this.reason);
}

@override
String toString() {
  final _this = this as ExemptClash;
  return 'ExemptClash(student: ${_this.student}, name: ${_this.name}, subject: ${_this.subject}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ExemptClashCopyWith<$Res>  {
  factory $ExemptClashCopyWith(ExemptClash value, $Res Function(ExemptClash) _then) = _$ExemptClashCopyWithImpl;
@useResult
$Res call({
 int student, String name, String? subject, String? reason
});




}
/// @nodoc
class _$ExemptClashCopyWithImpl<$Res>
    implements $ExemptClashCopyWith<$Res> {
  _$ExemptClashCopyWithImpl(this._self, this._then);

  final ExemptClash _self;
  final $Res Function(ExemptClash) _then;

/// Create a copy of ExemptClash
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? name = null,Object? subject = freezed,Object? reason = freezed,}) {
  return _then(ExemptClash(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExemptClash].
extension ExemptClashPatterns on ExemptClash {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExemptClash value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExemptClash() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExemptClash value)  $default,){
final _that = this;
switch (_that) {
case _ExemptClash():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExemptClash value)?  $default,){
final _that = this;
switch (_that) {
case _ExemptClash() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int student,  String name,  String? subject,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExemptClash() when $default != null:
return $default(_that.student,_that.name,_that.subject,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int student,  String name,  String? subject,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _ExemptClash():
return $default(_that.student,_that.name,_that.subject,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int student,  String name,  String? subject,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _ExemptClash() when $default != null:
return $default(_that.student,_that.name,_that.subject,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExemptClash implements ExemptClash {
  const _ExemptClash({required this.student, this.name = '', this.subject, this.reason});
  factory _ExemptClash.fromJson(Map<String, dynamic> json) => _$ExemptClashFromJson(json);

@override final  int student;
@override@JsonKey() final  String name;
@override final  String? subject;
@override final  String? reason;

/// Create a copy of ExemptClash
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExemptClashCopyWith<_ExemptClash> get copyWith => __$ExemptClashCopyWithImpl<_ExemptClash>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExemptClashToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExemptClash&&(identical(other.student, student) || other.student == student)&&(identical(other.name, name) || other.name == name)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,name,subject,reason);
}

@override
String toString() {
    return 'ExemptClash(student: $student, name: $name, subject: $subject, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ExemptClashCopyWith<$Res> implements $ExemptClashCopyWith<$Res> {
  factory _$ExemptClashCopyWith(_ExemptClash value, $Res Function(_ExemptClash) _then) = __$ExemptClashCopyWithImpl;
@override @useResult
$Res call({
 int student, String name, String? subject, String? reason
});




}
/// @nodoc
class __$ExemptClashCopyWithImpl<$Res>
    implements _$ExemptClashCopyWith<$Res> {
  __$ExemptClashCopyWithImpl(this._self, this._then);

  final _ExemptClash _self;
  final $Res Function(_ExemptClash) _then;

/// Create a copy of ExemptClash
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? name = null,Object? subject = freezed,Object? reason = freezed,}) {
  return _then(_ExemptClash(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ExemptPreview {

 List<ExemptClash> get blocked; List<ExemptClash> get clashes;/// Classes the students would miss, all told.
 int get classes;
/// Create a copy of ExemptPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExemptPreviewCopyWith<ExemptPreview> get copyWith => _$ExemptPreviewCopyWithImpl<ExemptPreview>(this as ExemptPreview, _$identity);

  /// Serializes this ExemptPreview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExemptPreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExemptPreview&&const DeepCollectionEquality().equals(other.blocked, _this.blocked)&&const DeepCollectionEquality().equals(other.clashes, _this.clashes)&&(identical(other.classes, _this.classes) || other.classes == _this.classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExemptPreview;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.blocked),const DeepCollectionEquality().hash(_this.clashes),_this.classes);
}

@override
String toString() {
  final _this = this as ExemptPreview;
  return 'ExemptPreview(blocked: ${_this.blocked}, clashes: ${_this.clashes}, classes: ${_this.classes})';
}


}

/// @nodoc
abstract mixin class $ExemptPreviewCopyWith<$Res>  {
  factory $ExemptPreviewCopyWith(ExemptPreview value, $Res Function(ExemptPreview) _then) = _$ExemptPreviewCopyWithImpl;
@useResult
$Res call({
 List<ExemptClash> blocked, List<ExemptClash> clashes, int classes
});




}
/// @nodoc
class _$ExemptPreviewCopyWithImpl<$Res>
    implements $ExemptPreviewCopyWith<$Res> {
  _$ExemptPreviewCopyWithImpl(this._self, this._then);

  final ExemptPreview _self;
  final $Res Function(ExemptPreview) _then;

/// Create a copy of ExemptPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocked = null,Object? clashes = null,Object? classes = null,}) {
  return _then(ExemptPreview(
blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<ExemptClash>,clashes: null == clashes ? _self.clashes : clashes // ignore: cast_nullable_to_non_nullable
as List<ExemptClash>,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExemptPreview].
extension ExemptPreviewPatterns on ExemptPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExemptPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExemptPreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExemptPreview value)  $default,){
final _that = this;
switch (_that) {
case _ExemptPreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExemptPreview value)?  $default,){
final _that = this;
switch (_that) {
case _ExemptPreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ExemptClash> blocked,  List<ExemptClash> clashes,  int classes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExemptPreview() when $default != null:
return $default(_that.blocked,_that.clashes,_that.classes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ExemptClash> blocked,  List<ExemptClash> clashes,  int classes)  $default,) {final _that = this;
switch (_that) {
case _ExemptPreview():
return $default(_that.blocked,_that.clashes,_that.classes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ExemptClash> blocked,  List<ExemptClash> clashes,  int classes)?  $default,) {final _that = this;
switch (_that) {
case _ExemptPreview() when $default != null:
return $default(_that.blocked,_that.clashes,_that.classes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExemptPreview implements ExemptPreview {
  const _ExemptPreview({ List<ExemptClash> blocked = const <ExemptClash>[],  List<ExemptClash> clashes = const <ExemptClash>[], this.classes = 0}): _blocked = blocked,_clashes = clashes;
  factory _ExemptPreview.fromJson(Map<String, dynamic> json) => _$ExemptPreviewFromJson(json);

 final  List<ExemptClash> _blocked;
@override@JsonKey() List<ExemptClash> get blocked {
  if (_blocked is EqualUnmodifiableListView) return _blocked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocked);
}

 final  List<ExemptClash> _clashes;
@override@JsonKey() List<ExemptClash> get clashes {
  if (_clashes is EqualUnmodifiableListView) return _clashes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clashes);
}

/// Classes the students would miss, all told.
@override@JsonKey() final  int classes;

/// Create a copy of ExemptPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExemptPreviewCopyWith<_ExemptPreview> get copyWith => __$ExemptPreviewCopyWithImpl<_ExemptPreview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExemptPreviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExemptPreview&&const DeepCollectionEquality().equals(other.blocked, _blocked)&&const DeepCollectionEquality().equals(other.clashes, _clashes)&&(identical(other.classes, classes) || other.classes == classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_blocked),const DeepCollectionEquality().hash(_clashes),classes);
}

@override
String toString() {
    return 'ExemptPreview(blocked: $blocked, clashes: $clashes, classes: $classes)';
}


}

/// @nodoc
abstract mixin class _$ExemptPreviewCopyWith<$Res> implements $ExemptPreviewCopyWith<$Res> {
  factory _$ExemptPreviewCopyWith(_ExemptPreview value, $Res Function(_ExemptPreview) _then) = __$ExemptPreviewCopyWithImpl;
@override @useResult
$Res call({
 List<ExemptClash> blocked, List<ExemptClash> clashes, int classes
});




}
/// @nodoc
class __$ExemptPreviewCopyWithImpl<$Res>
    implements _$ExemptPreviewCopyWith<$Res> {
  __$ExemptPreviewCopyWithImpl(this._self, this._then);

  final _ExemptPreview _self;
  final $Res Function(_ExemptPreview) _then;

/// Create a copy of ExemptPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocked = null,Object? clashes = null,Object? classes = null,}) {
  return _then(_ExemptPreview(
blocked: null == blocked ? _self._blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<ExemptClash>,clashes: null == clashes ? _self._clashes : clashes // ignore: cast_nullable_to_non_nullable
as List<ExemptClash>,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
