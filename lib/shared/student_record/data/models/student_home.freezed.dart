// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_home.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentHome {

 String get date; StudentInfo get student; Restriction? get restriction; Standing? get standing; GateTimes? get gate; List<TodayClass>? get classes;/// The first class after today (within three weeks), for an empty or
/// finished day. Absent from older payloads.
@JsonKey(name: 'next_class') TodayClass? get nextClass;
/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentHomeCopyWith<StudentHome> get copyWith => _$StudentHomeCopyWithImpl<StudentHome>(this as StudentHome, _$identity);

  /// Serializes this StudentHome to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentHome;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHome&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.restriction, _this.restriction) || other.restriction == _this.restriction)&&(identical(other.standing, _this.standing) || other.standing == _this.standing)&&(identical(other.gate, _this.gate) || other.gate == _this.gate)&&const DeepCollectionEquality().equals(other.classes, _this.classes)&&(identical(other.nextClass, _this.nextClass) || other.nextClass == _this.nextClass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentHome;
  return Object.hash(runtimeType,_this.date,_this.student,_this.restriction,_this.standing,_this.gate,const DeepCollectionEquality().hash(_this.classes),_this.nextClass);
}

@override
String toString() {
  final _this = this as StudentHome;
  return 'StudentHome(date: ${_this.date}, student: ${_this.student}, restriction: ${_this.restriction}, standing: ${_this.standing}, gate: ${_this.gate}, classes: ${_this.classes}, nextClass: ${_this.nextClass})';
}


}

/// @nodoc
abstract mixin class $StudentHomeCopyWith<$Res>  {
  factory $StudentHomeCopyWith(StudentHome value, $Res Function(StudentHome) _then) = _$StudentHomeCopyWithImpl;
@useResult
$Res call({
 String date, StudentInfo student, Restriction? restriction, Standing? standing, GateTimes? gate, List<TodayClass>? classes,@JsonKey(name: 'next_class') TodayClass? nextClass
});


$StudentInfoCopyWith<$Res> get student;$RestrictionCopyWith<$Res>? get restriction;$StandingCopyWith<$Res>? get standing;$GateTimesCopyWith<$Res>? get gate;$TodayClassCopyWith<$Res>? get nextClass;

}
/// @nodoc
class _$StudentHomeCopyWithImpl<$Res>
    implements $StudentHomeCopyWith<$Res> {
  _$StudentHomeCopyWithImpl(this._self, this._then);

  final StudentHome _self;
  final $Res Function(StudentHome) _then;

/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? student = null,Object? restriction = freezed,Object? standing = freezed,Object? gate = freezed,Object? classes = freezed,Object? nextClass = freezed,}) {
  return _then(StudentHome(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as StudentInfo,restriction: freezed == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction?,standing: freezed == standing ? _self.standing : standing // ignore: cast_nullable_to_non_nullable
as Standing?,gate: freezed == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as GateTimes?,classes: freezed == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<TodayClass>?,nextClass: freezed == nextClass ? _self.nextClass : nextClass // ignore: cast_nullable_to_non_nullable
as TodayClass?,
  ));
}
/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentInfoCopyWith<$Res> get student {
  
  return $StudentInfoCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RestrictionCopyWith<$Res>? get restriction {
    if (_self.restriction == null) {
    return null;
  }

  return $RestrictionCopyWith<$Res>(_self.restriction!, (value) {
    return _then(_self.copyWith(restriction: value));
  });
}/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StandingCopyWith<$Res>? get standing {
    if (_self.standing == null) {
    return null;
  }

  return $StandingCopyWith<$Res>(_self.standing!, (value) {
    return _then(_self.copyWith(standing: value));
  });
}/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GateTimesCopyWith<$Res>? get gate {
    if (_self.gate == null) {
    return null;
  }

  return $GateTimesCopyWith<$Res>(_self.gate!, (value) {
    return _then(_self.copyWith(gate: value));
  });
}/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayClassCopyWith<$Res>? get nextClass {
    if (_self.nextClass == null) {
    return null;
  }

  return $TodayClassCopyWith<$Res>(_self.nextClass!, (value) {
    return _then(_self.copyWith(nextClass: value));
  });
}
}


