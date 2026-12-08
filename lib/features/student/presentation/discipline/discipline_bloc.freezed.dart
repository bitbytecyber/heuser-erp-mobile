// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discipline_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DisciplineEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DisciplineEvent()';
}


}

/// @nodoc
class $DisciplineEventCopyWith<$Res>  {
$DisciplineEventCopyWith(DisciplineEvent _, $Res Function(DisciplineEvent) __);
}


/// Adds pattern-matching-related methods to [DisciplineEvent].
extension DisciplineEventPatterns on DisciplineEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DisciplineStarted value)?  started,TResult Function( DisciplineRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DisciplineStarted() when started != null:
return started(_that);case DisciplineRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DisciplineStarted value)  started,required TResult Function( DisciplineRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case DisciplineStarted():
return started(_that);case DisciplineRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DisciplineStarted value)?  started,TResult? Function( DisciplineRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case DisciplineStarted() when started != null:
return started(_that);case DisciplineRefreshed() when refreshed != null:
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
case DisciplineStarted() when started != null:
return started();case DisciplineRefreshed() when refreshed != null:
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
case DisciplineStarted():
return started();case DisciplineRefreshed():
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
case DisciplineStarted() when started != null:
return started();case DisciplineRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class DisciplineStarted implements DisciplineEvent {
  const DisciplineStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DisciplineEvent.started()';
}


}




/// @nodoc


class DisciplineRefreshed implements DisciplineEvent {
  const DisciplineRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DisciplineEvent.refreshed()';
}


}




/// @nodoc
mixin _$DisciplineState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DisciplineState()';
}


}

/// @nodoc
class $DisciplineStateCopyWith<$Res>  {
$DisciplineStateCopyWith(DisciplineState _, $Res Function(DisciplineState) __);
}


/// Adds pattern-matching-related methods to [DisciplineState].
extension DisciplineStatePatterns on DisciplineState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DisciplineLoading value)?  loading,TResult Function( DisciplineReady value)?  ready,TResult Function( DisciplineFailed value)?  failure,TResult Function( DisciplineRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DisciplineLoading() when loading != null:
return loading(_that);case DisciplineReady() when ready != null:
return ready(_that);case DisciplineFailed() when failure != null:
return failure(_that);case DisciplineRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DisciplineLoading value)  loading,required TResult Function( DisciplineReady value)  ready,required TResult Function( DisciplineFailed value)  failure,required TResult Function( DisciplineRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case DisciplineLoading():
return loading(_that);case DisciplineReady():
return ready(_that);case DisciplineFailed():
return failure(_that);case DisciplineRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DisciplineLoading value)?  loading,TResult? Function( DisciplineReady value)?  ready,TResult? Function( DisciplineFailed value)?  failure,TResult? Function( DisciplineRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case DisciplineLoading() when loading != null:
return loading(_that);case DisciplineReady() when ready != null:
return ready(_that);case DisciplineFailed() when failure != null:
return failure(_that);case DisciplineRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( StudentDiscipline discipline,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DisciplineLoading() when loading != null:
return loading();case DisciplineReady() when ready != null:
return ready(_that.discipline,_that.refreshing,_that.failure);case DisciplineFailed() when failure != null:
return failure(_that.failure);case DisciplineRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( StudentDiscipline discipline,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case DisciplineLoading():
return loading();case DisciplineReady():
return ready(_that.discipline,_that.refreshing,_that.failure);case DisciplineFailed():
return failure(_that.failure);case DisciplineRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( StudentDiscipline discipline,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case DisciplineLoading() when loading != null:
return loading();case DisciplineReady() when ready != null:
return ready(_that.discipline,_that.refreshing,_that.failure);case DisciplineFailed() when failure != null:
return failure(_that.failure);case DisciplineRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class DisciplineLoading implements DisciplineState {
  const DisciplineLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DisciplineState.loading()';
}


}




/// @nodoc


class DisciplineReady implements DisciplineState {
  const DisciplineReady({required this.discipline, this.refreshing = false, this.failure});
  

 final  StudentDiscipline discipline;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of DisciplineState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineReadyCopyWith<DisciplineReady> get copyWith => _$DisciplineReadyCopyWithImpl<DisciplineReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineReady&&(identical(other.discipline, discipline) || other.discipline == discipline)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,discipline,refreshing,failure);
}

@override
String toString() {
    return 'DisciplineState.ready(discipline: $discipline, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $DisciplineReadyCopyWith<$Res> implements $DisciplineStateCopyWith<$Res> {
  factory $DisciplineReadyCopyWith(DisciplineReady value, $Res Function(DisciplineReady) _then) = _$DisciplineReadyCopyWithImpl;
@useResult
$Res call({
 StudentDiscipline discipline, bool refreshing, Failure? failure
});


$StudentDisciplineCopyWith<$Res> get discipline;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$DisciplineReadyCopyWithImpl<$Res>
    implements $DisciplineReadyCopyWith<$Res> {
  _$DisciplineReadyCopyWithImpl(this._self, this._then);

  final DisciplineReady _self;
  final $Res Function(DisciplineReady) _then;

/// Create a copy of DisciplineState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? discipline = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(DisciplineReady(
discipline: null == discipline ? _self.discipline : discipline // ignore: cast_nullable_to_non_nullable
as StudentDiscipline,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of DisciplineState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentDisciplineCopyWith<$Res> get discipline {
  
  return $StudentDisciplineCopyWith<$Res>(_self.discipline, (value) {
    return _then(_self.copyWith(discipline: value));
  });
}/// Create a copy of DisciplineState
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


class DisciplineFailed implements DisciplineState {
  const DisciplineFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of DisciplineState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineFailedCopyWith<DisciplineFailed> get copyWith => _$DisciplineFailedCopyWithImpl<DisciplineFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'DisciplineState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $DisciplineFailedCopyWith<$Res> implements $DisciplineStateCopyWith<$Res> {
  factory $DisciplineFailedCopyWith(DisciplineFailed value, $Res Function(DisciplineFailed) _then) = _$DisciplineFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$DisciplineFailedCopyWithImpl<$Res>
    implements $DisciplineFailedCopyWith<$Res> {
  _$DisciplineFailedCopyWithImpl(this._self, this._then);

  final DisciplineFailed _self;
  final $Res Function(DisciplineFailed) _then;

/// Create a copy of DisciplineState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(DisciplineFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of DisciplineState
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


class DisciplineRestricted implements DisciplineState {
  const DisciplineRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of DisciplineState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineRestrictedCopyWith<DisciplineRestricted> get copyWith => _$DisciplineRestrictedCopyWithImpl<DisciplineRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'DisciplineState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $DisciplineRestrictedCopyWith<$Res> implements $DisciplineStateCopyWith<$Res> {
  factory $DisciplineRestrictedCopyWith(DisciplineRestricted value, $Res Function(DisciplineRestricted) _then) = _$DisciplineRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$DisciplineRestrictedCopyWithImpl<$Res>
    implements $DisciplineRestrictedCopyWith<$Res> {
  _$DisciplineRestrictedCopyWithImpl(this._self, this._then);

  final DisciplineRestricted _self;
  final $Res Function(DisciplineRestricted) _then;

/// Create a copy of DisciplineState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(DisciplineRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of DisciplineState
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
