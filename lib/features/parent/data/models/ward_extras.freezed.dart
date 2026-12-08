// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ward_extras.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardHomework {

 List<WardAssignment> get items; int get count;
/// Create a copy of WardHomework
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardHomeworkCopyWith<WardHomework> get copyWith => _$WardHomeworkCopyWithImpl<WardHomework>(this as WardHomework, _$identity);

  /// Serializes this WardHomework to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardHomework;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardHomework&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardHomework;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.count);
}

@override
String toString() {
  final _this = this as WardHomework;
  return 'WardHomework(items: ${_this.items}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $WardHomeworkCopyWith<$Res>  {
  factory $WardHomeworkCopyWith(WardHomework value, $Res Function(WardHomework) _then) = _$WardHomeworkCopyWithImpl;
@useResult
$Res call({
 List<WardAssignment> items, int count
});




}
/// @nodoc
class _$WardHomeworkCopyWithImpl<$Res>
    implements $WardHomeworkCopyWith<$Res> {
  _$WardHomeworkCopyWithImpl(this._self, this._then);

  final WardHomework _self;
  final $Res Function(WardHomework) _then;

/// Create a copy of WardHomework
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? count = null,}) {
  return _then(WardHomework(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardAssignment>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WardHomework].
extension WardHomeworkPatterns on WardHomework {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardHomework value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardHomework() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardHomework value)  $default,){
final _that = this;
switch (_that) {
case _WardHomework():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardHomework value)?  $default,){
final _that = this;
switch (_that) {
case _WardHomework() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardAssignment> items,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardHomework() when $default != null:
return $default(_that.items,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardAssignment> items,  int count)  $default,) {final _that = this;
switch (_that) {
case _WardHomework():
return $default(_that.items,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardAssignment> items,  int count)?  $default,) {final _that = this;
switch (_that) {
case _WardHomework() when $default != null:
return $default(_that.items,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardHomework implements WardHomework {
  const _WardHomework({ List<WardAssignment> items = const <WardAssignment>[], this.count = 0}): _items = items;
  factory _WardHomework.fromJson(Map<String, dynamic> json) => _$WardHomeworkFromJson(json);

 final  List<WardAssignment> _items;
@override@JsonKey() List<WardAssignment> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int count;

/// Create a copy of WardHomework
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardHomeworkCopyWith<_WardHomework> get copyWith => __$WardHomeworkCopyWithImpl<_WardHomework>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardHomeworkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardHomework&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),count);
}

@override
String toString() {
    return 'WardHomework(items: $items, count: $count)';
}


}

/// @nodoc
abstract mixin class _$WardHomeworkCopyWith<$Res> implements $WardHomeworkCopyWith<$Res> {
  factory _$WardHomeworkCopyWith(_WardHomework value, $Res Function(_WardHomework) _then) = __$WardHomeworkCopyWithImpl;
@override @useResult
$Res call({
 List<WardAssignment> items, int count
});




}
/// @nodoc
class __$WardHomeworkCopyWithImpl<$Res>
    implements _$WardHomeworkCopyWith<$Res> {
  __$WardHomeworkCopyWithImpl(this._self, this._then);

  final _WardHomework _self;
  final $Res Function(_WardHomework) _then;

/// Create a copy of WardHomework
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? count = null,}) {
  return _then(_WardHomework(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardAssignment>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WardAssignment {

 String get id; String get subject; String get title; String get description;@JsonKey(name: 'assignment_type') String get assignmentType;@JsonKey(name: 'teacher_name') String get teacherName;@JsonKey(name: 'assigned_date') String? get assignedDate;@JsonKey(name: 'due_date') String? get dueDate;@JsonKey(name: 'due_date_enabled') bool get dueDateEnabled;/// `pending`, `submitted`, `late`, `graded`, `returned`…
 String get status;@JsonKey(name: 'max_marks') num? get maxMarks;@JsonKey(name: 'marks_obtained') num? get marksObtained;
/// Create a copy of WardAssignment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardAssignmentCopyWith<WardAssignment> get copyWith => _$WardAssignmentCopyWithImpl<WardAssignment>(this as WardAssignment, _$identity);

  /// Serializes this WardAssignment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardAssignment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardAssignment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.assignmentType, _this.assignmentType) || other.assignmentType == _this.assignmentType)&&(identical(other.teacherName, _this.teacherName) || other.teacherName == _this.teacherName)&&(identical(other.assignedDate, _this.assignedDate) || other.assignedDate == _this.assignedDate)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.dueDateEnabled, _this.dueDateEnabled) || other.dueDateEnabled == _this.dueDateEnabled)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.maxMarks, _this.maxMarks) || other.maxMarks == _this.maxMarks)&&(identical(other.marksObtained, _this.marksObtained) || other.marksObtained == _this.marksObtained));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardAssignment;
  return Object.hash(runtimeType,_this.id,_this.subject,_this.title,_this.description,_this.assignmentType,_this.teacherName,_this.assignedDate,_this.dueDate,_this.dueDateEnabled,_this.status,_this.maxMarks,_this.marksObtained);
}

@override
String toString() {
  final _this = this as WardAssignment;
  return 'WardAssignment(id: ${_this.id}, subject: ${_this.subject}, title: ${_this.title}, description: ${_this.description}, assignmentType: ${_this.assignmentType}, teacherName: ${_this.teacherName}, assignedDate: ${_this.assignedDate}, dueDate: ${_this.dueDate}, dueDateEnabled: ${_this.dueDateEnabled}, status: ${_this.status}, maxMarks: ${_this.maxMarks}, marksObtained: ${_this.marksObtained})';
}


}

/// @nodoc
abstract mixin class $WardAssignmentCopyWith<$Res>  {
  factory $WardAssignmentCopyWith(WardAssignment value, $Res Function(WardAssignment) _then) = _$WardAssignmentCopyWithImpl;
@useResult
$Res call({
 String id, String subject, String title, String description,@JsonKey(name: 'assignment_type') String assignmentType,@JsonKey(name: 'teacher_name') String teacherName,@JsonKey(name: 'assigned_date') String? assignedDate,@JsonKey(name: 'due_date') String? dueDate,@JsonKey(name: 'due_date_enabled') bool dueDateEnabled, String status,@JsonKey(name: 'max_marks') num? maxMarks,@JsonKey(name: 'marks_obtained') num? marksObtained
});




}
/// @nodoc
class _$WardAssignmentCopyWithImpl<$Res>
    implements $WardAssignmentCopyWith<$Res> {
  _$WardAssignmentCopyWithImpl(this._self, this._then);

  final WardAssignment _self;
  final $Res Function(WardAssignment) _then;

/// Create a copy of WardAssignment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? subject = null,Object? title = null,Object? description = null,Object? assignmentType = null,Object? teacherName = null,Object? assignedDate = freezed,Object? dueDate = freezed,Object? dueDateEnabled = null,Object? status = null,Object? maxMarks = freezed,Object? marksObtained = freezed,}) {
  return _then(WardAssignment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,assignmentType: null == assignmentType ? _self.assignmentType : assignmentType // ignore: cast_nullable_to_non_nullable
as String,teacherName: null == teacherName ? _self.teacherName : teacherName // ignore: cast_nullable_to_non_nullable
as String,assignedDate: freezed == assignedDate ? _self.assignedDate : assignedDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,dueDateEnabled: null == dueDateEnabled ? _self.dueDateEnabled : dueDateEnabled // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,maxMarks: freezed == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as num?,marksObtained: freezed == marksObtained ? _self.marksObtained : marksObtained // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardAssignment].
extension WardAssignmentPatterns on WardAssignment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardAssignment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardAssignment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardAssignment value)  $default,){
final _that = this;
switch (_that) {
case _WardAssignment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardAssignment value)?  $default,){
final _that = this;
switch (_that) {
case _WardAssignment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String subject,  String title,  String description, @JsonKey(name: 'assignment_type')  String assignmentType, @JsonKey(name: 'teacher_name')  String teacherName, @JsonKey(name: 'assigned_date')  String? assignedDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'due_date_enabled')  bool dueDateEnabled,  String status, @JsonKey(name: 'max_marks')  num? maxMarks, @JsonKey(name: 'marks_obtained')  num? marksObtained)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardAssignment() when $default != null:
return $default(_that.id,_that.subject,_that.title,_that.description,_that.assignmentType,_that.teacherName,_that.assignedDate,_that.dueDate,_that.dueDateEnabled,_that.status,_that.maxMarks,_that.marksObtained);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String subject,  String title,  String description, @JsonKey(name: 'assignment_type')  String assignmentType, @JsonKey(name: 'teacher_name')  String teacherName, @JsonKey(name: 'assigned_date')  String? assignedDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'due_date_enabled')  bool dueDateEnabled,  String status, @JsonKey(name: 'max_marks')  num? maxMarks, @JsonKey(name: 'marks_obtained')  num? marksObtained)  $default,) {final _that = this;
switch (_that) {
case _WardAssignment():
return $default(_that.id,_that.subject,_that.title,_that.description,_that.assignmentType,_that.teacherName,_that.assignedDate,_that.dueDate,_that.dueDateEnabled,_that.status,_that.maxMarks,_that.marksObtained);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String subject,  String title,  String description, @JsonKey(name: 'assignment_type')  String assignmentType, @JsonKey(name: 'teacher_name')  String teacherName, @JsonKey(name: 'assigned_date')  String? assignedDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'due_date_enabled')  bool dueDateEnabled,  String status, @JsonKey(name: 'max_marks')  num? maxMarks, @JsonKey(name: 'marks_obtained')  num? marksObtained)?  $default,) {final _that = this;
switch (_that) {
case _WardAssignment() when $default != null:
return $default(_that.id,_that.subject,_that.title,_that.description,_that.assignmentType,_that.teacherName,_that.assignedDate,_that.dueDate,_that.dueDateEnabled,_that.status,_that.maxMarks,_that.marksObtained);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardAssignment extends WardAssignment {
  const _WardAssignment({required this.id, this.subject = '', this.title = '', this.description = '', @JsonKey(name: 'assignment_type') this.assignmentType = '', @JsonKey(name: 'teacher_name') this.teacherName = '', @JsonKey(name: 'assigned_date') this.assignedDate, @JsonKey(name: 'due_date') this.dueDate, @JsonKey(name: 'due_date_enabled') this.dueDateEnabled = true, this.status = 'pending', @JsonKey(name: 'max_marks') this.maxMarks, @JsonKey(name: 'marks_obtained') this.marksObtained}): super._();
  factory _WardAssignment.fromJson(Map<String, dynamic> json) => _$WardAssignmentFromJson(json);

@override final  String id;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'assignment_type') final  String assignmentType;
@override@JsonKey(name: 'teacher_name') final  String teacherName;
@override@JsonKey(name: 'assigned_date') final  String? assignedDate;
@override@JsonKey(name: 'due_date') final  String? dueDate;
@override@JsonKey(name: 'due_date_enabled') final  bool dueDateEnabled;
/// `pending`, `submitted`, `late`, `graded`, `returned`…
@override@JsonKey() final  String status;
@override@JsonKey(name: 'max_marks') final  num? maxMarks;
@override@JsonKey(name: 'marks_obtained') final  num? marksObtained;

/// Create a copy of WardAssignment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardAssignmentCopyWith<_WardAssignment> get copyWith => __$WardAssignmentCopyWithImpl<_WardAssignment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardAssignmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardAssignment&&(identical(other.id, id) || other.id == id)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.assignmentType, assignmentType) || other.assignmentType == assignmentType)&&(identical(other.teacherName, teacherName) || other.teacherName == teacherName)&&(identical(other.assignedDate, assignedDate) || other.assignedDate == assignedDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.dueDateEnabled, dueDateEnabled) || other.dueDateEnabled == dueDateEnabled)&&(identical(other.status, status) || other.status == status)&&(identical(other.maxMarks, maxMarks) || other.maxMarks == maxMarks)&&(identical(other.marksObtained, marksObtained) || other.marksObtained == marksObtained));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,subject,title,description,assignmentType,teacherName,assignedDate,dueDate,dueDateEnabled,status,maxMarks,marksObtained);
}

@override
String toString() {
    return 'WardAssignment(id: $id, subject: $subject, title: $title, description: $description, assignmentType: $assignmentType, teacherName: $teacherName, assignedDate: $assignedDate, dueDate: $dueDate, dueDateEnabled: $dueDateEnabled, status: $status, maxMarks: $maxMarks, marksObtained: $marksObtained)';
}


}

