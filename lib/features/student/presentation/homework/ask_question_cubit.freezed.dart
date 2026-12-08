// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ask_question_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AskQuestionState {

 QuestionCategory get category; String get subject; String get message; bool get private; bool get sending;/// The form's own checks, by field.
 Map<String, AskProblem> get problems;/// A refusal from the server (field errors live inside it).
 Failure? get failure;/// The question as created; the page closes with it.
 HomeworkQuestion? get sent;
/// Create a copy of AskQuestionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AskQuestionStateCopyWith<AskQuestionState> get copyWith => _$AskQuestionStateCopyWithImpl<AskQuestionState>(this as AskQuestionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AskQuestionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AskQuestionState&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.private, _this.private) || other.private == _this.private)&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&const DeepCollectionEquality().equals(other.problems, _this.problems)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.sent, _this.sent) || other.sent == _this.sent));
}


@override
int get hashCode {
  final _this = this as AskQuestionState;
  return Object.hash(runtimeType,_this.category,_this.subject,_this.message,_this.private,_this.sending,const DeepCollectionEquality().hash(_this.problems),_this.failure,_this.sent);
}

@override
String toString() {
  final _this = this as AskQuestionState;
  return 'AskQuestionState(category: ${_this.category}, subject: ${_this.subject}, message: ${_this.message}, private: ${_this.private}, sending: ${_this.sending}, problems: ${_this.problems}, failure: ${_this.failure}, sent: ${_this.sent})';
}


}

/// @nodoc
abstract mixin class $AskQuestionStateCopyWith<$Res>  {
  factory $AskQuestionStateCopyWith(AskQuestionState value, $Res Function(AskQuestionState) _then) = _$AskQuestionStateCopyWithImpl;
@useResult
$Res call({
 QuestionCategory category, String subject, String message, bool private, bool sending, Map<String, AskProblem> problems, Failure? failure, HomeworkQuestion? sent
});


$FailureCopyWith<$Res>? get failure;$HomeworkQuestionCopyWith<$Res>? get sent;

}
/// @nodoc
class _$AskQuestionStateCopyWithImpl<$Res>
    implements $AskQuestionStateCopyWith<$Res> {
  _$AskQuestionStateCopyWithImpl(this._self, this._then);

  final AskQuestionState _self;
  final $Res Function(AskQuestionState) _then;

/// Create a copy of AskQuestionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? subject = null,Object? message = null,Object? private = null,Object? sending = null,Object? problems = null,Object? failure = freezed,Object? sent = freezed,}) {
  return _then(AskQuestionState(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as QuestionCategory,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,private: null == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as Map<String, AskProblem>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as HomeworkQuestion?,
  ));
}
/// Create a copy of AskQuestionState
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
}/// Create a copy of AskQuestionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkQuestionCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $HomeworkQuestionCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}


/// Adds pattern-matching-related methods to [AskQuestionState].
extension AskQuestionStatePatterns on AskQuestionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AskQuestionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AskQuestionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AskQuestionState value)  $default,){
final _that = this;
switch (_that) {
case _AskQuestionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AskQuestionState value)?  $default,){
final _that = this;
switch (_that) {
case _AskQuestionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( QuestionCategory category,  String subject,  String message,  bool private,  bool sending,  Map<String, AskProblem> problems,  Failure? failure,  HomeworkQuestion? sent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AskQuestionState() when $default != null:
return $default(_that.category,_that.subject,_that.message,_that.private,_that.sending,_that.problems,_that.failure,_that.sent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( QuestionCategory category,  String subject,  String message,  bool private,  bool sending,  Map<String, AskProblem> problems,  Failure? failure,  HomeworkQuestion? sent)  $default,) {final _that = this;
switch (_that) {
case _AskQuestionState():
return $default(_that.category,_that.subject,_that.message,_that.private,_that.sending,_that.problems,_that.failure,_that.sent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( QuestionCategory category,  String subject,  String message,  bool private,  bool sending,  Map<String, AskProblem> problems,  Failure? failure,  HomeworkQuestion? sent)?  $default,) {final _that = this;
switch (_that) {
case _AskQuestionState() when $default != null:
return $default(_that.category,_that.subject,_that.message,_that.private,_that.sending,_that.problems,_that.failure,_that.sent);case _:
  return null;

}
}

}

/// @nodoc


class _AskQuestionState implements AskQuestionState {
  const _AskQuestionState({this.category = QuestionCategory.unclearInstructions, this.subject = '', this.message = '', this.private = false, this.sending = false,  Map<String, AskProblem> problems = const <String, AskProblem>{}, this.failure, this.sent}): _problems = problems;
  

@override@JsonKey() final  QuestionCategory category;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String message;
@override@JsonKey() final  bool private;
@override@JsonKey() final  bool sending;
/// The form's own checks, by field.
 final  Map<String, AskProblem> _problems;
/// The form's own checks, by field.
@override@JsonKey() Map<String, AskProblem> get problems {
  if (_problems is EqualUnmodifiableMapView) return _problems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_problems);
}

/// A refusal from the server (field errors live inside it).
@override final  Failure? failure;
/// The question as created; the page closes with it.
@override final  HomeworkQuestion? sent;

/// Create a copy of AskQuestionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AskQuestionStateCopyWith<_AskQuestionState> get copyWith => __$AskQuestionStateCopyWithImpl<_AskQuestionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AskQuestionState&&(identical(other.category, category) || other.category == category)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.message, message) || other.message == message)&&(identical(other.private, private) || other.private == private)&&(identical(other.sending, sending) || other.sending == sending)&&const DeepCollectionEquality().equals(other.problems, _problems)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.sent, sent) || other.sent == sent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,category,subject,message,private,sending,const DeepCollectionEquality().hash(_problems),failure,sent);
}

@override
String toString() {
    return 'AskQuestionState(category: $category, subject: $subject, message: $message, private: $private, sending: $sending, problems: $problems, failure: $failure, sent: $sent)';
}


}

/// @nodoc
abstract mixin class _$AskQuestionStateCopyWith<$Res> implements $AskQuestionStateCopyWith<$Res> {
  factory _$AskQuestionStateCopyWith(_AskQuestionState value, $Res Function(_AskQuestionState) _then) = __$AskQuestionStateCopyWithImpl;
@override @useResult
$Res call({
 QuestionCategory category, String subject, String message, bool private, bool sending, Map<String, AskProblem> problems, Failure? failure, HomeworkQuestion? sent
});


@override $FailureCopyWith<$Res>? get failure;@override $HomeworkQuestionCopyWith<$Res>? get sent;

}
/// @nodoc
class __$AskQuestionStateCopyWithImpl<$Res>
    implements _$AskQuestionStateCopyWith<$Res> {
  __$AskQuestionStateCopyWithImpl(this._self, this._then);

  final _AskQuestionState _self;
  final $Res Function(_AskQuestionState) _then;

/// Create a copy of AskQuestionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? subject = null,Object? message = null,Object? private = null,Object? sending = null,Object? problems = null,Object? failure = freezed,Object? sent = freezed,}) {
  return _then(_AskQuestionState(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as QuestionCategory,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,private: null == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,problems: null == problems ? _self._problems : problems // ignore: cast_nullable_to_non_nullable
as Map<String, AskProblem>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as HomeworkQuestion?,
  ));
}

/// Create a copy of AskQuestionState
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
}/// Create a copy of AskQuestionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkQuestionCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $HomeworkQuestionCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}

// dart format on