/// Adds pattern-matching-related methods to [StudentHome].
extension StudentHomePatterns on StudentHome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentHome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentHome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentHome value)  $default,){
final _that = this;
switch (_that) {
case _StudentHome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentHome value)?  $default,){
final _that = this;
switch (_that) {
case _StudentHome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  StudentInfo student,  Restriction? restriction,  Standing? standing,  GateTimes? gate,  List<TodayClass>? classes, @JsonKey(name: 'next_class')  TodayClass? nextClass)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentHome() when $default != null:
return $default(_that.date,_that.student,_that.restriction,_that.standing,_that.gate,_that.classes,_that.nextClass);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  StudentInfo student,  Restriction? restriction,  Standing? standing,  GateTimes? gate,  List<TodayClass>? classes, @JsonKey(name: 'next_class')  TodayClass? nextClass)  $default,) {final _that = this;
switch (_that) {
case _StudentHome():
return $default(_that.date,_that.student,_that.restriction,_that.standing,_that.gate,_that.classes,_that.nextClass);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  StudentInfo student,  Restriction? restriction,  Standing? standing,  GateTimes? gate,  List<TodayClass>? classes, @JsonKey(name: 'next_class')  TodayClass? nextClass)?  $default,) {final _that = this;
switch (_that) {
case _StudentHome() when $default != null:
return $default(_that.date,_that.student,_that.restriction,_that.standing,_that.gate,_that.classes,_that.nextClass);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentHome extends StudentHome {
  const _StudentHome({required this.date, required this.student, this.restriction, this.standing, this.gate,  List<TodayClass>? classes, @JsonKey(name: 'next_class') this.nextClass}): _classes = classes,super._();
  factory _StudentHome.fromJson(Map<String, dynamic> json) => _$StudentHomeFromJson(json);

@override final  String date;
@override final  StudentInfo student;
@override final  Restriction? restriction;
@override final  Standing? standing;
@override final  GateTimes? gate;
 final  List<TodayClass>? _classes;
@override List<TodayClass>? get classes {
  final value = _classes;
  if (value == null) return null;
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// The first class after today (within three weeks), for an empty or
/// finished day. Absent from older payloads.
@override@JsonKey(name: 'next_class') final  TodayClass? nextClass;

/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentHomeCopyWith<_StudentHome> get copyWith => __$StudentHomeCopyWithImpl<_StudentHome>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentHomeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentHome&&(identical(other.date, date) || other.date == date)&&(identical(other.student, student) || other.student == student)&&(identical(other.restriction, restriction) || other.restriction == restriction)&&(identical(other.standing, standing) || other.standing == standing)&&(identical(other.gate, gate) || other.gate == gate)&&const DeepCollectionEquality().equals(other.classes, _classes)&&(identical(other.nextClass, nextClass) || other.nextClass == nextClass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,student,restriction,standing,gate,const DeepCollectionEquality().hash(_classes),nextClass);
}

@override
String toString() {
    return 'StudentHome(date: $date, student: $student, restriction: $restriction, standing: $standing, gate: $gate, classes: $classes, nextClass: $nextClass)';
}


}

/// @nodoc
abstract mixin class _$StudentHomeCopyWith<$Res> implements $StudentHomeCopyWith<$Res> {
  factory _$StudentHomeCopyWith(_StudentHome value, $Res Function(_StudentHome) _then) = __$StudentHomeCopyWithImpl;
@override @useResult
$Res call({
 String date, StudentInfo student, Restriction? restriction, Standing? standing, GateTimes? gate, List<TodayClass>? classes,@JsonKey(name: 'next_class') TodayClass? nextClass
});


@override $StudentInfoCopyWith<$Res> get student;@override $RestrictionCopyWith<$Res>? get restriction;@override $StandingCopyWith<$Res>? get standing;@override $GateTimesCopyWith<$Res>? get gate;@override $TodayClassCopyWith<$Res>? get nextClass;

}
/// @nodoc
class __$StudentHomeCopyWithImpl<$Res>
    implements _$StudentHomeCopyWith<$Res> {
  __$StudentHomeCopyWithImpl(this._self, this._then);

  final _StudentHome _self;
  final $Res Function(_StudentHome) _then;

/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? student = null,Object? restriction = freezed,Object? standing = freezed,Object? gate = freezed,Object? classes = freezed,Object? nextClass = freezed,}) {
  return _then(_StudentHome(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as StudentInfo,restriction: freezed == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction?,standing: freezed == standing ? _self.standing : standing // ignore: cast_nullable_to_non_nullable
as Standing?,gate: freezed == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as GateTimes?,classes: freezed == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<TodayClass>?,nextClass: freezed == nextClass ? _self.nextClass : nextClass // ignore: cast_nullable_to_non_nullable
as TodayClass?,
  ));
}

/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentInfoCopyWith<$Res> get student {
  
  return $StudentInfoCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RestrictionCopyWith<$Res>? get restriction {
    if (_self.restriction == null) {
    return null;
  }

  return $RestrictionCopyWith<$Res>(_self.restriction!, (value) {
    return _then(_self.copyWith(restriction: value));
  });
}/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StandingCopyWith<$Res>? get standing {
    if (_self.standing == null) {
    return null;
  }

  return $StandingCopyWith<$Res>(_self.standing!, (value) {
    return _then(_self.copyWith(standing: value));
  });
}/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GateTimesCopyWith<$Res>? get gate {
    if (_self.gate == null) {
    return null;
  }

  return $GateTimesCopyWith<$Res>(_self.gate!, (value) {
    return _then(_self.copyWith(gate: value));
  });
}/// Create a copy of StudentHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayClassCopyWith<$Res>? get nextClass {
    if (_self.nextClass == null) {
    return null;
  }

  return $TodayClassCopyWith<$Res>(_self.nextClass!, (value) {
    return _then(_self.copyWith(nextClass: value));
  });
}
}


