// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homework_question.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionPage {

 int get count; List<HomeworkQuestion> get results;
/// Create a copy of QuestionPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionPageCopyWith<QuestionPage> get copyWith => _$QuestionPageCopyWithImpl<QuestionPage>(this as QuestionPage, _$identity);

  /// Serializes this QuestionPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuestionPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionPage&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuestionPage;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as QuestionPage;
  return 'QuestionPage(count: ${_this.count}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $QuestionPageCopyWith<$Res>  {
  factory $QuestionPageCopyWith(QuestionPage value, $Res Function(QuestionPage) _then) = _$QuestionPageCopyWithImpl;
@useResult
$Res call({
 int count, List<HomeworkQuestion> results
});




}
/// @nodoc
class _$QuestionPageCopyWithImpl<$Res>
    implements $QuestionPageCopyWith<$Res> {
  _$QuestionPageCopyWithImpl(this._self, this._then);

  final QuestionPage _self;
  final $Res Function(QuestionPage) _then;

/// Create a copy of QuestionPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? results = null,}) {
  return _then(QuestionPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<HomeworkQuestion>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionPage].
extension QuestionPagePatterns on QuestionPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionPage value)  $default,){
final _that = this;
switch (_that) {
case _QuestionPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionPage value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<HomeworkQuestion> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<HomeworkQuestion> results)  $default,) {final _that = this;
switch (_that) {
case _QuestionPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<HomeworkQuestion> results)?  $default,) {final _that = this;
switch (_that) {
case _QuestionPage() when $default != null:
return $default(_that.count,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionPage implements QuestionPage {
  const _QuestionPage({this.count = 0,  List<HomeworkQuestion> results = const <HomeworkQuestion>[]}): _results = results;
  factory _QuestionPage.fromJson(Map<String, dynamic> json) => _$QuestionPageFromJson(json);

@override@JsonKey() final  int count;
 final  List<HomeworkQuestion> _results;
@override@JsonKey() List<HomeworkQuestion> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of QuestionPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionPageCopyWith<_QuestionPage> get copyWith => __$QuestionPageCopyWithImpl<_QuestionPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionPage&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'QuestionPage(count: $count, results: $results)';
}


}

/// @nodoc
abstract mixin class _$QuestionPageCopyWith<$Res> implements $QuestionPageCopyWith<$Res> {
  factory _$QuestionPageCopyWith(_QuestionPage value, $Res Function(_QuestionPage) _then) = __$QuestionPageCopyWithImpl;
@override @useResult
$Res call({
 int count, List<HomeworkQuestion> results
});




}
/// @nodoc
class __$QuestionPageCopyWithImpl<$Res>
    implements _$QuestionPageCopyWith<$Res> {
  __$QuestionPageCopyWithImpl(this._self, this._then);

  final _QuestionPage _self;
  final $Res Function(_QuestionPage) _then;

/// Create a copy of QuestionPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? results = null,}) {
  return _then(_QuestionPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<HomeworkQuestion>,
  ));
}


}


