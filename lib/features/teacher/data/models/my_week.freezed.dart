// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_week.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MyClass {

 int get id; String get date;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt; String get period;/// The section ("A2 PHY – Abdul Ghani Noor").
@JsonKey(name: 'class') String get section;/// The group taught ("A2 PHY – Abdul Ghani Noor · G1").
 String get group; String get subject; String get kind; String? get room; bool get online; bool get cancelled; int get students;/// Taken for someone else.
 bool get substitute;
/// Create a copy of MyClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyClassCopyWith<MyClass> get copyWith => _$MyClassCopyWithImpl<MyClass>(this as MyClass, _$identity);

  /// Serializes this MyClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyClass;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyClass&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.online, _this.online) || other.online == _this.online)&&(identical(other.cancelled, _this.cancelled) || other.cancelled == _this.cancelled)&&(identical(other.students, _this.students) || other.students == _this.students)&&(identical(other.substitute, _this.substitute) || other.substitute == _this.substitute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyClass;
  return Object.hash(runtimeType,_this.id,_this.date,_this.startsAt,_this.endsAt,_this.period,_this.section,_this.group,_this.subject,_this.kind,_this.room,_this.online,_this.cancelled,_this.students,_this.substitute);
}

@override
String toString() {
  final _this = this as MyClass;
  return 'MyClass(id: ${_this.id}, date: ${_this.date}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, period: ${_this.period}, section: ${_this.section}, group: ${_this.group}, subject: ${_this.subject}, kind: ${_this.kind}, room: ${_this.room}, online: ${_this.online}, cancelled: ${_this.cancelled}, students: ${_this.students}, substitute: ${_this.substitute})';
}


}

/// @nodoc
abstract mixin class $MyClassCopyWith<$Res>  {
  factory $MyClassCopyWith(MyClass value, $Res Function(MyClass) _then) = _$MyClassCopyWithImpl;
@useResult
$Res call({
 int id, String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, String period,@JsonKey(name: 'class') String section, String group, String subject, String kind, String? room, bool online, bool cancelled, int students, bool substitute
});




}
/// @nodoc
class _$MyClassCopyWithImpl<$Res>
    implements $MyClassCopyWith<$Res> {
  _$MyClassCopyWithImpl(this._self, this._then);

  final MyClass _self;
  final $Res Function(MyClass) _then;

/// Create a copy of MyClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? period = null,Object? section = null,Object? group = null,Object? subject = null,Object? kind = null,Object? room = freezed,Object? online = null,Object? cancelled = null,Object? students = null,Object? substitute = null,}) {
  return _then(MyClass(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as int,substitute: null == substitute ? _self.substitute : substitute // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MyClass].
extension MyClassPatterns on MyClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyClass value)  $default,){
final _that = this;
switch (_that) {
case _MyClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyClass value)?  $default,){
final _that = this;
switch (_that) {
case _MyClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String period, @JsonKey(name: 'class')  String section,  String group,  String subject,  String kind,  String? room,  bool online,  bool cancelled,  int students,  bool substitute)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyClass() when $default != null:
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.period,_that.section,_that.group,_that.subject,_that.kind,_that.room,_that.online,_that.cancelled,_that.students,_that.substitute);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String period, @JsonKey(name: 'class')  String section,  String group,  String subject,  String kind,  String? room,  bool online,  bool cancelled,  int students,  bool substitute)  $default,) {final _that = this;
switch (_that) {
case _MyClass():
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.period,_that.section,_that.group,_that.subject,_that.kind,_that.room,_that.online,_that.cancelled,_that.students,_that.substitute);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String period, @JsonKey(name: 'class')  String section,  String group,  String subject,  String kind,  String? room,  bool online,  bool cancelled,  int students,  bool substitute)?  $default,) {final _that = this;
switch (_that) {
case _MyClass() when $default != null:
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.period,_that.section,_that.group,_that.subject,_that.kind,_that.room,_that.online,_that.cancelled,_that.students,_that.substitute);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyClass implements MyClass {
  const _MyClass({required this.id, required this.date, @JsonKey(name: 'starts_at') required this.startsAt, @JsonKey(name: 'ends_at') required this.endsAt, this.period = '', @JsonKey(name: 'class') this.section = '', this.group = '', this.subject = '', this.kind = '', this.room, this.online = false, this.cancelled = false, this.students = 0, this.substitute = false});
  factory _MyClass.fromJson(Map<String, dynamic> json) => _$MyClassFromJson(json);

@override final  int id;
@override final  String date;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
@override@JsonKey() final  String period;
/// The section ("A2 PHY – Abdul Ghani Noor").
@override@JsonKey(name: 'class') final  String section;
/// The group taught ("A2 PHY – Abdul Ghani Noor · G1").
@override@JsonKey() final  String group;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String kind;
@override final  String? room;
@override@JsonKey() final  bool online;
@override@JsonKey() final  bool cancelled;
@override@JsonKey() final  int students;
/// Taken for someone else.
@override@JsonKey() final  bool substitute;

/// Create a copy of MyClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyClassCopyWith<_MyClass> get copyWith => __$MyClassCopyWithImpl<_MyClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyClassToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyClass&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.period, period) || other.period == period)&&(identical(other.section, section) || other.section == section)&&(identical(other.group, group) || other.group == group)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.room, room) || other.room == room)&&(identical(other.online, online) || other.online == online)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.students, students) || other.students == students)&&(identical(other.substitute, substitute) || other.substitute == substitute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,startsAt,endsAt,period,section,group,subject,kind,room,online,cancelled,students,substitute);
}

@override
String toString() {
    return 'MyClass(id: $id, date: $date, startsAt: $startsAt, endsAt: $endsAt, period: $period, section: $section, group: $group, subject: $subject, kind: $kind, room: $room, online: $online, cancelled: $cancelled, students: $students, substitute: $substitute)';
}


}