/// @nodoc
abstract mixin class _$WardAssignmentCopyWith<$Res> implements $WardAssignmentCopyWith<$Res> {
  factory _$WardAssignmentCopyWith(_WardAssignment value, $Res Function(_WardAssignment) _then) = __$WardAssignmentCopyWithImpl;
@override @useResult
$Res call({
 String id, String subject, String title, String description,@JsonKey(name: 'assignment_type') String assignmentType,@JsonKey(name: 'teacher_name') String teacherName,@JsonKey(name: 'assigned_date') String? assignedDate,@JsonKey(name: 'due_date') String? dueDate,@JsonKey(name: 'due_date_enabled') bool dueDateEnabled, String status,@JsonKey(name: 'max_marks') num? maxMarks,@JsonKey(name: 'marks_obtained') num? marksObtained
});




}
/// @nodoc
class __$WardAssignmentCopyWithImpl<$Res>
    implements _$WardAssignmentCopyWith<$Res> {
  __$WardAssignmentCopyWithImpl(this._self, this._then);

  final _WardAssignment _self;
  final $Res Function(_WardAssignment) _then;

/// Create a copy of WardAssignment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? subject = null,Object? title = null,Object? description = null,Object? assignmentType = null,Object? teacherName = null,Object? assignedDate = freezed,Object? dueDate = freezed,Object? dueDateEnabled = null,Object? status = null,Object? maxMarks = freezed,Object? marksObtained = freezed,}) {
  return _then(_WardAssignment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,assignmentType: null == assignmentType ? _self.assignmentType : assignmentType // ignore: cast_nullable_to_non_nullable
as String,teacherName: null == teacherName ? _self.teacherName : teacherName // ignore: cast_nullable_to_non_nullable
as String,assignedDate: freezed == assignedDate ? _self.assignedDate : assignedDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,dueDateEnabled: null == dueDateEnabled ? _self.dueDateEnabled : dueDateEnabled // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,maxMarks: freezed == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as num?,marksObtained: freezed == marksObtained ? _self.marksObtained : marksObtained // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$WardExams {

 List<ExamSchedule> get items;
/// Create a copy of WardExams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardExamsCopyWith<WardExams> get copyWith => _$WardExamsCopyWithImpl<WardExams>(this as WardExams, _$identity);

  /// Serializes this WardExams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardExams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardExams&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardExams;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as WardExams;
  return 'WardExams(items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $WardExamsCopyWith<$Res>  {
  factory $WardExamsCopyWith(WardExams value, $Res Function(WardExams) _then) = _$WardExamsCopyWithImpl;
@useResult
$Res call({
 List<ExamSchedule> items
});




}
/// @nodoc
class _$WardExamsCopyWithImpl<$Res>
    implements $WardExamsCopyWith<$Res> {
  _$WardExamsCopyWithImpl(this._self, this._then);

  final WardExams _self;
  final $Res Function(WardExams) _then;

/// Create a copy of WardExams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(WardExams(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ExamSchedule>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardExams].
extension WardExamsPatterns on WardExams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardExams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardExams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardExams value)  $default,){
final _that = this;
switch (_that) {
case _WardExams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardExams value)?  $default,){
final _that = this;
switch (_that) {
case _WardExams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ExamSchedule> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardExams() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ExamSchedule> items)  $default,) {final _that = this;
switch (_that) {
case _WardExams():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ExamSchedule> items)?  $default,) {final _that = this;
switch (_that) {
case _WardExams() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardExams implements WardExams {
  const _WardExams({ List<ExamSchedule> items = const <ExamSchedule>[]}): _items = items;
  factory _WardExams.fromJson(Map<String, dynamic> json) => _$WardExamsFromJson(json);

 final  List<ExamSchedule> _items;
@override@JsonKey() List<ExamSchedule> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of WardExams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardExamsCopyWith<_WardExams> get copyWith => __$WardExamsCopyWithImpl<_WardExams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardExamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardExams&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'WardExams(items: $items)';
}


}

/// @nodoc
abstract mixin class _$WardExamsCopyWith<$Res> implements $WardExamsCopyWith<$Res> {
  factory _$WardExamsCopyWith(_WardExams value, $Res Function(_WardExams) _then) = __$WardExamsCopyWithImpl;
@override @useResult
$Res call({
 List<ExamSchedule> items
});




}
/// @nodoc
class __$WardExamsCopyWithImpl<$Res>
    implements _$WardExamsCopyWith<$Res> {
  __$WardExamsCopyWithImpl(this._self, this._then);

  final _WardExams _self;
  final $Res Function(_WardExams) _then;

/// Create a copy of WardExams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_WardExams(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ExamSchedule>,
  ));
}


}