/// @nodoc
mixin _$HomeworkQuestion {

 String get id; String get assignment;@JsonKey(name: 'assignment_title') String? get assignmentTitle;@JsonKey(name: 'assignment_due_date') String? get assignmentDueDate;@JsonKey(name: 'subject_name') String? get subjectName;@JsonKey(name: 'student_name') String? get studentName;@JsonKey(name: 'student_std_id') String? get studentStdId;@JsonKey(name: 'raised_by_name') String? get raisedByName;/// `student` or `guardian`.
@JsonKey(name: 'raised_by_role') String? get raisedByRole;@JsonKey(name: 'teacher_name') String? get teacherName; String get visibility;@JsonKey(unknownEnumValue: QuestionCategory.other) QuestionCategory get category; String get subject;@JsonKey(unknownEnumValue: QuestionStatus.unknown) QuestionStatus get status;@JsonKey(name: 'follower_count') int get followerCount;@JsonKey(name: 'message_count') int get messageCount;@JsonKey(name: 'is_mine') bool get isMine;@JsonKey(name: 'is_following') bool get isFollowing; bool get unread;@JsonKey(name: 'last_message_at') String? get lastMessageAt;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'viewer_role', unknownEnumValue: QuestionRole.other) QuestionRole get viewerRole; List<QuestionMessage> get messages;
/// Create a copy of HomeworkQuestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkQuestionCopyWith<HomeworkQuestion> get copyWith => _$HomeworkQuestionCopyWithImpl<HomeworkQuestion>(this as HomeworkQuestion, _$identity);

  /// Serializes this HomeworkQuestion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeworkQuestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkQuestion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.assignment, _this.assignment) || other.assignment == _this.assignment)&&(identical(other.assignmentTitle, _this.assignmentTitle) || other.assignmentTitle == _this.assignmentTitle)&&(identical(other.assignmentDueDate, _this.assignmentDueDate) || other.assignmentDueDate == _this.assignmentDueDate)&&(identical(other.subjectName, _this.subjectName) || other.subjectName == _this.subjectName)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.studentStdId, _this.studentStdId) || other.studentStdId == _this.studentStdId)&&(identical(other.raisedByName, _this.raisedByName) || other.raisedByName == _this.raisedByName)&&(identical(other.raisedByRole, _this.raisedByRole) || other.raisedByRole == _this.raisedByRole)&&(identical(other.teacherName, _this.teacherName) || other.teacherName == _this.teacherName)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.followerCount, _this.followerCount) || other.followerCount == _this.followerCount)&&(identical(other.messageCount, _this.messageCount) || other.messageCount == _this.messageCount)&&(identical(other.isMine, _this.isMine) || other.isMine == _this.isMine)&&(identical(other.isFollowing, _this.isFollowing) || other.isFollowing == _this.isFollowing)&&(identical(other.unread, _this.unread) || other.unread == _this.unread)&&(identical(other.lastMessageAt, _this.lastMessageAt) || other.lastMessageAt == _this.lastMessageAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.viewerRole, _this.viewerRole) || other.viewerRole == _this.viewerRole)&&const DeepCollectionEquality().equals(other.messages, _this.messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeworkQuestion;
  return Object.hashAll([runtimeType,_this.id,_this.assignment,_this.assignmentTitle,_this.assignmentDueDate,_this.subjectName,_this.studentName,_this.studentStdId,_this.raisedByName,_this.raisedByRole,_this.teacherName,_this.visibility,_this.category,_this.subject,_this.status,_this.followerCount,_this.messageCount,_this.isMine,_this.isFollowing,_this.unread,_this.lastMessageAt,_this.createdAt,_this.viewerRole,const DeepCollectionEquality().hash(_this.messages)]);
}

@override
String toString() {
  final _this = this as HomeworkQuestion;
  return 'HomeworkQuestion(id: ${_this.id}, assignment: ${_this.assignment}, assignmentTitle: ${_this.assignmentTitle}, assignmentDueDate: ${_this.assignmentDueDate}, subjectName: ${_this.subjectName}, studentName: ${_this.studentName}, studentStdId: ${_this.studentStdId}, raisedByName: ${_this.raisedByName}, raisedByRole: ${_this.raisedByRole}, teacherName: ${_this.teacherName}, visibility: ${_this.visibility}, category: ${_this.category}, subject: ${_this.subject}, status: ${_this.status}, followerCount: ${_this.followerCount}, messageCount: ${_this.messageCount}, isMine: ${_this.isMine}, isFollowing: ${_this.isFollowing}, unread: ${_this.unread}, lastMessageAt: ${_this.lastMessageAt}, createdAt: ${_this.createdAt}, viewerRole: ${_this.viewerRole}, messages: ${_this.messages})';
}


}

