// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_discipline.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentDiscipline {

 List<DisciplineRecord> get items; int get count;
/// Create a copy of StudentDiscipline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentDisciplineCopyWith<StudentDiscipline> get copyWith => _$StudentDisciplineCopyWithImpl<StudentDiscipline>(this as StudentDiscipline, _$identity);

  /// Serializes this StudentDiscipline to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentDiscipline;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentDiscipline&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentDiscipline;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.count);
}

@override
String toString() {
  final _this = this as StudentDiscipline;
  return 'StudentDiscipline(items: ${_this.items}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $StudentDisciplineCopyWith<$Res>  {
  factory $StudentDisciplineCopyWith(StudentDiscipline value, $Res Function(StudentDiscipline) _then) = _$StudentDisciplineCopyWithImpl;
@useResult
$Res call({
 List<DisciplineRecord> items, int count
});




}
/// @nodoc
class _$StudentDisciplineCopyWithImpl<$Res>
    implements $StudentDisciplineCopyWith<$Res> {
  _$StudentDisciplineCopyWithImpl(this._self, this._then);

  final StudentDiscipline _self;
  final $Res Function(StudentDiscipline) _then;

/// Create a copy of StudentDiscipline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? count = null,}) {
  return _then(StudentDiscipline(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<DisciplineRecord>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentDiscipline].
extension StudentDisciplinePatterns on StudentDiscipline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentDiscipline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentDiscipline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentDiscipline value)  $default,){
final _that = this;
switch (_that) {
case _StudentDiscipline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentDiscipline value)?  $default,){
final _that = this;
switch (_that) {
case _StudentDiscipline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DisciplineRecord> items,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentDiscipline() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DisciplineRecord> items,  int count)  $default,) {final _that = this;
switch (_that) {
case _StudentDiscipline():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DisciplineRecord> items,  int count)?  $default,) {final _that = this;
switch (_that) {
case _StudentDiscipline() when $default != null:
return $default(_that.items,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentDiscipline implements StudentDiscipline {
  const _StudentDiscipline({ List<DisciplineRecord> items = const <DisciplineRecord>[], this.count = 0}): _items = items;
  factory _StudentDiscipline.fromJson(Map<String, dynamic> json) => _$StudentDisciplineFromJson(json);

 final  List<DisciplineRecord> _items;
@override@JsonKey() List<DisciplineRecord> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int count;

/// Create a copy of StudentDiscipline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentDisciplineCopyWith<_StudentDiscipline> get copyWith => __$StudentDisciplineCopyWithImpl<_StudentDiscipline>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentDisciplineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentDiscipline&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),count);
}

@override
String toString() {
    return 'StudentDiscipline(items: $items, count: $count)';
}


}

/// @nodoc
abstract mixin class _$StudentDisciplineCopyWith<$Res> implements $StudentDisciplineCopyWith<$Res> {
  factory _$StudentDisciplineCopyWith(_StudentDiscipline value, $Res Function(_StudentDiscipline) _then) = __$StudentDisciplineCopyWithImpl;
@override @useResult
$Res call({
 List<DisciplineRecord> items, int count
});




}
/// @nodoc
class __$StudentDisciplineCopyWithImpl<$Res>
    implements _$StudentDisciplineCopyWith<$Res> {
  __$StudentDisciplineCopyWithImpl(this._self, this._then);

  final _StudentDiscipline _self;
  final $Res Function(_StudentDiscipline) _then;

/// Create a copy of StudentDiscipline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? count = null,}) {
  return _then(_StudentDiscipline(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<DisciplineRecord>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DisciplineRecord {

 String get id;@JsonKey(name: 'incident_date') String get incidentDate;/// `behavior`, `academic_dishonesty`, `bullying`, `property_damage`,
/// `attendance`, `dress_code` or `other`.
 String get category;/// `minor`, `moderate`, `major` or `severe`.
 String get severity;/// `open` or `resolved`.
 String get status;/// Advisory demerit points (no automatic consequence).
 int get points; String get description;@JsonKey(name: 'action_taken') String get actionTaken;@JsonKey(name: 'reported_by_name') String get reportedByName;@JsonKey(name: 'resolved_by_name') String get resolvedByName;@JsonKey(name: 'resolved_at') String? get resolvedAt;@JsonKey(name: 'section_name') String? get sectionName; List<DisciplineAttachment> get attachments;
/// Create a copy of DisciplineRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineRecordCopyWith<DisciplineRecord> get copyWith => _$DisciplineRecordCopyWithImpl<DisciplineRecord>(this as DisciplineRecord, _$identity);

  /// Serializes this DisciplineRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DisciplineRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.incidentDate, _this.incidentDate) || other.incidentDate == _this.incidentDate)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.points, _this.points) || other.points == _this.points)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.actionTaken, _this.actionTaken) || other.actionTaken == _this.actionTaken)&&(identical(other.reportedByName, _this.reportedByName) || other.reportedByName == _this.reportedByName)&&(identical(other.resolvedByName, _this.resolvedByName) || other.resolvedByName == _this.resolvedByName)&&(identical(other.resolvedAt, _this.resolvedAt) || other.resolvedAt == _this.resolvedAt)&&(identical(other.sectionName, _this.sectionName) || other.sectionName == _this.sectionName)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DisciplineRecord;
  return Object.hash(runtimeType,_this.id,_this.incidentDate,_this.category,_this.severity,_this.status,_this.points,_this.description,_this.actionTaken,_this.reportedByName,_this.resolvedByName,_this.resolvedAt,_this.sectionName,const DeepCollectionEquality().hash(_this.attachments));
}

@override
String toString() {
  final _this = this as DisciplineRecord;
  return 'DisciplineRecord(id: ${_this.id}, incidentDate: ${_this.incidentDate}, category: ${_this.category}, severity: ${_this.severity}, status: ${_this.status}, points: ${_this.points}, description: ${_this.description}, actionTaken: ${_this.actionTaken}, reportedByName: ${_this.reportedByName}, resolvedByName: ${_this.resolvedByName}, resolvedAt: ${_this.resolvedAt}, sectionName: ${_this.sectionName}, attachments: ${_this.attachments})';
}


}

/// @nodoc
abstract mixin class $DisciplineRecordCopyWith<$Res>  {
  factory $DisciplineRecordCopyWith(DisciplineRecord value, $Res Function(DisciplineRecord) _then) = _$DisciplineRecordCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'incident_date') String incidentDate, String category, String severity, String status, int points, String description,@JsonKey(name: 'action_taken') String actionTaken,@JsonKey(name: 'reported_by_name') String reportedByName,@JsonKey(name: 'resolved_by_name') String resolvedByName,@JsonKey(name: 'resolved_at') String? resolvedAt,@JsonKey(name: 'section_name') String? sectionName, List<DisciplineAttachment> attachments
});




}
/// @nodoc
class _$DisciplineRecordCopyWithImpl<$Res>
    implements $DisciplineRecordCopyWith<$Res> {
  _$DisciplineRecordCopyWithImpl(this._self, this._then);

  final DisciplineRecord _self;
  final $Res Function(DisciplineRecord) _then;

/// Create a copy of DisciplineRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? incidentDate = null,Object? category = null,Object? severity = null,Object? status = null,Object? points = null,Object? description = null,Object? actionTaken = null,Object? reportedByName = null,Object? resolvedByName = null,Object? resolvedAt = freezed,Object? sectionName = freezed,Object? attachments = null,}) {
  return _then(DisciplineRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,incidentDate: null == incidentDate ? _self.incidentDate : incidentDate // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,actionTaken: null == actionTaken ? _self.actionTaken : actionTaken // ignore: cast_nullable_to_non_nullable
as String,reportedByName: null == reportedByName ? _self.reportedByName : reportedByName // ignore: cast_nullable_to_non_nullable
as String,resolvedByName: null == resolvedByName ? _self.resolvedByName : resolvedByName // ignore: cast_nullable_to_non_nullable
as String,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as String?,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<DisciplineAttachment>,
  ));
}

}


