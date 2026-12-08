// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ptm_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PtmRequest {

 String get id; int get student;@JsonKey(name: 'student_name') String get studentName;@JsonKey(name: 'student_std_id') String get studentStdId;@JsonKey(name: 'guardian_name') String? get guardianName;@JsonKey(name: 'guardian_names') List<String> get guardianNames;@JsonKey(name: 'requester_name') String get requesterName;@JsonKey(name: 'teacher_name') String? get teacherName; String get subject; String get message; String get action;@JsonKey(name: 'action_display') String get actionDisplay;@JsonKey(name: 'ptm_time') String? get ptmTime; String get status;@JsonKey(name: 'admin_comment') String get comment;@JsonKey(name: 'responded_by_name') String? get respondedByName;@JsonKey(name: 'responded_at') String? get respondedAt;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of PtmRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PtmRequestCopyWith<PtmRequest> get copyWith => _$PtmRequestCopyWithImpl<PtmRequest>(this as PtmRequest, _$identity);

  /// Serializes this PtmRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PtmRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PtmRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.studentStdId, _this.studentStdId) || other.studentStdId == _this.studentStdId)&&(identical(other.guardianName, _this.guardianName) || other.guardianName == _this.guardianName)&&const DeepCollectionEquality().equals(other.guardianNames, _this.guardianNames)&&(identical(other.requesterName, _this.requesterName) || other.requesterName == _this.requesterName)&&(identical(other.teacherName, _this.teacherName) || other.teacherName == _this.teacherName)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.actionDisplay, _this.actionDisplay) || other.actionDisplay == _this.actionDisplay)&&(identical(other.ptmTime, _this.ptmTime) || other.ptmTime == _this.ptmTime)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.respondedByName, _this.respondedByName) || other.respondedByName == _this.respondedByName)&&(identical(other.respondedAt, _this.respondedAt) || other.respondedAt == _this.respondedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PtmRequest;
  return Object.hash(runtimeType,_this.id,_this.student,_this.studentName,_this.studentStdId,_this.guardianName,const DeepCollectionEquality().hash(_this.guardianNames),_this.requesterName,_this.teacherName,_this.subject,_this.message,_this.action,_this.actionDisplay,_this.ptmTime,_this.status,_this.comment,_this.respondedByName,_this.respondedAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as PtmRequest;
  return 'PtmRequest(id: ${_this.id}, student: ${_this.student}, studentName: ${_this.studentName}, studentStdId: ${_this.studentStdId}, guardianName: ${_this.guardianName}, guardianNames: ${_this.guardianNames}, requesterName: ${_this.requesterName}, teacherName: ${_this.teacherName}, subject: ${_this.subject}, message: ${_this.message}, action: ${_this.action}, actionDisplay: ${_this.actionDisplay}, ptmTime: ${_this.ptmTime}, status: ${_this.status}, comment: ${_this.comment}, respondedByName: ${_this.respondedByName}, respondedAt: ${_this.respondedAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $PtmRequestCopyWith<$Res>  {
  factory $PtmRequestCopyWith(PtmRequest value, $Res Function(PtmRequest) _then) = _$PtmRequestCopyWithImpl;
@useResult
$Res call({
 String id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'student_std_id') String studentStdId,@JsonKey(name: 'guardian_name') String? guardianName,@JsonKey(name: 'guardian_names') List<String> guardianNames,@JsonKey(name: 'requester_name') String requesterName,@JsonKey(name: 'teacher_name') String? teacherName, String subject, String message, String action,@JsonKey(name: 'action_display') String actionDisplay,@JsonKey(name: 'ptm_time') String? ptmTime, String status,@JsonKey(name: 'admin_comment') String comment,@JsonKey(name: 'responded_by_name') String? respondedByName,@JsonKey(name: 'responded_at') String? respondedAt,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class _$PtmRequestCopyWithImpl<$Res>
    implements $PtmRequestCopyWith<$Res> {
  _$PtmRequestCopyWithImpl(this._self, this._then);

  final PtmRequest _self;
  final $Res Function(PtmRequest) _then;

/// Create a copy of PtmRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? studentStdId = null,Object? guardianName = freezed,Object? guardianNames = null,Object? requesterName = null,Object? teacherName = freezed,Object? subject = null,Object? message = null,Object? action = null,Object? actionDisplay = null,Object? ptmTime = freezed,Object? status = null,Object? comment = null,Object? respondedByName = freezed,Object? respondedAt = freezed,Object? createdAt = freezed,}) {
  return _then(PtmRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,studentStdId: null == studentStdId ? _self.studentStdId : studentStdId // ignore: cast_nullable_to_non_nullable
as String,guardianName: freezed == guardianName ? _self.guardianName : guardianName // ignore: cast_nullable_to_non_nullable
as String?,guardianNames: null == guardianNames ? _self.guardianNames : guardianNames // ignore: cast_nullable_to_non_nullable
as List<String>,requesterName: null == requesterName ? _self.requesterName : requesterName // ignore: cast_nullable_to_non_nullable
as String,teacherName: freezed == teacherName ? _self.teacherName : teacherName // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,actionDisplay: null == actionDisplay ? _self.actionDisplay : actionDisplay // ignore: cast_nullable_to_non_nullable
as String,ptmTime: freezed == ptmTime ? _self.ptmTime : ptmTime // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,respondedByName: freezed == respondedByName ? _self.respondedByName : respondedByName // ignore: cast_nullable_to_non_nullable
as String?,respondedAt: freezed == respondedAt ? _self.respondedAt : respondedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PtmRequest].
extension PtmRequestPatterns on PtmRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PtmRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PtmRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PtmRequest value)  $default,){
final _that = this;
switch (_that) {
case _PtmRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PtmRequest value)?  $default,){
final _that = this;
switch (_that) {
case _PtmRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'student_std_id')  String studentStdId, @JsonKey(name: 'guardian_name')  String? guardianName, @JsonKey(name: 'guardian_names')  List<String> guardianNames, @JsonKey(name: 'requester_name')  String requesterName, @JsonKey(name: 'teacher_name')  String? teacherName,  String subject,  String message,  String action, @JsonKey(name: 'action_display')  String actionDisplay, @JsonKey(name: 'ptm_time')  String? ptmTime,  String status, @JsonKey(name: 'admin_comment')  String comment, @JsonKey(name: 'responded_by_name')  String? respondedByName, @JsonKey(name: 'responded_at')  String? respondedAt, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PtmRequest() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.studentStdId,_that.guardianName,_that.guardianNames,_that.requesterName,_that.teacherName,_that.subject,_that.message,_that.action,_that.actionDisplay,_that.ptmTime,_that.status,_that.comment,_that.respondedByName,_that.respondedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'student_std_id')  String studentStdId, @JsonKey(name: 'guardian_name')  String? guardianName, @JsonKey(name: 'guardian_names')  List<String> guardianNames, @JsonKey(name: 'requester_name')  String requesterName, @JsonKey(name: 'teacher_name')  String? teacherName,  String subject,  String message,  String action, @JsonKey(name: 'action_display')  String actionDisplay, @JsonKey(name: 'ptm_time')  String? ptmTime,  String status, @JsonKey(name: 'admin_comment')  String comment, @JsonKey(name: 'responded_by_name')  String? respondedByName, @JsonKey(name: 'responded_at')  String? respondedAt, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _PtmRequest():
return $default(_that.id,_that.student,_that.studentName,_that.studentStdId,_that.guardianName,_that.guardianNames,_that.requesterName,_that.teacherName,_that.subject,_that.message,_that.action,_that.actionDisplay,_that.ptmTime,_that.status,_that.comment,_that.respondedByName,_that.respondedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'student_std_id')  String studentStdId, @JsonKey(name: 'guardian_name')  String? guardianName, @JsonKey(name: 'guardian_names')  List<String> guardianNames, @JsonKey(name: 'requester_name')  String requesterName, @JsonKey(name: 'teacher_name')  String? teacherName,  String subject,  String message,  String action, @JsonKey(name: 'action_display')  String actionDisplay, @JsonKey(name: 'ptm_time')  String? ptmTime,  String status, @JsonKey(name: 'admin_comment')  String comment, @JsonKey(name: 'responded_by_name')  String? respondedByName, @JsonKey(name: 'responded_at')  String? respondedAt, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PtmRequest() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.studentStdId,_that.guardianName,_that.guardianNames,_that.requesterName,_that.teacherName,_that.subject,_that.message,_that.action,_that.actionDisplay,_that.ptmTime,_that.status,_that.comment,_that.respondedByName,_that.respondedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PtmRequest implements PtmRequest {
  const _PtmRequest({required this.id, required this.student, @JsonKey(name: 'student_name') this.studentName = '', @JsonKey(name: 'student_std_id') this.studentStdId = '', @JsonKey(name: 'guardian_name') this.guardianName, @JsonKey(name: 'guardian_names')  List<String> guardianNames = const <String>[], @JsonKey(name: 'requester_name') this.requesterName = '', @JsonKey(name: 'teacher_name') this.teacherName, this.subject = '', this.message = '', this.action = 'general_update', @JsonKey(name: 'action_display') this.actionDisplay = '', @JsonKey(name: 'ptm_time') this.ptmTime, this.status = 'pending', @JsonKey(name: 'admin_comment') this.comment = '', @JsonKey(name: 'responded_by_name') this.respondedByName, @JsonKey(name: 'responded_at') this.respondedAt, @JsonKey(name: 'created_at') this.createdAt}): _guardianNames = guardianNames;
  factory _PtmRequest.fromJson(Map<String, dynamic> json) => _$PtmRequestFromJson(json);

@override final  String id;
@override final  int student;
@override@JsonKey(name: 'student_name') final  String studentName;
@override@JsonKey(name: 'student_std_id') final  String studentStdId;
@override@JsonKey(name: 'guardian_name') final  String? guardianName;
 final  List<String> _guardianNames;
@override@JsonKey(name: 'guardian_names') List<String> get guardianNames {
  if (_guardianNames is EqualUnmodifiableListView) return _guardianNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_guardianNames);
}

@override@JsonKey(name: 'requester_name') final  String requesterName;
@override@JsonKey(name: 'teacher_name') final  String? teacherName;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String message;
@override@JsonKey() final  String action;
@override@JsonKey(name: 'action_display') final  String actionDisplay;
@override@JsonKey(name: 'ptm_time') final  String? ptmTime;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'admin_comment') final  String comment;
@override@JsonKey(name: 'responded_by_name') final  String? respondedByName;
@override@JsonKey(name: 'responded_at') final  String? respondedAt;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of PtmRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PtmRequestCopyWith<_PtmRequest> get copyWith => __$PtmRequestCopyWithImpl<_PtmRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PtmRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PtmRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.student, student) || other.student == student)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.studentStdId, studentStdId) || other.studentStdId == studentStdId)&&(identical(other.guardianName, guardianName) || other.guardianName == guardianName)&&const DeepCollectionEquality().equals(other.guardianNames, _guardianNames)&&(identical(other.requesterName, requesterName) || other.requesterName == requesterName)&&(identical(other.teacherName, teacherName) || other.teacherName == teacherName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.message, message) || other.message == message)&&(identical(other.action, action) || other.action == action)&&(identical(other.actionDisplay, actionDisplay) || other.actionDisplay == actionDisplay)&&(identical(other.ptmTime, ptmTime) || other.ptmTime == ptmTime)&&(identical(other.status, status) || other.status == status)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.respondedByName, respondedByName) || other.respondedByName == respondedByName)&&(identical(other.respondedAt, respondedAt) || other.respondedAt == respondedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,student,studentName,studentStdId,guardianName,const DeepCollectionEquality().hash(_guardianNames),requesterName,teacherName,subject,message,action,actionDisplay,ptmTime,status,comment,respondedByName,respondedAt,createdAt);
}