/// @nodoc
abstract mixin class $HomeworkQuestionCopyWith<$Res>  {
  factory $HomeworkQuestionCopyWith(HomeworkQuestion value, $Res Function(HomeworkQuestion) _then) = _$HomeworkQuestionCopyWithImpl;
@useResult
$Res call({
 String id, String assignment,@JsonKey(name: 'assignment_title') String? assignmentTitle,@JsonKey(name: 'assignment_due_date') String? assignmentDueDate,@JsonKey(name: 'subject_name') String? subjectName,@JsonKey(name: 'student_name') String? studentName,@JsonKey(name: 'student_std_id') String? studentStdId,@JsonKey(name: 'raised_by_name') String? raisedByName,@JsonKey(name: 'raised_by_role') String? raisedByRole,@JsonKey(name: 'teacher_name') String? teacherName, String visibility,@JsonKey(unknownEnumValue: QuestionCategory.other) QuestionCategory category, String subject,@JsonKey(unknownEnumValue: QuestionStatus.unknown) QuestionStatus status,@JsonKey(name: 'follower_count') int followerCount,@JsonKey(name: 'message_count') int messageCount,@JsonKey(name: 'is_mine') bool isMine,@JsonKey(name: 'is_following') bool isFollowing, bool unread,@JsonKey(name: 'last_message_at') String? lastMessageAt,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'viewer_role', unknownEnumValue: QuestionRole.other) QuestionRole viewerRole, List<QuestionMessage> messages
});




}
/// @nodoc
class _$HomeworkQuestionCopyWithImpl<$Res>
    implements $HomeworkQuestionCopyWith<$Res> {
  _$HomeworkQuestionCopyWithImpl(this._self, this._then);

  final HomeworkQuestion _self;
  final $Res Function(HomeworkQuestion) _then;

/// Create a copy of HomeworkQuestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? assignment = null,Object? assignmentTitle = freezed,Object? assignmentDueDate = freezed,Object? subjectName = freezed,Object? studentName = freezed,Object? studentStdId = freezed,Object? raisedByName = freezed,Object? raisedByRole = freezed,Object? teacherName = freezed,Object? visibility = null,Object? category = null,Object? subject = null,Object? status = null,Object? followerCount = null,Object? messageCount = null,Object? isMine = null,Object? isFollowing = null,Object? unread = null,Object? lastMessageAt = freezed,Object? createdAt = freezed,Object? viewerRole = null,Object? messages = null,}) {
  return _then(HomeworkQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assignment: null == assignment ? _self.assignment : assignment // ignore: cast_nullable_to_non_nullable
as String,assignmentTitle: freezed == assignmentTitle ? _self.assignmentTitle : assignmentTitle // ignore: cast_nullable_to_non_nullable
as String?,assignmentDueDate: freezed == assignmentDueDate ? _self.assignmentDueDate : assignmentDueDate // ignore: cast_nullable_to_non_nullable
as String?,subjectName: freezed == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String?,studentName: freezed == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String?,studentStdId: freezed == studentStdId ? _self.studentStdId : studentStdId // ignore: cast_nullable_to_non_nullable
as String?,raisedByName: freezed == raisedByName ? _self.raisedByName : raisedByName // ignore: cast_nullable_to_non_nullable
as String?,raisedByRole: freezed == raisedByRole ? _self.raisedByRole : raisedByRole // ignore: cast_nullable_to_non_nullable
as String?,teacherName: freezed == teacherName ? _self.teacherName : teacherName // ignore: cast_nullable_to_non_nullable
as String?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as QuestionCategory,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as QuestionStatus,followerCount: null == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int,messageCount: null == messageCount ? _self.messageCount : messageCount // ignore: cast_nullable_to_non_nullable
as int,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,unread: null == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as bool,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,viewerRole: null == viewerRole ? _self.viewerRole : viewerRole // ignore: cast_nullable_to_non_nullable
as QuestionRole,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<QuestionMessage>,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkQuestion].
extension HomeworkQuestionPatterns on HomeworkQuestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkQuestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkQuestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkQuestion value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkQuestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkQuestion value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkQuestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String assignment, @JsonKey(name: 'assignment_title')  String? assignmentTitle, @JsonKey(name: 'assignment_due_date')  String? assignmentDueDate, @JsonKey(name: 'subject_name')  String? subjectName, @JsonKey(name: 'student_name')  String? studentName, @JsonKey(name: 'student_std_id')  String? studentStdId, @JsonKey(name: 'raised_by_name')  String? raisedByName, @JsonKey(name: 'raised_by_role')  String? raisedByRole, @JsonKey(name: 'teacher_name')  String? teacherName,  String visibility, @JsonKey(unknownEnumValue: QuestionCategory.other)  QuestionCategory category,  String subject, @JsonKey(unknownEnumValue: QuestionStatus.unknown)  QuestionStatus status, @JsonKey(name: 'follower_count')  int followerCount, @JsonKey(name: 'message_count')  int messageCount, @JsonKey(name: 'is_mine')  bool isMine, @JsonKey(name: 'is_following')  bool isFollowing,  bool unread, @JsonKey(name: 'last_message_at')  String? lastMessageAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'viewer_role', unknownEnumValue: QuestionRole.other)  QuestionRole viewerRole,  List<QuestionMessage> messages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkQuestion() when $default != null:
return $default(_that.id,_that.assignment,_that.assignmentTitle,_that.assignmentDueDate,_that.subjectName,_that.studentName,_that.studentStdId,_that.raisedByName,_that.raisedByRole,_that.teacherName,_that.visibility,_that.category,_that.subject,_that.status,_that.followerCount,_that.messageCount,_that.isMine,_that.isFollowing,_that.unread,_that.lastMessageAt,_that.createdAt,_that.viewerRole,_that.messages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String assignment, @JsonKey(name: 'assignment_title')  String? assignmentTitle, @JsonKey(name: 'assignment_due_date')  String? assignmentDueDate, @JsonKey(name: 'subject_name')  String? subjectName, @JsonKey(name: 'student_name')  String? studentName, @JsonKey(name: 'student_std_id')  String? studentStdId, @JsonKey(name: 'raised_by_name')  String? raisedByName, @JsonKey(name: 'raised_by_role')  String? raisedByRole, @JsonKey(name: 'teacher_name')  String? teacherName,  String visibility, @JsonKey(unknownEnumValue: QuestionCategory.other)  QuestionCategory category,  String subject, @JsonKey(unknownEnumValue: QuestionStatus.unknown)  QuestionStatus status, @JsonKey(name: 'follower_count')  int followerCount, @JsonKey(name: 'message_count')  int messageCount, @JsonKey(name: 'is_mine')  bool isMine, @JsonKey(name: 'is_following')  bool isFollowing,  bool unread, @JsonKey(name: 'last_message_at')  String? lastMessageAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'viewer_role', unknownEnumValue: QuestionRole.other)  QuestionRole viewerRole,  List<QuestionMessage> messages)  $default,) {final _that = this;
switch (_that) {
case _HomeworkQuestion():
return $default(_that.id,_that.assignment,_that.assignmentTitle,_that.assignmentDueDate,_that.subjectName,_that.studentName,_that.studentStdId,_that.raisedByName,_that.raisedByRole,_that.teacherName,_that.visibility,_that.category,_that.subject,_that.status,_that.followerCount,_that.messageCount,_that.isMine,_that.isFollowing,_that.unread,_that.lastMessageAt,_that.createdAt,_that.viewerRole,_that.messages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String assignment, @JsonKey(name: 'assignment_title')  String? assignmentTitle, @JsonKey(name: 'assignment_due_date')  String? assignmentDueDate, @JsonKey(name: 'subject_name')  String? subjectName, @JsonKey(name: 'student_name')  String? studentName, @JsonKey(name: 'student_std_id')  String? studentStdId, @JsonKey(name: 'raised_by_name')  String? raisedByName, @JsonKey(name: 'raised_by_role')  String? raisedByRole, @JsonKey(name: 'teacher_name')  String? teacherName,  String visibility, @JsonKey(unknownEnumValue: QuestionCategory.other)  QuestionCategory category,  String subject, @JsonKey(unknownEnumValue: QuestionStatus.unknown)  QuestionStatus status, @JsonKey(name: 'follower_count')  int followerCount, @JsonKey(name: 'message_count')  int messageCount, @JsonKey(name: 'is_mine')  bool isMine, @JsonKey(name: 'is_following')  bool isFollowing,  bool unread, @JsonKey(name: 'last_message_at')  String? lastMessageAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'viewer_role', unknownEnumValue: QuestionRole.other)  QuestionRole viewerRole,  List<QuestionMessage> messages)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkQuestion() when $default != null:
return $default(_that.id,_that.assignment,_that.assignmentTitle,_that.assignmentDueDate,_that.subjectName,_that.studentName,_that.studentStdId,_that.raisedByName,_that.raisedByRole,_that.teacherName,_that.visibility,_that.category,_that.subject,_that.status,_that.followerCount,_that.messageCount,_that.isMine,_that.isFollowing,_that.unread,_that.lastMessageAt,_that.createdAt,_that.viewerRole,_that.messages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkQuestion extends HomeworkQuestion {
  const _HomeworkQuestion({required this.id, this.assignment = '', @JsonKey(name: 'assignment_title') this.assignmentTitle, @JsonKey(name: 'assignment_due_date') this.assignmentDueDate, @JsonKey(name: 'subject_name') this.subjectName, @JsonKey(name: 'student_name') this.studentName, @JsonKey(name: 'student_std_id') this.studentStdId, @JsonKey(name: 'raised_by_name') this.raisedByName, @JsonKey(name: 'raised_by_role') this.raisedByRole, @JsonKey(name: 'teacher_name') this.teacherName, this.visibility = 'class', @JsonKey(unknownEnumValue: QuestionCategory.other) this.category = QuestionCategory.other, this.subject = '', @JsonKey(unknownEnumValue: QuestionStatus.unknown) this.status = QuestionStatus.open, @JsonKey(name: 'follower_count') this.followerCount = 0, @JsonKey(name: 'message_count') this.messageCount = 0, @JsonKey(name: 'is_mine') this.isMine = false, @JsonKey(name: 'is_following') this.isFollowing = false, this.unread = false, @JsonKey(name: 'last_message_at') this.lastMessageAt, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'viewer_role', unknownEnumValue: QuestionRole.other) this.viewerRole = QuestionRole.other,  List<QuestionMessage> messages = const <QuestionMessage>[]}): _messages = messages,super._();
  factory _HomeworkQuestion.fromJson(Map<String, dynamic> json) => _$HomeworkQuestionFromJson(json);

@override final  String id;
@override@JsonKey() final  String assignment;
@override@JsonKey(name: 'assignment_title') final  String? assignmentTitle;
@override@JsonKey(name: 'assignment_due_date') final  String? assignmentDueDate;
@override@JsonKey(name: 'subject_name') final  String? subjectName;
@override@JsonKey(name: 'student_name') final  String? studentName;
@override@JsonKey(name: 'student_std_id') final  String? studentStdId;
@override@JsonKey(name: 'raised_by_name') final  String? raisedByName;
/// `student` or `guardian`.
@override@JsonKey(name: 'raised_by_role') final  String? raisedByRole;
@override@JsonKey(name: 'teacher_name') final  String? teacherName;
@override@JsonKey() final  String visibility;
@override@JsonKey(unknownEnumValue: QuestionCategory.other) final  QuestionCategory category;
@override@JsonKey() final  String subject;
@override@JsonKey(unknownEnumValue: QuestionStatus.unknown) final  QuestionStatus status;
@override@JsonKey(name: 'follower_count') final  int followerCount;
@override@JsonKey(name: 'message_count') final  int messageCount;
@override@JsonKey(name: 'is_mine') final  bool isMine;
@override@JsonKey(name: 'is_following') final  bool isFollowing;
@override@JsonKey() final  bool unread;
@override@JsonKey(name: 'last_message_at') final  String? lastMessageAt;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'viewer_role', unknownEnumValue: QuestionRole.other) final  QuestionRole viewerRole;
 final  List<QuestionMessage> _messages;
@override@JsonKey() List<QuestionMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of HomeworkQuestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkQuestionCopyWith<_HomeworkQuestion> get copyWith => __$HomeworkQuestionCopyWithImpl<_HomeworkQuestion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkQuestionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkQuestion&&(identical(other.id, id) || other.id == id)&&(identical(other.assignment, assignment) || other.assignment == assignment)&&(identical(other.assignmentTitle, assignmentTitle) || other.assignmentTitle == assignmentTitle)&&(identical(other.assignmentDueDate, assignmentDueDate) || other.assignmentDueDate == assignmentDueDate)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.studentStdId, studentStdId) || other.studentStdId == studentStdId)&&(identical(other.raisedByName, raisedByName) || other.raisedByName == raisedByName)&&(identical(other.raisedByRole, raisedByRole) || other.raisedByRole == raisedByRole)&&(identical(other.teacherName, teacherName) || other.teacherName == teacherName)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.category, category) || other.category == category)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.status, status) || other.status == status)&&(identical(other.followerCount, followerCount) || other.followerCount == followerCount)&&(identical(other.messageCount, messageCount) || other.messageCount == messageCount)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing)&&(identical(other.unread, unread) || other.unread == unread)&&(identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.viewerRole, viewerRole) || other.viewerRole == viewerRole)&&const DeepCollectionEquality().equals(other.messages, _messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,assignment,assignmentTitle,assignmentDueDate,subjectName,studentName,studentStdId,raisedByName,raisedByRole,teacherName,visibility,category,subject,status,followerCount,messageCount,isMine,isFollowing,unread,lastMessageAt,createdAt,viewerRole,const DeepCollectionEquality().hash(_messages)]);
}

