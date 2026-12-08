// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guided_study_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GuidedStudyEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStudyEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GuidedStudyEvent()';
}


}

/// @nodoc
class $GuidedStudyEventCopyWith<$Res>  {
$GuidedStudyEventCopyWith(GuidedStudyEvent _, $Res Function(GuidedStudyEvent) __);
}


/// Adds pattern-matching-related methods to [GuidedStudyEvent].
extension GuidedStudyEventPatterns on GuidedStudyEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GuidedStudyStarted value)?  started,TResult Function( GuidedStudyRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GuidedStudyStarted() when started != null:
return started(_that);case GuidedStudyRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GuidedStudyStarted value)  started,required TResult Function( GuidedStudyRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case GuidedStudyStarted():
return started(_that);case GuidedStudyRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GuidedStudyStarted value)?  started,TResult? Function( GuidedStudyRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case GuidedStudyStarted() when started != null:
return started(_that);case GuidedStudyRefreshed() when refreshed != null:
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
case GuidedStudyStarted() when started != null:
return started();case GuidedStudyRefreshed() when refreshed != null:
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
case GuidedStudyStarted():
return started();case GuidedStudyRefreshed():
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
case GuidedStudyStarted() when started != null:
return started();case GuidedStudyRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class GuidedStudyStarted implements GuidedStudyEvent {
  const GuidedStudyStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStudyStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GuidedStudyEvent.started()';
}


}




/// @nodoc


class GuidedStudyRefreshed implements GuidedStudyEvent {
  const GuidedStudyRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStudyRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GuidedStudyEvent.refreshed()';
}


}




/// @nodoc
mixin _$GuidedStudyState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStudyState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GuidedStudyState()';
}


}

/// @nodoc
class $GuidedStudyStateCopyWith<$Res>  {
$GuidedStudyStateCopyWith(GuidedStudyState _, $Res Function(GuidedStudyState) __);
}


