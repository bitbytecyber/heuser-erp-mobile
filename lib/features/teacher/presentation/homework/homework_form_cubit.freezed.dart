// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homework_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeworkFormState {

 int? get group; String get type; String get title; String get description; DateTime? get due; String get maxMarks; List<PickedFile> get files;/// Problems shown once Set was pressed.
 Set<HomeworkFormProblem> get problems; bool get sending; Failure? get failure; TeacherHomework? get created;
/// Create a copy of HomeworkFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkFormStateCopyWith<HomeworkFormState> get copyWith => _$HomeworkFormStateCopyWithImpl<HomeworkFormState>(this as HomeworkFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeworkFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkFormState&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.due, _this.due) || other.due == _this.due)&&(identical(other.maxMarks, _this.maxMarks) || other.maxMarks == _this.maxMarks)&&const DeepCollectionEquality().equals(other.files, _this.files)&&const DeepCollectionEquality().equals(other.problems, _this.problems)&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.created, _this.created) || other.created == _this.created));
}


@override
int get hashCode {
  final _this = this as HomeworkFormState;
  return Object.hash(runtimeType,_this.group,_this.type,_this.title,_this.description,_this.due,_this.maxMarks,const DeepCollectionEquality().hash(_this.files),const DeepCollectionEquality().hash(_this.problems),_this.sending,_this.failure,_this.created);
}

@override
String toString() {
  final _this = this as HomeworkFormState;
  return 'HomeworkFormState(group: ${_this.group}, type: ${_this.type}, title: ${_this.title}, description: ${_this.description}, due: ${_this.due}, maxMarks: ${_this.maxMarks}, files: ${_this.files}, problems: ${_this.problems}, sending: ${_this.sending}, failure: ${_this.failure}, created: ${_this.created})';
}


}

/// @nodoc
abstract mixin class $HomeworkFormStateCopyWith<$Res>  {
  factory $HomeworkFormStateCopyWith(HomeworkFormState value, $Res Function(HomeworkFormState) _then) = _$HomeworkFormStateCopyWithImpl;
@useResult
$Res call({
 int? group, String type, String title, String description, DateTime? due, String maxMarks, List<PickedFile> files, Set<HomeworkFormProblem> problems, bool sending, Failure? failure, TeacherHomework? created
});


$FailureCopyWith<$Res>? get failure;$TeacherHomeworkCopyWith<$Res>? get created;

}
/// @nodoc
class _$HomeworkFormStateCopyWithImpl<$Res>
    implements $HomeworkFormStateCopyWith<$Res> {
  _$HomeworkFormStateCopyWithImpl(this._self, this._then);

  final HomeworkFormState _self;
  final $Res Function(HomeworkFormState) _then;

/// Create a copy of HomeworkFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group = freezed,Object? type = null,Object? title = null,Object? description = null,Object? due = freezed,Object? maxMarks = null,Object? files = null,Object? problems = null,Object? sending = null,Object? failure = freezed,Object? created = freezed,}) {
  return _then(HomeworkFormState(
group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime?,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as String,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<PickedFile>,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as Set<HomeworkFormProblem>,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as TeacherHomework?,
  ));
}
/// Create a copy of HomeworkFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of HomeworkFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherHomeworkCopyWith<$Res>? get created {
    if (_self.created == null) {
    return null;
  }

  return $TeacherHomeworkCopyWith<$Res>(_self.created!, (value) {
    return _then(_self.copyWith(created: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeworkFormState].
extension HomeworkFormStatePatterns on HomeworkFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkFormState value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkFormState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? group,  String type,  String title,  String description,  DateTime? due,  String maxMarks,  List<PickedFile> files,  Set<HomeworkFormProblem> problems,  bool sending,  Failure? failure,  TeacherHomework? created)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkFormState() when $default != null:
return $default(_that.group,_that.type,_that.title,_that.description,_that.due,_that.maxMarks,_that.files,_that.problems,_that.sending,_that.failure,_that.created);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? group,  String type,  String title,  String description,  DateTime? due,  String maxMarks,  List<PickedFile> files,  Set<HomeworkFormProblem> problems,  bool sending,  Failure? failure,  TeacherHomework? created)  $default,) {final _that = this;
switch (_that) {
case _HomeworkFormState():
return $default(_that.group,_that.type,_that.title,_that.description,_that.due,_that.maxMarks,_that.files,_that.problems,_that.sending,_that.failure,_that.created);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? group,  String type,  String title,  String description,  DateTime? due,  String maxMarks,  List<PickedFile> files,  Set<HomeworkFormProblem> problems,  bool sending,  Failure? failure,  TeacherHomework? created)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkFormState() when $default != null:
return $default(_that.group,_that.type,_that.title,_that.description,_that.due,_that.maxMarks,_that.files,_that.problems,_that.sending,_that.failure,_that.created);case _:
  return null;

}
}

}

