// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'helpdesk_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HelpdeskEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpdeskEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HelpdeskEvent()';
}


}

/// @nodoc
class $HelpdeskEventCopyWith<$Res>  {
$HelpdeskEventCopyWith(HelpdeskEvent _, $Res Function(HelpdeskEvent) __);
}


/// Adds pattern-matching-related methods to [HelpdeskEvent].
extension HelpdeskEventPatterns on HelpdeskEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HelpdeskStarted value)?  started,TResult Function( HelpdeskRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HelpdeskStarted() when started != null:
return started(_that);case HelpdeskRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HelpdeskStarted value)  started,required TResult Function( HelpdeskRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case HelpdeskStarted():
return started(_that);case HelpdeskRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HelpdeskStarted value)?  started,TResult? Function( HelpdeskRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case HelpdeskStarted() when started != null:
return started(_that);case HelpdeskRefreshed() when refreshed != null:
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
case HelpdeskStarted() when started != null:
return started();case HelpdeskRefreshed() when refreshed != null:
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
case HelpdeskStarted():
return started();case HelpdeskRefreshed():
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
case HelpdeskStarted() when started != null:
return started();case HelpdeskRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class HelpdeskStarted implements HelpdeskEvent {
  const HelpdeskStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpdeskStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HelpdeskEvent.started()';
}


}




/// @nodoc


class HelpdeskRefreshed implements HelpdeskEvent {
  const HelpdeskRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpdeskRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HelpdeskEvent.refreshed()';
}


}




/// @nodoc
mixin _$HelpdeskState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpdeskState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HelpdeskState()';
}


}

/// @nodoc
class $HelpdeskStateCopyWith<$Res>  {
$HelpdeskStateCopyWith(HelpdeskState _, $Res Function(HelpdeskState) __);
}


/// Adds pattern-matching-related methods to [HelpdeskState].
extension HelpdeskStatePatterns on HelpdeskState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HelpdeskLoading value)?  loading,TResult Function( HelpdeskReady value)?  ready,TResult Function( HelpdeskFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HelpdeskLoading() when loading != null:
return loading(_that);case HelpdeskReady() when ready != null:
return ready(_that);case HelpdeskFailed() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HelpdeskLoading value)  loading,required TResult Function( HelpdeskReady value)  ready,required TResult Function( HelpdeskFailed value)  failure,}){
final _that = this;
switch (_that) {
case HelpdeskLoading():
return loading(_that);case HelpdeskReady():
return ready(_that);case HelpdeskFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HelpdeskLoading value)?  loading,TResult? Function( HelpdeskReady value)?  ready,TResult? Function( HelpdeskFailed value)?  failure,}){
final _that = this;
switch (_that) {
case HelpdeskLoading() when loading != null:
return loading(_that);case HelpdeskReady() when ready != null:
return ready(_that);case HelpdeskFailed() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( MyTickets tickets,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HelpdeskLoading() when loading != null:
return loading();case HelpdeskReady() when ready != null:
return ready(_that.tickets,_that.refreshing,_that.failure);case HelpdeskFailed() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( MyTickets tickets,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case HelpdeskLoading():
return loading();case HelpdeskReady():
return ready(_that.tickets,_that.refreshing,_that.failure);case HelpdeskFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( MyTickets tickets,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case HelpdeskLoading() when loading != null:
return loading();case HelpdeskReady() when ready != null:
return ready(_that.tickets,_that.refreshing,_that.failure);case HelpdeskFailed() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class HelpdeskLoading implements HelpdeskState {
  const HelpdeskLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpdeskLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HelpdeskState.loading()';
}


}




/// @nodoc


class HelpdeskReady implements HelpdeskState {
  const HelpdeskReady({required this.tickets, this.refreshing = false, this.failure});
  

 final  MyTickets tickets;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of HelpdeskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelpdeskReadyCopyWith<HelpdeskReady> get copyWith => _$HelpdeskReadyCopyWithImpl<HelpdeskReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpdeskReady&&(identical(other.tickets, tickets) || other.tickets == tickets)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tickets,refreshing,failure);
}

@override
String toString() {
    return 'HelpdeskState.ready(tickets: $tickets, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $HelpdeskReadyCopyWith<$Res> implements $HelpdeskStateCopyWith<$Res> {
  factory $HelpdeskReadyCopyWith(HelpdeskReady value, $Res Function(HelpdeskReady) _then) = _$HelpdeskReadyCopyWithImpl;
@useResult
$Res call({
 MyTickets tickets, bool refreshing, Failure? failure
});


$MyTicketsCopyWith<$Res> get tickets;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$HelpdeskReadyCopyWithImpl<$Res>
    implements $HelpdeskReadyCopyWith<$Res> {
  _$HelpdeskReadyCopyWithImpl(this._self, this._then);

  final HelpdeskReady _self;
  final $Res Function(HelpdeskReady) _then;

/// Create a copy of HelpdeskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tickets = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(HelpdeskReady(
tickets: null == tickets ? _self.tickets : tickets // ignore: cast_nullable_to_non_nullable
as MyTickets,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of HelpdeskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MyTicketsCopyWith<$Res> get tickets {
  
  return $MyTicketsCopyWith<$Res>(_self.tickets, (value) {
    return _then(_self.copyWith(tickets: value));
  });
}/// Create a copy of HelpdeskState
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


class HelpdeskFailed implements HelpdeskState {
  const HelpdeskFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of HelpdeskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelpdeskFailedCopyWith<HelpdeskFailed> get copyWith => _$HelpdeskFailedCopyWithImpl<HelpdeskFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpdeskFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'HelpdeskState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $HelpdeskFailedCopyWith<$Res> implements $HelpdeskStateCopyWith<$Res> {
  factory $HelpdeskFailedCopyWith(HelpdeskFailed value, $Res Function(HelpdeskFailed) _then) = _$HelpdeskFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$HelpdeskFailedCopyWithImpl<$Res>
    implements $HelpdeskFailedCopyWith<$Res> {
  _$HelpdeskFailedCopyWithImpl(this._self, this._then);

  final HelpdeskFailed _self;
  final $Res Function(HelpdeskFailed) _then;

/// Create a copy of HelpdeskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(HelpdeskFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of HelpdeskState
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
