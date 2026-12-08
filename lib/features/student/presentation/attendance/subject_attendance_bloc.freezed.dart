// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subject_attendance_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubjectAttendanceEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectAttendanceEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubjectAttendanceEvent()';
}


}

/// @nodoc
class $SubjectAttendanceEventCopyWith<$Res>  {
$SubjectAttendanceEventCopyWith(SubjectAttendanceEvent _, $Res Function(SubjectAttendanceEvent) __);
}


/// Adds pattern-matching-related methods to [SubjectAttendanceEvent].
extension SubjectAttendanceEventPatterns on SubjectAttendanceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SubjectAttendanceStarted value)?  started,TResult Function( SubjectAttendanceRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SubjectAttendanceStarted() when started != null:
return started(_that);case SubjectAttendanceRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SubjectAttendanceStarted value)  started,required TResult Function( SubjectAttendanceRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case SubjectAttendanceStarted():
return started(_that);case SubjectAttendanceRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SubjectAttendanceStarted value)?  started,TResult? Function( SubjectAttendanceRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case SubjectAttendanceStarted() when started != null:
return started(_that);case SubjectAttendanceRefreshed() when refreshed != null:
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
case SubjectAttendanceStarted() when started != null:
return started();case SubjectAttendanceRefreshed() when refreshed != null:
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
case SubjectAttendanceStarted():
return started();case SubjectAttendanceRefreshed():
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
case SubjectAttendanceStarted() when started != null:
return started();case SubjectAttendanceRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class SubjectAttendanceStarted implements SubjectAttendanceEvent {
  const SubjectAttendanceStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectAttendanceStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubjectAttendanceEvent.started()';
}


}




/// @nodoc


class SubjectAttendanceRefreshed implements SubjectAttendanceEvent {
  const SubjectAttendanceRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectAttendanceRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubjectAttendanceEvent.refreshed()';
}


}




/// @nodoc
mixin _$SubjectAttendanceState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectAttendanceState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubjectAttendanceState()';
}


}

/// @nodoc
class $SubjectAttendanceStateCopyWith<$Res>  {
$SubjectAttendanceStateCopyWith(SubjectAttendanceState _, $Res Function(SubjectAttendanceState) __);
}