/// Adds pattern-matching-related methods to [DisciplineRecord].
extension DisciplineRecordPatterns on DisciplineRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisciplineRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisciplineRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisciplineRecord value)  $default,){
final _that = this;
switch (_that) {
case _DisciplineRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisciplineRecord value)?  $default,){
final _that = this;
switch (_that) {
case _DisciplineRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'incident_date')  String incidentDate,  String category,  String severity,  String status,  int points,  String description, @JsonKey(name: 'action_taken')  String actionTaken, @JsonKey(name: 'reported_by_name')  String reportedByName, @JsonKey(name: 'resolved_by_name')  String resolvedByName, @JsonKey(name: 'resolved_at')  String? resolvedAt, @JsonKey(name: 'section_name')  String? sectionName,  List<DisciplineAttachment> attachments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisciplineRecord() when $default != null:
return $default(_that.id,_that.incidentDate,_that.category,_that.severity,_that.status,_that.points,_that.description,_that.actionTaken,_that.reportedByName,_that.resolvedByName,_that.resolvedAt,_that.sectionName,_that.attachments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'incident_date')  String incidentDate,  String category,  String severity,  String status,  int points,  String description, @JsonKey(name: 'action_taken')  String actionTaken, @JsonKey(name: 'reported_by_name')  String reportedByName, @JsonKey(name: 'resolved_by_name')  String resolvedByName, @JsonKey(name: 'resolved_at')  String? resolvedAt, @JsonKey(name: 'section_name')  String? sectionName,  List<DisciplineAttachment> attachments)  $default,) {final _that = this;
switch (_that) {
case _DisciplineRecord():
return $default(_that.id,_that.incidentDate,_that.category,_that.severity,_that.status,_that.points,_that.description,_that.actionTaken,_that.reportedByName,_that.resolvedByName,_that.resolvedAt,_that.sectionName,_that.attachments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'incident_date')  String incidentDate,  String category,  String severity,  String status,  int points,  String description, @JsonKey(name: 'action_taken')  String actionTaken, @JsonKey(name: 'reported_by_name')  String reportedByName, @JsonKey(name: 'resolved_by_name')  String resolvedByName, @JsonKey(name: 'resolved_at')  String? resolvedAt, @JsonKey(name: 'section_name')  String? sectionName,  List<DisciplineAttachment> attachments)?  $default,) {final _that = this;
switch (_that) {
case _DisciplineRecord() when $default != null:
return $default(_that.id,_that.incidentDate,_that.category,_that.severity,_that.status,_that.points,_that.description,_that.actionTaken,_that.reportedByName,_that.resolvedByName,_that.resolvedAt,_that.sectionName,_that.attachments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DisciplineRecord extends DisciplineRecord {
  const _DisciplineRecord({required this.id, @JsonKey(name: 'incident_date') required this.incidentDate, this.category = 'other', this.severity = 'minor', this.status = 'open', this.points = 0, this.description = '', @JsonKey(name: 'action_taken') this.actionTaken = '', @JsonKey(name: 'reported_by_name') this.reportedByName = '', @JsonKey(name: 'resolved_by_name') this.resolvedByName = '', @JsonKey(name: 'resolved_at') this.resolvedAt, @JsonKey(name: 'section_name') this.sectionName,  List<DisciplineAttachment> attachments = const <DisciplineAttachment>[]}): _attachments = attachments,super._();
  factory _DisciplineRecord.fromJson(Map<String, dynamic> json) => _$DisciplineRecordFromJson(json);

@override final  String id;
@override@JsonKey(name: 'incident_date') final  String incidentDate;
/// `behavior`, `academic_dishonesty`, `bullying`, `property_damage`,
/// `attendance`, `dress_code` or `other`.
@override@JsonKey() final  String category;
/// `minor`, `moderate`, `major` or `severe`.
@override@JsonKey() final  String severity;
/// `open` or `resolved`.
@override@JsonKey() final  String status;
/// Advisory demerit points (no automatic consequence).
@override@JsonKey() final  int points;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'action_taken') final  String actionTaken;
@override@JsonKey(name: 'reported_by_name') final  String reportedByName;
@override@JsonKey(name: 'resolved_by_name') final  String resolvedByName;
@override@JsonKey(name: 'resolved_at') final  String? resolvedAt;
@override@JsonKey(name: 'section_name') final  String? sectionName;
 final  List<DisciplineAttachment> _attachments;
@override@JsonKey() List<DisciplineAttachment> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}


/// Create a copy of DisciplineRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisciplineRecordCopyWith<_DisciplineRecord> get copyWith => __$DisciplineRecordCopyWithImpl<_DisciplineRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisciplineRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisciplineRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.incidentDate, incidentDate) || other.incidentDate == incidentDate)&&(identical(other.category, category) || other.category == category)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status)&&(identical(other.points, points) || other.points == points)&&(identical(other.description, description) || other.description == description)&&(identical(other.actionTaken, actionTaken) || other.actionTaken == actionTaken)&&(identical(other.reportedByName, reportedByName) || other.reportedByName == reportedByName)&&(identical(other.resolvedByName, resolvedByName) || other.resolvedByName == resolvedByName)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.sectionName, sectionName) || other.sectionName == sectionName)&&const DeepCollectionEquality().equals(other.attachments, _attachments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,incidentDate,category,severity,status,points,description,actionTaken,reportedByName,resolvedByName,resolvedAt,sectionName,const DeepCollectionEquality().hash(_attachments));
}

@override
String toString() {
    return 'DisciplineRecord(id: $id, incidentDate: $incidentDate, category: $category, severity: $severity, status: $status, points: $points, description: $description, actionTaken: $actionTaken, reportedByName: $reportedByName, resolvedByName: $resolvedByName, resolvedAt: $resolvedAt, sectionName: $sectionName, attachments: $attachments)';
}


}