/// @nodoc
mixin _$StudentInfo {

 String get name;@JsonKey(name: 'std_id') String get stdId; String? get program; String? get year;
/// Create a copy of StudentInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentInfoCopyWith<StudentInfo> get copyWith => _$StudentInfoCopyWithImpl<StudentInfo>(this as StudentInfo, _$identity);

  /// Serializes this StudentInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentInfo&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.program, _this.program) || other.program == _this.program)&&(identical(other.year, _this.year) || other.year == _this.year));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentInfo;
  return Object.hash(runtimeType,_this.name,_this.stdId,_this.program,_this.year);
}

@override
String toString() {
  final _this = this as StudentInfo;
  return 'StudentInfo(name: ${_this.name}, stdId: ${_this.stdId}, program: ${_this.program}, year: ${_this.year})';
}


}

/// @nodoc
abstract mixin class $StudentInfoCopyWith<$Res>  {
  factory $StudentInfoCopyWith(StudentInfo value, $Res Function(StudentInfo) _then) = _$StudentInfoCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'std_id') String stdId, String? program, String? year
});




}
/// @nodoc
class _$StudentInfoCopyWithImpl<$Res>
    implements $StudentInfoCopyWith<$Res> {
  _$StudentInfoCopyWithImpl(this._self, this._then);

  final StudentInfo _self;
  final $Res Function(StudentInfo) _then;

/// Create a copy of StudentInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? stdId = null,Object? program = freezed,Object? year = freezed,}) {
  return _then(StudentInfo(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentInfo].
extension StudentInfoPatterns on StudentInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentInfo value)  $default,){
final _that = this;
switch (_that) {
case _StudentInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentInfo value)?  $default,){
final _that = this;
switch (_that) {
case _StudentInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'std_id')  String stdId,  String? program,  String? year)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentInfo() when $default != null:
return $default(_that.name,_that.stdId,_that.program,_that.year);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'std_id')  String stdId,  String? program,  String? year)  $default,) {final _that = this;
switch (_that) {
case _StudentInfo():
return $default(_that.name,_that.stdId,_that.program,_that.year);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'std_id')  String stdId,  String? program,  String? year)?  $default,) {final _that = this;
switch (_that) {
case _StudentInfo() when $default != null:
return $default(_that.name,_that.stdId,_that.program,_that.year);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentInfo implements StudentInfo {
  const _StudentInfo({this.name = '', @JsonKey(name: 'std_id') this.stdId = '', this.program, this.year});
  factory _StudentInfo.fromJson(Map<String, dynamic> json) => _$StudentInfoFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey(name: 'std_id') final  String stdId;
@override final  String? program;
@override final  String? year;

/// Create a copy of StudentInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentInfoCopyWith<_StudentInfo> get copyWith => __$StudentInfoCopyWithImpl<_StudentInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentInfo&&(identical(other.name, name) || other.name == name)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.program, program) || other.program == program)&&(identical(other.year, year) || other.year == year));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,stdId,program,year);
}

@override
String toString() {
    return 'StudentInfo(name: $name, stdId: $stdId, program: $program, year: $year)';
}


}

/// @nodoc
abstract mixin class _$StudentInfoCopyWith<$Res> implements $StudentInfoCopyWith<$Res> {
  factory _$StudentInfoCopyWith(_StudentInfo value, $Res Function(_StudentInfo) _then) = __$StudentInfoCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'std_id') String stdId, String? program, String? year
});




}
/// @nodoc
class __$StudentInfoCopyWithImpl<$Res>
    implements _$StudentInfoCopyWith<$Res> {
  __$StudentInfoCopyWithImpl(this._self, this._then);

  final _StudentInfo _self;
  final $Res Function(_StudentInfo) _then;

/// Create a copy of StudentInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? stdId = null,Object? program = freezed,Object? year = freezed,}) {
  return _then(_StudentInfo(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$GateTimes {

@JsonKey(name: 'in') String? get inAt;@JsonKey(name: 'out') String? get outAt;
/// Create a copy of GateTimes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GateTimesCopyWith<GateTimes> get copyWith => _$GateTimesCopyWithImpl<GateTimes>(this as GateTimes, _$identity);

  /// Serializes this GateTimes to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GateTimes;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GateTimes&&(identical(other.inAt, _this.inAt) || other.inAt == _this.inAt)&&(identical(other.outAt, _this.outAt) || other.outAt == _this.outAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GateTimes;
  return Object.hash(runtimeType,_this.inAt,_this.outAt);
}

@override
String toString() {
  final _this = this as GateTimes;
  return 'GateTimes(inAt: ${_this.inAt}, outAt: ${_this.outAt})';
}


}

/// @nodoc
abstract mixin class $GateTimesCopyWith<$Res>  {
  factory $GateTimesCopyWith(GateTimes value, $Res Function(GateTimes) _then) = _$GateTimesCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'in') String? inAt,@JsonKey(name: 'out') String? outAt
});




}
/// @nodoc
class _$GateTimesCopyWithImpl<$Res>
    implements $GateTimesCopyWith<$Res> {
  _$GateTimesCopyWithImpl(this._self, this._then);

  final GateTimes _self;
  final $Res Function(GateTimes) _then;

/// Create a copy of GateTimes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inAt = freezed,Object? outAt = freezed,}) {
  return _then(GateTimes(
inAt: freezed == inAt ? _self.inAt : inAt // ignore: cast_nullable_to_non_nullable
as String?,outAt: freezed == outAt ? _self.outAt : outAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GateTimes].
extension GateTimesPatterns on GateTimes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GateTimes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GateTimes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GateTimes value)  $default,){
final _that = this;
switch (_that) {
case _GateTimes():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GateTimes value)?  $default,){
final _that = this;
switch (_that) {
case _GateTimes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'in')  String? inAt, @JsonKey(name: 'out')  String? outAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GateTimes() when $default != null:
return $default(_that.inAt,_that.outAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'in')  String? inAt, @JsonKey(name: 'out')  String? outAt)  $default,) {final _that = this;
switch (_that) {
case _GateTimes():
return $default(_that.inAt,_that.outAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'in')  String? inAt, @JsonKey(name: 'out')  String? outAt)?  $default,) {final _that = this;
switch (_that) {
case _GateTimes() when $default != null:
return $default(_that.inAt,_that.outAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GateTimes extends GateTimes {
  const _GateTimes({@JsonKey(name: 'in') this.inAt, @JsonKey(name: 'out') this.outAt}): super._();
  factory _GateTimes.fromJson(Map<String, dynamic> json) => _$GateTimesFromJson(json);

@override@JsonKey(name: 'in') final  String? inAt;
@override@JsonKey(name: 'out') final  String? outAt;

/// Create a copy of GateTimes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GateTimesCopyWith<_GateTimes> get copyWith => __$GateTimesCopyWithImpl<_GateTimes>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GateTimesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GateTimes&&(identical(other.inAt, inAt) || other.inAt == inAt)&&(identical(other.outAt, outAt) || other.outAt == outAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inAt,outAt);
}

@override
String toString() {
    return 'GateTimes(inAt: $inAt, outAt: $outAt)';
}


}

/// @nodoc
abstract mixin class _$GateTimesCopyWith<$Res> implements $GateTimesCopyWith<$Res> {
  factory _$GateTimesCopyWith(_GateTimes value, $Res Function(_GateTimes) _then) = __$GateTimesCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'in') String? inAt,@JsonKey(name: 'out') String? outAt
});




}
/// @nodoc
class __$GateTimesCopyWithImpl<$Res>
    implements _$GateTimesCopyWith<$Res> {
  __$GateTimesCopyWithImpl(this._self, this._then);

  final _GateTimes _self;
  final $Res Function(_GateTimes) _then;

/// Create a copy of GateTimes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inAt = freezed,Object? outAt = freezed,}) {
  return _then(_GateTimes(
inAt: freezed == inAt ? _self.inAt : inAt // ignore: cast_nullable_to_non_nullable
as String?,outAt: freezed == outAt ? _self.outAt : outAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
