// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discipline_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DisciplineCase {

 String get id; int get student;@JsonKey(name: 'student_std_id') String get studentStdId;@JsonKey(name: 'student_name') String get studentName;@JsonKey(name: 'section_name') String? get sectionName;@JsonKey(name: 'incident_date') String get incidentDate; String get category; String get severity; String get status; String get visibility; int get points; String get description;@JsonKey(name: 'action_taken') String get actionTaken;@JsonKey(name: 'reported_by') int? get reportedBy;@JsonKey(name: 'reported_by_name') String get reportedByName;@JsonKey(name: 'resolved_by_name') String? get resolvedByName;@JsonKey(name: 'resolved_at') String? get resolvedAt;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of DisciplineCase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineCaseCopyWith<DisciplineCase> get copyWith => _$DisciplineCaseCopyWithImpl<DisciplineCase>(this as DisciplineCase, _$identity);

  /// Serializes this DisciplineCase to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DisciplineCase;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineCase&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentStdId, _this.studentStdId) || other.studentStdId == _this.studentStdId)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.sectionName, _this.sectionName) || other.sectionName == _this.sectionName)&&(identical(other.incidentDate, _this.incidentDate) || other.incidentDate == _this.incidentDate)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.points, _this.points) || other.points == _this.points)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.actionTaken, _this.actionTaken) || other.actionTaken == _this.actionTaken)&&(identical(other.reportedBy, _this.reportedBy) || other.reportedBy == _this.reportedBy)&&(identical(other.reportedByName, _this.reportedByName) || other.reportedByName == _this.reportedByName)&&(identical(other.resolvedByName, _this.resolvedByName) || other.resolvedByName == _this.resolvedByName)&&(identical(other.resolvedAt, _this.resolvedAt) || other.resolvedAt == _this.resolvedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DisciplineCase;
  return Object.hash(runtimeType,_this.id,_this.student,_this.studentStdId,_this.studentName,_this.sectionName,_this.incidentDate,_this.category,_this.severity,_this.status,_this.visibility,_this.points,_this.description,_this.actionTaken,_this.reportedBy,_this.reportedByName,_this.resolvedByName,_this.resolvedAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as DisciplineCase;
  return 'DisciplineCase(id: ${_this.id}, student: ${_this.student}, studentStdId: ${_this.studentStdId}, studentName: ${_this.studentName}, sectionName: ${_this.sectionName}, incidentDate: ${_this.incidentDate}, category: ${_this.category}, severity: ${_this.severity}, status: ${_this.status}, visibility: ${_this.visibility}, points: ${_this.points}, description: ${_this.description}, actionTaken: ${_this.actionTaken}, reportedBy: ${_this.reportedBy}, reportedByName: ${_this.reportedByName}, resolvedByName: ${_this.resolvedByName}, resolvedAt: ${_this.resolvedAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $DisciplineCaseCopyWith<$Res>  {
  factory $DisciplineCaseCopyWith(DisciplineCase value, $Res Function(DisciplineCase) _then) = _$DisciplineCaseCopyWithImpl;
@useResult
$Res call({
 String id, int student,@JsonKey(name: 'student_std_id') String studentStdId,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'section_name') String? sectionName,@JsonKey(name: 'incident_date') String incidentDate, String category, String severity, String status, String visibility, int points, String description,@JsonKey(name: 'action_taken') String actionTaken,@JsonKey(name: 'reported_by') int? reportedBy,@JsonKey(name: 'reported_by_name') String reportedByName,@JsonKey(name: 'resolved_by_name') String? resolvedByName,@JsonKey(name: 'resolved_at') String? resolvedAt,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class _$DisciplineCaseCopyWithImpl<$Res>
    implements $DisciplineCaseCopyWith<$Res> {
  _$DisciplineCaseCopyWithImpl(this._self, this._then);

  final DisciplineCase _self;
  final $Res Function(DisciplineCase) _then;

/// Create a copy of DisciplineCase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? student = null,Object? studentStdId = null,Object? studentName = null,Object? sectionName = freezed,Object? incidentDate = null,Object? category = null,Object? severity = null,Object? status = null,Object? visibility = null,Object? points = null,Object? description = null,Object? actionTaken = null,Object? reportedBy = freezed,Object? reportedByName = null,Object? resolvedByName = freezed,Object? resolvedAt = freezed,Object? createdAt = freezed,}) {
  return _then(DisciplineCase(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentStdId: null == studentStdId ? _self.studentStdId : studentStdId // ignore: cast_nullable_to_non_nullable
as String,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,incidentDate: null == incidentDate ? _self.incidentDate : incidentDate // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,actionTaken: null == actionTaken ? _self.actionTaken : actionTaken // ignore: cast_nullable_to_non_nullable
as String,reportedBy: freezed == reportedBy ? _self.reportedBy : reportedBy // ignore: cast_nullable_to_non_nullable
as int?,reportedByName: null == reportedByName ? _self.reportedByName : reportedByName // ignore: cast_nullable_to_non_nullable
as String,resolvedByName: freezed == resolvedByName ? _self.resolvedByName : resolvedByName // ignore: cast_nullable_to_non_nullable
as String?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DisciplineCase].
extension DisciplineCasePatterns on DisciplineCase {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisciplineCase value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisciplineCase() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisciplineCase value)  $default,){
final _that = this;
switch (_that) {
case _DisciplineCase():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisciplineCase value)?  $default,){
final _that = this;
switch (_that) {
case _DisciplineCase() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int student, @JsonKey(name: 'student_std_id')  String studentStdId, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'section_name')  String? sectionName, @JsonKey(name: 'incident_date')  String incidentDate,  String category,  String severity,  String status,  String visibility,  int points,  String description, @JsonKey(name: 'action_taken')  String actionTaken, @JsonKey(name: 'reported_by')  int? reportedBy, @JsonKey(name: 'reported_by_name')  String reportedByName, @JsonKey(name: 'resolved_by_name')  String? resolvedByName, @JsonKey(name: 'resolved_at')  String? resolvedAt, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisciplineCase() when $default != null:
return $default(_that.id,_that.student,_that.studentStdId,_that.studentName,_that.sectionName,_that.incidentDate,_that.category,_that.severity,_that.status,_that.visibility,_that.points,_that.description,_that.actionTaken,_that.reportedBy,_that.reportedByName,_that.resolvedByName,_that.resolvedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int student, @JsonKey(name: 'student_std_id')  String studentStdId, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'section_name')  String? sectionName, @JsonKey(name: 'incident_date')  String incidentDate,  String category,  String severity,  String status,  String visibility,  int points,  String description, @JsonKey(name: 'action_taken')  String actionTaken, @JsonKey(name: 'reported_by')  int? reportedBy, @JsonKey(name: 'reported_by_name')  String reportedByName, @JsonKey(name: 'resolved_by_name')  String? resolvedByName, @JsonKey(name: 'resolved_at')  String? resolvedAt, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _DisciplineCase():
return $default(_that.id,_that.student,_that.studentStdId,_that.studentName,_that.sectionName,_that.incidentDate,_that.category,_that.severity,_that.status,_that.visibility,_that.points,_that.description,_that.actionTaken,_that.reportedBy,_that.reportedByName,_that.resolvedByName,_that.resolvedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int student, @JsonKey(name: 'student_std_id')  String studentStdId, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'section_name')  String? sectionName, @JsonKey(name: 'incident_date')  String incidentDate,  String category,  String severity,  String status,  String visibility,  int points,  String description, @JsonKey(name: 'action_taken')  String actionTaken, @JsonKey(name: 'reported_by')  int? reportedBy, @JsonKey(name: 'reported_by_name')  String reportedByName, @JsonKey(name: 'resolved_by_name')  String? resolvedByName, @JsonKey(name: 'resolved_at')  String? resolvedAt, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _DisciplineCase() when $default != null:
return $default(_that.id,_that.student,_that.studentStdId,_that.studentName,_that.sectionName,_that.incidentDate,_that.category,_that.severity,_that.status,_that.visibility,_that.points,_that.description,_that.actionTaken,_that.reportedBy,_that.reportedByName,_that.resolvedByName,_that.resolvedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DisciplineCase extends DisciplineCase {
  const _DisciplineCase({required this.id, required this.student, @JsonKey(name: 'student_std_id') this.studentStdId = '', @JsonKey(name: 'student_name') this.studentName = '', @JsonKey(name: 'section_name') this.sectionName, @JsonKey(name: 'incident_date') this.incidentDate = '', this.category = 'other', this.severity = 'minor', this.status = 'open', this.visibility = 'internal', this.points = 0, this.description = '', @JsonKey(name: 'action_taken') this.actionTaken = '', @JsonKey(name: 'reported_by') this.reportedBy, @JsonKey(name: 'reported_by_name') this.reportedByName = '', @JsonKey(name: 'resolved_by_name') this.resolvedByName, @JsonKey(name: 'resolved_at') this.resolvedAt, @JsonKey(name: 'created_at') this.createdAt}): super._();
  factory _DisciplineCase.fromJson(Map<String, dynamic> json) => _$DisciplineCaseFromJson(json);

@override final  String id;
@override final  int student;
@override@JsonKey(name: 'student_std_id') final  String studentStdId;
@override@JsonKey(name: 'student_name') final  String studentName;
@override@JsonKey(name: 'section_name') final  String? sectionName;
@override@JsonKey(name: 'incident_date') final  String incidentDate;
@override@JsonKey() final  String category;
@override@JsonKey() final  String severity;
@override@JsonKey() final  String status;
@override@JsonKey() final  String visibility;
@override@JsonKey() final  int points;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'action_taken') final  String actionTaken;
@override@JsonKey(name: 'reported_by') final  int? reportedBy;
@override@JsonKey(name: 'reported_by_name') final  String reportedByName;
@override@JsonKey(name: 'resolved_by_name') final  String? resolvedByName;
@override@JsonKey(name: 'resolved_at') final  String? resolvedAt;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of DisciplineCase
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisciplineCaseCopyWith<_DisciplineCase> get copyWith => __$DisciplineCaseCopyWithImpl<_DisciplineCase>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisciplineCaseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisciplineCase&&(identical(other.id, id) || other.id == id)&&(identical(other.student, student) || other.student == student)&&(identical(other.studentStdId, studentStdId) || other.studentStdId == studentStdId)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.sectionName, sectionName) || other.sectionName == sectionName)&&(identical(other.incidentDate, incidentDate) || other.incidentDate == incidentDate)&&(identical(other.category, category) || other.category == category)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.points, points) || other.points == points)&&(identical(other.description, description) || other.description == description)&&(identical(other.actionTaken, actionTaken) || other.actionTaken == actionTaken)&&(identical(other.reportedBy, reportedBy) || other.reportedBy == reportedBy)&&(identical(other.reportedByName, reportedByName) || other.reportedByName == reportedByName)&&(identical(other.resolvedByName, resolvedByName) || other.resolvedByName == resolvedByName)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,student,studentStdId,studentName,sectionName,incidentDate,category,severity,status,visibility,points,description,actionTaken,reportedBy,reportedByName,resolvedByName,resolvedAt,createdAt);
}