@override
String toString() {
    return 'PtmRequest(id: $id, student: $student, studentName: $studentName, studentStdId: $studentStdId, guardianName: $guardianName, guardianNames: $guardianNames, requesterName: $requesterName, teacherName: $teacherName, subject: $subject, message: $message, action: $action, actionDisplay: $actionDisplay, ptmTime: $ptmTime, status: $status, comment: $comment, respondedByName: $respondedByName, respondedAt: $respondedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PtmRequestCopyWith<$Res> implements $PtmRequestCopyWith<$Res> {
  factory _$PtmRequestCopyWith(_PtmRequest value, $Res Function(_PtmRequest) _then) = __$PtmRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'student_std_id') String studentStdId,@JsonKey(name: 'guardian_name') String? guardianName,@JsonKey(name: 'guardian_names') List<String> guardianNames,@JsonKey(name: 'requester_name') String requesterName,@JsonKey(name: 'teacher_name') String? teacherName, String subject, String message, String action,@JsonKey(name: 'action_display') String actionDisplay,@JsonKey(name: 'ptm_time') String? ptmTime, String status,@JsonKey(name: 'admin_comment') String comment,@JsonKey(name: 'responded_by_name') String? respondedByName,@JsonKey(name: 'responded_at') String? respondedAt,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class __$PtmRequestCopyWithImpl<$Res>
    implements _$PtmRequestCopyWith<$Res> {
  __$PtmRequestCopyWithImpl(this._self, this._then);

  final _PtmRequest _self;
  final $Res Function(_PtmRequest) _then;

/// Create a copy of PtmRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? studentStdId = null,Object? guardianName = freezed,Object? guardianNames = null,Object? requesterName = null,Object? teacherName = freezed,Object? subject = null,Object? message = null,Object? action = null,Object? actionDisplay = null,Object? ptmTime = freezed,Object? status = null,Object? comment = null,Object? respondedByName = freezed,Object? respondedAt = freezed,Object? createdAt = freezed,}) {
  return _then(_PtmRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,studentStdId: null == studentStdId ? _self.studentStdId : studentStdId // ignore: cast_nullable_to_non_nullable
as String,guardianName: freezed == guardianName ? _self.guardianName : guardianName // ignore: cast_nullable_to_non_nullable
as String?,guardianNames: null == guardianNames ? _self._guardianNames : guardianNames // ignore: cast_nullable_to_non_nullable
as List<String>,requesterName: null == requesterName ? _self.requesterName : requesterName // ignore: cast_nullable_to_non_nullable
as String,teacherName: freezed == teacherName ? _self.teacherName : teacherName // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,actionDisplay: null == actionDisplay ? _self.actionDisplay : actionDisplay // ignore: cast_nullable_to_non_nullable
as String,ptmTime: freezed == ptmTime ? _self.ptmTime : ptmTime // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,respondedByName: freezed == respondedByName ? _self.respondedByName : respondedByName // ignore: cast_nullable_to_non_nullable
as String?,respondedAt: freezed == respondedAt ? _self.respondedAt : respondedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PtmPage {

 int get count; List<PtmRequest> get results;
/// Create a copy of PtmPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PtmPageCopyWith<PtmPage> get copyWith => _$PtmPageCopyWithImpl<PtmPage>(this as PtmPage, _$identity);

  /// Serializes this PtmPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PtmPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PtmPage&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PtmPage;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as PtmPage;
  return 'PtmPage(count: ${_this.count}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $PtmPageCopyWith<$Res>  {
  factory $PtmPageCopyWith(PtmPage value, $Res Function(PtmPage) _then) = _$PtmPageCopyWithImpl;
@useResult
$Res call({
 int count, List<PtmRequest> results
});




}
/// @nodoc
class _$PtmPageCopyWithImpl<$Res>
    implements $PtmPageCopyWith<$Res> {
  _$PtmPageCopyWithImpl(this._self, this._then);

  final PtmPage _self;
  final $Res Function(PtmPage) _then;

/// Create a copy of PtmPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? results = null,}) {
  return _then(PtmPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<PtmRequest>,
  ));
}

}


