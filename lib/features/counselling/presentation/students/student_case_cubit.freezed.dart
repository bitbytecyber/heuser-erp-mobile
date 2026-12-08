// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_case_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StudentCaseState {

 CounselledStudent get student; bool get busy; Failure? get failure; StudentDone? get done; int get seq;
/// Create a copy of StudentCaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentCaseStateCopyWith<StudentCaseState> get copyWith => _$StudentCaseStateCopyWithImpl<StudentCaseState>(this as StudentCaseState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StudentCaseState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentCaseState&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.done, _this.done) || other.done == _this.done)&&(identical(other.seq, _this.seq) || other.seq == _this.seq));
}


@override
int get hashCode {
  final _this = this as StudentCaseState;
  return Object.hash(runtimeType,_this.student,_this.busy,_this.failure,_this.done,_this.seq);
}

@override
String toString() {
  final _this = this as StudentCaseState;
  return 'StudentCaseState(student: ${_this.student}, busy: ${_this.busy}, failure: ${_this.failure}, done: ${_this.done}, seq: ${_this.seq})';
}


}

/// @nodoc
abstract mixin class $StudentCaseStateCopyWith<$Res>  {
  factory $StudentCaseStateCopyWith(StudentCaseState value, $Res Function(StudentCaseState) _then) = _$StudentCaseStateCopyWithImpl;
@useResult
$Res call({
 CounselledStudent student, bool busy, Failure? failure, StudentDone? done, int seq
});


$CounselledStudentCopyWith<$Res> get student;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$StudentCaseStateCopyWithImpl<$Res>
    implements $StudentCaseStateCopyWith<$Res> {
  _$StudentCaseStateCopyWithImpl(this._self, this._then);

  final StudentCaseState _self;
  final $Res Function(StudentCaseState) _then;

/// Create a copy of StudentCaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? busy = null,Object? failure = freezed,Object? done = freezed,Object? seq = null,}) {
  return _then(StudentCaseState(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as CounselledStudent,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as StudentDone?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of StudentCaseState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CounselledStudentCopyWith<$Res> get student {
  
  return $CounselledStudentCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of StudentCaseState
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
}
}


/// Adds pattern-matching-related methods to [StudentCaseState].
extension StudentCaseStatePatterns on StudentCaseState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentCaseState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentCaseState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentCaseState value)  $default,){
final _that = this;
switch (_that) {
case _StudentCaseState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentCaseState value)?  $default,){
final _that = this;
switch (_that) {
case _StudentCaseState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CounselledStudent student,  bool busy,  Failure? failure,  StudentDone? done,  int seq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentCaseState() when $default != null:
return $default(_that.student,_that.busy,_that.failure,_that.done,_that.seq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CounselledStudent student,  bool busy,  Failure? failure,  StudentDone? done,  int seq)  $default,) {final _that = this;
switch (_that) {
case _StudentCaseState():
return $default(_that.student,_that.busy,_that.failure,_that.done,_that.seq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CounselledStudent student,  bool busy,  Failure? failure,  StudentDone? done,  int seq)?  $default,) {final _that = this;
switch (_that) {
case _StudentCaseState() when $default != null:
return $default(_that.student,_that.busy,_that.failure,_that.done,_that.seq);case _:
  return null;

}
}

}

/// @nodoc


class _StudentCaseState implements StudentCaseState {
  const _StudentCaseState({required this.student, this.busy = false, this.failure, this.done, this.seq = 0});
  

@override final  CounselledStudent student;
@override@JsonKey() final  bool busy;
@override final  Failure? failure;
@override final  StudentDone? done;
@override@JsonKey() final  int seq;

/// Create a copy of StudentCaseState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentCaseStateCopyWith<_StudentCaseState> get copyWith => __$StudentCaseStateCopyWithImpl<_StudentCaseState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentCaseState&&(identical(other.student, student) || other.student == student)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.done, done) || other.done == done)&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,student,busy,failure,done,seq);
}

@override
String toString() {
    return 'StudentCaseState(student: $student, busy: $busy, failure: $failure, done: $done, seq: $seq)';
}


}

/// @nodoc
abstract mixin class _$StudentCaseStateCopyWith<$Res> implements $StudentCaseStateCopyWith<$Res> {
  factory _$StudentCaseStateCopyWith(_StudentCaseState value, $Res Function(_StudentCaseState) _then) = __$StudentCaseStateCopyWithImpl;
@override @useResult
$Res call({
 CounselledStudent student, bool busy, Failure? failure, StudentDone? done, int seq
});


@override $CounselledStudentCopyWith<$Res> get student;@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$StudentCaseStateCopyWithImpl<$Res>
    implements _$StudentCaseStateCopyWith<$Res> {
  __$StudentCaseStateCopyWithImpl(this._self, this._then);

  final _StudentCaseState _self;
  final $Res Function(_StudentCaseState) _then;

/// Create a copy of StudentCaseState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? busy = null,Object? failure = freezed,Object? done = freezed,Object? seq = null,}) {
  return _then(_StudentCaseState(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as CounselledStudent,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as StudentDone?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of StudentCaseState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CounselledStudentCopyWith<$Res> get student {
  
  return $CounselledStudentCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of StudentCaseState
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
}
}

// dart format on