@override
String toString() {
    return 'DisciplineCase(id: $id, student: $student, studentStdId: $studentStdId, studentName: $studentName, sectionName: $sectionName, incidentDate: $incidentDate, category: $category, severity: $severity, status: $status, visibility: $visibility, points: $points, description: $description, actionTaken: $actionTaken, reportedBy: $reportedBy, reportedByName: $reportedByName, resolvedByName: $resolvedByName, resolvedAt: $resolvedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$DisciplineCaseCopyWith<$Res> implements $DisciplineCaseCopyWith<$Res> {
  factory _$DisciplineCaseCopyWith(_DisciplineCase value, $Res Function(_DisciplineCase) _then) = __$DisciplineCaseCopyWithImpl;
@override @useResult
$Res call({
 String id, int student,@JsonKey(name: 'student_std_id') String studentStdId,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'section_name') String? sectionName,@JsonKey(name: 'incident_date') String incidentDate, String category, String severity, String status, String visibility, int points, String description,@JsonKey(name: 'action_taken') String actionTaken,@JsonKey(name: 'reported_by') int? reportedBy,@JsonKey(name: 'reported_by_name') String reportedByName,@JsonKey(name: 'resolved_by_name') String? resolvedByName,@JsonKey(name: 'resolved_at') String? resolvedAt,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class __$DisciplineCaseCopyWithImpl<$Res>
    implements _$DisciplineCaseCopyWith<$Res> {
  __$DisciplineCaseCopyWithImpl(this._self, this._then);

  final _DisciplineCase _self;
  final $Res Function(_DisciplineCase) _then;

/// Create a copy of DisciplineCase
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? student = null,Object? studentStdId = null,Object? studentName = null,Object? sectionName = freezed,Object? incidentDate = null,Object? category = null,Object? severity = null,Object? status = null,Object? visibility = null,Object? points = null,Object? description = null,Object? actionTaken = null,Object? reportedBy = freezed,Object? reportedByName = null,Object? resolvedByName = freezed,Object? resolvedAt = freezed,Object? createdAt = freezed,}) {
  return _then(_DisciplineCase(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentStdId: null == studentStdId ? _self.studentStdId : studentStdId // ignore: cast_nullable_to_non_nullable
as String,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,incidentDate: null == incidentDate ? _self.incidentDate : incidentDate // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,actionTaken: null == actionTaken ? _self.actionTaken : actionTaken // ignore: cast_nullable_to_non_nullable
as String,reportedBy: freezed == reportedBy ? _self.reportedBy : reportedBy // ignore: cast_nullable_to_non_nullable
as int?,reportedByName: null == reportedByName ? _self.reportedByName : reportedByName // ignore: cast_nullable_to_non_nullable
as String,resolvedByName: freezed == resolvedByName ? _self.resolvedByName : resolvedByName // ignore: cast_nullable_to_non_nullable
as String?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DisciplineCases {

 int get count; List<DisciplineCase> get results;
/// Create a copy of DisciplineCases
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineCasesCopyWith<DisciplineCases> get copyWith => _$DisciplineCasesCopyWithImpl<DisciplineCases>(this as DisciplineCases, _$identity);

  /// Serializes this DisciplineCases to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DisciplineCases;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineCases&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DisciplineCases;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as DisciplineCases;
  return 'DisciplineCases(count: ${_this.count}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $DisciplineCasesCopyWith<$Res>  {
  factory $DisciplineCasesCopyWith(DisciplineCases value, $Res Function(DisciplineCases) _then) = _$DisciplineCasesCopyWithImpl;
@useResult
$Res call({
 int count, List<DisciplineCase> results
});




}
/// @nodoc
class _$DisciplineCasesCopyWithImpl<$Res>
    implements $DisciplineCasesCopyWith<$Res> {
  _$DisciplineCasesCopyWithImpl(this._self, this._then);

  final DisciplineCases _self;
  final $Res Function(DisciplineCases) _then;

/// Create a copy of DisciplineCases
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? results = null,}) {
  return _then(DisciplineCases(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<DisciplineCase>,
  ));
}

}


/// Adds pattern-matching-related methods to [DisciplineCases].
extension DisciplineCasesPatterns on DisciplineCases {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisciplineCases value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisciplineCases() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisciplineCases value)  $default,){
final _that = this;
switch (_that) {
case _DisciplineCases():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisciplineCases value)?  $default,){
final _that = this;
switch (_that) {
case _DisciplineCases() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<DisciplineCase> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisciplineCases() when $default != null:
return $default(_that.count,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<DisciplineCase> results)  $default,) {final _that = this;
switch (_that) {
case _DisciplineCases():
return $default(_that.count,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<DisciplineCase> results)?  $default,) {final _that = this;
switch (_that) {
case _DisciplineCases() when $default != null:
return $default(_that.count,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DisciplineCases implements DisciplineCases {
  const _DisciplineCases({this.count = 0,  List<DisciplineCase> results = const <DisciplineCase>[]}): _results = results;
  factory _DisciplineCases.fromJson(Map<String, dynamic> json) => _$DisciplineCasesFromJson(json);

@override@JsonKey() final  int count;
 final  List<DisciplineCase> _results;
@override@JsonKey() List<DisciplineCase> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of DisciplineCases
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisciplineCasesCopyWith<_DisciplineCases> get copyWith => __$DisciplineCasesCopyWithImpl<_DisciplineCases>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisciplineCasesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisciplineCases&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'DisciplineCases(count: $count, results: $results)';
}


}

/// @nodoc
abstract mixin class _$DisciplineCasesCopyWith<$Res> implements $DisciplineCasesCopyWith<$Res> {
  factory _$DisciplineCasesCopyWith(_DisciplineCases value, $Res Function(_DisciplineCases) _then) = __$DisciplineCasesCopyWithImpl;
@override @useResult
$Res call({
 int count, List<DisciplineCase> results
});




}
/// @nodoc
class __$DisciplineCasesCopyWithImpl<$Res>
    implements _$DisciplineCasesCopyWith<$Res> {
  __$DisciplineCasesCopyWithImpl(this._self, this._then);

  final _DisciplineCases _self;
  final $Res Function(_DisciplineCases) _then;

/// Create a copy of DisciplineCases
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? results = null,}) {
  return _then(_DisciplineCases(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<DisciplineCase>,
  ));
}


}

// dart format on