/// Adds pattern-matching-related methods to [PtmPage].
extension PtmPagePatterns on PtmPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PtmPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PtmPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PtmPage value)  $default,){
final _that = this;
switch (_that) {
case _PtmPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PtmPage value)?  $default,){
final _that = this;
switch (_that) {
case _PtmPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<PtmRequest> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PtmPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<PtmRequest> results)  $default,) {final _that = this;
switch (_that) {
case _PtmPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<PtmRequest> results)?  $default,) {final _that = this;
switch (_that) {
case _PtmPage() when $default != null:
return $default(_that.count,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PtmPage implements PtmPage {
  const _PtmPage({this.count = 0,  List<PtmRequest> results = const <PtmRequest>[]}): _results = results;
  factory _PtmPage.fromJson(Map<String, dynamic> json) => _$PtmPageFromJson(json);

@override@JsonKey() final  int count;
 final  List<PtmRequest> _results;
@override@JsonKey() List<PtmRequest> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of PtmPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PtmPageCopyWith<_PtmPage> get copyWith => __$PtmPageCopyWithImpl<_PtmPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PtmPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PtmPage&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'PtmPage(count: $count, results: $results)';
}


}

/// @nodoc
abstract mixin class _$PtmPageCopyWith<$Res> implements $PtmPageCopyWith<$Res> {
  factory _$PtmPageCopyWith(_PtmPage value, $Res Function(_PtmPage) _then) = __$PtmPageCopyWithImpl;
@override @useResult
$Res call({
 int count, List<PtmRequest> results
});




}
/// @nodoc
class __$PtmPageCopyWithImpl<$Res>
    implements _$PtmPageCopyWith<$Res> {
  __$PtmPageCopyWithImpl(this._self, this._then);

  final _PtmPage _self;
  final $Res Function(_PtmPage) _then;

/// Create a copy of PtmPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? results = null,}) {
  return _then(_PtmPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<PtmRequest>,
  ));
}


}