/// @nodoc
mixin _$ExamSchedule {

 int get id; String get name;@JsonKey(name: 'assessment_group') String get assessmentGroup;@JsonKey(name: 'academic_term') String get academicTerm;@JsonKey(name: 'start_date') String? get startDate;@JsonKey(name: 'end_date') String? get endDate;/// False for a class assessment sat in a normal lesson (no time to give).
@JsonKey(name: 'has_explicit_times') bool get hasExplicitTimes;/// The college's note, one point per line.
 String get note; List<ExamSitting> get exams;
/// Create a copy of ExamSchedule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamScheduleCopyWith<ExamSchedule> get copyWith => _$ExamScheduleCopyWithImpl<ExamSchedule>(this as ExamSchedule, _$identity);

  /// Serializes this ExamSchedule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExamSchedule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamSchedule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.assessmentGroup, _this.assessmentGroup) || other.assessmentGroup == _this.assessmentGroup)&&(identical(other.academicTerm, _this.academicTerm) || other.academicTerm == _this.academicTerm)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.hasExplicitTimes, _this.hasExplicitTimes) || other.hasExplicitTimes == _this.hasExplicitTimes)&&(identical(other.note, _this.note) || other.note == _this.note)&&const DeepCollectionEquality().equals(other.exams, _this.exams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExamSchedule;
  return Object.hash(runtimeType,_this.id,_this.name,_this.assessmentGroup,_this.academicTerm,_this.startDate,_this.endDate,_this.hasExplicitTimes,_this.note,const DeepCollectionEquality().hash(_this.exams));
}