/// Adds pattern-matching-related methods to [SubjectAttendanceState].
extension SubjectAttendanceStatePatterns on SubjectAttendanceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SubjectAttendanceLoading value)?  loading,TResult Function( SubjectAttendanceReady value)?  ready,TResult Function( SubjectAttendanceFailed value)?  failure,TResult Function( SubjectAttendanceRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SubjectAttendanceLoading() when loading != null:
return loading(_that);case SubjectAttendanceReady() when ready != null:
return ready(_that);case SubjectAttendanceFailed() when failure != null:
return failure(_that);case SubjectAttendanceRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SubjectAttendanceLoading value)  loading,required TResult Function( SubjectAttendanceReady value)  ready,required TResult Function( SubjectAttendanceFailed value)  failure,required TResult Function( SubjectAttendanceRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case SubjectAttendanceLoading():
return loading(_that);case SubjectAttendanceReady():
return ready(_that);case SubjectAttendanceFailed():
return failure(_that);case SubjectAttendanceRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SubjectAttendanceLoading value)?  loading,TResult? Function( SubjectAttendanceReady value)?  ready,TResult? Function( SubjectAttendanceFailed value)?  failure,TResult? Function( SubjectAttendanceRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case SubjectAttendanceLoading() when loading != null:
return loading(_that);case SubjectAttendanceReady() when ready != null:
return ready(_that);case SubjectAttendanceFailed() when failure != null:
return failure(_that);case SubjectAttendanceRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( SubjectHistory history,  AttendanceOverview? overview,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SubjectAttendanceLoading() when loading != null:
return loading();case SubjectAttendanceReady() when ready != null:
return ready(_that.history,_that.overview,_that.refreshing,_that.failure);case SubjectAttendanceFailed() when failure != null:
return failure(_that.failure);case SubjectAttendanceRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( SubjectHistory history,  AttendanceOverview? overview,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case SubjectAttendanceLoading():
return loading();case SubjectAttendanceReady():
return ready(_that.history,_that.overview,_that.refreshing,_that.failure);case SubjectAttendanceFailed():
return failure(_that.failure);case SubjectAttendanceRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( SubjectHistory history,  AttendanceOverview? overview,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case SubjectAttendanceLoading() when loading != null:
return loading();case SubjectAttendanceReady() when ready != null:
return ready(_that.history,_that.overview,_that.refreshing,_that.failure);case SubjectAttendanceFailed() when failure != null:
return failure(_that.failure);case SubjectAttendanceRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class SubjectAttendanceLoading implements SubjectAttendanceState {
  const SubjectAttendanceLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectAttendanceLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubjectAttendanceState.loading()';
}


}




/// @nodoc


class SubjectAttendanceReady implements SubjectAttendanceState {
  const SubjectAttendanceReady({required this.history, this.overview, this.refreshing = false, this.failure});
  

 final  SubjectHistory history;
 final  AttendanceOverview? overview;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of SubjectAttendanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectAttendanceReadyCopyWith<SubjectAttendanceReady> get copyWith => _$SubjectAttendanceReadyCopyWithImpl<SubjectAttendanceReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectAttendanceReady&&(identical(other.history, history) || other.history == history)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,history,overview,refreshing,failure);
}

@override
String toString() {
    return 'SubjectAttendanceState.ready(history: $history, overview: $overview, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SubjectAttendanceReadyCopyWith<$Res> implements $SubjectAttendanceStateCopyWith<$Res> {
  factory $SubjectAttendanceReadyCopyWith(SubjectAttendanceReady value, $Res Function(SubjectAttendanceReady) _then) = _$SubjectAttendanceReadyCopyWithImpl;
@useResult
$Res call({
 SubjectHistory history, AttendanceOverview? overview, bool refreshing, Failure? failure
});


$SubjectHistoryCopyWith<$Res> get history;$AttendanceOverviewCopyWith<$Res>? get overview;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$SubjectAttendanceReadyCopyWithImpl<$Res>
    implements $SubjectAttendanceReadyCopyWith<$Res> {
  _$SubjectAttendanceReadyCopyWithImpl(this._self, this._then);

  final SubjectAttendanceReady _self;
  final $Res Function(SubjectAttendanceReady) _then;

/// Create a copy of SubjectAttendanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? history = null,Object? overview = freezed,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(SubjectAttendanceReady(
history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as SubjectHistory,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as AttendanceOverview?,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of SubjectAttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubjectHistoryCopyWith<$Res> get history {
  
  return $SubjectHistoryCopyWith<$Res>(_self.history, (value) {
    return _then(_self.copyWith(history: value));
  });
}/// Create a copy of SubjectAttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceOverviewCopyWith<$Res>? get overview {
    if (_self.overview == null) {
    return null;
  }

  return $AttendanceOverviewCopyWith<$Res>(_self.overview!, (value) {
    return _then(_self.copyWith(overview: value));
  });
}/// Create a copy of SubjectAttendanceState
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


class SubjectAttendanceFailed implements SubjectAttendanceState {
  const SubjectAttendanceFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of SubjectAttendanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectAttendanceFailedCopyWith<SubjectAttendanceFailed> get copyWith => _$SubjectAttendanceFailedCopyWithImpl<SubjectAttendanceFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectAttendanceFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'SubjectAttendanceState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SubjectAttendanceFailedCopyWith<$Res> implements $SubjectAttendanceStateCopyWith<$Res> {
  factory $SubjectAttendanceFailedCopyWith(SubjectAttendanceFailed value, $Res Function(SubjectAttendanceFailed) _then) = _$SubjectAttendanceFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$SubjectAttendanceFailedCopyWithImpl<$Res>
    implements $SubjectAttendanceFailedCopyWith<$Res> {
  _$SubjectAttendanceFailedCopyWithImpl(this._self, this._then);

  final SubjectAttendanceFailed _self;
  final $Res Function(SubjectAttendanceFailed) _then;

/// Create a copy of SubjectAttendanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(SubjectAttendanceFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of SubjectAttendanceState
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


class SubjectAttendanceRestricted implements SubjectAttendanceState {
  const SubjectAttendanceRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of SubjectAttendanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectAttendanceRestrictedCopyWith<SubjectAttendanceRestricted> get copyWith => _$SubjectAttendanceRestrictedCopyWithImpl<SubjectAttendanceRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectAttendanceRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'SubjectAttendanceState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $SubjectAttendanceRestrictedCopyWith<$Res> implements $SubjectAttendanceStateCopyWith<$Res> {
  factory $SubjectAttendanceRestrictedCopyWith(SubjectAttendanceRestricted value, $Res Function(SubjectAttendanceRestricted) _then) = _$SubjectAttendanceRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$SubjectAttendanceRestrictedCopyWithImpl<$Res>
    implements $SubjectAttendanceRestrictedCopyWith<$Res> {
  _$SubjectAttendanceRestrictedCopyWithImpl(this._self, this._then);

  final SubjectAttendanceRestricted _self;
  final $Res Function(SubjectAttendanceRestricted) _then;

/// Create a copy of SubjectAttendanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(SubjectAttendanceRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of SubjectAttendanceState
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
