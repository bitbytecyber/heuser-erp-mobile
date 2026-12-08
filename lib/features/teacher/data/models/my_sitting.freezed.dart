// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_sitting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MySittingSection {

 int get id; String get name; String? get sheet;
/// Create a copy of MySittingSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MySittingSectionCopyWith<MySittingSection> get copyWith => _$MySittingSectionCopyWithImpl<MySittingSection>(this as MySittingSection, _$identity);

  /// Serializes this MySittingSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MySittingSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MySittingSection&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sheet, _this.sheet) || other.sheet == _this.sheet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MySittingSection;
  return Object.hash(runtimeType,_this.id,_this.name,_this.sheet);
}

@override
String toString() {
  final _this = this as MySittingSection;
  return 'MySittingSection(id: ${_this.id}, name: ${_this.name}, sheet: ${_this.sheet})';
}


}

/// @nodoc
abstract mixin class $MySittingSectionCopyWith<$Res>  {
  factory $MySittingSectionCopyWith(MySittingSection value, $Res Function(MySittingSection) _then) = _$MySittingSectionCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? sheet
});




}
/// @nodoc
class _$MySittingSectionCopyWithImpl<$Res>
    implements $MySittingSectionCopyWith<$Res> {
  _$MySittingSectionCopyWithImpl(this._self, this._then);

  final MySittingSection _self;
  final $Res Function(MySittingSection) _then;

/// Create a copy of MySittingSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? sheet = freezed,}) {
  return _then(MySittingSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sheet: freezed == sheet ? _self.sheet : sheet // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MySittingSection].
extension MySittingSectionPatterns on MySittingSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MySittingSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MySittingSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MySittingSection value)  $default,){
final _that = this;
switch (_that) {
case _MySittingSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MySittingSection value)?  $default,){
final _that = this;
switch (_that) {
case _MySittingSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? sheet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MySittingSection() when $default != null:
return $default(_that.id,_that.name,_that.sheet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? sheet)  $default,) {final _that = this;
switch (_that) {
case _MySittingSection():
return $default(_that.id,_that.name,_that.sheet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? sheet)?  $default,) {final _that = this;
switch (_that) {
case _MySittingSection() when $default != null:
return $default(_that.id,_that.name,_that.sheet);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MySittingSection implements MySittingSection {
  const _MySittingSection({required this.id, this.name = '', this.sheet});
  factory _MySittingSection.fromJson(Map<String, dynamic> json) => _$MySittingSectionFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override final  String? sheet;

/// Create a copy of MySittingSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MySittingSectionCopyWith<_MySittingSection> get copyWith => __$MySittingSectionCopyWithImpl<_MySittingSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MySittingSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MySittingSection&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sheet, sheet) || other.sheet == sheet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,sheet);
}

@override
String toString() {
    return 'MySittingSection(id: $id, name: $name, sheet: $sheet)';
}


}

/// @nodoc
abstract mixin class _$MySittingSectionCopyWith<$Res> implements $MySittingSectionCopyWith<$Res> {
  factory _$MySittingSectionCopyWith(_MySittingSection value, $Res Function(_MySittingSection) _then) = __$MySittingSectionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? sheet
});




}
/// @nodoc
class __$MySittingSectionCopyWithImpl<$Res>
    implements _$MySittingSectionCopyWith<$Res> {
  __$MySittingSectionCopyWithImpl(this._self, this._then);

  final _MySittingSection _self;
  final $Res Function(_MySittingSection) _then;

/// Create a copy of MySittingSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? sheet = freezed,}) {
  return _then(_MySittingSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sheet: freezed == sheet ? _self.sheet : sheet // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MySitting {

 int get id; String get title; String get date; String get subject; String get kind;@JsonKey(name: 'max_marks') double get maxMarks;@JsonKey(name: 'marks_due_on') String? get marksDueOn; int get students; int get entered; List<MySittingSection> get sections;
/// Create a copy of MySitting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MySittingCopyWith<MySitting> get copyWith => _$MySittingCopyWithImpl<MySitting>(this as MySitting, _$identity);

  /// Serializes this MySitting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MySitting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MySitting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.maxMarks, _this.maxMarks) || other.maxMarks == _this.maxMarks)&&(identical(other.marksDueOn, _this.marksDueOn) || other.marksDueOn == _this.marksDueOn)&&(identical(other.students, _this.students) || other.students == _this.students)&&(identical(other.entered, _this.entered) || other.entered == _this.entered)&&const DeepCollectionEquality().equals(other.sections, _this.sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MySitting;
  return Object.hash(runtimeType,_this.id,_this.title,_this.date,_this.subject,_this.kind,_this.maxMarks,_this.marksDueOn,_this.students,_this.entered,const DeepCollectionEquality().hash(_this.sections));
}

@override
String toString() {
  final _this = this as MySitting;
  return 'MySitting(id: ${_this.id}, title: ${_this.title}, date: ${_this.date}, subject: ${_this.subject}, kind: ${_this.kind}, maxMarks: ${_this.maxMarks}, marksDueOn: ${_this.marksDueOn}, students: ${_this.students}, entered: ${_this.entered}, sections: ${_this.sections})';
}


}

/// @nodoc
abstract mixin class $MySittingCopyWith<$Res>  {
  factory $MySittingCopyWith(MySitting value, $Res Function(MySitting) _then) = _$MySittingCopyWithImpl;
@useResult
$Res call({
 int id, String title, String date, String subject, String kind,@JsonKey(name: 'max_marks') double maxMarks,@JsonKey(name: 'marks_due_on') String? marksDueOn, int students, int entered, List<MySittingSection> sections
});




}
/// @nodoc
class _$MySittingCopyWithImpl<$Res>
    implements $MySittingCopyWith<$Res> {
  _$MySittingCopyWithImpl(this._self, this._then);

  final MySitting _self;
  final $Res Function(MySitting) _then;

/// Create a copy of MySitting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? date = null,Object? subject = null,Object? kind = null,Object? maxMarks = null,Object? marksDueOn = freezed,Object? students = null,Object? entered = null,Object? sections = null,}) {
  return _then(MySitting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as double,marksDueOn: freezed == marksDueOn ? _self.marksDueOn : marksDueOn // ignore: cast_nullable_to_non_nullable
as String?,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as int,entered: null == entered ? _self.entered : entered // ignore: cast_nullable_to_non_nullable
as int,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<MySittingSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [MySitting].
extension MySittingPatterns on MySitting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MySitting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MySitting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MySitting value)  $default,){
final _that = this;
switch (_that) {
case _MySitting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MySitting value)?  $default,){
final _that = this;
switch (_that) {
case _MySitting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String date,  String subject,  String kind, @JsonKey(name: 'max_marks')  double maxMarks, @JsonKey(name: 'marks_due_on')  String? marksDueOn,  int students,  int entered,  List<MySittingSection> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MySitting() when $default != null:
return $default(_that.id,_that.title,_that.date,_that.subject,_that.kind,_that.maxMarks,_that.marksDueOn,_that.students,_that.entered,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String date,  String subject,  String kind, @JsonKey(name: 'max_marks')  double maxMarks, @JsonKey(name: 'marks_due_on')  String? marksDueOn,  int students,  int entered,  List<MySittingSection> sections)  $default,) {final _that = this;
switch (_that) {
case _MySitting():
return $default(_that.id,_that.title,_that.date,_that.subject,_that.kind,_that.maxMarks,_that.marksDueOn,_that.students,_that.entered,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String date,  String subject,  String kind, @JsonKey(name: 'max_marks')  double maxMarks, @JsonKey(name: 'marks_due_on')  String? marksDueOn,  int students,  int entered,  List<MySittingSection> sections)?  $default,) {final _that = this;
switch (_that) {
case _MySitting() when $default != null:
return $default(_that.id,_that.title,_that.date,_that.subject,_that.kind,_that.maxMarks,_that.marksDueOn,_that.students,_that.entered,_that.sections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MySitting extends MySitting {
  const _MySitting({required this.id, this.title = '', this.date = '', this.subject = '', this.kind = '', @JsonKey(name: 'max_marks') this.maxMarks = 0, @JsonKey(name: 'marks_due_on') this.marksDueOn, this.students = 0, this.entered = 0,  List<MySittingSection> sections = const <MySittingSection>[]}): _sections = sections,super._();
  factory _MySitting.fromJson(Map<String, dynamic> json) => _$MySittingFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String date;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String kind;
@override@JsonKey(name: 'max_marks') final  double maxMarks;
@override@JsonKey(name: 'marks_due_on') final  String? marksDueOn;
@override@JsonKey() final  int students;
@override@JsonKey() final  int entered;
 final  List<MySittingSection> _sections;
@override@JsonKey() List<MySittingSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of MySitting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MySittingCopyWith<_MySitting> get copyWith => __$MySittingCopyWithImpl<_MySitting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MySittingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MySitting&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.date, date) || other.date == date)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.maxMarks, maxMarks) || other.maxMarks == maxMarks)&&(identical(other.marksDueOn, marksDueOn) || other.marksDueOn == marksDueOn)&&(identical(other.students, students) || other.students == students)&&(identical(other.entered, entered) || other.entered == entered)&&const DeepCollectionEquality().equals(other.sections, _sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,date,subject,kind,maxMarks,marksDueOn,students,entered,const DeepCollectionEquality().hash(_sections));
}

@override
String toString() {
    return 'MySitting(id: $id, title: $title, date: $date, subject: $subject, kind: $kind, maxMarks: $maxMarks, marksDueOn: $marksDueOn, students: $students, entered: $entered, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$MySittingCopyWith<$Res> implements $MySittingCopyWith<$Res> {
  factory _$MySittingCopyWith(_MySitting value, $Res Function(_MySitting) _then) = __$MySittingCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String date, String subject, String kind,@JsonKey(name: 'max_marks') double maxMarks,@JsonKey(name: 'marks_due_on') String? marksDueOn, int students, int entered, List<MySittingSection> sections
});




}
/// @nodoc
class __$MySittingCopyWithImpl<$Res>
    implements _$MySittingCopyWith<$Res> {
  __$MySittingCopyWithImpl(this._self, this._then);

  final _MySitting _self;
  final $Res Function(_MySitting) _then;

/// Create a copy of MySitting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? date = null,Object? subject = null,Object? kind = null,Object? maxMarks = null,Object? marksDueOn = freezed,Object? students = null,Object? entered = null,Object? sections = null,}) {
  return _then(_MySitting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as double,marksDueOn: freezed == marksDueOn ? _self.marksDueOn : marksDueOn // ignore: cast_nullable_to_non_nullable
as String?,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as int,entered: null == entered ? _self.entered : entered // ignore: cast_nullable_to_non_nullable
as int,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<MySittingSection>,
  ));
}


}