@override
String toString() {
    return 'HomeworkQuestion(id: $id, assignment: $assignment, assignmentTitle: $assignmentTitle, assignmentDueDate: $assignmentDueDate, subjectName: $subjectName, studentName: $studentName, studentStdId: $studentStdId, raisedByName: $raisedByName, raisedByRole: $raisedByRole, teacherName: $teacherName, visibility: $visibility, category: $category, subject: $subject, status: $status, followerCount: $followerCount, messageCount: $messageCount, isMine: $isMine, isFollowing: $isFollowing, unread: $unread, lastMessageAt: $lastMessageAt, createdAt: $createdAt, viewerRole: $viewerRole, messages: $messages)';
}


}

/// @nodoc
abstract mixin class _$HomeworkQuestionCopyWith<$Res> implements $HomeworkQuestionCopyWith<$Res> {
  factory _$HomeworkQuestionCopyWith(_HomeworkQuestion value, $Res Function(_HomeworkQuestion) _then) = __$HomeworkQuestionCopyWithImpl;
@override @useResult
$Res call({
 String id, String assignment,@JsonKey(name: 'assignment_title') String? assignmentTitle,@JsonKey(name: 'assignment_due_date') String? assignmentDueDate,@JsonKey(name: 'subject_name') String? subjectName,@JsonKey(name: 'student_name') String? studentName,@JsonKey(name: 'student_std_id') String? studentStdId,@JsonKey(name: 'raised_by_name') String? raisedByName,@JsonKey(name: 'raised_by_role') String? raisedByRole,@JsonKey(name: 'teacher_name') String? teacherName, String visibility,@JsonKey(unknownEnumValue: QuestionCategory.other) QuestionCategory category, String subject,@JsonKey(unknownEnumValue: QuestionStatus.unknown) QuestionStatus status,@JsonKey(name: 'follower_count') int followerCount,@JsonKey(name: 'message_count') int messageCount,@JsonKey(name: 'is_mine') bool isMine,@JsonKey(name: 'is_following') bool isFollowing, bool unread,@JsonKey(name: 'last_message_at') String? lastMessageAt,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'viewer_role', unknownEnumValue: QuestionRole.other) QuestionRole viewerRole, List<QuestionMessage> messages
});




}
/// @nodoc
class __$HomeworkQuestionCopyWithImpl<$Res>
    implements _$HomeworkQuestionCopyWith<$Res> {
  __$HomeworkQuestionCopyWithImpl(this._self, this._then);

  final _HomeworkQuestion _self;
  final $Res Function(_HomeworkQuestion) _then;

/// Create a copy of HomeworkQuestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? assignment = null,Object? assignmentTitle = freezed,Object? assignmentDueDate = freezed,Object? subjectName = freezed,Object? studentName = freezed,Object? studentStdId = freezed,Object? raisedByName = freezed,Object? raisedByRole = freezed,Object? teacherName = freezed,Object? visibility = null,Object? category = null,Object? subject = null,Object? status = null,Object? followerCount = null,Object? messageCount = null,Object? isMine = null,Object? isFollowing = null,Object? unread = null,Object? lastMessageAt = freezed,Object? createdAt = freezed,Object? viewerRole = null,Object? messages = null,}) {
  return _then(_HomeworkQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assignment: null == assignment ? _self.assignment : assignment // ignore: cast_nullable_to_non_nullable
as String,assignmentTitle: freezed == assignmentTitle ? _self.assignmentTitle : assignmentTitle // ignore: cast_nullable_to_non_nullable
as String?,assignmentDueDate: freezed == assignmentDueDate ? _self.assignmentDueDate : assignmentDueDate // ignore: cast_nullable_to_non_nullable
as String?,subjectName: freezed == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String?,studentName: freezed == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String?,studentStdId: freezed == studentStdId ? _self.studentStdId : studentStdId // ignore: cast_nullable_to_non_nullable
as String?,raisedByName: freezed == raisedByName ? _self.raisedByName : raisedByName // ignore: cast_nullable_to_non_nullable
as String?,raisedByRole: freezed == raisedByRole ? _self.raisedByRole : raisedByRole // ignore: cast_nullable_to_non_nullable
as String?,teacherName: freezed == teacherName ? _self.teacherName : teacherName // ignore: cast_nullable_to_non_nullable
as String?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as QuestionCategory,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as QuestionStatus,followerCount: null == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int,messageCount: null == messageCount ? _self.messageCount : messageCount // ignore: cast_nullable_to_non_nullable
as int,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,unread: null == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as bool,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,viewerRole: null == viewerRole ? _self.viewerRole : viewerRole // ignore: cast_nullable_to_non_nullable
as QuestionRole,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<QuestionMessage>,
  ));
}


}


