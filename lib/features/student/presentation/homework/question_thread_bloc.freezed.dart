// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_thread_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuestionThreadEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuestionThreadEvent()';
}


}

/// @nodoc
class $QuestionThreadEventCopyWith<$Res>  {
$QuestionThreadEventCopyWith(QuestionThreadEvent _, $Res Function(QuestionThreadEvent) __);
}


/// Adds pattern-matching-related methods to [QuestionThreadEvent].
extension QuestionThreadEventPatterns on QuestionThreadEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QuestionThreadStarted value)?  started,TResult Function( QuestionThreadRefreshed value)?  refreshed,TResult Function( QuestionThreadReplied value)?  replied,TResult Function( QuestionThreadFollowToggled value)?  followToggled,TResult Function( QuestionThreadResolveToggled value)?  resolveToggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QuestionThreadStarted() when started != null:
return started(_that);case QuestionThreadRefreshed() when refreshed != null:
return refreshed(_that);case QuestionThreadReplied() when replied != null:
return replied(_that);case QuestionThreadFollowToggled() when followToggled != null:
return followToggled(_that);case QuestionThreadResolveToggled() when resolveToggled != null:
return resolveToggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QuestionThreadStarted value)  started,required TResult Function( QuestionThreadRefreshed value)  refreshed,required TResult Function( QuestionThreadReplied value)  replied,required TResult Function( QuestionThreadFollowToggled value)  followToggled,required TResult Function( QuestionThreadResolveToggled value)  resolveToggled,}){
final _that = this;
switch (_that) {
case QuestionThreadStarted():
return started(_that);case QuestionThreadRefreshed():
return refreshed(_that);case QuestionThreadReplied():
return replied(_that);case QuestionThreadFollowToggled():
return followToggled(_that);case QuestionThreadResolveToggled():
return resolveToggled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QuestionThreadStarted value)?  started,TResult? Function( QuestionThreadRefreshed value)?  refreshed,TResult? Function( QuestionThreadReplied value)?  replied,TResult? Function( QuestionThreadFollowToggled value)?  followToggled,TResult? Function( QuestionThreadResolveToggled value)?  resolveToggled,}){
final _that = this;
switch (_that) {
case QuestionThreadStarted() when started != null:
return started(_that);case QuestionThreadRefreshed() when refreshed != null:
return refreshed(_that);case QuestionThreadReplied() when replied != null:
return replied(_that);case QuestionThreadFollowToggled() when followToggled != null:
return followToggled(_that);case QuestionThreadResolveToggled() when resolveToggled != null:
return resolveToggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( String body)?  replied,TResult Function()?  followToggled,TResult Function( bool on)?  resolveToggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QuestionThreadStarted() when started != null:
return started();case QuestionThreadRefreshed() when refreshed != null:
return refreshed();case QuestionThreadReplied() when replied != null:
return replied(_that.body);case QuestionThreadFollowToggled() when followToggled != null:
return followToggled();case QuestionThreadResolveToggled() when resolveToggled != null:
return resolveToggled(_that.on);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( String body)  replied,required TResult Function()  followToggled,required TResult Function( bool on)  resolveToggled,}) {final _that = this;
switch (_that) {
case QuestionThreadStarted():
return started();case QuestionThreadRefreshed():
return refreshed();case QuestionThreadReplied():
return replied(_that.body);case QuestionThreadFollowToggled():
return followToggled();case QuestionThreadResolveToggled():
return resolveToggled(_that.on);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( String body)?  replied,TResult? Function()?  followToggled,TResult? Function( bool on)?  resolveToggled,}) {final _that = this;
switch (_that) {
case QuestionThreadStarted() when started != null:
return started();case QuestionThreadRefreshed() when refreshed != null:
return refreshed();case QuestionThreadReplied() when replied != null:
return replied(_that.body);case QuestionThreadFollowToggled() when followToggled != null:
return followToggled();case QuestionThreadResolveToggled() when resolveToggled != null:
return resolveToggled(_that.on);case _:
  return null;

}
}

}

/// @nodoc


class QuestionThreadStarted implements QuestionThreadEvent {
  const QuestionThreadStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuestionThreadEvent.started()';
}


}




/// @nodoc


class QuestionThreadRefreshed implements QuestionThreadEvent {
  const QuestionThreadRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuestionThreadEvent.refreshed()';
}


}




/// @nodoc


class QuestionThreadReplied implements QuestionThreadEvent {
  const QuestionThreadReplied(this.body);
  

