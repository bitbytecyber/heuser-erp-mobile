// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homework_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeworkDetailEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkDetailEvent()';
}


}

/// @nodoc
class $HomeworkDetailEventCopyWith<$Res>  {
$HomeworkDetailEventCopyWith(HomeworkDetailEvent _, $Res Function(HomeworkDetailEvent) __);
}


/// Adds pattern-matching-related methods to [HomeworkDetailEvent].
extension HomeworkDetailEventPatterns on HomeworkDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeworkDetailStarted value)?  started,TResult Function( HomeworkDetailRefreshed value)?  refreshed,TResult Function( HomeworkDetailHandedIn value)?  handedIn,TResult Function( HomeworkDetailQuestionsRefreshed value)?  questionsRefreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeworkDetailStarted() when started != null:
return started(_that);case HomeworkDetailRefreshed() when refreshed != null:
return refreshed(_that);case HomeworkDetailHandedIn() when handedIn != null:
return handedIn(_that);case HomeworkDetailQuestionsRefreshed() when questionsRefreshed != null:
return questionsRefreshed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeworkDetailStarted value)  started,required TResult Function( HomeworkDetailRefreshed value)  refreshed,required TResult Function( HomeworkDetailHandedIn value)  handedIn,required TResult Function( HomeworkDetailQuestionsRefreshed value)  questionsRefreshed,}){
final _that = this;
switch (_that) {
case HomeworkDetailStarted():
return started(_that);case HomeworkDetailRefreshed():
return refreshed(_that);case HomeworkDetailHandedIn():
return handedIn(_that);case HomeworkDetailQuestionsRefreshed():
return questionsRefreshed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeworkDetailStarted value)?  started,TResult? Function( HomeworkDetailRefreshed value)?  refreshed,TResult? Function( HomeworkDetailHandedIn value)?  handedIn,TResult? Function( HomeworkDetailQuestionsRefreshed value)?  questionsRefreshed,}){
final _that = this;
switch (_that) {
case HomeworkDetailStarted() when started != null:
return started(_that);case HomeworkDetailRefreshed() when refreshed != null:
return refreshed(_that);case HomeworkDetailHandedIn() when handedIn != null:
return handedIn(_that);case HomeworkDetailQuestionsRefreshed() when questionsRefreshed != null:
return questionsRefreshed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( HomeworkItem item)?  handedIn,TResult Function()?  questionsRefreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeworkDetailStarted() when started != null:
return started();case HomeworkDetailRefreshed() when refreshed != null:
return refreshed();case HomeworkDetailHandedIn() when handedIn != null:
return handedIn(_that.item);case HomeworkDetailQuestionsRefreshed() when questionsRefreshed != null:
return questionsRefreshed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( HomeworkItem item)  handedIn,required TResult Function()  questionsRefreshed,}) {final _that = this;
switch (_that) {
case HomeworkDetailStarted():
return started();case HomeworkDetailRefreshed():
return refreshed();case HomeworkDetailHandedIn():
return handedIn(_that.item);case HomeworkDetailQuestionsRefreshed():
return questionsRefreshed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( HomeworkItem item)?  handedIn,TResult? Function()?  questionsRefreshed,}) {final _that = this;
switch (_that) {
case HomeworkDetailStarted() when started != null:
return started();case HomeworkDetailRefreshed() when refreshed != null:
return refreshed();case HomeworkDetailHandedIn() when handedIn != null:
return handedIn(_that.item);case HomeworkDetailQuestionsRefreshed() when questionsRefreshed != null:
return questionsRefreshed();case _:
  return null;

}
}

}

/// @nodoc


class HomeworkDetailStarted implements HomeworkDetailEvent {
  const HomeworkDetailStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkDetailEvent.started()';
}


}




/// @nodoc


class HomeworkDetailRefreshed implements HomeworkDetailEvent {
  const HomeworkDetailRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkDetailEvent.refreshed()';
}


}




/// @nodoc


class HomeworkDetailHandedIn implements HomeworkDetailEvent {
  const HomeworkDetailHandedIn(this.item);
  

 final  HomeworkItem item;

/// Create a copy of HomeworkDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkDetailHandedInCopyWith<HomeworkDetailHandedIn> get copyWith => _$HomeworkDetailHandedInCopyWithImpl<HomeworkDetailHandedIn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailHandedIn&&(identical(other.item, item) || other.item == item));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item);
}

@override
String toString() {
    return 'HomeworkDetailEvent.handedIn(item: $item)';
}


}

