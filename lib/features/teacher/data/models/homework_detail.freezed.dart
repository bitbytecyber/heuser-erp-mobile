// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homework_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Submission {

 String get id; int get student; String get name;@JsonKey(name: 'std_id') String get stdId; String get status;@JsonKey(name: 'submitted_at') String? get submittedAt; String get text; List<TeacherFile> get attachments;@JsonKey(name: 'marks_obtained') int? get marksObtained; String get feedback;@JsonKey(name: 'graded_at') String? get gradedAt;
/// Create a copy of Submission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmissionCopyWith<Submission> get copyWith => _$SubmissionCopyWithImpl<Submission>(this as Submission, _$identity);

  /// Serializes this Submission to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Submission;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Submission&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.text, _this.text) || other.text == _this.text)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.marksObtained, _this.marksObtained) || other.marksObtained == _this.marksObtained)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback)&&(identical(other.gradedAt, _this.gradedAt) || other.gradedAt == _this.gradedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Submission;
  return Object.hash(runtimeType,_this.id,_this.student,_this.name,_this.stdId,_this.status,_this.submittedAt,_this.text,const DeepCollectionEquality().hash(_this.attachments),_this.marksObtained,_this.feedback,_this.gradedAt);
}

@override
String toString() {
  final _this = this as Submission;
  return 'Submission(id: ${_this.id}, student: ${_this.student}, name: ${_this.name}, stdId: ${_this.stdId}, status: ${_this.status}, submittedAt: ${_this.submittedAt}, text: ${_this.text}, attachments: ${_this.attachments}, marksObtained: ${_this.marksObtained}, feedback: ${_this.feedback}, gradedAt: ${_this.gradedAt})';
}


}