/// @nodoc
abstract mixin class _$DisciplineRecordCopyWith<$Res> implements $DisciplineRecordCopyWith<$Res> {
  factory _$DisciplineRecordCopyWith(_DisciplineRecord value, $Res Function(_DisciplineRecord) _then) = __$DisciplineRecordCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'incident_date') String incidentDate, String category, String severity, String status, int points, String description,@JsonKey(name: 'action_taken') String actionTaken,@JsonKey(name: 'reported_by_name') String reportedByName,@JsonKey(name: 'resolved_by_name') String resolvedByName,@JsonKey(name: 'resolved_at') String? resolvedAt,@JsonKey(name: 'section_name') String? sectionName, List<DisciplineAttachment> attachments
});




}
/// @nodoc
class __$DisciplineRecordCopyWithImpl<$Res>
    implements _$DisciplineRecordCopyWith<$Res> {
  __$DisciplineRecordCopyWithImpl(this._self, this._then);

  final _DisciplineRecord _self;
  final $Res Function(_DisciplineRecord) _then;

/// Create a copy of DisciplineRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? incidentDate = null,Object? category = null,Object? severity = null,Object? status = null,Object? points = null,Object? description = null,Object? actionTaken = null,Object? reportedByName = null,Object? resolvedByName = null,Object? resolvedAt = freezed,Object? sectionName = freezed,Object? attachments = null,}) {
  return _then(_DisciplineRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,incidentDate: null == incidentDate ? _self.incidentDate : incidentDate // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,actionTaken: null == actionTaken ? _self.actionTaken : actionTaken // ignore: cast_nullable_to_non_nullable
as String,reportedByName: null == reportedByName ? _self.reportedByName : reportedByName // ignore: cast_nullable_to_non_nullable
as String,resolvedByName: null == resolvedByName ? _self.resolvedByName : resolvedByName // ignore: cast_nullable_to_non_nullable
as String,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as String?,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<DisciplineAttachment>,
  ));
}


}