/// Adds pattern-matching-related methods to [GuidedStudyState].
extension GuidedStudyStatePatterns on GuidedStudyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GuidedStudyLoading value)?  loading,TResult Function( GuidedStudyReady value)?  ready,TResult Function( GuidedStudyFailed value)?  failure,TResult Function( GuidedStudyRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GuidedStudyLoading() when loading != null:
return loading(_that);case GuidedStudyReady() when ready != null:
return ready(_that);case GuidedStudyFailed() when failure != null:
return failure(_that);case GuidedStudyRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GuidedStudyLoading value)  loading,required TResult Function( GuidedStudyReady value)  ready,required TResult Function( GuidedStudyFailed value)  failure,required TResult Function( GuidedStudyRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case GuidedStudyLoading():
return loading(_that);case GuidedStudyReady():
return ready(_that);case GuidedStudyFailed():
return failure(_that);case GuidedStudyRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GuidedStudyLoading value)?  loading,TResult? Function( GuidedStudyReady value)?  ready,TResult? Function( GuidedStudyFailed value)?  failure,TResult? Function( GuidedStudyRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case GuidedStudyLoading() when loading != null:
return loading(_that);case GuidedStudyReady() when ready != null:
return ready(_that);case GuidedStudyFailed() when failure != null:
return failure(_that);case GuidedStudyRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( GuidedStudy study,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GuidedStudyLoading() when loading != null:
return loading();case GuidedStudyReady() when ready != null:
return ready(_that.study,_that.refreshing,_that.failure);case GuidedStudyFailed() when failure != null:
return failure(_that.failure);case GuidedStudyRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( GuidedStudy study,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case GuidedStudyLoading():
return loading();case GuidedStudyReady():
return ready(_that.study,_that.refreshing,_that.failure);case GuidedStudyFailed():
return failure(_that.failure);case GuidedStudyRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( GuidedStudy study,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case GuidedStudyLoading() when loading != null:
return loading();case GuidedStudyReady() when ready != null:
return ready(_that.study,_that.refreshing,_that.failure);case GuidedStudyFailed() when failure != null:
return failure(_that.failure);case GuidedStudyRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class GuidedStudyLoading implements GuidedStudyState {
  const GuidedStudyLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStudyLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GuidedStudyState.loading()';
}


}




/// @nodoc


class GuidedStudyReady implements GuidedStudyState {
  const GuidedStudyReady({required this.study, this.refreshing = false, this.failure});
  

 final  GuidedStudy study;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of GuidedStudyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidedStudyReadyCopyWith<GuidedStudyReady> get copyWith => _$GuidedStudyReadyCopyWithImpl<GuidedStudyReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStudyReady&&(identical(other.study, study) || other.study == study)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,study,refreshing,failure);
}

@override
String toString() {
    return 'GuidedStudyState.ready(study: $study, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $GuidedStudyReadyCopyWith<$Res> implements $GuidedStudyStateCopyWith<$Res> {
  factory $GuidedStudyReadyCopyWith(GuidedStudyReady value, $Res Function(GuidedStudyReady) _then) = _$GuidedStudyReadyCopyWithImpl;
@useResult
$Res call({
 GuidedStudy study, bool refreshing, Failure? failure
});


$GuidedStudyCopyWith<$Res> get study;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$GuidedStudyReadyCopyWithImpl<$Res>
    implements $GuidedStudyReadyCopyWith<$Res> {
  _$GuidedStudyReadyCopyWithImpl(this._self, this._then);

  final GuidedStudyReady _self;
  final $Res Function(GuidedStudyReady) _then;

/// Create a copy of GuidedStudyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? study = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(GuidedStudyReady(
study: null == study ? _self.study : study // ignore: cast_nullable_to_non_nullable
as GuidedStudy,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of GuidedStudyState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GuidedStudyCopyWith<$Res> get study {
  
  return $GuidedStudyCopyWith<$Res>(_self.study, (value) {
    return _then(_self.copyWith(study: value));
  });
}/// Create a copy of GuidedStudyState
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


class GuidedStudyFailed implements GuidedStudyState {
  const GuidedStudyFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of GuidedStudyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidedStudyFailedCopyWith<GuidedStudyFailed> get copyWith => _$GuidedStudyFailedCopyWithImpl<GuidedStudyFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStudyFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'GuidedStudyState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $GuidedStudyFailedCopyWith<$Res> implements $GuidedStudyStateCopyWith<$Res> {
  factory $GuidedStudyFailedCopyWith(GuidedStudyFailed value, $Res Function(GuidedStudyFailed) _then) = _$GuidedStudyFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$GuidedStudyFailedCopyWithImpl<$Res>
    implements $GuidedStudyFailedCopyWith<$Res> {
  _$GuidedStudyFailedCopyWithImpl(this._self, this._then);

  final GuidedStudyFailed _self;
  final $Res Function(GuidedStudyFailed) _then;

/// Create a copy of GuidedStudyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(GuidedStudyFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of GuidedStudyState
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


class GuidedStudyRestricted implements GuidedStudyState {
  const GuidedStudyRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of GuidedStudyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidedStudyRestrictedCopyWith<GuidedStudyRestricted> get copyWith => _$GuidedStudyRestrictedCopyWithImpl<GuidedStudyRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStudyRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'GuidedStudyState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $GuidedStudyRestrictedCopyWith<$Res> implements $GuidedStudyStateCopyWith<$Res> {
  factory $GuidedStudyRestrictedCopyWith(GuidedStudyRestricted value, $Res Function(GuidedStudyRestricted) _then) = _$GuidedStudyRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$GuidedStudyRestrictedCopyWithImpl<$Res>
    implements $GuidedStudyRestrictedCopyWith<$Res> {
  _$GuidedStudyRestrictedCopyWithImpl(this._self, this._then);

  final GuidedStudyRestricted _self;
  final $Res Function(GuidedStudyRestricted) _then;

/// Create a copy of GuidedStudyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(GuidedStudyRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of GuidedStudyState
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