/// @nodoc
mixin _$MySittings {

 List<MySitting> get rows;
/// Create a copy of MySittings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MySittingsCopyWith<MySittings> get copyWith => _$MySittingsCopyWithImpl<MySittings>(this as MySittings, _$identity);

  /// Serializes this MySittings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MySittings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MySittings&&const DeepCollectionEquality().equals(other.rows, _this.rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MySittings;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.rows));
}

@override
String toString() {
  final _this = this as MySittings;
  return 'MySittings(rows: ${_this.rows})';
}


}

/// @nodoc
abstract mixin class $MySittingsCopyWith<$Res>  {
  factory $MySittingsCopyWith(MySittings value, $Res Function(MySittings) _then) = _$MySittingsCopyWithImpl;
@useResult
$Res call({
 List<MySitting> rows
});




}
/// @nodoc
class _$MySittingsCopyWithImpl<$Res>
    implements $MySittingsCopyWith<$Res> {
  _$MySittingsCopyWithImpl(this._self, this._then);

  final MySittings _self;
  final $Res Function(MySittings) _then;

/// Create a copy of MySittings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = null,}) {
  return _then(MySittings(
rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<MySitting>,
  ));
}

}


/// Adds pattern-matching-related methods to [MySittings].
extension MySittingsPatterns on MySittings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MySittings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MySittings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MySittings value)  $default,){
final _that = this;
switch (_that) {
case _MySittings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MySittings value)?  $default,){
final _that = this;
switch (_that) {
case _MySittings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MySitting> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MySittings() when $default != null:
return $default(_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MySitting> rows)  $default,) {final _that = this;
switch (_that) {
case _MySittings():
return $default(_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MySitting> rows)?  $default,) {final _that = this;
switch (_that) {
case _MySittings() when $default != null:
return $default(_that.rows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MySittings implements MySittings {
  const _MySittings({ List<MySitting> rows = const <MySitting>[]}): _rows = rows;
  factory _MySittings.fromJson(Map<String, dynamic> json) => _$MySittingsFromJson(json);

 final  List<MySitting> _rows;
@override@JsonKey() List<MySitting> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of MySittings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MySittingsCopyWith<_MySittings> get copyWith => __$MySittingsCopyWithImpl<_MySittings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MySittingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MySittings&&const DeepCollectionEquality().equals(other.rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows));
}

@override
String toString() {
    return 'MySittings(rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$MySittingsCopyWith<$Res> implements $MySittingsCopyWith<$Res> {
  factory _$MySittingsCopyWith(_MySittings value, $Res Function(_MySittings) _then) = __$MySittingsCopyWithImpl;
@override @useResult
$Res call({
 List<MySitting> rows
});




}
/// @nodoc
class __$MySittingsCopyWithImpl<$Res>
    implements _$MySittingsCopyWith<$Res> {
  __$MySittingsCopyWithImpl(this._self, this._then);

  final _MySittings _self;
  final $Res Function(_MySittings) _then;

/// Create a copy of MySittings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = null,}) {
  return _then(_MySittings(
rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<MySitting>,
  ));
}


}

// dart format on