@override
String toString() {
  final _this = this as ExamSchedule;
  return 'ExamSchedule(id: ${_this.id}, name: ${_this.name}, assessmentGroup: ${_this.assessmentGroup}, academicTerm: ${_this.academicTerm}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, hasExplicitTimes: ${_this.hasExplicitTimes}, note: ${_this.note}, exams: ${_this.exams})';
}


}

/// @nodoc
abstract mixin class $ExamScheduleCopyWith<$Res>  {
  factory $ExamScheduleCopyWith(ExamSchedule value, $Res Function(ExamSchedule) _then) = _$ExamScheduleCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'assessment_group') String assessmentGroup,@JsonKey(name: 'academic_term') String academicTerm,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'end_date') String? endDate,@JsonKey(name: 'has_explicit_times') bool hasExplicitTimes, String note, List<ExamSitting> exams
});




}
/// @nodoc
class _$ExamScheduleCopyWithImpl<$Res>
    implements $ExamScheduleCopyWith<$Res> {
  _$ExamScheduleCopyWithImpl(this._self, this._then);

  final ExamSchedule _self;
  final $Res Function(ExamSchedule) _then;

/// Create a copy of ExamSchedule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? assessmentGroup = null,Object? academicTerm = null,Object? startDate = freezed,Object? endDate = freezed,Object? hasExplicitTimes = null,Object? note = null,Object? exams = null,}) {
  return _then(ExamSchedule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,assessmentGroup: null == assessmentGroup ? _self.assessmentGroup : assessmentGroup // ignore: cast_nullable_to_non_nullable
as String,academicTerm: null == academicTerm ? _self.academicTerm : academicTerm // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,hasExplicitTimes: null == hasExplicitTimes ? _self.hasExplicitTimes : hasExplicitTimes // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,exams: null == exams ? _self.exams : exams // ignore: cast_nullable_to_non_nullable
as List<ExamSitting>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamSchedule].
extension ExamSchedulePatterns on ExamSchedule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamSchedule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamSchedule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamSchedule value)  $default,){
final _that = this;
switch (_that) {
case _ExamSchedule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamSchedule value)?  $default,){
final _that = this;
switch (_that) {
case _ExamSchedule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'assessment_group')  String assessmentGroup, @JsonKey(name: 'academic_term')  String academicTerm, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate, @JsonKey(name: 'has_explicit_times')  bool hasExplicitTimes,  String note,  List<ExamSitting> exams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamSchedule() when $default != null:
return $default(_that.id,_that.name,_that.assessmentGroup,_that.academicTerm,_that.startDate,_that.endDate,_that.hasExplicitTimes,_that.note,_that.exams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'assessment_group')  String assessmentGroup, @JsonKey(name: 'academic_term')  String academicTerm, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate, @JsonKey(name: 'has_explicit_times')  bool hasExplicitTimes,  String note,  List<ExamSitting> exams)  $default,) {final _that = this;
switch (_that) {
case _ExamSchedule():
return $default(_that.id,_that.name,_that.assessmentGroup,_that.academicTerm,_that.startDate,_that.endDate,_that.hasExplicitTimes,_that.note,_that.exams);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'assessment_group')  String assessmentGroup, @JsonKey(name: 'academic_term')  String academicTerm, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate, @JsonKey(name: 'has_explicit_times')  bool hasExplicitTimes,  String note,  List<ExamSitting> exams)?  $default,) {final _that = this;
switch (_that) {
case _ExamSchedule() when $default != null:
return $default(_that.id,_that.name,_that.assessmentGroup,_that.academicTerm,_that.startDate,_that.endDate,_that.hasExplicitTimes,_that.note,_that.exams);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamSchedule implements ExamSchedule {
  const _ExamSchedule({required this.id, this.name = '', @JsonKey(name: 'assessment_group') this.assessmentGroup = '', @JsonKey(name: 'academic_term') this.academicTerm = '', @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'end_date') this.endDate, @JsonKey(name: 'has_explicit_times') this.hasExplicitTimes = true, this.note = '',  List<ExamSitting> exams = const <ExamSitting>[]}): _exams = exams;
  factory _ExamSchedule.fromJson(Map<String, dynamic> json) => _$ExamScheduleFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'assessment_group') final  String assessmentGroup;
@override@JsonKey(name: 'academic_term') final  String academicTerm;
@override@JsonKey(name: 'start_date') final  String? startDate;
@override@JsonKey(name: 'end_date') final  String? endDate;
/// False for a class assessment sat in a normal lesson (no time to give).
@override@JsonKey(name: 'has_explicit_times') final  bool hasExplicitTimes;
/// The college's note, one point per line.
@override@JsonKey() final  String note;
 final  List<ExamSitting> _exams;
@override@JsonKey() List<ExamSitting> get exams {
  if (_exams is EqualUnmodifiableListView) return _exams;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exams);
}


/// Create a copy of ExamSchedule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamScheduleCopyWith<_ExamSchedule> get copyWith => __$ExamScheduleCopyWithImpl<_ExamSchedule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamScheduleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamSchedule&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.assessmentGroup, assessmentGroup) || other.assessmentGroup == assessmentGroup)&&(identical(other.academicTerm, academicTerm) || other.academicTerm == academicTerm)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.hasExplicitTimes, hasExplicitTimes) || other.hasExplicitTimes == hasExplicitTimes)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other.exams, _exams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,assessmentGroup,academicTerm,startDate,endDate,hasExplicitTimes,note,const DeepCollectionEquality().hash(_exams));
}