/// @nodoc
abstract mixin class $HomeworkDetailHandedInCopyWith<$Res> implements $HomeworkDetailEventCopyWith<$Res> {
  factory $HomeworkDetailHandedInCopyWith(HomeworkDetailHandedIn value, $Res Function(HomeworkDetailHandedIn) _then) = _$HomeworkDetailHandedInCopyWithImpl;
@useResult
$Res call({
 HomeworkItem item
});


$HomeworkItemCopyWith<$Res> get item;

}
/// @nodoc
class _$HomeworkDetailHandedInCopyWithImpl<$Res>
    implements $HomeworkDetailHandedInCopyWith<$Res> {
  _$HomeworkDetailHandedInCopyWithImpl(this._self, this._then);

  final HomeworkDetailHandedIn _self;
  final $Res Function(HomeworkDetailHandedIn) _then;

/// Create a copy of HomeworkDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,}) {
  return _then(HomeworkDetailHandedIn(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as HomeworkItem,
  ));
}

/// Create a copy of HomeworkDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkItemCopyWith<$Res> get item {
  
  return $HomeworkItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc


class HomeworkDetailQuestionsRefreshed implements HomeworkDetailEvent {
  const HomeworkDetailQuestionsRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailQuestionsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkDetailEvent.questionsRefreshed()';
}


}




/// @nodoc
mixin _$HomeworkDetailState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkDetailState()';
}


}

/// @nodoc
class $HomeworkDetailStateCopyWith<$Res>  {
$HomeworkDetailStateCopyWith(HomeworkDetailState _, $Res Function(HomeworkDetailState) __);
}


/// Adds pattern-matching-related methods to [HomeworkDetailState].
extension HomeworkDetailStatePatterns on HomeworkDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeworkDetailLoading value)?  loading,TResult Function( HomeworkDetailReady value)?  ready,TResult Function( HomeworkDetailFailed value)?  failure,TResult Function( HomeworkDetailRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeworkDetailLoading() when loading != null:
return loading(_that);case HomeworkDetailReady() when ready != null:
return ready(_that);case HomeworkDetailFailed() when failure != null:
return failure(_that);case HomeworkDetailRestricted() when restricted != null:
return restricted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeworkDetailLoading value)  loading,required TResult Function( HomeworkDetailReady value)  ready,required TResult Function( HomeworkDetailFailed value)  failure,required TResult Function( HomeworkDetailRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case HomeworkDetailLoading():
return loading(_that);case HomeworkDetailReady():
return ready(_that);case HomeworkDetailFailed():
return failure(_that);case HomeworkDetailRestricted():
return restricted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeworkDetailLoading value)?  loading,TResult? Function( HomeworkDetailReady value)?  ready,TResult? Function( HomeworkDetailFailed value)?  failure,TResult? Function( HomeworkDetailRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case HomeworkDetailLoading() when loading != null:
return loading(_that);case HomeworkDetailReady() when ready != null:
return ready(_that);case HomeworkDetailFailed() when failure != null:
return failure(_that);case HomeworkDetailRestricted() when restricted != null:
return restricted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( HomeworkItem item,  bool refreshing,  Failure? failure,  List<HomeworkQuestion>? questions,  Failure? questionsFailure)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeworkDetailLoading() when loading != null:
return loading();case HomeworkDetailReady() when ready != null:
return ready(_that.item,_that.refreshing,_that.failure,_that.questions,_that.questionsFailure);case HomeworkDetailFailed() when failure != null:
return failure(_that.failure);case HomeworkDetailRestricted() when restricted != null:
return restricted(_that.restriction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( HomeworkItem item,  bool refreshing,  Failure? failure,  List<HomeworkQuestion>? questions,  Failure? questionsFailure)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case HomeworkDetailLoading():
return loading();case HomeworkDetailReady():
return ready(_that.item,_that.refreshing,_that.failure,_that.questions,_that.questionsFailure);case HomeworkDetailFailed():
return failure(_that.failure);case HomeworkDetailRestricted():
return restricted(_that.restriction);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( HomeworkItem item,  bool refreshing,  Failure? failure,  List<HomeworkQuestion>? questions,  Failure? questionsFailure)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case HomeworkDetailLoading() when loading != null:
return loading();case HomeworkDetailReady() when ready != null:
return ready(_that.item,_that.refreshing,_that.failure,_that.questions,_that.questionsFailure);case HomeworkDetailFailed() when failure != null:
return failure(_that.failure);case HomeworkDetailRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class HomeworkDetailLoading implements HomeworkDetailState {
  const HomeworkDetailLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkDetailState.loading()';
}


}




/// @nodoc


class HomeworkDetailReady implements HomeworkDetailState {
  const HomeworkDetailReady({required this.item, this.refreshing = false, this.failure,  List<HomeworkQuestion>? questions, this.questionsFailure}): _questions = questions;
  

 final  HomeworkItem item;
@JsonKey() final  bool refreshing;
 final  Failure? failure;
 final  List<HomeworkQuestion>? _questions;
 List<HomeworkQuestion>? get questions {
  final value = _questions;
  if (value == null) return null;
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  Failure? questionsFailure;

/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkDetailReadyCopyWith<HomeworkDetailReady> get copyWith => _$HomeworkDetailReadyCopyWithImpl<HomeworkDetailReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailReady&&(identical(other.item, item) || other.item == item)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure)&&const DeepCollectionEquality().equals(other.questions, _questions)&&(identical(other.questionsFailure, questionsFailure) || other.questionsFailure == questionsFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,refreshing,failure,const DeepCollectionEquality().hash(_questions),questionsFailure);
}

@override
String toString() {
    return 'HomeworkDetailState.ready(item: $item, refreshing: $refreshing, failure: $failure, questions: $questions, questionsFailure: $questionsFailure)';
}


}

