// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_thread_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QueryThreadState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QueryThreadState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QueryThreadState()';
}


}

/// @nodoc
class $QueryThreadStateCopyWith<$Res>  {
$QueryThreadStateCopyWith(QueryThreadState _, $Res Function(QueryThreadState) __);
}


/// Adds pattern-matching-related methods to [QueryThreadState].
extension QueryThreadStatePatterns on QueryThreadState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QueryThreadLoading value)?  loading,TResult Function( QueryThreadReady value)?  ready,TResult Function( QueryThreadFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QueryThreadLoading() when loading != null:
return loading(_that);case QueryThreadReady() when ready != null:
return ready(_that);case QueryThreadFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QueryThreadLoading value)  loading,required TResult Function( QueryThreadReady value)  ready,required TResult Function( QueryThreadFailed value)  failed,}){
final _that = this;
switch (_that) {
case QueryThreadLoading():
return loading(_that);case QueryThreadReady():
return ready(_that);case QueryThreadFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QueryThreadLoading value)?  loading,TResult? Function( QueryThreadReady value)?  ready,TResult? Function( QueryThreadFailed value)?  failed,}){
final _that = this;
switch (_that) {
case QueryThreadLoading() when loading != null:
return loading(_that);case QueryThreadReady() when ready != null:
return ready(_that);case QueryThreadFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( HomeworkQuestion? question)?  loading,TResult Function( HomeworkQuestion question,  bool busy,  Failure? failure,  int sent)?  ready,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QueryThreadLoading() when loading != null:
return loading(_that.question);case QueryThreadReady() when ready != null:
return ready(_that.question,_that.busy,_that.failure,_that.sent);case QueryThreadFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( HomeworkQuestion? question)  loading,required TResult Function( HomeworkQuestion question,  bool busy,  Failure? failure,  int sent)  ready,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case QueryThreadLoading():
return loading(_that.question);case QueryThreadReady():
return ready(_that.question,_that.busy,_that.failure,_that.sent);case QueryThreadFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( HomeworkQuestion? question)?  loading,TResult? Function( HomeworkQuestion question,  bool busy,  Failure? failure,  int sent)?  ready,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case QueryThreadLoading() when loading != null:
return loading(_that.question);case QueryThreadReady() when ready != null:
return ready(_that.question,_that.busy,_that.failure,_that.sent);case QueryThreadFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class QueryThreadLoading implements QueryThreadState {
  const QueryThreadLoading({this.question});
  

 final  HomeworkQuestion? question;

/// Create a copy of QueryThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QueryThreadLoadingCopyWith<QueryThreadLoading> get copyWith => _$QueryThreadLoadingCopyWithImpl<QueryThreadLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QueryThreadLoading&&(identical(other.question, question) || other.question == question));
}


@override
int get hashCode {
    return Object.hash(runtimeType,question);
}

@override
String toString() {
    return 'QueryThreadState.loading(question: $question)';
}


}

/// @nodoc
abstract mixin class $QueryThreadLoadingCopyWith<$Res> implements $QueryThreadStateCopyWith<$Res> {
  factory $QueryThreadLoadingCopyWith(QueryThreadLoading value, $Res Function(QueryThreadLoading) _then) = _$QueryThreadLoadingCopyWithImpl;
@useResult
$Res call({
 HomeworkQuestion? question
});


$HomeworkQuestionCopyWith<$Res>? get question;

}
/// @nodoc
class _$QueryThreadLoadingCopyWithImpl<$Res>
    implements $QueryThreadLoadingCopyWith<$Res> {
  _$QueryThreadLoadingCopyWithImpl(this._self, this._then);

  final QueryThreadLoading _self;
  final $Res Function(QueryThreadLoading) _then;

/// Create a copy of QueryThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? question = freezed,}) {
  return _then(QueryThreadLoading(
question: freezed == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as HomeworkQuestion?,
  ));
}

/// Create a copy of QueryThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkQuestionCopyWith<$Res>? get question {
    if (_self.question == null) {
    return null;
  }

  return $HomeworkQuestionCopyWith<$Res>(_self.question!, (value) {
    return _then(_self.copyWith(question: value));
  });
}
}

/// @nodoc


class QueryThreadReady implements QueryThreadState {
  const QueryThreadReady(this.question, {this.busy = false, this.failure, this.sent = 0});
  

 final  HomeworkQuestion question;
@JsonKey() final  bool busy;
 final  Failure? failure;
/// Bumped after a reply went through (the page clears its field).
@JsonKey() final  int sent;

/// Create a copy of QueryThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QueryThreadReadyCopyWith<QueryThreadReady> get copyWith => _$QueryThreadReadyCopyWithImpl<QueryThreadReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QueryThreadReady&&(identical(other.question, question) || other.question == question)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.sent, sent) || other.sent == sent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,question,busy,failure,sent);
}

@override
String toString() {
    return 'QueryThreadState.ready(question: $question, busy: $busy, failure: $failure, sent: $sent)';
}


}

/// @nodoc
abstract mixin class $QueryThreadReadyCopyWith<$Res> implements $QueryThreadStateCopyWith<$Res> {
  factory $QueryThreadReadyCopyWith(QueryThreadReady value, $Res Function(QueryThreadReady) _then) = _$QueryThreadReadyCopyWithImpl;
@useResult
$Res call({
 HomeworkQuestion question, bool busy, Failure? failure, int sent
});


$HomeworkQuestionCopyWith<$Res> get question;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$QueryThreadReadyCopyWithImpl<$Res>
    implements $QueryThreadReadyCopyWith<$Res> {
  _$QueryThreadReadyCopyWithImpl(this._self, this._then);

  final QueryThreadReady _self;
  final $Res Function(QueryThreadReady) _then;

/// Create a copy of QueryThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? question = null,Object? busy = null,Object? failure = freezed,Object? sent = null,}) {
  return _then(QueryThreadReady(
null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as HomeworkQuestion,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of QueryThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkQuestionCopyWith<$Res> get question {
  
  return $HomeworkQuestionCopyWith<$Res>(_self.question, (value) {
    return _then(_self.copyWith(question: value));
  });
}/// Create a copy of QueryThreadState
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

/// @nodoc


class QueryThreadFailed implements QueryThreadState {
  const QueryThreadFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of QueryThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QueryThreadFailedCopyWith<QueryThreadFailed> get copyWith => _$QueryThreadFailedCopyWithImpl<QueryThreadFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QueryThreadFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'QueryThreadState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $QueryThreadFailedCopyWith<$Res> implements $QueryThreadStateCopyWith<$Res> {
  factory $QueryThreadFailedCopyWith(QueryThreadFailed value, $Res Function(QueryThreadFailed) _then) = _$QueryThreadFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$QueryThreadFailedCopyWithImpl<$Res>
    implements $QueryThreadFailedCopyWith<$Res> {
  _$QueryThreadFailedCopyWithImpl(this._self, this._then);

  final QueryThreadFailed _self;
  final $Res Function(QueryThreadFailed) _then;

/// Create a copy of QueryThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(QueryThreadFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of QueryThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
