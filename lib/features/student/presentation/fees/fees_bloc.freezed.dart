// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fees_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FeesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FeesEvent()';
}


}

/// @nodoc
class $FeesEventCopyWith<$Res>  {
$FeesEventCopyWith(FeesEvent _, $Res Function(FeesEvent) __);
}


/// Adds pattern-matching-related methods to [FeesEvent].
extension FeesEventPatterns on FeesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FeesStarted value)?  started,TResult Function( FeesRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FeesStarted() when started != null:
return started(_that);case FeesRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FeesStarted value)  started,required TResult Function( FeesRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case FeesStarted():
return started(_that);case FeesRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FeesStarted value)?  started,TResult? Function( FeesRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case FeesStarted() when started != null:
return started(_that);case FeesRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( bool force)?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FeesStarted() when started != null:
return started();case FeesRefreshed() when refreshed != null:
return refreshed(_that.force);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( bool force)  refreshed,}) {final _that = this;
switch (_that) {
case FeesStarted():
return started();case FeesRefreshed():
return refreshed(_that.force);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( bool force)?  refreshed,}) {final _that = this;
switch (_that) {
case FeesStarted() when started != null:
return started();case FeesRefreshed() when refreshed != null:
return refreshed(_that.force);case _:
  return null;

}
}

}

/// @nodoc


class FeesStarted implements FeesEvent {
  const FeesStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FeesStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FeesEvent.started()';
}


}




/// @nodoc


class FeesRefreshed implements FeesEvent {
  const FeesRefreshed({this.force = false});
  

@JsonKey() final  bool force;

/// Create a copy of FeesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeesRefreshedCopyWith<FeesRefreshed> get copyWith => _$FeesRefreshedCopyWithImpl<FeesRefreshed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FeesRefreshed&&(identical(other.force, force) || other.force == force));
}


@override
int get hashCode {
    return Object.hash(runtimeType,force);
}

@override
String toString() {
    return 'FeesEvent.refreshed(force: $force)';
}


}

/// @nodoc
abstract mixin class $FeesRefreshedCopyWith<$Res> implements $FeesEventCopyWith<$Res> {
  factory $FeesRefreshedCopyWith(FeesRefreshed value, $Res Function(FeesRefreshed) _then) = _$FeesRefreshedCopyWithImpl;
@useResult
$Res call({
 bool force
});




}
/// @nodoc
class _$FeesRefreshedCopyWithImpl<$Res>
    implements $FeesRefreshedCopyWith<$Res> {
  _$FeesRefreshedCopyWithImpl(this._self, this._then);

  final FeesRefreshed _self;
  final $Res Function(FeesRefreshed) _then;

/// Create a copy of FeesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? force = null,}) {
  return _then(FeesRefreshed(
force: null == force ? _self.force : force // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$FeesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FeesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FeesState()';
}


}

/// @nodoc
class $FeesStateCopyWith<$Res>  {
$FeesStateCopyWith(FeesState _, $Res Function(FeesState) __);
}


/// Adds pattern-matching-related methods to [FeesState].
extension FeesStatePatterns on FeesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FeesLoading value)?  loading,TResult Function( FeesReady value)?  ready,TResult Function( FeesFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FeesLoading() when loading != null:
return loading(_that);case FeesReady() when ready != null:
return ready(_that);case FeesFailed() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FeesLoading value)  loading,required TResult Function( FeesReady value)  ready,required TResult Function( FeesFailed value)  failure,}){
final _that = this;
switch (_that) {
case FeesLoading():
return loading(_that);case FeesReady():
return ready(_that);case FeesFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FeesLoading value)?  loading,TResult? Function( FeesReady value)?  ready,TResult? Function( FeesFailed value)?  failure,}){
final _that = this;
switch (_that) {
case FeesLoading() when loading != null:
return loading(_that);case FeesReady() when ready != null:
return ready(_that);case FeesFailed() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( StudentFees fees,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FeesLoading() when loading != null:
return loading();case FeesReady() when ready != null:
return ready(_that.fees,_that.refreshing,_that.failure);case FeesFailed() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( StudentFees fees,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case FeesLoading():
return loading();case FeesReady():
return ready(_that.fees,_that.refreshing,_that.failure);case FeesFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( StudentFees fees,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case FeesLoading() when loading != null:
return loading();case FeesReady() when ready != null:
return ready(_that.fees,_that.refreshing,_that.failure);case FeesFailed() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class FeesLoading implements FeesState {
  const FeesLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FeesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FeesState.loading()';
}


}




/// @nodoc


class FeesReady implements FeesState {
  const FeesReady({required this.fees, this.refreshing = false, this.failure});
  

 final  StudentFees fees;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of FeesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeesReadyCopyWith<FeesReady> get copyWith => _$FeesReadyCopyWithImpl<FeesReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FeesReady&&(identical(other.fees, fees) || other.fees == fees)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fees,refreshing,failure);
}

@override
String toString() {
    return 'FeesState.ready(fees: $fees, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $FeesReadyCopyWith<$Res> implements $FeesStateCopyWith<$Res> {
  factory $FeesReadyCopyWith(FeesReady value, $Res Function(FeesReady) _then) = _$FeesReadyCopyWithImpl;
@useResult
$Res call({
 StudentFees fees, bool refreshing, Failure? failure
});


$StudentFeesCopyWith<$Res> get fees;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$FeesReadyCopyWithImpl<$Res>
    implements $FeesReadyCopyWith<$Res> {
  _$FeesReadyCopyWithImpl(this._self, this._then);

  final FeesReady _self;
  final $Res Function(FeesReady) _then;

/// Create a copy of FeesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fees = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(FeesReady(
fees: null == fees ? _self.fees : fees // ignore: cast_nullable_to_non_nullable
as StudentFees,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of FeesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentFeesCopyWith<$Res> get fees {
  
  return $StudentFeesCopyWith<$Res>(_self.fees, (value) {
    return _then(_self.copyWith(fees: value));
  });
}/// Create a copy of FeesState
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


class FeesFailed implements FeesState {
  const FeesFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of FeesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeesFailedCopyWith<FeesFailed> get copyWith => _$FeesFailedCopyWithImpl<FeesFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FeesFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'FeesState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $FeesFailedCopyWith<$Res> implements $FeesStateCopyWith<$Res> {
  factory $FeesFailedCopyWith(FeesFailed value, $Res Function(FeesFailed) _then) = _$FeesFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$FeesFailedCopyWithImpl<$Res>
    implements $FeesFailedCopyWith<$Res> {
  _$FeesFailedCopyWithImpl(this._self, this._then);

  final FeesFailed _self;
  final $Res Function(FeesFailed) _then;

/// Create a copy of FeesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(FeesFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of FeesState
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