/// @nodoc
mixin _$QuestionMessage {

 String get id;/// `student`, `teacher`, `admin` or `guardian`.
@JsonKey(name: 'author_role') String get authorRole;@JsonKey(name: 'author_display_name') String get authorName; String get body;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of QuestionMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionMessageCopyWith<QuestionMessage> get copyWith => _$QuestionMessageCopyWithImpl<QuestionMessage>(this as QuestionMessage, _$identity);

  /// Serializes this QuestionMessage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuestionMessage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionMessage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.authorRole, _this.authorRole) || other.authorRole == _this.authorRole)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuestionMessage;
  return Object.hash(runtimeType,_this.id,_this.authorRole,_this.authorName,_this.body,_this.createdAt);
}

@override
String toString() {
  final _this = this as QuestionMessage;
  return 'QuestionMessage(id: ${_this.id}, authorRole: ${_this.authorRole}, authorName: ${_this.authorName}, body: ${_this.body}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $QuestionMessageCopyWith<$Res>  {
  factory $QuestionMessageCopyWith(QuestionMessage value, $Res Function(QuestionMessage) _then) = _$QuestionMessageCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'author_role') String authorRole,@JsonKey(name: 'author_display_name') String authorName, String body,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class _$QuestionMessageCopyWithImpl<$Res>
    implements $QuestionMessageCopyWith<$Res> {
  _$QuestionMessageCopyWithImpl(this._self, this._then);

  final QuestionMessage _self;
  final $Res Function(QuestionMessage) _then;

/// Create a copy of QuestionMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? authorRole = null,Object? authorName = null,Object? body = null,Object? createdAt = freezed,}) {
  return _then(QuestionMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorRole: null == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionMessage].
extension QuestionMessagePatterns on QuestionMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionMessage value)  $default,){
final _that = this;
switch (_that) {
case _QuestionMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionMessage value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'author_role')  String authorRole, @JsonKey(name: 'author_display_name')  String authorName,  String body, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionMessage() when $default != null:
return $default(_that.id,_that.authorRole,_that.authorName,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'author_role')  String authorRole, @JsonKey(name: 'author_display_name')  String authorName,  String body, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _QuestionMessage():
return $default(_that.id,_that.authorRole,_that.authorName,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'author_role')  String authorRole, @JsonKey(name: 'author_display_name')  String authorName,  String body, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _QuestionMessage() when $default != null:
return $default(_that.id,_that.authorRole,_that.authorName,_that.body,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionMessage extends QuestionMessage {
  const _QuestionMessage({required this.id, @JsonKey(name: 'author_role') this.authorRole = 'student', @JsonKey(name: 'author_display_name') this.authorName = '', this.body = '', @JsonKey(name: 'created_at') this.createdAt}): super._();
  factory _QuestionMessage.fromJson(Map<String, dynamic> json) => _$QuestionMessageFromJson(json);

@override final  String id;
/// `student`, `teacher`, `admin` or `guardian`.
@override@JsonKey(name: 'author_role') final  String authorRole;
@override@JsonKey(name: 'author_display_name') final  String authorName;
@override@JsonKey() final  String body;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of QuestionMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionMessageCopyWith<_QuestionMessage> get copyWith => __$QuestionMessageCopyWithImpl<_QuestionMessage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionMessageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.authorRole, authorRole) || other.authorRole == authorRole)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,authorRole,authorName,body,createdAt);
}