 final  String body;

/// Create a copy of QuestionThreadEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionThreadRepliedCopyWith<QuestionThreadReplied> get copyWith => _$QuestionThreadRepliedCopyWithImpl<QuestionThreadReplied>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadReplied&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode {
    return Object.hash(runtimeType,body);
}

@override
String toString() {
    return 'QuestionThreadEvent.replied(body: $body)';
}


}

/// @nodoc
abstract mixin class $QuestionThreadRepliedCopyWith<$Res> implements $QuestionThreadEventCopyWith<$Res> {
  factory $QuestionThreadRepliedCopyWith(QuestionThreadReplied value, $Res Function(QuestionThreadReplied) _then) = _$QuestionThreadRepliedCopyWithImpl;
@useResult
$Res call({
 String body
});




}
/// @nodoc
class _$QuestionThreadRepliedCopyWithImpl<$Res>
    implements $QuestionThreadRepliedCopyWith<$Res> {
  _$QuestionThreadRepliedCopyWithImpl(this._self, this._then);

  final QuestionThreadReplied _self;
  final $Res Function(QuestionThreadReplied) _then;

/// Create a copy of QuestionThreadEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? body = null,}) {
  return _then(QuestionThreadReplied(
null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class QuestionThreadFollowToggled implements QuestionThreadEvent {
  const QuestionThreadFollowToggled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadFollowToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuestionThreadEvent.followToggled()';
}


}




/// @nodoc


class QuestionThreadResolveToggled implements QuestionThreadEvent {
  const QuestionThreadResolveToggled({required this.on});
  

 final  bool on;

/// Create a copy of QuestionThreadEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionThreadResolveToggledCopyWith<QuestionThreadResolveToggled> get copyWith => _$QuestionThreadResolveToggledCopyWithImpl<QuestionThreadResolveToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadResolveToggled&&(identical(other.on, on) || other.on == on));
}


@override
int get hashCode {
    return Object.hash(runtimeType,on);
}

@override
String toString() {
    return 'QuestionThreadEvent.resolveToggled(on: $on)';
}


}

/// @nodoc
abstract mixin class $QuestionThreadResolveToggledCopyWith<$Res> implements $QuestionThreadEventCopyWith<$Res> {
  factory $QuestionThreadResolveToggledCopyWith(QuestionThreadResolveToggled value, $Res Function(QuestionThreadResolveToggled) _then) = _$QuestionThreadResolveToggledCopyWithImpl;
@useResult
$Res call({
 bool on
});




}
/// @nodoc
class _$QuestionThreadResolveToggledCopyWithImpl<$Res>
    implements $QuestionThreadResolveToggledCopyWith<$Res> {
  _$QuestionThreadResolveToggledCopyWithImpl(this._self, this._then);

  final QuestionThreadResolveToggled _self;
  final $Res Function(QuestionThreadResolveToggled) _then;

/// Create a copy of QuestionThreadEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? on = null,}) {
  return _then(QuestionThreadResolveToggled(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$QuestionThreadState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuestionThreadState()';
}


}

/// @nodoc
class $QuestionThreadStateCopyWith<$Res>  {
$QuestionThreadStateCopyWith(QuestionThreadState _, $Res Function(QuestionThreadState) __);
}


/// Adds pattern-matching-related methods to [QuestionThreadState].
extension QuestionThreadStatePatterns on QuestionThreadState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QuestionThreadLoading value)?  loading,TResult Function( QuestionThreadReady value)?  ready,TResult Function( QuestionThreadFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QuestionThreadLoading() when loading != null:
return loading(_that);case QuestionThreadReady() when ready != null:
return ready(_that);case QuestionThreadFailed() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QuestionThreadLoading value)  loading,required TResult Function( QuestionThreadReady value)  ready,required TResult Function( QuestionThreadFailed value)  failure,}){
final _that = this;
switch (_that) {
case QuestionThreadLoading():
return loading(_that);case QuestionThreadReady():
return ready(_that);case QuestionThreadFailed():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QuestionThreadLoading value)?  loading,TResult? Function( QuestionThreadReady value)?  ready,TResult? Function( QuestionThreadFailed value)?  failure,}){
final _that = this;
switch (_that) {
case QuestionThreadLoading() when loading != null:
return loading(_that);case QuestionThreadReady() when ready != null:
return ready(_that);case QuestionThreadFailed() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( HomeworkQuestion question,  bool refreshing,  bool busy,  QuestionNotice? notice,  Failure? failure,  int seq)?  ready,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QuestionThreadLoading() when loading != null:
return loading();case QuestionThreadReady() when ready != null:
return ready(_that.question,_that.refreshing,_that.busy,_that.notice,_that.failure,_that.seq);case QuestionThreadFailed() when failure != null:
return failure(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( HomeworkQuestion question,  bool refreshing,  bool busy,  QuestionNotice? notice,  Failure? failure,  int seq)  ready,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case QuestionThreadLoading():
return loading();case QuestionThreadReady():
return ready(_that.question,_that.refreshing,_that.busy,_that.notice,_that.failure,_that.seq);case QuestionThreadFailed():
return failure(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( HomeworkQuestion question,  bool refreshing,  bool busy,  QuestionNotice? notice,  Failure? failure,  int seq)?  ready,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case QuestionThreadLoading() when loading != null:
return loading();case QuestionThreadReady() when ready != null:
return ready(_that.question,_that.refreshing,_that.busy,_that.notice,_that.failure,_that.seq);case QuestionThreadFailed() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class QuestionThreadLoading implements QuestionThreadState {
  const QuestionThreadLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuestionThreadState.loading()';
}


}




/// @nodoc


class QuestionThreadReady implements QuestionThreadState {
  const QuestionThreadReady({required this.question, this.refreshing = false, this.busy = false, this.notice, this.failure, this.seq = 0});
  

 final  HomeworkQuestion question;
@JsonKey() final  bool refreshing;
@JsonKey() final  bool busy;
 final  QuestionNotice? notice;
 final  Failure? failure;
@JsonKey() final  int seq;

/// Create a copy of QuestionThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionThreadReadyCopyWith<QuestionThreadReady> get copyWith => _$QuestionThreadReadyCopyWithImpl<QuestionThreadReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadReady&&(identical(other.question, question) || other.question == question)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,question,refreshing,busy,notice,failure,seq);
}

@override
String toString() {
    return 'QuestionThreadState.ready(question: $question, refreshing: $refreshing, busy: $busy, notice: $notice, failure: $failure, seq: $seq)';
}


}

/// @nodoc
abstract mixin class $QuestionThreadReadyCopyWith<$Res> implements $QuestionThreadStateCopyWith<$Res> {
  factory $QuestionThreadReadyCopyWith(QuestionThreadReady value, $Res Function(QuestionThreadReady) _then) = _$QuestionThreadReadyCopyWithImpl;
@useResult
$Res call({
 HomeworkQuestion question, bool refreshing, bool busy, QuestionNotice? notice, Failure? failure, int seq
});


$HomeworkQuestionCopyWith<$Res> get question;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$QuestionThreadReadyCopyWithImpl<$Res>
    implements $QuestionThreadReadyCopyWith<$Res> {
  _$QuestionThreadReadyCopyWithImpl(this._self, this._then);

  final QuestionThreadReady _self;
  final $Res Function(QuestionThreadReady) _then;

/// Create a copy of QuestionThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? question = null,Object? refreshing = null,Object? busy = null,Object? notice = freezed,Object? failure = freezed,Object? seq = null,}) {
  return _then(QuestionThreadReady(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as HomeworkQuestion,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as QuestionNotice?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of QuestionThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkQuestionCopyWith<$Res> get question {
  
  return $HomeworkQuestionCopyWith<$Res>(_self.question, (value) {
    return _then(_self.copyWith(question: value));
  });
}/// Create a copy of QuestionThreadState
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


class QuestionThreadFailed implements QuestionThreadState {
  const QuestionThreadFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of QuestionThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionThreadFailedCopyWith<QuestionThreadFailed> get copyWith => _$QuestionThreadFailedCopyWithImpl<QuestionThreadFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionThreadFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'QuestionThreadState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $QuestionThreadFailedCopyWith<$Res> implements $QuestionThreadStateCopyWith<$Res> {
  factory $QuestionThreadFailedCopyWith(QuestionThreadFailed value, $Res Function(QuestionThreadFailed) _then) = _$QuestionThreadFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$QuestionThreadFailedCopyWithImpl<$Res>
    implements $QuestionThreadFailedCopyWith<$Res> {
  _$QuestionThreadFailedCopyWithImpl(this._self, this._then);

  final QuestionThreadFailed _self;
  final $Res Function(QuestionThreadFailed) _then;

/// Create a copy of QuestionThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(QuestionThreadFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of QuestionThreadState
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
