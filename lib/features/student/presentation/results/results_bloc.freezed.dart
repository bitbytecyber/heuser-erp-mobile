// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'results_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResultsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ResultsEvent()';
}


}

/// @nodoc
class $ResultsEventCopyWith<$Res>  {
$ResultsEventCopyWith(ResultsEvent _, $Res Function(ResultsEvent) __);
}


/// Adds pattern-matching-related methods to [ResultsEvent].
extension ResultsEventPatterns on ResultsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ResultsStarted value)?  started,TResult Function( ResultsRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ResultsStarted() when started != null:
return started(_that);case ResultsRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ResultsStarted value)  started,required TResult Function( ResultsRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case ResultsStarted():
return started(_that);case ResultsRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ResultsStarted value)?  started,TResult? Function( ResultsRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case ResultsStarted() when started != null:
return started(_that);case ResultsRefreshed() when refreshed != null:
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
case ResultsStarted() when started != null:
return started();case ResultsRefreshed() when refreshed != null:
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
case ResultsStarted():
return started();case ResultsRefreshed():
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
case ResultsStarted() when started != null:
return started();case ResultsRefreshed() when refreshed != null:
return refreshed(_that.force);case _:
  return null;

}
}

}

/// @nodoc


class ResultsStarted implements ResultsEvent {
  const ResultsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ResultsEvent.started()';
}


}




/// @nodoc


class ResultsRefreshed implements ResultsEvent {
  const ResultsRefreshed({this.force = false});
  

@JsonKey() final  bool force;

/// Create a copy of ResultsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResultsRefreshedCopyWith<ResultsRefreshed> get copyWith => _$ResultsRefreshedCopyWithImpl<ResultsRefreshed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultsRefreshed&&(identical(other.force, force) || other.force == force));
}


@override
int get hashCode {
    return Object.hash(runtimeType,force);
}

@override
String toString() {
    return 'ResultsEvent.refreshed(force: $force)';
}


}

