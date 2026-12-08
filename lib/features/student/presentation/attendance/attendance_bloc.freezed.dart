// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AttendanceEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AttendanceEvent()';
}


}

/// @nodoc
class $AttendanceEventCopyWith<$Res>  {
$AttendanceEventCopyWith(AttendanceEvent _, $Res Function(AttendanceEvent) __);
}


/// Adds pattern-matching-related methods to [AttendanceEvent].
extension AttendanceEventPatterns on AttendanceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AttendanceStarted value)?  started,TResult Function( AttendanceRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AttendanceStarted() when started != null:
return started(_that);case AttendanceRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AttendanceStarted value)  started,required TResult Function( AttendanceRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case AttendanceStarted():
return started(_that);case AttendanceRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AttendanceStarted value)?  started,TResult? Function( AttendanceRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case AttendanceStarted() when started != null:
return started(_that);case AttendanceRefreshed() when refreshed != null:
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
case AttendanceStarted() when started != null:
return started();case AttendanceRefreshed() when refreshed != null:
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
case AttendanceStarted():
return started();case AttendanceRefreshed():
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
case AttendanceStarted() when started != null:
return started();case AttendanceRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class AttendanceStarted implements AttendanceEvent {
  const AttendanceStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AttendanceEvent.started()';
}


}




/// @nodoc


class AttendanceRefreshed implements AttendanceEvent {
  const AttendanceRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AttendanceEvent.refreshed()';
}


}




/// @nodoc
mixin _$AttendanceState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AttendanceState()';
}


}

/// @nodoc
class $AttendanceStateCopyWith<$Res>  {
$AttendanceStateCopyWith(AttendanceState _, $Res Function(AttendanceState) __);
}


/// Adds pattern-matching-related methods to [AttendanceState].
extension AttendanceStatePatterns on AttendanceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AttendanceLoading value)?  loading,TResult Function( AttendanceReady value)?  ready,TResult Function( AttendanceFailed value)?  failure,TResult Function( AttendanceRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AttendanceLoading() when loading != null:
return loading(_that);case AttendanceReady() when ready != null:
return ready(_that);case AttendanceFailed() when failure != null:
return failure(_that);case AttendanceRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AttendanceLoading value)  loading,required TResult Function( AttendanceReady value)  ready,required TResult Function( AttendanceFailed value)  failure,required TResult Function( AttendanceRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case AttendanceLoading():
return loading(_that);case AttendanceReady():
return ready(_that);case AttendanceFailed():
return failure(_that);case AttendanceRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AttendanceLoading value)?  loading,TResult? Function( AttendanceReady value)?  ready,TResult? Function( AttendanceFailed value)?  failure,TResult? Function( AttendanceRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case AttendanceLoading() when loading != null:
return loading(_that);case AttendanceReady() when ready != null:
return ready(_that);case AttendanceFailed() when failure != null:
return failure(_that);case AttendanceRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( AttendanceOverview overview,  StudentHome? home,  StudentCrp? crp,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AttendanceLoading() when loading != null:
return loading();case AttendanceReady() when ready != null:
return ready(_that.overview,_that.home,_that.crp,_that.refreshing,_that.failure);case AttendanceFailed() when failure != null:
return failure(_that.failure);case AttendanceRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( AttendanceOverview overview,  StudentHome? home,  StudentCrp? crp,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case AttendanceLoading():
return loading();case AttendanceReady():
return ready(_that.overview,_that.home,_that.crp,_that.refreshing,_that.failure);case AttendanceFailed():
return failure(_that.failure);case AttendanceRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( AttendanceOverview overview,  StudentHome? home,  StudentCrp? crp,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case AttendanceLoading() when loading != null:
return loading();case AttendanceReady() when ready != null:
return ready(_that.overview,_that.home,_that.crp,_that.refreshing,_that.failure);case AttendanceFailed() when failure != null:
return failure(_that.failure);case AttendanceRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class AttendanceLoading implements AttendanceState {
  const AttendanceLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AttendanceState.loading()';
}


}




/// @nodoc


class AttendanceReady implements AttendanceState {
  const AttendanceReady({required this.overview, this.home, this.crp, this.refreshing = false, this.failure});
  

 final  AttendanceOverview overview;
 final  StudentHome? home;
 final  StudentCrp? crp;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceReadyCopyWith<AttendanceReady> get copyWith => _$AttendanceReadyCopyWithImpl<AttendanceReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceReady&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.home, home) || other.home == home)&&(identical(other.crp, crp) || other.crp == crp)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,overview,home,crp,refreshing,failure);
}

