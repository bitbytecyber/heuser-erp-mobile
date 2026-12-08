// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_homework.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeworkList {

 List<HomeworkSubject> get subjects; List<HomeworkItem> get items;
/// Create a copy of HomeworkList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkListCopyWith<HomeworkList> get copyWith => _$HomeworkListCopyWithImpl<HomeworkList>(this as HomeworkList, _$identity);

  /// Serializes this HomeworkList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkList&&const DeepCollectionEquality().equals(other.subjects, _this.subjects)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.subjects),const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as HomeworkList;
  return 'HomeworkList(subjects: ${_this.subjects}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $HomeworkListCopyWith<$Res>  {
  factory $HomeworkListCopyWith(HomeworkList value, $Res Function(HomeworkList) _then) = _$HomeworkListCopyWithImpl;
@useResult
$Res call({
 List<HomeworkSubject> subjects, List<HomeworkItem> items
});




}
/// @nodoc
class _$HomeworkListCopyWithImpl<$Res>
    implements $HomeworkListCopyWith<$Res> {
  _$HomeworkListCopyWithImpl(this._self, this._then);

  final HomeworkList _self;
  final $Res Function(HomeworkList) _then;

/// Create a copy of HomeworkList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subjects = null,Object? items = null,}) {
  return _then(HomeworkList(
subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<HomeworkSubject>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<HomeworkItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkList].
extension HomeworkListPatterns on HomeworkList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkList value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkList value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HomeworkSubject> subjects,  List<HomeworkItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkList() when $default != null:
return $default(_that.subjects,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HomeworkSubject> subjects,  List<HomeworkItem> items)  $default,) {final _that = this;
switch (_that) {
case _HomeworkList():
return $default(_that.subjects,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HomeworkSubject> subjects,  List<HomeworkItem> items)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkList() when $default != null:
return $default(_that.subjects,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkList implements HomeworkList {
  const _HomeworkList({ List<HomeworkSubject> subjects = const <HomeworkSubject>[],  List<HomeworkItem> items = const <HomeworkItem>[]}): _subjects = subjects,_items = items;
  factory _HomeworkList.fromJson(Map<String, dynamic> json) => _$HomeworkListFromJson(json);

 final  List<HomeworkSubject> _subjects;
@override@JsonKey() List<HomeworkSubject> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

 final  List<HomeworkItem> _items;
@override@JsonKey() List<HomeworkItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of HomeworkList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkListCopyWith<_HomeworkList> get copyWith => __$HomeworkListCopyWithImpl<_HomeworkList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkList&&const DeepCollectionEquality().equals(other.subjects, _subjects)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_subjects),const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'HomeworkList(subjects: $subjects, items: $items)';
}


}

/// @nodoc
abstract mixin class _$HomeworkListCopyWith<$Res> implements $HomeworkListCopyWith<$Res> {
  factory _$HomeworkListCopyWith(_HomeworkList value, $Res Function(_HomeworkList) _then) = __$HomeworkListCopyWithImpl;
@override @useResult
$Res call({
 List<HomeworkSubject> subjects, List<HomeworkItem> items
});




}
/// @nodoc
class __$HomeworkListCopyWithImpl<$Res>
    implements _$HomeworkListCopyWith<$Res> {
  __$HomeworkListCopyWithImpl(this._self, this._then);

  final _HomeworkList _self;
  final $Res Function(_HomeworkList) _then;

/// Create a copy of HomeworkList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subjects = null,Object? items = null,}) {
  return _then(_HomeworkList(
subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<HomeworkSubject>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<HomeworkItem>,
  ));
}


}


/// @nodoc
mixin _$HomeworkSubject {

 int get course; String get name; String get code;
/// Create a copy of HomeworkSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkSubjectCopyWith<HomeworkSubject> get copyWith => _$HomeworkSubjectCopyWithImpl<HomeworkSubject>(this as HomeworkSubject, _$identity);

  /// Serializes this HomeworkSubject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkSubject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkSubject&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.code, _this.code) || other.code == _this.code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkSubject;
  return Object.hash(runtimeType,_this.course,_this.name,_this.code);
}

@override
String toString() {
  final _this = this as HomeworkSubject;
  return 'HomeworkSubject(course: ${_this.course}, name: ${_this.name}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $HomeworkSubjectCopyWith<$Res>  {
  factory $HomeworkSubjectCopyWith(HomeworkSubject value, $Res Function(HomeworkSubject) _then) = _$HomeworkSubjectCopyWithImpl;
@useResult
$Res call({
 int course, String name, String code
});




}
/// @nodoc
class _$HomeworkSubjectCopyWithImpl<$Res>
    implements $HomeworkSubjectCopyWith<$Res> {
  _$HomeworkSubjectCopyWithImpl(this._self, this._then);

  final HomeworkSubject _self;
  final $Res Function(HomeworkSubject) _then;

/// Create a copy of HomeworkSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,Object? name = null,Object? code = null,}) {
  return _then(HomeworkSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkSubject].
extension HomeworkSubjectPatterns on HomeworkSubject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkSubject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkSubject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkSubject value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkSubject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkSubject value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkSubject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int course,  String name,  String code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkSubject() when $default != null:
return $default(_that.course,_that.name,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int course,  String name,  String code)  $default,) {final _that = this;
switch (_that) {
case _HomeworkSubject():
return $default(_that.course,_that.name,_that.code);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int course,  String name,  String code)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkSubject() when $default != null:
return $default(_that.course,_that.name,_that.code);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkSubject implements HomeworkSubject {
  const _HomeworkSubject({required this.course, this.name = '', this.code = ''});
  factory _HomeworkSubject.fromJson(Map<String, dynamic> json) => _$HomeworkSubjectFromJson(json);

@override final  int course;
@override@JsonKey() final  String name;
@override@JsonKey() final  String code;

/// Create a copy of HomeworkSubject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkSubjectCopyWith<_HomeworkSubject> get copyWith => __$HomeworkSubjectCopyWithImpl<_HomeworkSubject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkSubjectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkSubject&&(identical(other.course, course) || other.course == course)&&(identical(other.name, name) || other.name == name)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,course,name,code);
}

@override
String toString() {
    return 'HomeworkSubject(course: $course, name: $name, code: $code)';
}


}

/// @nodoc
abstract mixin class _$HomeworkSubjectCopyWith<$Res> implements $HomeworkSubjectCopyWith<$Res> {
  factory _$HomeworkSubjectCopyWith(_HomeworkSubject value, $Res Function(_HomeworkSubject) _then) = __$HomeworkSubjectCopyWithImpl;
@override @useResult
$Res call({
 int course, String name, String code
});




}
/// @nodoc
class __$HomeworkSubjectCopyWithImpl<$Res>
    implements _$HomeworkSubjectCopyWith<$Res> {
  __$HomeworkSubjectCopyWithImpl(this._self, this._then);

  final _HomeworkSubject _self;
  final $Res Function(_HomeworkSubject) _then;

/// Create a copy of HomeworkSubject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? name = null,Object? code = null,}) {
  return _then(_HomeworkSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$HomeworkItem {

 String get id; int? get course; String get subject; String get code; String? get teacher; String get title;@JsonKey(name: 'assignment_type') String get type;@JsonKey(name: 'assigned_date') String? get assignedDate;/// ISO date-time with offset; `null` when there is no deadline.
@JsonKey(name: 'due_date') String? get dueDate;@JsonKey(name: 'max_marks') int? get maxMarks;@JsonKey(unknownEnumValue: HomeworkStatus.unknown) HomeworkStatus get status;@JsonKey(name: 'submitted_at') String? get submittedAt;@JsonKey(name: 'marks_obtained') int? get marksObtained;@JsonKey(name: 'graded_at') String? get gradedAt;/// Detail only: the instructions.
 String? get description;/// Detail only: the teacher's files.
 List<HomeworkFile> get attachments;/// Detail only: what the student handed in, and the feedback.
 HomeworkSubmission? get submission;
/// Create a copy of HomeworkItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkItemCopyWith<HomeworkItem> get copyWith => _$HomeworkItemCopyWithImpl<HomeworkItem>(this as HomeworkItem, _$identity);

  /// Serializes this HomeworkItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.teacher, _this.teacher) || other.teacher == _this.teacher)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.assignedDate, _this.assignedDate) || other.assignedDate == _this.assignedDate)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.maxMarks, _this.maxMarks) || other.maxMarks == _this.maxMarks)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.marksObtained, _this.marksObtained) || other.marksObtained == _this.marksObtained)&&(identical(other.gradedAt, _this.gradedAt) || other.gradedAt == _this.gradedAt)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.submission, _this.submission) || other.submission == _this.submission));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkItem;
  return Object.hash(runtimeType,_this.id,_this.course,_this.subject,_this.code,_this.teacher,_this.title,_this.type,_this.assignedDate,_this.dueDate,_this.maxMarks,_this.status,_this.submittedAt,_this.marksObtained,_this.gradedAt,_this.description,const DeepCollectionEquality().hash(_this.attachments),_this.submission);
}

@override
String toString() {
  final _this = this as HomeworkItem;
  return 'HomeworkItem(id: ${_this.id}, course: ${_this.course}, subject: ${_this.subject}, code: ${_this.code}, teacher: ${_this.teacher}, title: ${_this.title}, type: ${_this.type}, assignedDate: ${_this.assignedDate}, dueDate: ${_this.dueDate}, maxMarks: ${_this.maxMarks}, status: ${_this.status}, submittedAt: ${_this.submittedAt}, marksObtained: ${_this.marksObtained}, gradedAt: ${_this.gradedAt}, description: ${_this.description}, attachments: ${_this.attachments}, submission: ${_this.submission})';
}


}

/// @nodoc
abstract mixin class $HomeworkItemCopyWith<$Res>  {
  factory $HomeworkItemCopyWith(HomeworkItem value, $Res Function(HomeworkItem) _then) = _$HomeworkItemCopyWithImpl;
@useResult
$Res call({
 String id, int? course, String subject, String code, String? teacher, String title,@JsonKey(name: 'assignment_type') String type,@JsonKey(name: 'assigned_date') String? assignedDate,@JsonKey(name: 'due_date') String? dueDate,@JsonKey(name: 'max_marks') int? maxMarks,@JsonKey(unknownEnumValue: HomeworkStatus.unknown) HomeworkStatus status,@JsonKey(name: 'submitted_at') String? submittedAt,@JsonKey(name: 'marks_obtained') int? marksObtained,@JsonKey(name: 'graded_at') String? gradedAt, String? description, List<HomeworkFile> attachments, HomeworkSubmission? submission
});


$HomeworkSubmissionCopyWith<$Res>? get submission;

}
/// @nodoc
class _$HomeworkItemCopyWithImpl<$Res>
    implements $HomeworkItemCopyWith<$Res> {
  _$HomeworkItemCopyWithImpl(this._self, this._then);

  final HomeworkItem _self;
  final $Res Function(HomeworkItem) _then;

/// Create a copy of HomeworkItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? course = freezed,Object? subject = null,Object? code = null,Object? teacher = freezed,Object? title = null,Object? type = null,Object? assignedDate = freezed,Object? dueDate = freezed,Object? maxMarks = freezed,Object? status = null,Object? submittedAt = freezed,Object? marksObtained = freezed,Object? gradedAt = freezed,Object? description = freezed,Object? attachments = null,Object? submission = freezed,}) {
  return _then(HomeworkItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,assignedDate: freezed == assignedDate ? _self.assignedDate : assignedDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,maxMarks: freezed == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HomeworkStatus,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,marksObtained: freezed == marksObtained ? _self.marksObtained : marksObtained // ignore: cast_nullable_to_non_nullable
as int?,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<HomeworkFile>,submission: freezed == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as HomeworkSubmission?,
  ));
}
/// Create a copy of HomeworkItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkSubmissionCopyWith<$Res>? get submission {
    if (_self.submission == null) {
    return null;
  }

  return $HomeworkSubmissionCopyWith<$Res>(_self.submission!, (value) {
    return _then(_self.copyWith(submission: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeworkItem].
extension HomeworkItemPatterns on HomeworkItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkItem value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkItem value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int? course,  String subject,  String code,  String? teacher,  String title, @JsonKey(name: 'assignment_type')  String type, @JsonKey(name: 'assigned_date')  String? assignedDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'max_marks')  int? maxMarks, @JsonKey(unknownEnumValue: HomeworkStatus.unknown)  HomeworkStatus status, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'marks_obtained')  int? marksObtained, @JsonKey(name: 'graded_at')  String? gradedAt,  String? description,  List<HomeworkFile> attachments,  HomeworkSubmission? submission)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkItem() when $default != null:
return $default(_that.id,_that.course,_that.subject,_that.code,_that.teacher,_that.title,_that.type,_that.assignedDate,_that.dueDate,_that.maxMarks,_that.status,_that.submittedAt,_that.marksObtained,_that.gradedAt,_that.description,_that.attachments,_that.submission);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int? course,  String subject,  String code,  String? teacher,  String title, @JsonKey(name: 'assignment_type')  String type, @JsonKey(name: 'assigned_date')  String? assignedDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'max_marks')  int? maxMarks, @JsonKey(unknownEnumValue: HomeworkStatus.unknown)  HomeworkStatus status, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'marks_obtained')  int? marksObtained, @JsonKey(name: 'graded_at')  String? gradedAt,  String? description,  List<HomeworkFile> attachments,  HomeworkSubmission? submission)  $default,) {final _that = this;
switch (_that) {
case _HomeworkItem():
return $default(_that.id,_that.course,_that.subject,_that.code,_that.teacher,_that.title,_that.type,_that.assignedDate,_that.dueDate,_that.maxMarks,_that.status,_that.submittedAt,_that.marksObtained,_that.gradedAt,_that.description,_that.attachments,_that.submission);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int? course,  String subject,  String code,  String? teacher,  String title, @JsonKey(name: 'assignment_type')  String type, @JsonKey(name: 'assigned_date')  String? assignedDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'max_marks')  int? maxMarks, @JsonKey(unknownEnumValue: HomeworkStatus.unknown)  HomeworkStatus status, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'marks_obtained')  int? marksObtained, @JsonKey(name: 'graded_at')  String? gradedAt,  String? description,  List<HomeworkFile> attachments,  HomeworkSubmission? submission)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkItem() when $default != null:
return $default(_that.id,_that.course,_that.subject,_that.code,_that.teacher,_that.title,_that.type,_that.assignedDate,_that.dueDate,_that.maxMarks,_that.status,_that.submittedAt,_that.marksObtained,_that.gradedAt,_that.description,_that.attachments,_that.submission);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkItem extends HomeworkItem {
  const _HomeworkItem({required this.id, this.course, this.subject = '', this.code = '', this.teacher, this.title = '', @JsonKey(name: 'assignment_type') this.type = 'homework', @JsonKey(name: 'assigned_date') this.assignedDate, @JsonKey(name: 'due_date') this.dueDate, @JsonKey(name: 'max_marks') this.maxMarks, @JsonKey(unknownEnumValue: HomeworkStatus.unknown) this.status = HomeworkStatus.pending, @JsonKey(name: 'submitted_at') this.submittedAt, @JsonKey(name: 'marks_obtained') this.marksObtained, @JsonKey(name: 'graded_at') this.gradedAt, this.description,  List<HomeworkFile> attachments = const <HomeworkFile>[], this.submission}): _attachments = attachments,super._();
  factory _HomeworkItem.fromJson(Map<String, dynamic> json) => _$HomeworkItemFromJson(json);

@override final  String id;
@override final  int? course;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String code;
@override final  String? teacher;
@override@JsonKey() final  String title;
@override@JsonKey(name: 'assignment_type') final  String type;
@override@JsonKey(name: 'assigned_date') final  String? assignedDate;
/// ISO date-time with offset; `null` when there is no deadline.
@override@JsonKey(name: 'due_date') final  String? dueDate;
@override@JsonKey(name: 'max_marks') final  int? maxMarks;
@override@JsonKey(unknownEnumValue: HomeworkStatus.unknown) final  HomeworkStatus status;
@override@JsonKey(name: 'submitted_at') final  String? submittedAt;
@override@JsonKey(name: 'marks_obtained') final  int? marksObtained;
@override@JsonKey(name: 'graded_at') final  String? gradedAt;
/// Detail only: the instructions.
@override final  String? description;
/// Detail only: the teacher's files.
 final  List<HomeworkFile> _attachments;
/// Detail only: the teacher's files.
@override@JsonKey() List<HomeworkFile> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

/// Detail only: what the student handed in, and the feedback.
@override final  HomeworkSubmission? submission;

/// Create a copy of HomeworkItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkItemCopyWith<_HomeworkItem> get copyWith => __$HomeworkItemCopyWithImpl<_HomeworkItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkItem&&(identical(other.id, id) || other.id == id)&&(identical(other.course, course) || other.course == course)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.code, code) || other.code == code)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.assignedDate, assignedDate) || other.assignedDate == assignedDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.maxMarks, maxMarks) || other.maxMarks == maxMarks)&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.marksObtained, marksObtained) || other.marksObtained == marksObtained)&&(identical(other.gradedAt, gradedAt) || other.gradedAt == gradedAt)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.submission, submission) || other.submission == submission));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,course,subject,code,teacher,title,type,assignedDate,dueDate,maxMarks,status,submittedAt,marksObtained,gradedAt,description,const DeepCollectionEquality().hash(_attachments),submission);
}