/// @nodoc
abstract mixin class $SubmissionCopyWith<$Res>  {
  factory $SubmissionCopyWith(Submission value, $Res Function(Submission) _then) = _$SubmissionCopyWithImpl;
@useResult
$Res call({
 String id, int student, String name,@JsonKey(name: 'std_id') String stdId, String status,@JsonKey(name: 'submitted_at') String? submittedAt, String text, List<TeacherFile> attachments,@JsonKey(name: 'marks_obtained') int? marksObtained, String feedback,@JsonKey(name: 'graded_at') String? gradedAt
});




}
/// @nodoc
class _$SubmissionCopyWithImpl<$Res>
    implements $SubmissionCopyWith<$Res> {
  _$SubmissionCopyWithImpl(this._self, this._then);

  final Submission _self;
  final $Res Function(Submission) _then;

/// Create a copy of Submission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? student = null,Object? name = null,Object? stdId = null,Object? status = null,Object? submittedAt = freezed,Object? text = null,Object? attachments = null,Object? marksObtained = freezed,Object? feedback = null,Object? gradedAt = freezed,}) {
  return _then(Submission(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<TeacherFile>,marksObtained: freezed == marksObtained ? _self.marksObtained : marksObtained // ignore: cast_nullable_to_non_nullable
as int?,feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Submission].
extension SubmissionPatterns on Submission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Submission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Submission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Submission value)  $default,){
final _that = this;
switch (_that) {
case _Submission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Submission value)?  $default,){
final _that = this;
switch (_that) {
case _Submission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int student,  String name, @JsonKey(name: 'std_id')  String stdId,  String status, @JsonKey(name: 'submitted_at')  String? submittedAt,  String text,  List<TeacherFile> attachments, @JsonKey(name: 'marks_obtained')  int? marksObtained,  String feedback, @JsonKey(name: 'graded_at')  String? gradedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Submission() when $default != null:
return $default(_that.id,_that.student,_that.name,_that.stdId,_that.status,_that.submittedAt,_that.text,_that.attachments,_that.marksObtained,_that.feedback,_that.gradedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int student,  String name, @JsonKey(name: 'std_id')  String stdId,  String status, @JsonKey(name: 'submitted_at')  String? submittedAt,  String text,  List<TeacherFile> attachments, @JsonKey(name: 'marks_obtained')  int? marksObtained,  String feedback, @JsonKey(name: 'graded_at')  String? gradedAt)  $default,) {final _that = this;
switch (_that) {
case _Submission():
return $default(_that.id,_that.student,_that.name,_that.stdId,_that.status,_that.submittedAt,_that.text,_that.attachments,_that.marksObtained,_that.feedback,_that.gradedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int student,  String name, @JsonKey(name: 'std_id')  String stdId,  String status, @JsonKey(name: 'submitted_at')  String? submittedAt,  String text,  List<TeacherFile> attachments, @JsonKey(name: 'marks_obtained')  int? marksObtained,  String feedback, @JsonKey(name: 'graded_at')  String? gradedAt)?  $default,) {final _that = this;
switch (_that) {
case _Submission() when $default != null:
return $default(_that.id,_that.student,_that.name,_that.stdId,_that.status,_that.submittedAt,_that.text,_that.attachments,_that.marksObtained,_that.feedback,_that.gradedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Submission extends Submission {
  const _Submission({required this.id, required this.student, this.name = '', @JsonKey(name: 'std_id') this.stdId = '', this.status = 'pending', @JsonKey(name: 'submitted_at') this.submittedAt, this.text = '',  List<TeacherFile> attachments = const <TeacherFile>[], @JsonKey(name: 'marks_obtained') this.marksObtained, this.feedback = '', @JsonKey(name: 'graded_at') this.gradedAt}): _attachments = attachments,super._();
  factory _Submission.fromJson(Map<String, dynamic> json) => _$SubmissionFromJson(json);

@override final  String id;
@override final  int student;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'submitted_at') final  String? submittedAt;
@override@JsonKey() final  String text;
 final  List<TeacherFile> _attachments;
@override@JsonKey() List<TeacherFile> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

@override@JsonKey(name: 'marks_obtained') final  int? marksObtained;
@override@JsonKey() final  String feedback;
@override@JsonKey(name: 'graded_at') final  String? gradedAt;

/// Create a copy of Submission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmissionCopyWith<_Submission> get copyWith => __$SubmissionCopyWithImpl<_Submission>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubmissionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submission&&(identical(other.id, id) || other.id == id)&&(identical(other.student, student) || other.student == student)&&(identical(other.name, name) || other.name == name)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.marksObtained, marksObtained) || other.marksObtained == marksObtained)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.gradedAt, gradedAt) || other.gradedAt == gradedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,student,name,stdId,status,submittedAt,text,const DeepCollectionEquality().hash(_attachments),marksObtained,feedback,gradedAt);
}

@override
String toString() {
    return 'Submission(id: $id, student: $student, name: $name, stdId: $stdId, status: $status, submittedAt: $submittedAt, text: $text, attachments: $attachments, marksObtained: $marksObtained, feedback: $feedback, gradedAt: $gradedAt)';
}


}

/// @nodoc
abstract mixin class _$SubmissionCopyWith<$Res> implements $SubmissionCopyWith<$Res> {
  factory _$SubmissionCopyWith(_Submission value, $Res Function(_Submission) _then) = __$SubmissionCopyWithImpl;
@override @useResult
$Res call({
 String id, int student, String name,@JsonKey(name: 'std_id') String stdId, String status,@JsonKey(name: 'submitted_at') String? submittedAt, String text, List<TeacherFile> attachments,@JsonKey(name: 'marks_obtained') int? marksObtained, String feedback,@JsonKey(name: 'graded_at') String? gradedAt
});




}
/// @nodoc
class __$SubmissionCopyWithImpl<$Res>
    implements _$SubmissionCopyWith<$Res> {
  __$SubmissionCopyWithImpl(this._self, this._then);

  final _Submission _self;
  final $Res Function(_Submission) _then;

/// Create a copy of Submission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? student = null,Object? name = null,Object? stdId = null,Object? status = null,Object? submittedAt = freezed,Object? text = null,Object? attachments = null,Object? marksObtained = freezed,Object? feedback = null,Object? gradedAt = freezed,}) {
  return _then(_Submission(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<TeacherFile>,marksObtained: freezed == marksObtained ? _self.marksObtained : marksObtained // ignore: cast_nullable_to_non_nullable
as int?,feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$HomeworkDetail {

 TeacherHomework get homework;@JsonKey(name: 'can_set') bool get canSet; List<Submission> get submissions;
/// Create a copy of HomeworkDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkDetailCopyWith<HomeworkDetail> get copyWith => _$HomeworkDetailCopyWithImpl<HomeworkDetail>(this as HomeworkDetail, _$identity);

  /// Serializes this HomeworkDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetail&&(identical(other.homework, _this.homework) || other.homework == _this.homework)&&(identical(other.canSet, _this.canSet) || other.canSet == _this.canSet)&&const DeepCollectionEquality().equals(other.submissions, _this.submissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkDetail;
  return Object.hash(runtimeType,_this.homework,_this.canSet,const DeepCollectionEquality().hash(_this.submissions));
}

@override
String toString() {
  final _this = this as HomeworkDetail;
  return 'HomeworkDetail(homework: ${_this.homework}, canSet: ${_this.canSet}, submissions: ${_this.submissions})';
}


}

/// @nodoc
abstract mixin class $HomeworkDetailCopyWith<$Res>  {
  factory $HomeworkDetailCopyWith(HomeworkDetail value, $Res Function(HomeworkDetail) _then) = _$HomeworkDetailCopyWithImpl;
@useResult
$Res call({
 TeacherHomework homework,@JsonKey(name: 'can_set') bool canSet, List<Submission> submissions
});


$TeacherHomeworkCopyWith<$Res> get homework;

}
/// @nodoc
class _$HomeworkDetailCopyWithImpl<$Res>
    implements $HomeworkDetailCopyWith<$Res> {
  _$HomeworkDetailCopyWithImpl(this._self, this._then);

  final HomeworkDetail _self;
  final $Res Function(HomeworkDetail) _then;

/// Create a copy of HomeworkDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? homework = null,Object? canSet = null,Object? submissions = null,}) {
  return _then(HomeworkDetail(
homework: null == homework ? _self.homework : homework // ignore: cast_nullable_to_non_nullable
as TeacherHomework,canSet: null == canSet ? _self.canSet : canSet // ignore: cast_nullable_to_non_nullable
as bool,submissions: null == submissions ? _self.submissions : submissions // ignore: cast_nullable_to_non_nullable
as List<Submission>,
  ));
}
/// Create a copy of HomeworkDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherHomeworkCopyWith<$Res> get homework {
  
  return $TeacherHomeworkCopyWith<$Res>(_self.homework, (value) {
    return _then(_self.copyWith(homework: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeworkDetail].
extension HomeworkDetailPatterns on HomeworkDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkDetail value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkDetail value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TeacherHomework homework, @JsonKey(name: 'can_set')  bool canSet,  List<Submission> submissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkDetail() when $default != null:
return $default(_that.homework,_that.canSet,_that.submissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TeacherHomework homework, @JsonKey(name: 'can_set')  bool canSet,  List<Submission> submissions)  $default,) {final _that = this;
switch (_that) {
case _HomeworkDetail():
return $default(_that.homework,_that.canSet,_that.submissions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TeacherHomework homework, @JsonKey(name: 'can_set')  bool canSet,  List<Submission> submissions)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkDetail() when $default != null:
return $default(_that.homework,_that.canSet,_that.submissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkDetail implements HomeworkDetail {
  const _HomeworkDetail({required this.homework, @JsonKey(name: 'can_set') this.canSet = false,  List<Submission> submissions = const <Submission>[]}): _submissions = submissions;
  factory _HomeworkDetail.fromJson(Map<String, dynamic> json) => _$HomeworkDetailFromJson(json);

@override final  TeacherHomework homework;
@override@JsonKey(name: 'can_set') final  bool canSet;
 final  List<Submission> _submissions;
@override@JsonKey() List<Submission> get submissions {
  if (_submissions is EqualUnmodifiableListView) return _submissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_submissions);
}


/// Create a copy of HomeworkDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkDetailCopyWith<_HomeworkDetail> get copyWith => __$HomeworkDetailCopyWithImpl<_HomeworkDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkDetail&&(identical(other.homework, homework) || other.homework == homework)&&(identical(other.canSet, canSet) || other.canSet == canSet)&&const DeepCollectionEquality().equals(other.submissions, _submissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,homework,canSet,const DeepCollectionEquality().hash(_submissions));
}

@override
String toString() {
    return 'HomeworkDetail(homework: $homework, canSet: $canSet, submissions: $submissions)';
}


}

/// @nodoc
abstract mixin class _$HomeworkDetailCopyWith<$Res> implements $HomeworkDetailCopyWith<$Res> {
  factory _$HomeworkDetailCopyWith(_HomeworkDetail value, $Res Function(_HomeworkDetail) _then) = __$HomeworkDetailCopyWithImpl;
@override @useResult
$Res call({
 TeacherHomework homework,@JsonKey(name: 'can_set') bool canSet, List<Submission> submissions
});


@override $TeacherHomeworkCopyWith<$Res> get homework;

}
/// @nodoc
class __$HomeworkDetailCopyWithImpl<$Res>
    implements _$HomeworkDetailCopyWith<$Res> {
  __$HomeworkDetailCopyWithImpl(this._self, this._then);

  final _HomeworkDetail _self;
  final $Res Function(_HomeworkDetail) _then;

/// Create a copy of HomeworkDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? homework = null,Object? canSet = null,Object? submissions = null,}) {
  return _then(_HomeworkDetail(
homework: null == homework ? _self.homework : homework // ignore: cast_nullable_to_non_nullable
as TeacherHomework,canSet: null == canSet ? _self.canSet : canSet // ignore: cast_nullable_to_non_nullable
as bool,submissions: null == submissions ? _self._submissions : submissions // ignore: cast_nullable_to_non_nullable
as List<Submission>,
  ));
}

/// Create a copy of HomeworkDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherHomeworkCopyWith<$Res> get homework {
  
  return $TeacherHomeworkCopyWith<$Res>(_self.homework, (value) {
    return _then(_self.copyWith(homework: value));
  });
}
}


/// @nodoc
mixin _$GradeResult {

 String get id; String get status;@JsonKey(name: 'marks_obtained') int? get marksObtained; String get feedback;
/// Create a copy of GradeResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GradeResultCopyWith<GradeResult> get copyWith => _$GradeResultCopyWithImpl<GradeResult>(this as GradeResult, _$identity);

  /// Serializes this GradeResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GradeResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GradeResult&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.marksObtained, _this.marksObtained) || other.marksObtained == _this.marksObtained)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GradeResult;
  return Object.hash(runtimeType,_this.id,_this.status,_this.marksObtained,_this.feedback);
}

@override
String toString() {
  final _this = this as GradeResult;
  return 'GradeResult(id: ${_this.id}, status: ${_this.status}, marksObtained: ${_this.marksObtained}, feedback: ${_this.feedback})';
}


}

/// @nodoc
abstract mixin class $GradeResultCopyWith<$Res>  {
  factory $GradeResultCopyWith(GradeResult value, $Res Function(GradeResult) _then) = _$GradeResultCopyWithImpl;
@useResult
$Res call({
 String id, String status,@JsonKey(name: 'marks_obtained') int? marksObtained, String feedback
});




}
/// @nodoc
class _$GradeResultCopyWithImpl<$Res>
    implements $GradeResultCopyWith<$Res> {
  _$GradeResultCopyWithImpl(this._self, this._then);

  final GradeResult _self;
  final $Res Function(GradeResult) _then;

/// Create a copy of GradeResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? marksObtained = freezed,Object? feedback = null,}) {
  return _then(GradeResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,marksObtained: freezed == marksObtained ? _self.marksObtained : marksObtained // ignore: cast_nullable_to_non_nullable
as int?,feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GradeResult].
extension GradeResultPatterns on GradeResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GradeResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GradeResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GradeResult value)  $default,){
final _that = this;
switch (_that) {
case _GradeResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GradeResult value)?  $default,){
final _that = this;
switch (_that) {
case _GradeResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String status, @JsonKey(name: 'marks_obtained')  int? marksObtained,  String feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GradeResult() when $default != null:
return $default(_that.id,_that.status,_that.marksObtained,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String status, @JsonKey(name: 'marks_obtained')  int? marksObtained,  String feedback)  $default,) {final _that = this;
switch (_that) {
case _GradeResult():
return $default(_that.id,_that.status,_that.marksObtained,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String status, @JsonKey(name: 'marks_obtained')  int? marksObtained,  String feedback)?  $default,) {final _that = this;
switch (_that) {
case _GradeResult() when $default != null:
return $default(_that.id,_that.status,_that.marksObtained,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GradeResult implements GradeResult {
  const _GradeResult({required this.id, this.status = 'graded', @JsonKey(name: 'marks_obtained') this.marksObtained, this.feedback = ''});
  factory _GradeResult.fromJson(Map<String, dynamic> json) => _$GradeResultFromJson(json);

@override final  String id;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'marks_obtained') final  int? marksObtained;
@override@JsonKey() final  String feedback;

/// Create a copy of GradeResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GradeResultCopyWith<_GradeResult> get copyWith => __$GradeResultCopyWithImpl<_GradeResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GradeResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GradeResult&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.marksObtained, marksObtained) || other.marksObtained == marksObtained)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,marksObtained,feedback);
}

@override
String toString() {
    return 'GradeResult(id: $id, status: $status, marksObtained: $marksObtained, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$GradeResultCopyWith<$Res> implements $GradeResultCopyWith<$Res> {
  factory _$GradeResultCopyWith(_GradeResult value, $Res Function(_GradeResult) _then) = __$GradeResultCopyWithImpl;
@override @useResult
$Res call({
 String id, String status,@JsonKey(name: 'marks_obtained') int? marksObtained, String feedback
});




}
/// @nodoc
class __$GradeResultCopyWithImpl<$Res>
    implements _$GradeResultCopyWith<$Res> {
  __$GradeResultCopyWithImpl(this._self, this._then);

  final _GradeResult _self;
  final $Res Function(_GradeResult) _then;

/// Create a copy of GradeResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? marksObtained = freezed,Object? feedback = null,}) {
  return _then(_GradeResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,marksObtained: freezed == marksObtained ? _self.marksObtained : marksObtained // ignore: cast_nullable_to_non_nullable
as int?,feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