/// @nodoc
abstract mixin class $ResultsRefreshedCopyWith<$Res> implements $ResultsEventCopyWith<$Res> {
  factory $ResultsRefreshedCopyWith(ResultsRefreshed value, $Res Function(ResultsRefreshed) _then) = _$ResultsRefreshedCopyWithImpl;
@useResult
$Res call({
 bool force
});




}
/// @nodoc
class _$ResultsRefreshedCopyWithImpl<$Res>
    implements $ResultsRefreshedCopyWith<$Res> {
  _$ResultsRefreshedCopyWithImpl(this._self, this._then);

  final ResultsRefreshed _self;
  final $Res Function(ResultsRefreshed) _then;

/// Create a copy of ResultsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? force = null,}) {
  return _then(ResultsRefreshed(
force: null == force ? _self.force : force // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ResultsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ResultsState()';
}


}

/// @nodoc
class $ResultsStateCopyWith<$Res>  {
$ResultsStateCopyWith(ResultsState _, $Res Function(ResultsState) __);
}


/// Adds pattern-matching-related methods to [ResultsState].
extension ResultsStatePatterns on ResultsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ResultsLoading value)?  loading,TResult Function( ResultsReady value)?  ready,TResult Function( ResultsFailed value)?  failure,TResult Function( ResultsRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ResultsLoading() when loading != null:
return loading(_that);case ResultsReady() when ready != null:
return ready(_that);case ResultsFailed() when failure != null:
return failure(_that);case ResultsRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ResultsLoading value)  loading,required TResult Function( ResultsReady value)  ready,required TResult Function( ResultsFailed value)  failure,required TResult Function( ResultsRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case ResultsLoading():
return loading(_that);case ResultsReady():
return ready(_that);case ResultsFailed():
return failure(_that);case ResultsRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ResultsLoading value)?  loading,TResult? Function( ResultsReady value)?  ready,TResult? Function( ResultsFailed value)?  failure,TResult? Function( ResultsRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case ResultsLoading() when loading != null:
return loading(_that);case ResultsReady() when ready != null:
return ready(_that);case ResultsFailed() when failure != null:
return failure(_that);case ResultsRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( StudentRecords records,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ResultsLoading() when loading != null:
return loading();case ResultsReady() when ready != null:
return ready(_that.records,_that.refreshing,_that.failure);case ResultsFailed() when failure != null:
return failure(_that.failure);case ResultsRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( StudentRecords records,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case ResultsLoading():
return loading();case ResultsReady():
return ready(_that.records,_that.refreshing,_that.failure);case ResultsFailed():
return failure(_that.failure);case ResultsRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( StudentRecords records,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case ResultsLoading() when loading != null:
return loading();case ResultsReady() when ready != null:
return ready(_that.records,_that.refreshing,_that.failure);case ResultsFailed() when failure != null:
return failure(_that.failure);case ResultsRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class ResultsLoading implements ResultsState {
  const ResultsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ResultsState.loading()';
}


}




/// @nodoc


class ResultsReady implements ResultsState {
  const ResultsReady({required this.records, this.refreshing = false, this.failure});
  

 final  StudentRecords records;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of ResultsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResultsReadyCopyWith<ResultsReady> get copyWith => _$ResultsReadyCopyWithImpl<ResultsReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultsReady&&(identical(other.records, records) || other.records == records)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,records,refreshing,failure);
}

@override
String toString() {
    return 'ResultsState.ready(records: $records, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ResultsReadyCopyWith<$Res> implements $ResultsStateCopyWith<$Res> {
  factory $ResultsReadyCopyWith(ResultsReady value, $Res Function(ResultsReady) _then) = _$ResultsReadyCopyWithImpl;
@useResult
$Res call({
 StudentRecords records, bool refreshing, Failure? failure
});


$StudentRecordsCopyWith<$Res> get records;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$ResultsReadyCopyWithImpl<$Res>
    implements $ResultsReadyCopyWith<$Res> {
  _$ResultsReadyCopyWithImpl(this._self, this._then);

  final ResultsReady _self;
  final $Res Function(ResultsReady) _then;

/// Create a copy of ResultsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? records = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(ResultsReady(
records: null == records ? _self.records : records // ignore: cast_nullable_to_non_nullable
as StudentRecords,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of ResultsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentRecordsCopyWith<$Res> get records {
  
  return $StudentRecordsCopyWith<$Res>(_self.records, (value) {
    return _then(_self.copyWith(records: value));
  });
}/// Create a copy of ResultsState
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


class ResultsFailed implements ResultsState {
  const ResultsFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of ResultsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResultsFailedCopyWith<ResultsFailed> get copyWith => _$ResultsFailedCopyWithImpl<ResultsFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultsFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ResultsState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ResultsFailedCopyWith<$Res> implements $ResultsStateCopyWith<$Res> {
  factory $ResultsFailedCopyWith(ResultsFailed value, $Res Function(ResultsFailed) _then) = _$ResultsFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ResultsFailedCopyWithImpl<$Res>
    implements $ResultsFailedCopyWith<$Res> {
  _$ResultsFailedCopyWithImpl(this._self, this._then);

  final ResultsFailed _self;
  final $Res Function(ResultsFailed) _then;

/// Create a copy of ResultsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ResultsFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ResultsState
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


class ResultsRestricted implements ResultsState {
  const ResultsRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of ResultsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResultsRestrictedCopyWith<ResultsRestricted> get copyWith => _$ResultsRestrictedCopyWithImpl<ResultsRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultsRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'ResultsState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $ResultsRestrictedCopyWith<$Res> implements $ResultsStateCopyWith<$Res> {
  factory $ResultsRestrictedCopyWith(ResultsRestricted value, $Res Function(ResultsRestricted) _then) = _$ResultsRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$ResultsRestrictedCopyWithImpl<$Res>
    implements $ResultsRestrictedCopyWith<$Res> {
  _$ResultsRestrictedCopyWithImpl(this._self, this._then);

  final ResultsRestricted _self;
  final $Res Function(ResultsRestricted) _then;

/// Create a copy of ResultsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(ResultsRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of ResultsState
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