@override
String toString() {
    return 'QuestionMessage(id: $id, authorRole: $authorRole, authorName: $authorName, body: $body, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$QuestionMessageCopyWith<$Res> implements $QuestionMessageCopyWith<$Res> {
  factory _$QuestionMessageCopyWith(_QuestionMessage value, $Res Function(_QuestionMessage) _then) = __$QuestionMessageCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'author_role') String authorRole,@JsonKey(name: 'author_display_name') String authorName, String body,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class __$QuestionMessageCopyWithImpl<$Res>
    implements _$QuestionMessageCopyWith<$Res> {
  __$QuestionMessageCopyWithImpl(this._self, this._then);

  final _QuestionMessage _self;
  final $Res Function(_QuestionMessage) _then;

/// Create a copy of QuestionMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? authorRole = null,Object? authorName = null,Object? body = null,Object? createdAt = freezed,}) {
  return _then(_QuestionMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorRole: null == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$QuestionSummary {

 int get open; int get answered; int get resolved; int get closed; int get unread;
/// Create a copy of QuestionSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionSummaryCopyWith<QuestionSummary> get copyWith => _$QuestionSummaryCopyWithImpl<QuestionSummary>(this as QuestionSummary, _$identity);

  /// Serializes this QuestionSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuestionSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionSummary&&(identical(other.open, _this.open) || other.open == _this.open)&&(identical(other.answered, _this.answered) || other.answered == _this.answered)&&(identical(other.resolved, _this.resolved) || other.resolved == _this.resolved)&&(identical(other.closed, _this.closed) || other.closed == _this.closed)&&(identical(other.unread, _this.unread) || other.unread == _this.unread));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuestionSummary;
  return Object.hash(runtimeType,_this.open,_this.answered,_this.resolved,_this.closed,_this.unread);
}

@override
String toString() {
  final _this = this as QuestionSummary;
  return 'QuestionSummary(open: ${_this.open}, answered: ${_this.answered}, resolved: ${_this.resolved}, closed: ${_this.closed}, unread: ${_this.unread})';
}


}

/// @nodoc
abstract mixin class $QuestionSummaryCopyWith<$Res>  {
  factory $QuestionSummaryCopyWith(QuestionSummary value, $Res Function(QuestionSummary) _then) = _$QuestionSummaryCopyWithImpl;
@useResult
$Res call({
 int open, int answered, int resolved, int closed, int unread
});




}
/// @nodoc
class _$QuestionSummaryCopyWithImpl<$Res>
    implements $QuestionSummaryCopyWith<$Res> {
  _$QuestionSummaryCopyWithImpl(this._self, this._then);

  final QuestionSummary _self;
  final $Res Function(QuestionSummary) _then;

/// Create a copy of QuestionSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? open = null,Object? answered = null,Object? resolved = null,Object? closed = null,Object? unread = null,}) {
  return _then(QuestionSummary(
open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as int,answered: null == answered ? _self.answered : answered // ignore: cast_nullable_to_non_nullable
as int,resolved: null == resolved ? _self.resolved : resolved // ignore: cast_nullable_to_non_nullable
as int,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as int,unread: null == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionSummary].
extension QuestionSummaryPatterns on QuestionSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionSummary value)  $default,){
final _that = this;
switch (_that) {
case _QuestionSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionSummary value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int open,  int answered,  int resolved,  int closed,  int unread)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionSummary() when $default != null:
return $default(_that.open,_that.answered,_that.resolved,_that.closed,_that.unread);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int open,  int answered,  int resolved,  int closed,  int unread)  $default,) {final _that = this;
switch (_that) {
case _QuestionSummary():
return $default(_that.open,_that.answered,_that.resolved,_that.closed,_that.unread);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int open,  int answered,  int resolved,  int closed,  int unread)?  $default,) {final _that = this;
switch (_that) {
case _QuestionSummary() when $default != null:
return $default(_that.open,_that.answered,_that.resolved,_that.closed,_that.unread);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionSummary implements QuestionSummary {
  const _QuestionSummary({this.open = 0, this.answered = 0, this.resolved = 0, this.closed = 0, this.unread = 0});
  factory _QuestionSummary.fromJson(Map<String, dynamic> json) => _$QuestionSummaryFromJson(json);

@override@JsonKey() final  int open;
@override@JsonKey() final  int answered;
@override@JsonKey() final  int resolved;
@override@JsonKey() final  int closed;
@override@JsonKey() final  int unread;

/// Create a copy of QuestionSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionSummaryCopyWith<_QuestionSummary> get copyWith => __$QuestionSummaryCopyWithImpl<_QuestionSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionSummary&&(identical(other.open, open) || other.open == open)&&(identical(other.answered, answered) || other.answered == answered)&&(identical(other.resolved, resolved) || other.resolved == resolved)&&(identical(other.closed, closed) || other.closed == closed)&&(identical(other.unread, unread) || other.unread == unread));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,open,answered,resolved,closed,unread);
}

@override
String toString() {
    return 'QuestionSummary(open: $open, answered: $answered, resolved: $resolved, closed: $closed, unread: $unread)';
}


}

/// @nodoc
abstract mixin class _$QuestionSummaryCopyWith<$Res> implements $QuestionSummaryCopyWith<$Res> {
  factory _$QuestionSummaryCopyWith(_QuestionSummary value, $Res Function(_QuestionSummary) _then) = __$QuestionSummaryCopyWithImpl;
@override @useResult
$Res call({
 int open, int answered, int resolved, int closed, int unread
});




}
/// @nodoc
class __$QuestionSummaryCopyWithImpl<$Res>
    implements _$QuestionSummaryCopyWith<$Res> {
  __$QuestionSummaryCopyWithImpl(this._self, this._then);

  final _QuestionSummary _self;
  final $Res Function(_QuestionSummary) _then;

/// Create a copy of QuestionSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? open = null,Object? answered = null,Object? resolved = null,Object? closed = null,Object? unread = null,}) {
  return _then(_QuestionSummary(
open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as int,answered: null == answered ? _self.answered : answered // ignore: cast_nullable_to_non_nullable
as int,resolved: null == resolved ? _self.resolved : resolved // ignore: cast_nullable_to_non_nullable
as int,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as int,unread: null == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