/// @nodoc
abstract mixin class $HomeworkDetailReadyCopyWith<$Res> implements $HomeworkDetailStateCopyWith<$Res> {
  factory $HomeworkDetailReadyCopyWith(HomeworkDetailReady value, $Res Function(HomeworkDetailReady) _then) = _$HomeworkDetailReadyCopyWithImpl;
@useResult
$Res call({
 HomeworkItem item, bool refreshing, Failure? failure, List<HomeworkQuestion>? questions, Failure? questionsFailure
});


$HomeworkItemCopyWith<$Res> get item;$FailureCopyWith<$Res>? get failure;$FailureCopyWith<$Res>? get questionsFailure;

}
/// @nodoc
class _$HomeworkDetailReadyCopyWithImpl<$Res>
    implements $HomeworkDetailReadyCopyWith<$Res> {
  _$HomeworkDetailReadyCopyWithImpl(this._self, this._then);

  final HomeworkDetailReady _self;
  final $Res Function(HomeworkDetailReady) _then;

/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,Object? refreshing = null,Object? failure = freezed,Object? questions = freezed,Object? questionsFailure = freezed,}) {
  return _then(HomeworkDetailReady(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as HomeworkItem,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,questions: freezed == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<HomeworkQuestion>?,questionsFailure: freezed == questionsFailure ? _self.questionsFailure : questionsFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkItemCopyWith<$Res> get item {
  
  return $HomeworkItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of HomeworkDetailState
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
}/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get questionsFailure {
    if (_self.questionsFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.questionsFailure!, (value) {
    return _then(_self.copyWith(questionsFailure: value));
  });
}
}

/// @nodoc


class HomeworkDetailFailed implements HomeworkDetailState {
  const HomeworkDetailFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkDetailFailedCopyWith<HomeworkDetailFailed> get copyWith => _$HomeworkDetailFailedCopyWithImpl<HomeworkDetailFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'HomeworkDetailState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $HomeworkDetailFailedCopyWith<$Res> implements $HomeworkDetailStateCopyWith<$Res> {
  factory $HomeworkDetailFailedCopyWith(HomeworkDetailFailed value, $Res Function(HomeworkDetailFailed) _then) = _$HomeworkDetailFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$HomeworkDetailFailedCopyWithImpl<$Res>
    implements $HomeworkDetailFailedCopyWith<$Res> {
  _$HomeworkDetailFailedCopyWithImpl(this._self, this._then);

  final HomeworkDetailFailed _self;
  final $Res Function(HomeworkDetailFailed) _then;

/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(HomeworkDetailFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class HomeworkDetailRestricted implements HomeworkDetailState {
  const HomeworkDetailRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkDetailRestrictedCopyWith<HomeworkDetailRestricted> get copyWith => _$HomeworkDetailRestrictedCopyWithImpl<HomeworkDetailRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkDetailRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'HomeworkDetailState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $HomeworkDetailRestrictedCopyWith<$Res> implements $HomeworkDetailStateCopyWith<$Res> {
  factory $HomeworkDetailRestrictedCopyWith(HomeworkDetailRestricted value, $Res Function(HomeworkDetailRestricted) _then) = _$HomeworkDetailRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$HomeworkDetailRestrictedCopyWithImpl<$Res>
    implements $HomeworkDetailRestrictedCopyWith<$Res> {
  _$HomeworkDetailRestrictedCopyWithImpl(this._self, this._then);

  final HomeworkDetailRestricted _self;
  final $Res Function(HomeworkDetailRestricted) _then;

/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(HomeworkDetailRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of HomeworkDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RestrictionCopyWith<$Res> get restriction {
  
  return $RestrictionCopyWith<$Res>(_self.restriction, (value) {
    return _then(_self.copyWith(restriction: value));
  });
}
}

// dart format on