@override
String toString() {
    return 'HomeworkItem(id: $id, course: $course, subject: $subject, code: $code, teacher: $teacher, title: $title, type: $type, assignedDate: $assignedDate, dueDate: $dueDate, maxMarks: $maxMarks, status: $status, submittedAt: $submittedAt, marksObtained: $marksObtained, gradedAt: $gradedAt, description: $description, attachments: $attachments, submission: $submission)';
}


}

/// @nodoc
abstract mixin class _$HomeworkItemCopyWith<$Res> implements $HomeworkItemCopyWith<$Res> {
  factory _$HomeworkItemCopyWith(_HomeworkItem value, $Res Function(_HomeworkItem) _then) = __$HomeworkItemCopyWithImpl;
@override @useResult
$Res call({
 String id, int? course, String subject, String code, String? teacher, String title,@JsonKey(name: 'assignment_type') String type,@JsonKey(name: 'assigned_date') String? assignedDate,@JsonKey(name: 'due_date') String? dueDate,@JsonKey(name: 'max_marks') int? maxMarks,@JsonKey(unknownEnumValue: HomeworkStatus.unknown) HomeworkStatus status,@JsonKey(name: 'submitted_at') String? submittedAt,@JsonKey(name: 'marks_obtained') int? marksObtained,@JsonKey(name: 'graded_at') String? gradedAt, String? description, List<HomeworkFile> attachments, HomeworkSubmission? submission
});


@override $HomeworkSubmissionCopyWith<$Res>? get submission;

}
/// @nodoc
class __$HomeworkItemCopyWithImpl<$Res>
    implements _$HomeworkItemCopyWith<$Res> {
  __$HomeworkItemCopyWithImpl(this._self, this._then);

  final _HomeworkItem _self;
  final $Res Function(_HomeworkItem) _then;

/// Create a copy of HomeworkItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? course = freezed,Object? subject = null,Object? code = null,Object? teacher = freezed,Object? title = null,Object? type = null,Object? assignedDate = freezed,Object? dueDate = freezed,Object? maxMarks = freezed,Object? status = null,Object? submittedAt = freezed,Object? marksObtained = freezed,Object? gradedAt = freezed,Object? description = freezed,Object? attachments = null,Object? submission = freezed,}) {
  return _then(_HomeworkItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,assignedDate: freezed == assignedDate ? _self.assignedDate : assignedDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,maxMarks: freezed == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HomeworkStatus,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,marksObtained: freezed == marksObtained ? _self.marksObtained : marksObtained // ignore: cast_nullable_to_non_nullable
as int?,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<HomeworkFile>,submission: freezed == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as HomeworkSubmission?,
  ));
}