/// @nodoc
mixin _$GuardianContact {

@JsonKey(name: 'guardian_id') int get guardianId;@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'relationship_type') String get relationship;@JsonKey(name: 'is_primary_contact') bool get isPrimary;
/// Create a copy of GuardianContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuardianContactCopyWith<GuardianContact> get copyWith => _$GuardianContactCopyWithImpl<GuardianContact>(this as GuardianContact, _$identity);

  /// Serializes this GuardianContact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GuardianContact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuardianContact&&(identical(other.guardianId, _this.guardianId) || other.guardianId == _this.guardianId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.relationship, _this.relationship) || other.relationship == _this.relationship)&&(identical(other.isPrimary, _this.isPrimary) || other.isPrimary == _this.isPrimary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GuardianContact;
  return Object.hash(runtimeType,_this.guardianId,_this.fullName,_this.relationship,_this.isPrimary);
}

@override
String toString() {
  final _this = this as GuardianContact;
  return 'GuardianContact(guardianId: ${_this.guardianId}, fullName: ${_this.fullName}, relationship: ${_this.relationship}, isPrimary: ${_this.isPrimary})';
}


}

/// @nodoc
abstract mixin class $GuardianContactCopyWith<$Res>  {
  factory $GuardianContactCopyWith(GuardianContact value, $Res Function(GuardianContact) _then) = _$GuardianContactCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'guardian_id') int guardianId,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'relationship_type') String relationship,@JsonKey(name: 'is_primary_contact') bool isPrimary
});




}
/// @nodoc
class _$GuardianContactCopyWithImpl<$Res>
    implements $GuardianContactCopyWith<$Res> {
  _$GuardianContactCopyWithImpl(this._self, this._then);

  final GuardianContact _self;
  final $Res Function(GuardianContact) _then;

/// Create a copy of GuardianContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? guardianId = null,Object? fullName = null,Object? relationship = null,Object? isPrimary = null,}) {
  return _then(GuardianContact(
guardianId: null == guardianId ? _self.guardianId : guardianId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,relationship: null == relationship ? _self.relationship : relationship // ignore: cast_nullable_to_non_nullable
as String,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GuardianContact].
extension GuardianContactPatterns on GuardianContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuardianContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuardianContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuardianContact value)  $default,){
final _that = this;
switch (_that) {
case _GuardianContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuardianContact value)?  $default,){
final _that = this;
switch (_that) {
case _GuardianContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'guardian_id')  int guardianId, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'relationship_type')  String relationship, @JsonKey(name: 'is_primary_contact')  bool isPrimary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuardianContact() when $default != null:
return $default(_that.guardianId,_that.fullName,_that.relationship,_that.isPrimary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'guardian_id')  int guardianId, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'relationship_type')  String relationship, @JsonKey(name: 'is_primary_contact')  bool isPrimary)  $default,) {final _that = this;
switch (_that) {
case _GuardianContact():
return $default(_that.guardianId,_that.fullName,_that.relationship,_that.isPrimary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'guardian_id')  int guardianId, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'relationship_type')  String relationship, @JsonKey(name: 'is_primary_contact')  bool isPrimary)?  $default,) {final _that = this;
switch (_that) {
case _GuardianContact() when $default != null:
return $default(_that.guardianId,_that.fullName,_that.relationship,_that.isPrimary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GuardianContact implements GuardianContact {
  const _GuardianContact({@JsonKey(name: 'guardian_id') required this.guardianId, @JsonKey(name: 'full_name') this.fullName = '', @JsonKey(name: 'relationship_type') this.relationship = '', @JsonKey(name: 'is_primary_contact') this.isPrimary = false});
  factory _GuardianContact.fromJson(Map<String, dynamic> json) => _$GuardianContactFromJson(json);

@override@JsonKey(name: 'guardian_id') final  int guardianId;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'relationship_type') final  String relationship;
@override@JsonKey(name: 'is_primary_contact') final  bool isPrimary;

/// Create a copy of GuardianContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuardianContactCopyWith<_GuardianContact> get copyWith => __$GuardianContactCopyWithImpl<_GuardianContact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuardianContactToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuardianContact&&(identical(other.guardianId, guardianId) || other.guardianId == guardianId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.relationship, relationship) || other.relationship == relationship)&&(identical(other.isPrimary, isPrimary) || other.isPrimary == isPrimary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,guardianId,fullName,relationship,isPrimary);
}

@override
String toString() {
    return 'GuardianContact(guardianId: $guardianId, fullName: $fullName, relationship: $relationship, isPrimary: $isPrimary)';
}


}

/// @nodoc
abstract mixin class _$GuardianContactCopyWith<$Res> implements $GuardianContactCopyWith<$Res> {
  factory _$GuardianContactCopyWith(_GuardianContact value, $Res Function(_GuardianContact) _then) = __$GuardianContactCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'guardian_id') int guardianId,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'relationship_type') String relationship,@JsonKey(name: 'is_primary_contact') bool isPrimary
});




}
/// @nodoc
class __$GuardianContactCopyWithImpl<$Res>
    implements _$GuardianContactCopyWith<$Res> {
  __$GuardianContactCopyWithImpl(this._self, this._then);

  final _GuardianContact _self;
  final $Res Function(_GuardianContact) _then;

/// Create a copy of GuardianContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? guardianId = null,Object? fullName = null,Object? relationship = null,Object? isPrimary = null,}) {
  return _then(_GuardianContact(
guardianId: null == guardianId ? _self.guardianId : guardianId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,relationship: null == relationship ? _self.relationship : relationship // ignore: cast_nullable_to_non_nullable
as String,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PtmSelf {

 int? get teacher;@JsonKey(name: 'teacher_name') String get teacherName; String get email;
/// Create a copy of PtmSelf
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PtmSelfCopyWith<PtmSelf> get copyWith => _$PtmSelfCopyWithImpl<PtmSelf>(this as PtmSelf, _$identity);

  /// Serializes this PtmSelf to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PtmSelf;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PtmSelf&&(identical(other.teacher, _this.teacher) || other.teacher == _this.teacher)&&(identical(other.teacherName, _this.teacherName) || other.teacherName == _this.teacherName)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PtmSelf;
  return Object.hash(runtimeType,_this.teacher,_this.teacherName,_this.email);
}

@override
String toString() {
  final _this = this as PtmSelf;
  return 'PtmSelf(teacher: ${_this.teacher}, teacherName: ${_this.teacherName}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $PtmSelfCopyWith<$Res>  {
  factory $PtmSelfCopyWith(PtmSelf value, $Res Function(PtmSelf) _then) = _$PtmSelfCopyWithImpl;
@useResult
$Res call({
 int? teacher,@JsonKey(name: 'teacher_name') String teacherName, String email
});




}
/// @nodoc
class _$PtmSelfCopyWithImpl<$Res>
    implements $PtmSelfCopyWith<$Res> {
  _$PtmSelfCopyWithImpl(this._self, this._then);

  final PtmSelf _self;
  final $Res Function(PtmSelf) _then;

/// Create a copy of PtmSelf
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? teacher = freezed,Object? teacherName = null,Object? email = null,}) {
  return _then(PtmSelf(
teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as int?,teacherName: null == teacherName ? _self.teacherName : teacherName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PtmSelf].
extension PtmSelfPatterns on PtmSelf {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PtmSelf value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PtmSelf() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PtmSelf value)  $default,){
final _that = this;
switch (_that) {
case _PtmSelf():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PtmSelf value)?  $default,){
final _that = this;
switch (_that) {
case _PtmSelf() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? teacher, @JsonKey(name: 'teacher_name')  String teacherName,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PtmSelf() when $default != null:
return $default(_that.teacher,_that.teacherName,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? teacher, @JsonKey(name: 'teacher_name')  String teacherName,  String email)  $default,) {final _that = this;
switch (_that) {
case _PtmSelf():
return $default(_that.teacher,_that.teacherName,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? teacher, @JsonKey(name: 'teacher_name')  String teacherName,  String email)?  $default,) {final _that = this;
switch (_that) {
case _PtmSelf() when $default != null:
return $default(_that.teacher,_that.teacherName,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PtmSelf implements PtmSelf {
  const _PtmSelf({this.teacher, @JsonKey(name: 'teacher_name') this.teacherName = '', this.email = ''});
  factory _PtmSelf.fromJson(Map<String, dynamic> json) => _$PtmSelfFromJson(json);

@override final  int? teacher;
@override@JsonKey(name: 'teacher_name') final  String teacherName;
@override@JsonKey() final  String email;

/// Create a copy of PtmSelf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PtmSelfCopyWith<_PtmSelf> get copyWith => __$PtmSelfCopyWithImpl<_PtmSelf>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PtmSelfToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PtmSelf&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.teacherName, teacherName) || other.teacherName == teacherName)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,teacher,teacherName,email);
}

@override
String toString() {
    return 'PtmSelf(teacher: $teacher, teacherName: $teacherName, email: $email)';
}


}

/// @nodoc
abstract mixin class _$PtmSelfCopyWith<$Res> implements $PtmSelfCopyWith<$Res> {
  factory _$PtmSelfCopyWith(_PtmSelf value, $Res Function(_PtmSelf) _then) = __$PtmSelfCopyWithImpl;
@override @useResult
$Res call({
 int? teacher,@JsonKey(name: 'teacher_name') String teacherName, String email
});




}
/// @nodoc
class __$PtmSelfCopyWithImpl<$Res>
    implements _$PtmSelfCopyWith<$Res> {
  __$PtmSelfCopyWithImpl(this._self, this._then);

  final _PtmSelf _self;
  final $Res Function(_PtmSelf) _then;

/// Create a copy of PtmSelf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? teacher = freezed,Object? teacherName = null,Object? email = null,}) {
  return _then(_PtmSelf(
teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as int?,teacherName: null == teacherName ? _self.teacherName : teacherName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
