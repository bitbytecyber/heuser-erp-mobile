// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hand_in_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HandInState {

 String get text;/// The student typed: a later [HandInCubit.seed] leaves [text] alone.
 bool get edited; List<PickedFile> get files; bool get sending; HandInProblem? get problem; Failure? get failure;/// The server's answer; the page hands it to the detail bloc and
/// toasts once per [sentSeq].
 HomeworkItem? get sent; int get sentSeq;
/// Create a copy of HandInState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HandInStateCopyWith<HandInState> get copyWith => _$HandInStateCopyWithImpl<HandInState>(this as HandInState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HandInState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HandInState&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.edited, _this.edited) || other.edited == _this.edited)&&const DeepCollectionEquality().equals(other.files, _this.files)&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&(identical(other.problem, _this.problem) || other.problem == _this.problem)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.sentSeq, _this.sentSeq) || other.sentSeq == _this.sentSeq));
}


@override
int get hashCode {
  final _this = this as HandInState;
  return Object.hash(runtimeType,_this.text,_this.edited,const DeepCollectionEquality().hash(_this.files),_this.sending,_this.problem,_this.failure,_this.sent,_this.sentSeq);
}

@override
String toString() {
  final _this = this as HandInState;
  return 'HandInState(text: ${_this.text}, edited: ${_this.edited}, files: ${_this.files}, sending: ${_this.sending}, problem: ${_this.problem}, failure: ${_this.failure}, sent: ${_this.sent}, sentSeq: ${_this.sentSeq})';
}


}

/// @nodoc
abstract mixin class $HandInStateCopyWith<$Res>  {
  factory $HandInStateCopyWith(HandInState value, $Res Function(HandInState) _then) = _$HandInStateCopyWithImpl;
@useResult
$Res call({
 String text, bool edited, List<PickedFile> files, bool sending, HandInProblem? problem, Failure? failure, HomeworkItem? sent, int sentSeq
});


$FailureCopyWith<$Res>? get failure;$HomeworkItemCopyWith<$Res>? get sent;

}
/// @nodoc
class _$HandInStateCopyWithImpl<$Res>
    implements $HandInStateCopyWith<$Res> {
  _$HandInStateCopyWithImpl(this._self, this._then);

  final HandInState _self;
  final $Res Function(HandInState) _then;

/// Create a copy of HandInState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? edited = null,Object? files = null,Object? sending = null,Object? problem = freezed,Object? failure = freezed,Object? sent = freezed,Object? sentSeq = null,}) {
  return _then(HandInState(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,edited: null == edited ? _self.edited : edited // ignore: cast_nullable_to_non_nullable
as bool,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<PickedFile>,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,problem: freezed == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as HandInProblem?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as HomeworkItem?,sentSeq: null == sentSeq ? _self.sentSeq : sentSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of HandInState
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
}/// Create a copy of HandInState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkItemCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $HomeworkItemCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}


/// Adds pattern-matching-related methods to [HandInState].
extension HandInStatePatterns on HandInState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HandInState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HandInState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HandInState value)  $default,){
final _that = this;
switch (_that) {
case _HandInState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HandInState value)?  $default,){
final _that = this;
switch (_that) {
case _HandInState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  bool edited,  List<PickedFile> files,  bool sending,  HandInProblem? problem,  Failure? failure,  HomeworkItem? sent,  int sentSeq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HandInState() when $default != null:
return $default(_that.text,_that.edited,_that.files,_that.sending,_that.problem,_that.failure,_that.sent,_that.sentSeq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  bool edited,  List<PickedFile> files,  bool sending,  HandInProblem? problem,  Failure? failure,  HomeworkItem? sent,  int sentSeq)  $default,) {final _that = this;
switch (_that) {
case _HandInState():
return $default(_that.text,_that.edited,_that.files,_that.sending,_that.problem,_that.failure,_that.sent,_that.sentSeq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  bool edited,  List<PickedFile> files,  bool sending,  HandInProblem? problem,  Failure? failure,  HomeworkItem? sent,  int sentSeq)?  $default,) {final _that = this;
switch (_that) {
case _HandInState() when $default != null:
return $default(_that.text,_that.edited,_that.files,_that.sending,_that.problem,_that.failure,_that.sent,_that.sentSeq);case _:
  return null;

}
}

}

/// @nodoc


class _HandInState implements HandInState {
  const _HandInState({this.text = '', this.edited = false,  List<PickedFile> files = const <PickedFile>[], this.sending = false, this.problem, this.failure, this.sent, this.sentSeq = 0}): _files = files;
  

@override@JsonKey() final  String text;
/// The student typed: a later [HandInCubit.seed] leaves [text] alone.
@override@JsonKey() final  bool edited;
 final  List<PickedFile> _files;
@override@JsonKey() List<PickedFile> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

@override@JsonKey() final  bool sending;
@override final  HandInProblem? problem;
@override final  Failure? failure;
/// The server's answer; the page hands it to the detail bloc and
/// toasts once per [sentSeq].
@override final  HomeworkItem? sent;
@override@JsonKey() final  int sentSeq;

/// Create a copy of HandInState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HandInStateCopyWith<_HandInState> get copyWith => __$HandInStateCopyWithImpl<_HandInState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HandInState&&(identical(other.text, text) || other.text == text)&&(identical(other.edited, edited) || other.edited == edited)&&const DeepCollectionEquality().equals(other.files, _files)&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.problem, problem) || other.problem == problem)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.sentSeq, sentSeq) || other.sentSeq == sentSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,edited,const DeepCollectionEquality().hash(_files),sending,problem,failure,sent,sentSeq);
}

@override
String toString() {
    return 'HandInState(text: $text, edited: $edited, files: $files, sending: $sending, problem: $problem, failure: $failure, sent: $sent, sentSeq: $sentSeq)';
}


}

/// @nodoc
abstract mixin class _$HandInStateCopyWith<$Res> implements $HandInStateCopyWith<$Res> {
  factory _$HandInStateCopyWith(_HandInState value, $Res Function(_HandInState) _then) = __$HandInStateCopyWithImpl;
@override @useResult
$Res call({
 String text, bool edited, List<PickedFile> files, bool sending, HandInProblem? problem, Failure? failure, HomeworkItem? sent, int sentSeq
});


@override $FailureCopyWith<$Res>? get failure;@override $HomeworkItemCopyWith<$Res>? get sent;

}
/// @nodoc
class __$HandInStateCopyWithImpl<$Res>
    implements _$HandInStateCopyWith<$Res> {
  __$HandInStateCopyWithImpl(this._self, this._then);

  final _HandInState _self;
  final $Res Function(_HandInState) _then;

/// Create a copy of HandInState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? edited = null,Object? files = null,Object? sending = null,Object? problem = freezed,Object? failure = freezed,Object? sent = freezed,Object? sentSeq = null,}) {
  return _then(_HandInState(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,edited: null == edited ? _self.edited : edited // ignore: cast_nullable_to_non_nullable
as bool,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<PickedFile>,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,problem: freezed == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as HandInProblem?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as HomeworkItem?,sentSeq: null == sentSeq ? _self.sentSeq : sentSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of HandInState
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
}/// Create a copy of HandInState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkItemCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $HomeworkItemCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}

// dart format on