@override
String toString() {
    return 'ExamSchedule(id: $id, name: $name, assessmentGroup: $assessmentGroup, academicTerm: $academicTerm, startDate: $startDate, endDate: $endDate, hasExplicitTimes: $hasExplicitTimes, note: $note, exams: $exams)';
}


}

/// @nodoc
abstract mixin class _$ExamScheduleCopyWith<$Res> implements $ExamScheduleCopyWith<$Res> {
  factory _$ExamScheduleCopyWith(_ExamSchedule value, $Res Function(_ExamSchedule) _then) = __$ExamScheduleCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'assessment_group') String assessmentGroup,@JsonKey(name: 'academic_term') String academicTerm,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'end_date') String? endDate,@JsonKey(name: 'has_explicit_times') bool hasExplicitTimes, String note, List<ExamSitting> exams
});




}
/// @nodoc
class __$ExamScheduleCopyWithImpl<$Res>
    implements _$ExamScheduleCopyWith<$Res> {
  __$ExamScheduleCopyWithImpl(this._self, this._then);

  final _ExamSchedule _self;
  final $Res Function(_ExamSchedule) _then;

/// Create a copy of ExamSchedule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? assessmentGroup = null,Object? academicTerm = null,Object? startDate = freezed,Object? endDate = freezed,Object? hasExplicitTimes = null,Object? note = null,Object? exams = null,}) {
  return _then(_ExamSchedule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,assessmentGroup: null == assessmentGroup ? _self.assessmentGroup : assessmentGroup // ignore: cast_nullable_to_non_nullable
as String,academicTerm: null == academicTerm ? _self.academicTerm : academicTerm // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,hasExplicitTimes: null == hasExplicitTimes ? _self.hasExplicitTimes : hasExplicitTimes // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,exams: null == exams ? _self._exams : exams // ignore: cast_nullable_to_non_nullable
as List<ExamSitting>,
  ));
}


}


/// @nodoc
mixin _$ExamSitting {

 int get id; String get date; String get subject;@JsonKey(name: 'start_time') String? get startTime;@JsonKey(name: 'end_time') String? get endTime;@JsonKey(name: 'duration_minutes') int? get durationMinutes; String get room;
/// Create a copy of ExamSitting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamSittingCopyWith<ExamSitting> get copyWith => _$ExamSittingCopyWithImpl<ExamSitting>(this as ExamSitting, _$identity);

  /// Serializes this ExamSitting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExamSitting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamSitting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.room, _this.room) || other.room == _this.room));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExamSitting;
  return Object.hash(runtimeType,_this.id,_this.date,_this.subject,_this.startTime,_this.endTime,_this.durationMinutes,_this.room);
}

@override
String toString() {
  final _this = this as ExamSitting;
  return 'ExamSitting(id: ${_this.id}, date: ${_this.date}, subject: ${_this.subject}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, durationMinutes: ${_this.durationMinutes}, room: ${_this.room})';
}


}