/// @nodoc
abstract mixin class _$MyClassCopyWith<$Res> implements $MyClassCopyWith<$Res> {
  factory _$MyClassCopyWith(_MyClass value, $Res Function(_MyClass) _then) = __$MyClassCopyWithImpl;
@override @useResult
$Res call({
 int id, String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, String period,@JsonKey(name: 'class') String section, String group, String subject, String kind, String? room, bool online, bool cancelled, int students, bool substitute
});




}
/// @nodoc
class __$MyClassCopyWithImpl<$Res>
    implements _$MyClassCopyWith<$Res> {
  __$MyClassCopyWithImpl(this._self, this._then);

  final _MyClass _self;
  final $Res Function(_MyClass) _then;

/// Create a copy of MyClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? period = null,Object? section = null,Object? group = null,Object? subject = null,Object? kind = null,Object? room = freezed,Object? online = null,Object? cancelled = null,Object? students = null,Object? substitute = null,}) {
  return _then(_MyClass(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as int,substitute: null == substitute ? _self.substitute : substitute // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MyWeek {

@JsonKey(name: 'week_of') String get weekOf; List<MyClass> get classes;
/// Create a copy of MyWeek
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyWeekCopyWith<MyWeek> get copyWith => _$MyWeekCopyWithImpl<MyWeek>(this as MyWeek, _$identity);

  /// Serializes this MyWeek to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyWeek;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyWeek&&(identical(other.weekOf, _this.weekOf) || other.weekOf == _this.weekOf)&&const DeepCollectionEquality().equals(other.classes, _this.classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyWeek;
  return Object.hash(runtimeType,_this.weekOf,const DeepCollectionEquality().hash(_this.classes));
}

@override
String toString() {
  final _this = this as MyWeek;
  return 'MyWeek(weekOf: ${_this.weekOf}, classes: ${_this.classes})';
}


}

/// @nodoc
abstract mixin class $MyWeekCopyWith<$Res>  {
  factory $MyWeekCopyWith(MyWeek value, $Res Function(MyWeek) _then) = _$MyWeekCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'week_of') String weekOf, List<MyClass> classes
});




}
/// @nodoc
class _$MyWeekCopyWithImpl<$Res>
    implements $MyWeekCopyWith<$Res> {
  _$MyWeekCopyWithImpl(this._self, this._then);

  final MyWeek _self;
  final $Res Function(MyWeek) _then;

/// Create a copy of MyWeek
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weekOf = null,Object? classes = null,}) {
  return _then(MyWeek(
weekOf: null == weekOf ? _self.weekOf : weekOf // ignore: cast_nullable_to_non_nullable
as String,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<MyClass>,
  ));
}

}


/// Adds pattern-matching-related methods to [MyWeek].
extension MyWeekPatterns on MyWeek {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyWeek value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyWeek() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyWeek value)  $default,){
final _that = this;
switch (_that) {
case _MyWeek():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyWeek value)?  $default,){
final _that = this;
switch (_that) {
case _MyWeek() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'week_of')  String weekOf,  List<MyClass> classes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyWeek() when $default != null:
return $default(_that.weekOf,_that.classes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'week_of')  String weekOf,  List<MyClass> classes)  $default,) {final _that = this;
switch (_that) {
case _MyWeek():
return $default(_that.weekOf,_that.classes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'week_of')  String weekOf,  List<MyClass> classes)?  $default,) {final _that = this;
switch (_that) {
case _MyWeek() when $default != null:
return $default(_that.weekOf,_that.classes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyWeek implements MyWeek {
  const _MyWeek({@JsonKey(name: 'week_of') required this.weekOf,  List<MyClass> classes = const <MyClass>[]}): _classes = classes;
  factory _MyWeek.fromJson(Map<String, dynamic> json) => _$MyWeekFromJson(json);

@override@JsonKey(name: 'week_of') final  String weekOf;
 final  List<MyClass> _classes;
@override@JsonKey() List<MyClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}


/// Create a copy of MyWeek
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyWeekCopyWith<_MyWeek> get copyWith => __$MyWeekCopyWithImpl<_MyWeek>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyWeekToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyWeek&&(identical(other.weekOf, weekOf) || other.weekOf == weekOf)&&const DeepCollectionEquality().equals(other.classes, _classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weekOf,const DeepCollectionEquality().hash(_classes));
}

@override
String toString() {
    return 'MyWeek(weekOf: $weekOf, classes: $classes)';
}


}

/// @nodoc
abstract mixin class _$MyWeekCopyWith<$Res> implements $MyWeekCopyWith<$Res> {
  factory _$MyWeekCopyWith(_MyWeek value, $Res Function(_MyWeek) _then) = __$MyWeekCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'week_of') String weekOf, List<MyClass> classes
});




}
/// @nodoc
class __$MyWeekCopyWithImpl<$Res>
    implements _$MyWeekCopyWith<$Res> {
  __$MyWeekCopyWithImpl(this._self, this._then);

  final _MyWeek _self;
  final $Res Function(_MyWeek) _then;

/// Create a copy of MyWeek
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weekOf = null,Object? classes = null,}) {
  return _then(_MyWeek(
weekOf: null == weekOf ? _self.weekOf : weekOf // ignore: cast_nullable_to_non_nullable
as String,classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<MyClass>,
  ));
}


}

// dart format on