@override
String toString() {
    return 'AttendanceState.ready(overview: $overview, home: $home, crp: $crp, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AttendanceReadyCopyWith<$Res> implements $AttendanceStateCopyWith<$Res> {
  factory $AttendanceReadyCopyWith(AttendanceReady value, $Res Function(AttendanceReady) _then) = _$AttendanceReadyCopyWithImpl;
@useResult
$Res call({
 AttendanceOverview overview, StudentHome? home, StudentCrp? crp, bool refreshing, Failure? failure
});


$AttendanceOverviewCopyWith<$Res> get overview;$StudentHomeCopyWith<$Res>? get home;$StudentCrpCopyWith<$Res>? get crp;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$AttendanceReadyCopyWithImpl<$Res>
    implements $AttendanceReadyCopyWith<$Res> {
  _$AttendanceReadyCopyWithImpl(this._self, this._then);

  final AttendanceReady _self;
  final $Res Function(AttendanceReady) _then;

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? overview = null,Object? home = freezed,Object? crp = freezed,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(AttendanceReady(
overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as AttendanceOverview,home: freezed == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as StudentHome?,crp: freezed == crp ? _self.crp : crp // ignore: cast_nullable_to_non_nullable
as StudentCrp?,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceOverviewCopyWith<$Res> get overview {
  
  return $AttendanceOverviewCopyWith<$Res>(_self.overview, (value) {
    return _then(_self.copyWith(overview: value));
  });
}/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentHomeCopyWith<$Res>? get home {
    if (_self.home == null) {
    return null;
  }

  return $StudentHomeCopyWith<$Res>(_self.home!, (value) {
    return _then(_self.copyWith(home: value));
  });
}/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentCrpCopyWith<$Res>? get crp {
    if (_self.crp == null) {
    return null;
  }

  return $StudentCrpCopyWith<$Res>(_self.crp!, (value) {
    return _then(_self.copyWith(crp: value));
  });
}/// Create a copy of AttendanceState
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


class AttendanceFailed implements AttendanceState {
  const AttendanceFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceFailedCopyWith<AttendanceFailed> get copyWith => _$AttendanceFailedCopyWithImpl<AttendanceFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AttendanceState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AttendanceFailedCopyWith<$Res> implements $AttendanceStateCopyWith<$Res> {
  factory $AttendanceFailedCopyWith(AttendanceFailed value, $Res Function(AttendanceFailed) _then) = _$AttendanceFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AttendanceFailedCopyWithImpl<$Res>
    implements $AttendanceFailedCopyWith<$Res> {
  _$AttendanceFailedCopyWithImpl(this._self, this._then);

  final AttendanceFailed _self;
  final $Res Function(AttendanceFailed) _then;

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AttendanceFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AttendanceState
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


class AttendanceRestricted implements AttendanceState {
  const AttendanceRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceRestrictedCopyWith<AttendanceRestricted> get copyWith => _$AttendanceRestrictedCopyWithImpl<AttendanceRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'AttendanceState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $AttendanceRestrictedCopyWith<$Res> implements $AttendanceStateCopyWith<$Res> {
  factory $AttendanceRestrictedCopyWith(AttendanceRestricted value, $Res Function(AttendanceRestricted) _then) = _$AttendanceRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$AttendanceRestrictedCopyWithImpl<$Res>
    implements $AttendanceRestrictedCopyWith<$Res> {
  _$AttendanceRestrictedCopyWithImpl(this._self, this._then);

  final AttendanceRestricted _self;
  final $Res Function(AttendanceRestricted) _then;

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(AttendanceRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of AttendanceState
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