/// @nodoc
mixin _$DisciplineAttachment {

 int? get id; String get filename;/// The API download route (needs the session); `null` when the file
/// is missing.
 String? get url; int? get size;
/// Create a copy of DisciplineAttachment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineAttachmentCopyWith<DisciplineAttachment> get copyWith => _$DisciplineAttachmentCopyWithImpl<DisciplineAttachment>(this as DisciplineAttachment, _$identity);

  /// Serializes this DisciplineAttachment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DisciplineAttachment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineAttachment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.size, _this.size) || other.size == _this.size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DisciplineAttachment;
  return Object.hash(runtimeType,_this.id,_this.filename,_this.url,_this.size);
}

@override
String toString() {
  final _this = this as DisciplineAttachment;
  return 'DisciplineAttachment(id: ${_this.id}, filename: ${_this.filename}, url: ${_this.url}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $DisciplineAttachmentCopyWith<$Res>  {
  factory $DisciplineAttachmentCopyWith(DisciplineAttachment value, $Res Function(DisciplineAttachment) _then) = _$DisciplineAttachmentCopyWithImpl;
@useResult
$Res call({
 int? id, String filename, String? url, int? size
});




}
/// @nodoc
class _$DisciplineAttachmentCopyWithImpl<$Res>
    implements $DisciplineAttachmentCopyWith<$Res> {
  _$DisciplineAttachmentCopyWithImpl(this._self, this._then);

  final DisciplineAttachment _self;
  final $Res Function(DisciplineAttachment) _then;

/// Create a copy of DisciplineAttachment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? filename = null,Object? url = freezed,Object? size = freezed,}) {
  return _then(DisciplineAttachment(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DisciplineAttachment].
extension DisciplineAttachmentPatterns on DisciplineAttachment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisciplineAttachment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisciplineAttachment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisciplineAttachment value)  $default,){
final _that = this;
switch (_that) {
case _DisciplineAttachment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisciplineAttachment value)?  $default,){
final _that = this;
switch (_that) {
case _DisciplineAttachment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String filename,  String? url,  int? size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisciplineAttachment() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String filename,  String? url,  int? size)  $default,) {final _that = this;
switch (_that) {
case _DisciplineAttachment():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String filename,  String? url,  int? size)?  $default,) {final _that = this;
switch (_that) {
case _DisciplineAttachment() when $default != null:
return $default(_that.id,_that.filename,_that.url,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DisciplineAttachment implements DisciplineAttachment {
  const _DisciplineAttachment({this.id, this.filename = '', this.url, this.size});
  factory _DisciplineAttachment.fromJson(Map<String, dynamic> json) => _$DisciplineAttachmentFromJson(json);

@override final  int? id;
@override@JsonKey() final  String filename;
/// The API download route (needs the session); `null` when the file
/// is missing.
@override final  String? url;
@override final  int? size;

/// Create a copy of DisciplineAttachment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisciplineAttachmentCopyWith<_DisciplineAttachment> get copyWith => __$DisciplineAttachmentCopyWithImpl<_DisciplineAttachment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisciplineAttachmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisciplineAttachment&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.url, url) || other.url == url)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,filename,url,size);
}

@override
String toString() {
    return 'DisciplineAttachment(id: $id, filename: $filename, url: $url, size: $size)';
}


}

/// @nodoc
abstract mixin class _$DisciplineAttachmentCopyWith<$Res> implements $DisciplineAttachmentCopyWith<$Res> {
  factory _$DisciplineAttachmentCopyWith(_DisciplineAttachment value, $Res Function(_DisciplineAttachment) _then) = __$DisciplineAttachmentCopyWithImpl;
@override @useResult
$Res call({
 int? id, String filename, String? url, int? size
});




}
/// @nodoc
class __$DisciplineAttachmentCopyWithImpl<$Res>
    implements _$DisciplineAttachmentCopyWith<$Res> {
  __$DisciplineAttachmentCopyWithImpl(this._self, this._then);

  final _DisciplineAttachment _self;
  final $Res Function(_DisciplineAttachment) _then;

/// Create a copy of DisciplineAttachment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? filename = null,Object? url = freezed,Object? size = freezed,}) {
  return _then(_DisciplineAttachment(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
