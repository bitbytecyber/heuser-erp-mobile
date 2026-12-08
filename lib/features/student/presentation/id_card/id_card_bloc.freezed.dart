// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'id_card_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IdCardEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IdCardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'IdCardEvent()';
}


}

/// @nodoc
class $IdCardEventCopyWith<$Res>  {
$IdCardEventCopyWith(IdCardEvent _, $Res Function(IdCardEvent) __);
}


/// Adds pattern-matching-related methods to [IdCardEvent].
extension IdCardEventPatterns on IdCardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( IdCardStarted value)?  started,TResult Function( IdCardRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case IdCardStarted() when started != null:
return started(_that);case IdCardRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( IdCardStarted value)  started,required TResult Function( IdCardRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case IdCardStarted():
return started(_that);case IdCardRefreshed():
return refreshed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( IdCardStarted value)?  started,TResult? Function( IdCardRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case IdCardStarted() when started != null:
return started(_that);case IdCardRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case IdCardStarted() when started != null:
return started();case IdCardRefreshed() when refreshed != null:
return refreshed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case IdCardStarted():
return started();case IdCardRefreshed():
return refreshed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case IdCardStarted() when started != null:
return started();case IdCardRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class IdCardStarted implements IdCardEvent {
  const IdCardStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IdCardStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'IdCardEvent.started()';
}


}




/// @nodoc


class IdCardRefreshed implements IdCardEvent {
  const IdCardRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IdCardRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'IdCardEvent.refreshed()';
}


}




/// @nodoc
mixin _$IdCardState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IdCardState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'IdCardState()';
}


}

/// @nodoc
class $IdCardStateCopyWith<$Res>  {
$IdCardStateCopyWith(IdCardState _, $Res Function(IdCardState) __);
}


/// Adds pattern-matching-related methods to [IdCardState].
extension IdCardStatePatterns on IdCardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( IdCardLoading value)?  loading,TResult Function( IdCardReady value)?  ready,TResult Function( IdCardFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case IdCardLoading() when loading != null:
return loading(_that);case IdCardReady() when ready != null:
return ready(_that);case IdCardFailed() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( IdCardLoading value)  loading,required TResult Function( IdCardReady value)  ready,required TResult Function( IdCardFailed value)  failure,}){
final _that = this;
switch (_that) {
case IdCardLoading():
return loading(_that);case IdCardReady():
return ready(_that);case IdCardFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( IdCardLoading value)?  loading,TResult? Function( IdCardReady value)?  ready,TResult? Function( IdCardFailed value)?  failure,}){
final _that = this;
switch (_that) {
case IdCardLoading() when loading != null:
return loading(_that);case IdCardReady() when ready != null:
return ready(_that);case IdCardFailed() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( IdCardBundle card,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case IdCardLoading() when loading != null:
return loading();case IdCardReady() when ready != null:
return ready(_that.card,_that.failure);case IdCardFailed() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( IdCardBundle card,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case IdCardLoading():
return loading();case IdCardReady():
return ready(_that.card,_that.failure);case IdCardFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( IdCardBundle card,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case IdCardLoading() when loading != null:
return loading();case IdCardReady() when ready != null:
return ready(_that.card,_that.failure);case IdCardFailed() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class IdCardLoading implements IdCardState {
  const IdCardLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IdCardLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'IdCardState.loading()';
}


}




/// @nodoc


class IdCardReady implements IdCardState {
  const IdCardReady({required this.card, this.failure});
  

 final  IdCardBundle card;
 final  Failure? failure;

/// Create a copy of IdCardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdCardReadyCopyWith<IdCardReady> get copyWith => _$IdCardReadyCopyWithImpl<IdCardReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IdCardReady&&(identical(other.card, card) || other.card == card)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,card,failure);
}

@override
String toString() {
    return 'IdCardState.ready(card: $card, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $IdCardReadyCopyWith<$Res> implements $IdCardStateCopyWith<$Res> {
  factory $IdCardReadyCopyWith(IdCardReady value, $Res Function(IdCardReady) _then) = _$IdCardReadyCopyWithImpl;
@useResult
$Res call({
 IdCardBundle card, Failure? failure
});


$IdCardBundleCopyWith<$Res> get card;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$IdCardReadyCopyWithImpl<$Res>
    implements $IdCardReadyCopyWith<$Res> {
  _$IdCardReadyCopyWithImpl(this._self, this._then);

  final IdCardReady _self;
  final $Res Function(IdCardReady) _then;

/// Create a copy of IdCardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? card = null,Object? failure = freezed,}) {
  return _then(IdCardReady(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as IdCardBundle,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of IdCardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdCardBundleCopyWith<$Res> get card {
  
  return $IdCardBundleCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}/// Create a copy of IdCardState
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


class IdCardFailed implements IdCardState {
  const IdCardFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of IdCardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdCardFailedCopyWith<IdCardFailed> get copyWith => _$IdCardFailedCopyWithImpl<IdCardFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IdCardFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'IdCardState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $IdCardFailedCopyWith<$Res> implements $IdCardStateCopyWith<$Res> {
  factory $IdCardFailedCopyWith(IdCardFailed value, $Res Function(IdCardFailed) _then) = _$IdCardFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$IdCardFailedCopyWithImpl<$Res>
    implements $IdCardFailedCopyWith<$Res> {
  _$IdCardFailedCopyWithImpl(this._self, this._then);

  final IdCardFailed _self;
  final $Res Function(IdCardFailed) _then;

/// Create a copy of IdCardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(IdCardFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of IdCardState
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