/// Create a copy of HomeworkItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkSubmissionCopyWith<$Res>? get submission {
    if (_self.submission == null) {
    return null;
  }

  return $HomeworkSubmissionCopyWith<$Res>(_self.submission!, (value) {
    return _then(_self.copyWith(submission: value));
  });
}
}


/// @nodoc
mixin _$HomeworkFile {

 int get id; String get filename;/// Absolute download URL (same session).
 String get url; int? get size;
/// Create a copy of HomeworkFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkFileCopyWith<HomeworkFile> get copyWith => _$HomeworkFileCopyWithImpl<HomeworkFile>(this as HomeworkFile, _$identity);

  /// Serializes this HomeworkFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkFile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.size, _this.size) || other.size == _this.size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkFile;
  return Object.hash(runtimeType,_this.id,_this.filename,_this.url,_this.size);
}

@override
String toString() {
  final _this = this as HomeworkFile;
  return 'HomeworkFile(id: ${_this.id}, filename: ${_this.filename}, url: ${_this.url}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $HomeworkFileCopyWith<$Res>  {
  factory $HomeworkFileCopyWith(HomeworkFile value, $Res Function(HomeworkFile) _then) = _$HomeworkFileCopyWithImpl;
@useResult
$Res call({
 int id, String filename, String url, int? size
});




}
/// @nodoc
class _$HomeworkFileCopyWithImpl<$Res>
    implements $HomeworkFileCopyWith<$Res> {
  _$HomeworkFileCopyWithImpl(this._self, this._then);

  final HomeworkFile _self;
  final $Res Function(HomeworkFile) _then;

/// Create a copy of HomeworkFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? filename = null,Object? url = null,Object? size = freezed,}) {
  return _then(HomeworkFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkFile].
extension HomeworkFilePatterns on HomeworkFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkFile value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkFile value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String filename,  String url,  int? size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkFile() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String filename,  String url,  int? size)  $default,) {final _that = this;
switch (_that) {
case _HomeworkFile():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String filename,  String url,  int? size)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkFile() when $default != null:
return $default(_that.id,_that.filename,_that.url,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkFile implements HomeworkFile {
  const _HomeworkFile({required this.id, this.filename = '', this.url = '', this.size});
  factory _HomeworkFile.fromJson(Map<String, dynamic> json) => _$HomeworkFileFromJson(json);

@override final  int id;
@override@JsonKey() final  String filename;
/// Absolute download URL (same session).
@override@JsonKey() final  String url;
@override final  int? size;

/// Create a copy of HomeworkFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkFileCopyWith<_HomeworkFile> get copyWith => __$HomeworkFileCopyWithImpl<_HomeworkFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkFile&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.url, url) || other.url == url)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,filename,url,size);
}

@override
String toString() {
    return 'HomeworkFile(id: $id, filename: $filename, url: $url, size: $size)';
}


}

/// @nodoc
abstract mixin class _$HomeworkFileCopyWith<$Res> implements $HomeworkFileCopyWith<$Res> {
  factory _$HomeworkFileCopyWith(_HomeworkFile value, $Res Function(_HomeworkFile) _then) = __$HomeworkFileCopyWithImpl;
@override @useResult
$Res call({
 int id, String filename, String url, int? size
});




}
/// @nodoc
class __$HomeworkFileCopyWithImpl<$Res>
    implements _$HomeworkFileCopyWith<$Res> {
  __$HomeworkFileCopyWithImpl(this._self, this._then);

  final _HomeworkFile _self;
  final $Res Function(_HomeworkFile) _then;

/// Create a copy of HomeworkFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? filename = null,Object? url = null,Object? size = freezed,}) {
  return _then(_HomeworkFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$HomeworkSubmission {

 String? get id; String get text; List<HomeworkFile> get attachments; String get feedback;
/// Create a copy of HomeworkSubmission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkSubmissionCopyWith<HomeworkSubmission> get copyWith => _$HomeworkSubmissionCopyWithImpl<HomeworkSubmission>(this as HomeworkSubmission, _$identity);

  /// Serializes this HomeworkSubmission to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkSubmission;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkSubmission&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkSubmission;
  return Object.hash(runtimeType,_this.id,_this.text,const DeepCollectionEquality().hash(_this.attachments),_this.feedback);
}

@override
String toString() {
  final _this = this as HomeworkSubmission;
  return 'HomeworkSubmission(id: ${_this.id}, text: ${_this.text}, attachments: ${_this.attachments}, feedback: ${_this.feedback})';
}


}

/// @nodoc
abstract mixin class $HomeworkSubmissionCopyWith<$Res>  {
  factory $HomeworkSubmissionCopyWith(HomeworkSubmission value, $Res Function(HomeworkSubmission) _then) = _$HomeworkSubmissionCopyWithImpl;
@useResult
$Res call({
 String? id, String text, List<HomeworkFile> attachments, String feedback
});




}
/// @nodoc
class _$HomeworkSubmissionCopyWithImpl<$Res>
    implements $HomeworkSubmissionCopyWith<$Res> {
  _$HomeworkSubmissionCopyWithImpl(this._self, this._then);

  final HomeworkSubmission _self;
  final $Res Function(HomeworkSubmission) _then;

/// Create a copy of HomeworkSubmission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? text = null,Object? attachments = null,Object? feedback = null,}) {
  return _then(HomeworkSubmission(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<HomeworkFile>,feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkSubmission].
extension HomeworkSubmissionPatterns on HomeworkSubmission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkSubmission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkSubmission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkSubmission value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkSubmission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkSubmission value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkSubmission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String text,  List<HomeworkFile> attachments,  String feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkSubmission() when $default != null:
return $default(_that.id,_that.text,_that.attachments,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String text,  List<HomeworkFile> attachments,  String feedback)  $default,) {final _that = this;
switch (_that) {
case _HomeworkSubmission():
return $default(_that.id,_that.text,_that.attachments,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String text,  List<HomeworkFile> attachments,  String feedback)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkSubmission() when $default != null:
return $default(_that.id,_that.text,_that.attachments,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkSubmission implements HomeworkSubmission {
  const _HomeworkSubmission({this.id, this.text = '',  List<HomeworkFile> attachments = const <HomeworkFile>[], this.feedback = ''}): _attachments = attachments;
  factory _HomeworkSubmission.fromJson(Map<String, dynamic> json) => _$HomeworkSubmissionFromJson(json);

@override final  String? id;
@override@JsonKey() final  String text;
 final  List<HomeworkFile> _attachments;
@override@JsonKey() List<HomeworkFile> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

@override@JsonKey() final  String feedback;

/// Create a copy of HomeworkSubmission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkSubmissionCopyWith<_HomeworkSubmission> get copyWith => __$HomeworkSubmissionCopyWithImpl<_HomeworkSubmission>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkSubmissionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkSubmission&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,const DeepCollectionEquality().hash(_attachments),feedback);
}

@override
String toString() {
    return 'HomeworkSubmission(id: $id, text: $text, attachments: $attachments, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$HomeworkSubmissionCopyWith<$Res> implements $HomeworkSubmissionCopyWith<$Res> {
  factory _$HomeworkSubmissionCopyWith(_HomeworkSubmission value, $Res Function(_HomeworkSubmission) _then) = __$HomeworkSubmissionCopyWithImpl;
@override @useResult
$Res call({
 String? id, String text, List<HomeworkFile> attachments, String feedback
});




}
/// @nodoc
class __$HomeworkSubmissionCopyWithImpl<$Res>
    implements _$HomeworkSubmissionCopyWith<$Res> {
  __$HomeworkSubmissionCopyWithImpl(this._self, this._then);

  final _HomeworkSubmission _self;
  final $Res Function(_HomeworkSubmission) _then;

/// Create a copy of HomeworkSubmission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? text = null,Object? attachments = null,Object? feedback = null,}) {
  return _then(_HomeworkSubmission(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<HomeworkFile>,feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
