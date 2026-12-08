// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ticket_thread_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TicketThreadEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketThreadEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TicketThreadEvent()';
}


}

/// @nodoc
class $TicketThreadEventCopyWith<$Res>  {
$TicketThreadEventCopyWith(TicketThreadEvent _, $Res Function(TicketThreadEvent) __);
}


/// Adds pattern-matching-related methods to [TicketThreadEvent].
extension TicketThreadEventPatterns on TicketThreadEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TicketThreadStarted value)?  started,TResult Function( TicketThreadRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TicketThreadStarted() when started != null:
return started(_that);case TicketThreadRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TicketThreadStarted value)  started,required TResult Function( TicketThreadRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case TicketThreadStarted():
return started(_that);case TicketThreadRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TicketThreadStarted value)?  started,TResult? Function( TicketThreadRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case TicketThreadStarted() when started != null:
return started(_that);case TicketThreadRefreshed() when refreshed != null:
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
case TicketThreadStarted() when started != null:
return started();case TicketThreadRefreshed() when refreshed != null:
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
case TicketThreadStarted():
return started();case TicketThreadRefreshed():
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
case TicketThreadStarted() when started != null:
return started();case TicketThreadRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class TicketThreadStarted implements TicketThreadEvent {
  const TicketThreadStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketThreadStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TicketThreadEvent.started()';
}


}




/// @nodoc


class TicketThreadRefreshed implements TicketThreadEvent {
  const TicketThreadRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketThreadRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TicketThreadEvent.refreshed()';
}


}




/// @nodoc
mixin _$TicketThreadState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketThreadState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TicketThreadState()';
}


}

/// @nodoc
class $TicketThreadStateCopyWith<$Res>  {
$TicketThreadStateCopyWith(TicketThreadState _, $Res Function(TicketThreadState) __);
}


/// Adds pattern-matching-related methods to [TicketThreadState].
extension TicketThreadStatePatterns on TicketThreadState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TicketThreadLoading value)?  loading,TResult Function( TicketThreadReady value)?  ready,TResult Function( TicketThreadFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TicketThreadLoading() when loading != null:
return loading(_that);case TicketThreadReady() when ready != null:
return ready(_that);case TicketThreadFailed() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TicketThreadLoading value)  loading,required TResult Function( TicketThreadReady value)  ready,required TResult Function( TicketThreadFailed value)  failure,}){
final _that = this;
switch (_that) {
case TicketThreadLoading():
return loading(_that);case TicketThreadReady():
return ready(_that);case TicketThreadFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TicketThreadLoading value)?  loading,TResult? Function( TicketThreadReady value)?  ready,TResult? Function( TicketThreadFailed value)?  failure,}){
final _that = this;
switch (_that) {
case TicketThreadLoading() when loading != null:
return loading(_that);case TicketThreadReady() when ready != null:
return ready(_that);case TicketThreadFailed() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( TicketThread thread,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TicketThreadLoading() when loading != null:
return loading();case TicketThreadReady() when ready != null:
return ready(_that.thread,_that.refreshing,_that.failure);case TicketThreadFailed() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( TicketThread thread,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case TicketThreadLoading():
return loading();case TicketThreadReady():
return ready(_that.thread,_that.refreshing,_that.failure);case TicketThreadFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( TicketThread thread,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case TicketThreadLoading() when loading != null:
return loading();case TicketThreadReady() when ready != null:
return ready(_that.thread,_that.refreshing,_that.failure);case TicketThreadFailed() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class TicketThreadLoading implements TicketThreadState {
  const TicketThreadLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketThreadLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TicketThreadState.loading()';
}


}




/// @nodoc


class TicketThreadReady implements TicketThreadState {
  const TicketThreadReady({required this.thread, this.refreshing = false, this.failure});
  

 final  TicketThread thread;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of TicketThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketThreadReadyCopyWith<TicketThreadReady> get copyWith => _$TicketThreadReadyCopyWithImpl<TicketThreadReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketThreadReady&&(identical(other.thread, thread) || other.thread == thread)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,thread,refreshing,failure);
}

@override
String toString() {
    return 'TicketThreadState.ready(thread: $thread, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $TicketThreadReadyCopyWith<$Res> implements $TicketThreadStateCopyWith<$Res> {
  factory $TicketThreadReadyCopyWith(TicketThreadReady value, $Res Function(TicketThreadReady) _then) = _$TicketThreadReadyCopyWithImpl;
@useResult
$Res call({
 TicketThread thread, bool refreshing, Failure? failure
});


$TicketThreadCopyWith<$Res> get thread;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$TicketThreadReadyCopyWithImpl<$Res>
    implements $TicketThreadReadyCopyWith<$Res> {
  _$TicketThreadReadyCopyWithImpl(this._self, this._then);

  final TicketThreadReady _self;
  final $Res Function(TicketThreadReady) _then;

/// Create a copy of TicketThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? thread = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(TicketThreadReady(
thread: null == thread ? _self.thread : thread // ignore: cast_nullable_to_non_nullable
as TicketThread,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of TicketThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TicketThreadCopyWith<$Res> get thread {
  
  return $TicketThreadCopyWith<$Res>(_self.thread, (value) {
    return _then(_self.copyWith(thread: value));
  });
}/// Create a copy of TicketThreadState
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


class TicketThreadFailed implements TicketThreadState {
  const TicketThreadFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of TicketThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketThreadFailedCopyWith<TicketThreadFailed> get copyWith => _$TicketThreadFailedCopyWithImpl<TicketThreadFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketThreadFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'TicketThreadState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $TicketThreadFailedCopyWith<$Res> implements $TicketThreadStateCopyWith<$Res> {
  factory $TicketThreadFailedCopyWith(TicketThreadFailed value, $Res Function(TicketThreadFailed) _then) = _$TicketThreadFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$TicketThreadFailedCopyWithImpl<$Res>
    implements $TicketThreadFailedCopyWith<$Res> {
  _$TicketThreadFailedCopyWithImpl(this._self, this._then);

  final TicketThreadFailed _self;
  final $Res Function(TicketThreadFailed) _then;

/// Create a copy of TicketThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(TicketThreadFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of TicketThreadState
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