/// @nodoc


class _HomeworkFormState implements HomeworkFormState {
  const _HomeworkFormState({this.group, this.type = 'homework', this.title = '', this.description = '', this.due, this.maxMarks = '',  List<PickedFile> files = const <PickedFile>[],  Set<HomeworkFormProblem> problems = const <HomeworkFormProblem>{}, this.sending = false, this.failure, this.created}): _files = files,_problems = problems;
  

@override final  int? group;
@override@JsonKey() final  String type;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override final  DateTime? due;
@override@JsonKey() final  String maxMarks;
 final  List<PickedFile> _files;
@override@JsonKey() List<PickedFile> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

/// Problems shown once Set was pressed.
 final  Set<HomeworkFormProblem> _problems;
/// Problems shown once Set was pressed.
@override@JsonKey() Set<HomeworkFormProblem> get problems {
  if (_problems is EqualUnmodifiableSetView) return _problems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_problems);
}

@override@JsonKey() final  bool sending;
@override final  Failure? failure;
@override final  TeacherHomework? created;

/// Create a copy of HomeworkFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkFormStateCopyWith<_HomeworkFormState> get copyWith => __$HomeworkFormStateCopyWithImpl<_HomeworkFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkFormState&&(identical(other.group, group) || other.group == group)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.due, due) || other.due == due)&&(identical(other.maxMarks, maxMarks) || other.maxMarks == maxMarks)&&const DeepCollectionEquality().equals(other.files, _files)&&const DeepCollectionEquality().equals(other.problems, _problems)&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.created, created) || other.created == created));
}


@override
int get hashCode {
    return Object.hash(runtimeType,group,type,title,description,due,maxMarks,const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_problems),sending,failure,created);
}

@override
String toString() {
    return 'HomeworkFormState(group: $group, type: $type, title: $title, description: $description, due: $due, maxMarks: $maxMarks, files: $files, problems: $problems, sending: $sending, failure: $failure, created: $created)';
}


}

/// @nodoc
abstract mixin class _$HomeworkFormStateCopyWith<$Res> implements $HomeworkFormStateCopyWith<$Res> {
  factory _$HomeworkFormStateCopyWith(_HomeworkFormState value, $Res Function(_HomeworkFormState) _then) = __$HomeworkFormStateCopyWithImpl;
@override @useResult
$Res call({
 int? group, String type, String title, String description, DateTime? due, String maxMarks, List<PickedFile> files, Set<HomeworkFormProblem> problems, bool sending, Failure? failure, TeacherHomework? created
});


@override $FailureCopyWith<$Res>? get failure;@override $TeacherHomeworkCopyWith<$Res>? get created;

}
/// @nodoc
class __$HomeworkFormStateCopyWithImpl<$Res>
    implements _$HomeworkFormStateCopyWith<$Res> {
  __$HomeworkFormStateCopyWithImpl(this._self, this._then);

  final _HomeworkFormState _self;
  final $Res Function(_HomeworkFormState) _then;

/// Create a copy of HomeworkFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group = freezed,Object? type = null,Object? title = null,Object? description = null,Object? due = freezed,Object? maxMarks = null,Object? files = null,Object? problems = null,Object? sending = null,Object? failure = freezed,Object? created = freezed,}) {
  return _then(_HomeworkFormState(
group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime?,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as String,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<PickedFile>,problems: null == problems ? _self._problems : problems // ignore: cast_nullable_to_non_nullable
as Set<HomeworkFormProblem>,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as TeacherHomework?,
  ));
}

/// Create a copy of HomeworkFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of HomeworkFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherHomeworkCopyWith<$Res>? get created {
    if (_self.created == null) {
    return null;
  }

  return $TeacherHomeworkCopyWith<$Res>(_self.created!, (value) {
    return _then(_self.copyWith(created: value));
  });
}
}

// dart format on