/// @nodoc
abstract mixin class $ExamSittingCopyWith<$Res>  {
  factory $ExamSittingCopyWith(ExamSitting value, $Res Function(ExamSitting) _then) = _$ExamSittingCopyWithImpl;
@useResult
$Res call({
 int id, String date, String subject,@JsonKey(name: 'start_time') String? startTime,@JsonKey(name: 'end_time') String? endTime,@JsonKey(name: 'duration_minutes') int? durationMinutes, String room
});




}
/// @nodoc
class _$ExamSittingCopyWithImpl<$Res>
    implements $ExamSittingCopyWith<$Res> {
  _$ExamSittingCopyWithImpl(this._self, this._then);

  final ExamSitting _self;
  final $Res Function(ExamSitting) _then;

/// Create a copy of ExamSitting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? subject = null,Object? startTime = freezed,Object? endTime = freezed,Object? durationMinutes = freezed,Object? room = null,}) {
  return _then(ExamSitting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,room: null == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamSitting].
extension ExamSittingPatterns on ExamSitting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamSitting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamSitting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamSitting value)  $default,){
final _that = this;
switch (_that) {
case _ExamSitting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamSitting value)?  $default,){
final _that = this;
switch (_that) {
case _ExamSitting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String date,  String subject, @JsonKey(name: 'start_time')  String? startTime, @JsonKey(name: 'end_time')  String? endTime, @JsonKey(name: 'duration_minutes')  int? durationMinutes,  String room)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamSitting() when $default != null:
return $default(_that.id,_that.date,_that.subject,_that.startTime,_that.endTime,_that.durationMinutes,_that.room);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String date,  String subject, @JsonKey(name: 'start_time')  String? startTime, @JsonKey(name: 'end_time')  String? endTime, @JsonKey(name: 'duration_minutes')  int? durationMinutes,  String room)  $default,) {final _that = this;
switch (_that) {
case _ExamSitting():
return $default(_that.id,_that.date,_that.subject,_that.startTime,_that.endTime,_that.durationMinutes,_that.room);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String date,  String subject, @JsonKey(name: 'start_time')  String? startTime, @JsonKey(name: 'end_time')  String? endTime, @JsonKey(name: 'duration_minutes')  int? durationMinutes,  String room)?  $default,) {final _that = this;
switch (_that) {
case _ExamSitting() when $default != null:
return $default(_that.id,_that.date,_that.subject,_that.startTime,_that.endTime,_that.durationMinutes,_that.room);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamSitting implements ExamSitting {
  const _ExamSitting({required this.id, required this.date, this.subject = '', @JsonKey(name: 'start_time') this.startTime, @JsonKey(name: 'end_time') this.endTime, @JsonKey(name: 'duration_minutes') this.durationMinutes, this.room = ''});
  factory _ExamSitting.fromJson(Map<String, dynamic> json) => _$ExamSittingFromJson(json);

@override final  int id;
@override final  String date;
@override@JsonKey() final  String subject;
@override@JsonKey(name: 'start_time') final  String? startTime;
@override@JsonKey(name: 'end_time') final  String? endTime;
@override@JsonKey(name: 'duration_minutes') final  int? durationMinutes;
@override@JsonKey() final  String room;

/// Create a copy of ExamSitting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamSittingCopyWith<_ExamSitting> get copyWith => __$ExamSittingCopyWithImpl<_ExamSitting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamSittingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamSitting&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.room, room) || other.room == room));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,subject,startTime,endTime,durationMinutes,room);
}

@override
String toString() {
    return 'ExamSitting(id: $id, date: $date, subject: $subject, startTime: $startTime, endTime: $endTime, durationMinutes: $durationMinutes, room: $room)';
}


}

/// @nodoc
abstract mixin class _$ExamSittingCopyWith<$Res> implements $ExamSittingCopyWith<$Res> {
  factory _$ExamSittingCopyWith(_ExamSitting value, $Res Function(_ExamSitting) _then) = __$ExamSittingCopyWithImpl;
@override @useResult
$Res call({
 int id, String date, String subject,@JsonKey(name: 'start_time') String? startTime,@JsonKey(name: 'end_time') String? endTime,@JsonKey(name: 'duration_minutes') int? durationMinutes, String room
});




}
/// @nodoc
class __$ExamSittingCopyWithImpl<$Res>
    implements _$ExamSittingCopyWith<$Res> {
  __$ExamSittingCopyWithImpl(this._self, this._then);

  final _ExamSitting _self;
  final $Res Function(_ExamSitting) _then;

/// Create a copy of ExamSitting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? subject = null,Object? startTime = freezed,Object? endTime = freezed,Object? durationMinutes = freezed,Object? room = null,}) {
  return _then(_ExamSitting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,room: null == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardChallans {

 List<ChildChallan> get results;
/// Create a copy of WardChallans
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardChallansCopyWith<WardChallans> get copyWith => _$WardChallansCopyWithImpl<WardChallans>(this as WardChallans, _$identity);

  /// Serializes this WardChallans to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardChallans;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardChallans&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardChallans;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as WardChallans;
  return 'WardChallans(results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $WardChallansCopyWith<$Res>  {
  factory $WardChallansCopyWith(WardChallans value, $Res Function(WardChallans) _then) = _$WardChallansCopyWithImpl;
@useResult
$Res call({
 List<ChildChallan> results
});




}
/// @nodoc
class _$WardChallansCopyWithImpl<$Res>
    implements $WardChallansCopyWith<$Res> {
  _$WardChallansCopyWithImpl(this._self, this._then);

  final WardChallans _self;
  final $Res Function(WardChallans) _then;

/// Create a copy of WardChallans
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,}) {
  return _then(WardChallans(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<ChildChallan>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardChallans].
extension WardChallansPatterns on WardChallans {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardChallans value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardChallans() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardChallans value)  $default,){
final _that = this;
switch (_that) {
case _WardChallans():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardChallans value)?  $default,){
final _that = this;
switch (_that) {
case _WardChallans() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ChildChallan> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardChallans() when $default != null:
return $default(_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ChildChallan> results)  $default,) {final _that = this;
switch (_that) {
case _WardChallans():
return $default(_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ChildChallan> results)?  $default,) {final _that = this;
switch (_that) {
case _WardChallans() when $default != null:
return $default(_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardChallans implements WardChallans {
  const _WardChallans({ List<ChildChallan> results = const <ChildChallan>[]}): _results = results;
  factory _WardChallans.fromJson(Map<String, dynamic> json) => _$WardChallansFromJson(json);

 final  List<ChildChallan> _results;
@override@JsonKey() List<ChildChallan> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of WardChallans
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardChallansCopyWith<_WardChallans> get copyWith => __$WardChallansCopyWithImpl<_WardChallans>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardChallansToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardChallans&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'WardChallans(results: $results)';
}


}

/// @nodoc
abstract mixin class _$WardChallansCopyWith<$Res> implements $WardChallansCopyWith<$Res> {
  factory _$WardChallansCopyWith(_WardChallans value, $Res Function(_WardChallans) _then) = __$WardChallansCopyWithImpl;
@override @useResult
$Res call({
 List<ChildChallan> results
});




}
/// @nodoc
class __$WardChallansCopyWithImpl<$Res>
    implements _$WardChallansCopyWith<$Res> {
  __$WardChallansCopyWithImpl(this._self, this._then);

  final _WardChallans _self;
  final $Res Function(_WardChallans) _then;

/// Create a copy of WardChallans
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,}) {
  return _then(_WardChallans(
results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<ChildChallan>,
  ));
}


}


/// @nodoc
mixin _$ChildChallan {

 int get id;@JsonKey(name: 'voucher_no') String get voucherNo;@JsonKey(name: 'fee_title') String get feeTitle;@JsonKey(name: 'issue_date') String? get issueDate;@JsonKey(name: 'due_date') String? get dueDate;@JsonKey(name: 'expiry_date') String? get expiryDate;@JsonKey(name: 'bank_name') String get bankName;@JsonKey(name: 'total_fee') num get totalFee;@JsonKey(name: 'has_pdf') bool get hasPdf;
/// Create a copy of ChildChallan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChildChallanCopyWith<ChildChallan> get copyWith => _$ChildChallanCopyWithImpl<ChildChallan>(this as ChildChallan, _$identity);

  /// Serializes this ChildChallan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChildChallan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChildChallan&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.voucherNo, _this.voucherNo) || other.voucherNo == _this.voucherNo)&&(identical(other.feeTitle, _this.feeTitle) || other.feeTitle == _this.feeTitle)&&(identical(other.issueDate, _this.issueDate) || other.issueDate == _this.issueDate)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate)&&(identical(other.bankName, _this.bankName) || other.bankName == _this.bankName)&&(identical(other.totalFee, _this.totalFee) || other.totalFee == _this.totalFee)&&(identical(other.hasPdf, _this.hasPdf) || other.hasPdf == _this.hasPdf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChildChallan;
  return Object.hash(runtimeType,_this.id,_this.voucherNo,_this.feeTitle,_this.issueDate,_this.dueDate,_this.expiryDate,_this.bankName,_this.totalFee,_this.hasPdf);
}

@override
String toString() {
  final _this = this as ChildChallan;
  return 'ChildChallan(id: ${_this.id}, voucherNo: ${_this.voucherNo}, feeTitle: ${_this.feeTitle}, issueDate: ${_this.issueDate}, dueDate: ${_this.dueDate}, expiryDate: ${_this.expiryDate}, bankName: ${_this.bankName}, totalFee: ${_this.totalFee}, hasPdf: ${_this.hasPdf})';
}


}

/// @nodoc
abstract mixin class $ChildChallanCopyWith<$Res>  {
  factory $ChildChallanCopyWith(ChildChallan value, $Res Function(ChildChallan) _then) = _$ChildChallanCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'voucher_no') String voucherNo,@JsonKey(name: 'fee_title') String feeTitle,@JsonKey(name: 'issue_date') String? issueDate,@JsonKey(name: 'due_date') String? dueDate,@JsonKey(name: 'expiry_date') String? expiryDate,@JsonKey(name: 'bank_name') String bankName,@JsonKey(name: 'total_fee') num totalFee,@JsonKey(name: 'has_pdf') bool hasPdf
});




}
/// @nodoc
class _$ChildChallanCopyWithImpl<$Res>
    implements $ChildChallanCopyWith<$Res> {
  _$ChildChallanCopyWithImpl(this._self, this._then);

  final ChildChallan _self;
  final $Res Function(ChildChallan) _then;

/// Create a copy of ChildChallan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? voucherNo = null,Object? feeTitle = null,Object? issueDate = freezed,Object? dueDate = freezed,Object? expiryDate = freezed,Object? bankName = null,Object? totalFee = null,Object? hasPdf = null,}) {
  return _then(ChildChallan(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,voucherNo: null == voucherNo ? _self.voucherNo : voucherNo // ignore: cast_nullable_to_non_nullable
as String,feeTitle: null == feeTitle ? _self.feeTitle : feeTitle // ignore: cast_nullable_to_non_nullable
as String,issueDate: freezed == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,totalFee: null == totalFee ? _self.totalFee : totalFee // ignore: cast_nullable_to_non_nullable
as num,hasPdf: null == hasPdf ? _self.hasPdf : hasPdf // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChildChallan].
extension ChildChallanPatterns on ChildChallan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChildChallan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChildChallan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChildChallan value)  $default,){
final _that = this;
switch (_that) {
case _ChildChallan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChildChallan value)?  $default,){
final _that = this;
switch (_that) {
case _ChildChallan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'voucher_no')  String voucherNo, @JsonKey(name: 'fee_title')  String feeTitle, @JsonKey(name: 'issue_date')  String? issueDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'expiry_date')  String? expiryDate, @JsonKey(name: 'bank_name')  String bankName, @JsonKey(name: 'total_fee')  num totalFee, @JsonKey(name: 'has_pdf')  bool hasPdf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChildChallan() when $default != null:
return $default(_that.id,_that.voucherNo,_that.feeTitle,_that.issueDate,_that.dueDate,_that.expiryDate,_that.bankName,_that.totalFee,_that.hasPdf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'voucher_no')  String voucherNo, @JsonKey(name: 'fee_title')  String feeTitle, @JsonKey(name: 'issue_date')  String? issueDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'expiry_date')  String? expiryDate, @JsonKey(name: 'bank_name')  String bankName, @JsonKey(name: 'total_fee')  num totalFee, @JsonKey(name: 'has_pdf')  bool hasPdf)  $default,) {final _that = this;
switch (_that) {
case _ChildChallan():
return $default(_that.id,_that.voucherNo,_that.feeTitle,_that.issueDate,_that.dueDate,_that.expiryDate,_that.bankName,_that.totalFee,_that.hasPdf);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'voucher_no')  String voucherNo, @JsonKey(name: 'fee_title')  String feeTitle, @JsonKey(name: 'issue_date')  String? issueDate, @JsonKey(name: 'due_date')  String? dueDate, @JsonKey(name: 'expiry_date')  String? expiryDate, @JsonKey(name: 'bank_name')  String bankName, @JsonKey(name: 'total_fee')  num totalFee, @JsonKey(name: 'has_pdf')  bool hasPdf)?  $default,) {final _that = this;
switch (_that) {
case _ChildChallan() when $default != null:
return $default(_that.id,_that.voucherNo,_that.feeTitle,_that.issueDate,_that.dueDate,_that.expiryDate,_that.bankName,_that.totalFee,_that.hasPdf);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChildChallan implements ChildChallan {
  const _ChildChallan({required this.id, @JsonKey(name: 'voucher_no') this.voucherNo = '', @JsonKey(name: 'fee_title') this.feeTitle = '', @JsonKey(name: 'issue_date') this.issueDate, @JsonKey(name: 'due_date') this.dueDate, @JsonKey(name: 'expiry_date') this.expiryDate, @JsonKey(name: 'bank_name') this.bankName = '', @JsonKey(name: 'total_fee') this.totalFee = 0, @JsonKey(name: 'has_pdf') this.hasPdf = false});
  factory _ChildChallan.fromJson(Map<String, dynamic> json) => _$ChildChallanFromJson(json);

@override final  int id;
@override@JsonKey(name: 'voucher_no') final  String voucherNo;
@override@JsonKey(name: 'fee_title') final  String feeTitle;
@override@JsonKey(name: 'issue_date') final  String? issueDate;
@override@JsonKey(name: 'due_date') final  String? dueDate;
@override@JsonKey(name: 'expiry_date') final  String? expiryDate;
@override@JsonKey(name: 'bank_name') final  String bankName;
@override@JsonKey(name: 'total_fee') final  num totalFee;
@override@JsonKey(name: 'has_pdf') final  bool hasPdf;

/// Create a copy of ChildChallan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChildChallanCopyWith<_ChildChallan> get copyWith => __$ChildChallanCopyWithImpl<_ChildChallan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChildChallanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChildChallan&&(identical(other.id, id) || other.id == id)&&(identical(other.voucherNo, voucherNo) || other.voucherNo == voucherNo)&&(identical(other.feeTitle, feeTitle) || other.feeTitle == feeTitle)&&(identical(other.issueDate, issueDate) || other.issueDate == issueDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.totalFee, totalFee) || other.totalFee == totalFee)&&(identical(other.hasPdf, hasPdf) || other.hasPdf == hasPdf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,voucherNo,feeTitle,issueDate,dueDate,expiryDate,bankName,totalFee,hasPdf);
}

@override
String toString() {
    return 'ChildChallan(id: $id, voucherNo: $voucherNo, feeTitle: $feeTitle, issueDate: $issueDate, dueDate: $dueDate, expiryDate: $expiryDate, bankName: $bankName, totalFee: $totalFee, hasPdf: $hasPdf)';
}


}

/// @nodoc
abstract mixin class _$ChildChallanCopyWith<$Res> implements $ChildChallanCopyWith<$Res> {
  factory _$ChildChallanCopyWith(_ChildChallan value, $Res Function(_ChildChallan) _then) = __$ChildChallanCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'voucher_no') String voucherNo,@JsonKey(name: 'fee_title') String feeTitle,@JsonKey(name: 'issue_date') String? issueDate,@JsonKey(name: 'due_date') String? dueDate,@JsonKey(name: 'expiry_date') String? expiryDate,@JsonKey(name: 'bank_name') String bankName,@JsonKey(name: 'total_fee') num totalFee,@JsonKey(name: 'has_pdf') bool hasPdf
});




}
/// @nodoc
class __$ChildChallanCopyWithImpl<$Res>
    implements _$ChildChallanCopyWith<$Res> {
  __$ChildChallanCopyWithImpl(this._self, this._then);

  final _ChildChallan _self;
  final $Res Function(_ChildChallan) _then;

/// Create a copy of ChildChallan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? voucherNo = null,Object? feeTitle = null,Object? issueDate = freezed,Object? dueDate = freezed,Object? expiryDate = freezed,Object? bankName = null,Object? totalFee = null,Object? hasPdf = null,}) {
  return _then(_ChildChallan(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,voucherNo: null == voucherNo ? _self.voucherNo : voucherNo // ignore: cast_nullable_to_non_nullable
as String,feeTitle: null == feeTitle ? _self.feeTitle : feeTitle // ignore: cast_nullable_to_non_nullable
as String,issueDate: freezed == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,totalFee: null == totalFee ? _self.totalFee : totalFee // ignore: cast_nullable_to_non_nullable
as num,hasPdf: null == hasPdf ? _self.hasPdf : hasPdf // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardCrp {

 List<CrpPlace> get places; bool get blocked;
/// Create a copy of WardCrp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardCrpCopyWith<WardCrp> get copyWith => _$WardCrpCopyWithImpl<WardCrp>(this as WardCrp, _$identity);

  /// Serializes this WardCrp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardCrp;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardCrp&&const DeepCollectionEquality().equals(other.places, _this.places)&&(identical(other.blocked, _this.blocked) || other.blocked == _this.blocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardCrp;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.places),_this.blocked);
}

@override
String toString() {
  final _this = this as WardCrp;
  return 'WardCrp(places: ${_this.places}, blocked: ${_this.blocked})';
}


}

/// @nodoc
abstract mixin class $WardCrpCopyWith<$Res>  {
  factory $WardCrpCopyWith(WardCrp value, $Res Function(WardCrp) _then) = _$WardCrpCopyWithImpl;
@useResult
$Res call({
 List<CrpPlace> places, bool blocked
});




}
/// @nodoc
class _$WardCrpCopyWithImpl<$Res>
    implements $WardCrpCopyWith<$Res> {
  _$WardCrpCopyWithImpl(this._self, this._then);

  final WardCrp _self;
  final $Res Function(WardCrp) _then;

/// Create a copy of WardCrp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? places = null,Object? blocked = null,}) {
  return _then(WardCrp(
places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as List<CrpPlace>,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardCrp].
extension WardCrpPatterns on WardCrp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardCrp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardCrp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardCrp value)  $default,){
final _that = this;
switch (_that) {
case _WardCrp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardCrp value)?  $default,){
final _that = this;
switch (_that) {
case _WardCrp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CrpPlace> places,  bool blocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardCrp() when $default != null:
return $default(_that.places,_that.blocked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CrpPlace> places,  bool blocked)  $default,) {final _that = this;
switch (_that) {
case _WardCrp():
return $default(_that.places,_that.blocked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CrpPlace> places,  bool blocked)?  $default,) {final _that = this;
switch (_that) {
case _WardCrp() when $default != null:
return $default(_that.places,_that.blocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardCrp implements WardCrp {
  const _WardCrp({ List<CrpPlace> places = const <CrpPlace>[], this.blocked = false}): _places = places;
  factory _WardCrp.fromJson(Map<String, dynamic> json) => _$WardCrpFromJson(json);

 final  List<CrpPlace> _places;
@override@JsonKey() List<CrpPlace> get places {
  if (_places is EqualUnmodifiableListView) return _places;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_places);
}

@override@JsonKey() final  bool blocked;

/// Create a copy of WardCrp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardCrpCopyWith<_WardCrp> get copyWith => __$WardCrpCopyWithImpl<_WardCrp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardCrpToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardCrp&&const DeepCollectionEquality().equals(other.places, _places)&&(identical(other.blocked, blocked) || other.blocked == blocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_places),blocked);
}

@override
String toString() {
    return 'WardCrp(places: $places, blocked: $blocked)';
}


}

/// @nodoc
abstract mixin class _$WardCrpCopyWith<$Res> implements $WardCrpCopyWith<$Res> {
  factory _$WardCrpCopyWith(_WardCrp value, $Res Function(_WardCrp) _then) = __$WardCrpCopyWithImpl;
@override @useResult
$Res call({
 List<CrpPlace> places, bool blocked
});




}
/// @nodoc
class __$WardCrpCopyWithImpl<$Res>
    implements _$WardCrpCopyWith<$Res> {
  __$WardCrpCopyWithImpl(this._self, this._then);

  final _WardCrp _self;
  final $Res Function(_WardCrp) _then;

/// Create a copy of WardCrp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? places = null,Object? blocked = null,}) {
  return _then(_WardCrp(
places: null == places ? _self._places : places // ignore: cast_nullable_to_non_nullable
as List<CrpPlace>,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
