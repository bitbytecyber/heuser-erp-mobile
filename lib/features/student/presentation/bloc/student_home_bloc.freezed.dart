// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StudentHomeEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StudentHomeEvent()';
}


}

/// @nodoc
class $StudentHomeEventCopyWith<$Res>  {
$StudentHomeEventCopyWith(StudentHomeEvent _, $Res Function(StudentHomeEvent) __);
}


/// Adds pattern-matching-related methods to [StudentHomeEvent].
extension StudentHomeEventPatterns on StudentHomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StudentHomeStarted value)?  started,TResult Function( StudentHomeRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StudentHomeStarted() when started != null:
return started(_that);case StudentHomeRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StudentHomeStarted value)  started,required TResult Function( StudentHomeRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case StudentHomeStarted():
return started(_that);case StudentHomeRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StudentHomeStarted value)?  started,TResult? Function( StudentHomeRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case StudentHomeStarted() when started != null:
return started(_that);case StudentHomeRefreshed() when refreshed != null:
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
case StudentHomeStarted() when started != null:
return started();case StudentHomeRefreshed() when refreshed != null:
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
case StudentHomeStarted():
return started();case StudentHomeRefreshed():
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
case StudentHomeStarted() when started != null:
return started();case StudentHomeRefreshed() when refreshed != null:
return refreshed(_that.force);case _:
  return null;

}
}

}

/// @nodoc


class StudentHomeStarted implements StudentHomeEvent {
  const StudentHomeStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHomeStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StudentHomeEvent.started()';
}


}




/// @nodoc


class StudentHomeRefreshed implements StudentHomeEvent {
  const StudentHomeRefreshed({this.force = false});
  

@JsonKey() final  bool force;

/// Create a copy of StudentHomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentHomeRefreshedCopyWith<StudentHomeRefreshed> get copyWith => _$StudentHomeRefreshedCopyWithImpl<StudentHomeRefreshed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHomeRefreshed&&(identical(other.force, force) || other.force == force));
}


@override
int get hashCode {
    return Object.hash(runtimeType,force);
}

@override
String toString() {
    return 'StudentHomeEvent.refreshed(force: $force)';
}


}

/// @nodoc
abstract mixin class $StudentHomeRefreshedCopyWith<$Res> implements $StudentHomeEventCopyWith<$Res> {
  factory $StudentHomeRefreshedCopyWith(StudentHomeRefreshed value, $Res Function(StudentHomeRefreshed) _then) = _$StudentHomeRefreshedCopyWithImpl;
@useResult
$Res call({
 bool force
});




}
/// @nodoc
class _$StudentHomeRefreshedCopyWithImpl<$Res>
    implements $StudentHomeRefreshedCopyWith<$Res> {
  _$StudentHomeRefreshedCopyWithImpl(this._self, this._then);

  final StudentHomeRefreshed _self;
  final $Res Function(StudentHomeRefreshed) _then;

/// Create a copy of StudentHomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? force = null,}) {
  return _then(StudentHomeRefreshed(
force: null == force ? _self.force : force // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$StudentHomeState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHomeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StudentHomeState()';
}


}

/// @nodoc
class $StudentHomeStateCopyWith<$Res>  {
$StudentHomeStateCopyWith(StudentHomeState _, $Res Function(StudentHomeState) __);
}


/// Adds pattern-matching-related methods to [StudentHomeState].
extension StudentHomeStatePatterns on StudentHomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StudentHomeLoading value)?  loading,TResult Function( StudentHomeReady value)?  ready,TResult Function( StudentHomeFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StudentHomeLoading() when loading != null:
return loading(_that);case StudentHomeReady() when ready != null:
return ready(_that);case StudentHomeFailed() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StudentHomeLoading value)  loading,required TResult Function( StudentHomeReady value)  ready,required TResult Function( StudentHomeFailed value)  failure,}){
final _that = this;
switch (_that) {
case StudentHomeLoading():
return loading(_that);case StudentHomeReady():
return ready(_that);case StudentHomeFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StudentHomeLoading value)?  loading,TResult? Function( StudentHomeReady value)?  ready,TResult? Function( StudentHomeFailed value)?  failure,}){
final _that = this;
switch (_that) {
case StudentHomeLoading() when loading != null:
return loading(_that);case StudentHomeReady() when ready != null:
return ready(_that);case StudentHomeFailed() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( StudentHome home,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StudentHomeLoading() when loading != null:
return loading();case StudentHomeReady() when ready != null:
return ready(_that.home,_that.refreshing,_that.failure);case StudentHomeFailed() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( StudentHome home,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case StudentHomeLoading():
return loading();case StudentHomeReady():
return ready(_that.home,_that.refreshing,_that.failure);case StudentHomeFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( StudentHome home,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case StudentHomeLoading() when loading != null:
return loading();case StudentHomeReady() when ready != null:
return ready(_that.home,_that.refreshing,_that.failure);case StudentHomeFailed() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class StudentHomeLoading implements StudentHomeState {
  const StudentHomeLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHomeLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StudentHomeState.loading()';
}


}




/// @nodoc


class StudentHomeReady implements StudentHomeState {
  const StudentHomeReady({required this.home, this.refreshing = false, this.failure});
  

 final  StudentHome home;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentHomeReadyCopyWith<StudentHomeReady> get copyWith => _$StudentHomeReadyCopyWithImpl<StudentHomeReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHomeReady&&(identical(other.home, home) || other.home == home)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,home,refreshing,failure);
}

@override
String toString() {
    return 'StudentHomeState.ready(home: $home, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $StudentHomeReadyCopyWith<$Res> implements $StudentHomeStateCopyWith<$Res> {
  factory $StudentHomeReadyCopyWith(StudentHomeReady value, $Res Function(StudentHomeReady) _then) = _$StudentHomeReadyCopyWithImpl;
@useResult
$Res call({
 StudentHome home, bool refreshing, Failure? failure
});


$StudentHomeCopyWith<$Res> get home;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$StudentHomeReadyCopyWithImpl<$Res>
    implements $StudentHomeReadyCopyWith<$Res> {
  _$StudentHomeReadyCopyWithImpl(this._self, this._then);

  final StudentHomeReady _self;
  final $Res Function(StudentHomeReady) _then;

/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? home = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(StudentHomeReady(
home: null == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as StudentHome,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentHomeCopyWith<$Res> get home {
  
  return $StudentHomeCopyWith<$Res>(_self.home, (value) {
    return _then(_self.copyWith(home: value));
  });
}/// Create a copy of StudentHomeState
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


class StudentHomeFailed implements StudentHomeState {
  const StudentHomeFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentHomeFailedCopyWith<StudentHomeFailed> get copyWith => _$StudentHomeFailedCopyWithImpl<StudentHomeFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHomeFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'StudentHomeState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $StudentHomeFailedCopyWith<$Res> implements $StudentHomeStateCopyWith<$Res> {
  factory $StudentHomeFailedCopyWith(StudentHomeFailed value, $Res Function(StudentHomeFailed) _then) = _$StudentHomeFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$StudentHomeFailedCopyWithImpl<$Res>
    implements $StudentHomeFailedCopyWith<$Res> {
  _$StudentHomeFailedCopyWithImpl(this._self, this._then);

  final StudentHomeFailed _self;
  final $Res Function(StudentHomeFailed) _then;

/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(StudentHomeFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of StudentHomeState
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
