// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timetable_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimetableEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TimetableEvent()';
}


}

/// @nodoc
class $TimetableEventCopyWith<$Res>  {
$TimetableEventCopyWith(TimetableEvent _, $Res Function(TimetableEvent) __);
}


/// Adds pattern-matching-related methods to [TimetableEvent].
extension TimetableEventPatterns on TimetableEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TimetableStarted value)?  started,TResult Function( TimetableWeekShifted value)?  weekShifted,TResult Function( TimetableDaySelected value)?  daySelected,TResult Function( TimetableRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TimetableStarted() when started != null:
return started(_that);case TimetableWeekShifted() when weekShifted != null:
return weekShifted(_that);case TimetableDaySelected() when daySelected != null:
return daySelected(_that);case TimetableRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TimetableStarted value)  started,required TResult Function( TimetableWeekShifted value)  weekShifted,required TResult Function( TimetableDaySelected value)  daySelected,required TResult Function( TimetableRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case TimetableStarted():
return started(_that);case TimetableWeekShifted():
return weekShifted(_that);case TimetableDaySelected():
return daySelected(_that);case TimetableRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TimetableStarted value)?  started,TResult? Function( TimetableWeekShifted value)?  weekShifted,TResult? Function( TimetableDaySelected value)?  daySelected,TResult? Function( TimetableRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case TimetableStarted() when started != null:
return started(_that);case TimetableWeekShifted() when weekShifted != null:
return weekShifted(_that);case TimetableDaySelected() when daySelected != null:
return daySelected(_that);case TimetableRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( int weeks)?  weekShifted,TResult Function( DateTime day)?  daySelected,TResult Function( bool force)?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TimetableStarted() when started != null:
return started();case TimetableWeekShifted() when weekShifted != null:
return weekShifted(_that.weeks);case TimetableDaySelected() when daySelected != null:
return daySelected(_that.day);case TimetableRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( int weeks)  weekShifted,required TResult Function( DateTime day)  daySelected,required TResult Function( bool force)  refreshed,}) {final _that = this;
switch (_that) {
case TimetableStarted():
return started();case TimetableWeekShifted():
return weekShifted(_that.weeks);case TimetableDaySelected():
return daySelected(_that.day);case TimetableRefreshed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( int weeks)?  weekShifted,TResult? Function( DateTime day)?  daySelected,TResult? Function( bool force)?  refreshed,}) {final _that = this;
switch (_that) {
case TimetableStarted() when started != null:
return started();case TimetableWeekShifted() when weekShifted != null:
return weekShifted(_that.weeks);case TimetableDaySelected() when daySelected != null:
return daySelected(_that.day);case TimetableRefreshed() when refreshed != null:
return refreshed(_that.force);case _:
  return null;

}
}

}

/// @nodoc


class TimetableStarted implements TimetableEvent {
  const TimetableStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TimetableEvent.started()';
}


}




/// @nodoc


class TimetableWeekShifted implements TimetableEvent {
  const TimetableWeekShifted(this.weeks);
  

 final  int weeks;

/// Create a copy of TimetableEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableWeekShiftedCopyWith<TimetableWeekShifted> get copyWith => _$TimetableWeekShiftedCopyWithImpl<TimetableWeekShifted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableWeekShifted&&(identical(other.weeks, weeks) || other.weeks == weeks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,weeks);
}

@override
String toString() {
    return 'TimetableEvent.weekShifted(weeks: $weeks)';
}


}

/// @nodoc
abstract mixin class $TimetableWeekShiftedCopyWith<$Res> implements $TimetableEventCopyWith<$Res> {
  factory $TimetableWeekShiftedCopyWith(TimetableWeekShifted value, $Res Function(TimetableWeekShifted) _then) = _$TimetableWeekShiftedCopyWithImpl;
@useResult
$Res call({
 int weeks
});




}
/// @nodoc
class _$TimetableWeekShiftedCopyWithImpl<$Res>
    implements $TimetableWeekShiftedCopyWith<$Res> {
  _$TimetableWeekShiftedCopyWithImpl(this._self, this._then);

  final TimetableWeekShifted _self;
  final $Res Function(TimetableWeekShifted) _then;

/// Create a copy of TimetableEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? weeks = null,}) {
  return _then(TimetableWeekShifted(
null == weeks ? _self.weeks : weeks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class TimetableDaySelected implements TimetableEvent {
  const TimetableDaySelected(this.day);
  

 final  DateTime day;

/// Create a copy of TimetableEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableDaySelectedCopyWith<TimetableDaySelected> get copyWith => _$TimetableDaySelectedCopyWithImpl<TimetableDaySelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableDaySelected&&(identical(other.day, day) || other.day == day));
}


@override
int get hashCode {
    return Object.hash(runtimeType,day);
}

@override
String toString() {
    return 'TimetableEvent.daySelected(day: $day)';
}


}

/// @nodoc
abstract mixin class $TimetableDaySelectedCopyWith<$Res> implements $TimetableEventCopyWith<$Res> {
  factory $TimetableDaySelectedCopyWith(TimetableDaySelected value, $Res Function(TimetableDaySelected) _then) = _$TimetableDaySelectedCopyWithImpl;
@useResult
$Res call({
 DateTime day
});




}
/// @nodoc
class _$TimetableDaySelectedCopyWithImpl<$Res>
    implements $TimetableDaySelectedCopyWith<$Res> {
  _$TimetableDaySelectedCopyWithImpl(this._self, this._then);

  final TimetableDaySelected _self;
  final $Res Function(TimetableDaySelected) _then;

/// Create a copy of TimetableEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? day = null,}) {
  return _then(TimetableDaySelected(
null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class TimetableRefreshed implements TimetableEvent {
  const TimetableRefreshed({this.force = false});
  

@JsonKey() final  bool force;

/// Create a copy of TimetableEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableRefreshedCopyWith<TimetableRefreshed> get copyWith => _$TimetableRefreshedCopyWithImpl<TimetableRefreshed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableRefreshed&&(identical(other.force, force) || other.force == force));
}


@override
int get hashCode {
    return Object.hash(runtimeType,force);
}

@override
String toString() {
    return 'TimetableEvent.refreshed(force: $force)';
}


}

/// @nodoc
abstract mixin class $TimetableRefreshedCopyWith<$Res> implements $TimetableEventCopyWith<$Res> {
  factory $TimetableRefreshedCopyWith(TimetableRefreshed value, $Res Function(TimetableRefreshed) _then) = _$TimetableRefreshedCopyWithImpl;
@useResult
$Res call({
 bool force
});




}
/// @nodoc
class _$TimetableRefreshedCopyWithImpl<$Res>
    implements $TimetableRefreshedCopyWith<$Res> {
  _$TimetableRefreshedCopyWithImpl(this._self, this._then);

  final TimetableRefreshed _self;
  final $Res Function(TimetableRefreshed) _then;

/// Create a copy of TimetableEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? force = null,}) {
  return _then(TimetableRefreshed(
force: null == force ? _self.force : force // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$TimetableState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TimetableState()';
}


}

/// @nodoc
class $TimetableStateCopyWith<$Res>  {
$TimetableStateCopyWith(TimetableState _, $Res Function(TimetableState) __);
}


/// Adds pattern-matching-related methods to [TimetableState].
extension TimetableStatePatterns on TimetableState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TimetableLoading value)?  loading,TResult Function( TimetableReady value)?  ready,TResult Function( TimetableFailed value)?  failed,TResult Function( TimetableRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TimetableLoading() when loading != null:
return loading(_that);case TimetableReady() when ready != null:
return ready(_that);case TimetableFailed() when failed != null:
return failed(_that);case TimetableRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TimetableLoading value)  loading,required TResult Function( TimetableReady value)  ready,required TResult Function( TimetableFailed value)  failed,required TResult Function( TimetableRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case TimetableLoading():
return loading(_that);case TimetableReady():
return ready(_that);case TimetableFailed():
return failed(_that);case TimetableRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TimetableLoading value)?  loading,TResult? Function( TimetableReady value)?  ready,TResult? Function( TimetableFailed value)?  failed,TResult? Function( TimetableRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case TimetableLoading() when loading != null:
return loading(_that);case TimetableReady() when ready != null:
return ready(_that);case TimetableFailed() when failed != null:
return failed(_that);case TimetableRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DateTime monday,  DateTime day)?  loading,TResult Function( TimetableWeek week,  DateTime monday,  DateTime day,  bool refreshing,  Failure? failure)?  ready,TResult Function( DateTime monday,  DateTime day,  Failure failure)?  failed,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TimetableLoading() when loading != null:
return loading(_that.monday,_that.day);case TimetableReady() when ready != null:
return ready(_that.week,_that.monday,_that.day,_that.refreshing,_that.failure);case TimetableFailed() when failed != null:
return failed(_that.monday,_that.day,_that.failure);case TimetableRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DateTime monday,  DateTime day)  loading,required TResult Function( TimetableWeek week,  DateTime monday,  DateTime day,  bool refreshing,  Failure? failure)  ready,required TResult Function( DateTime monday,  DateTime day,  Failure failure)  failed,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case TimetableLoading():
return loading(_that.monday,_that.day);case TimetableReady():
return ready(_that.week,_that.monday,_that.day,_that.refreshing,_that.failure);case TimetableFailed():
return failed(_that.monday,_that.day,_that.failure);case TimetableRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DateTime monday,  DateTime day)?  loading,TResult? Function( TimetableWeek week,  DateTime monday,  DateTime day,  bool refreshing,  Failure? failure)?  ready,TResult? Function( DateTime monday,  DateTime day,  Failure failure)?  failed,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case TimetableLoading() when loading != null:
return loading(_that.monday,_that.day);case TimetableReady() when ready != null:
return ready(_that.week,_that.monday,_that.day,_that.refreshing,_that.failure);case TimetableFailed() when failed != null:
return failed(_that.monday,_that.day,_that.failure);case TimetableRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class TimetableLoading extends TimetableState {
  const TimetableLoading({required this.monday, required this.day}): super._();
  

 final  DateTime monday;
 final  DateTime day;

/// Create a copy of TimetableState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableLoadingCopyWith<TimetableLoading> get copyWith => _$TimetableLoadingCopyWithImpl<TimetableLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableLoading&&(identical(other.monday, monday) || other.monday == monday)&&(identical(other.day, day) || other.day == day));
}


@override
int get hashCode {
    return Object.hash(runtimeType,monday,day);
}

@override
String toString() {
    return 'TimetableState.loading(monday: $monday, day: $day)';
}


}

/// @nodoc
abstract mixin class $TimetableLoadingCopyWith<$Res> implements $TimetableStateCopyWith<$Res> {
  factory $TimetableLoadingCopyWith(TimetableLoading value, $Res Function(TimetableLoading) _then) = _$TimetableLoadingCopyWithImpl;
@useResult
$Res call({
 DateTime monday, DateTime day
});




}
/// @nodoc
class _$TimetableLoadingCopyWithImpl<$Res>
    implements $TimetableLoadingCopyWith<$Res> {
  _$TimetableLoadingCopyWithImpl(this._self, this._then);

  final TimetableLoading _self;
  final $Res Function(TimetableLoading) _then;

/// Create a copy of TimetableState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? monday = null,Object? day = null,}) {
  return _then(TimetableLoading(
monday: null == monday ? _self.monday : monday // ignore: cast_nullable_to_non_nullable
as DateTime,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class TimetableReady extends TimetableState {
  const TimetableReady({required this.week, required this.monday, required this.day, this.refreshing = false, this.failure}): super._();
  

 final  TimetableWeek week;
 final  DateTime monday;
 final  DateTime day;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of TimetableState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableReadyCopyWith<TimetableReady> get copyWith => _$TimetableReadyCopyWithImpl<TimetableReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableReady&&(identical(other.week, week) || other.week == week)&&(identical(other.monday, monday) || other.monday == monday)&&(identical(other.day, day) || other.day == day)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,week,monday,day,refreshing,failure);
}

@override
String toString() {
    return 'TimetableState.ready(week: $week, monday: $monday, day: $day, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $TimetableReadyCopyWith<$Res> implements $TimetableStateCopyWith<$Res> {
  factory $TimetableReadyCopyWith(TimetableReady value, $Res Function(TimetableReady) _then) = _$TimetableReadyCopyWithImpl;
@useResult
$Res call({
 TimetableWeek week, DateTime monday, DateTime day, bool refreshing, Failure? failure
});


$TimetableWeekCopyWith<$Res> get week;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$TimetableReadyCopyWithImpl<$Res>
    implements $TimetableReadyCopyWith<$Res> {
  _$TimetableReadyCopyWithImpl(this._self, this._then);

  final TimetableReady _self;
  final $Res Function(TimetableReady) _then;

/// Create a copy of TimetableState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? week = null,Object? monday = null,Object? day = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(TimetableReady(
week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as TimetableWeek,monday: null == monday ? _self.monday : monday // ignore: cast_nullable_to_non_nullable
as DateTime,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of TimetableState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimetableWeekCopyWith<$Res> get week {
  
  return $TimetableWeekCopyWith<$Res>(_self.week, (value) {
    return _then(_self.copyWith(week: value));
  });
}/// Create a copy of TimetableState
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


class TimetableFailed extends TimetableState {
  const TimetableFailed({required this.monday, required this.day, required this.failure}): super._();
  

 final  DateTime monday;
 final  DateTime day;
 final  Failure failure;

/// Create a copy of TimetableState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableFailedCopyWith<TimetableFailed> get copyWith => _$TimetableFailedCopyWithImpl<TimetableFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableFailed&&(identical(other.monday, monday) || other.monday == monday)&&(identical(other.day, day) || other.day == day)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,monday,day,failure);
}

@override
String toString() {
    return 'TimetableState.failed(monday: $monday, day: $day, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $TimetableFailedCopyWith<$Res> implements $TimetableStateCopyWith<$Res> {
  factory $TimetableFailedCopyWith(TimetableFailed value, $Res Function(TimetableFailed) _then) = _$TimetableFailedCopyWithImpl;
@useResult
$Res call({
 DateTime monday, DateTime day, Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$TimetableFailedCopyWithImpl<$Res>
    implements $TimetableFailedCopyWith<$Res> {
  _$TimetableFailedCopyWithImpl(this._self, this._then);

  final TimetableFailed _self;
  final $Res Function(TimetableFailed) _then;

/// Create a copy of TimetableState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? monday = null,Object? day = null,Object? failure = null,}) {
  return _then(TimetableFailed(
monday: null == monday ? _self.monday : monday // ignore: cast_nullable_to_non_nullable
as DateTime,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of TimetableState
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


class TimetableRestricted extends TimetableState {
  const TimetableRestricted(this.restriction): super._();
  

 final  Restriction restriction;

/// Create a copy of TimetableState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableRestrictedCopyWith<TimetableRestricted> get copyWith => _$TimetableRestrictedCopyWithImpl<TimetableRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'TimetableState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $TimetableRestrictedCopyWith<$Res> implements $TimetableStateCopyWith<$Res> {
  factory $TimetableRestrictedCopyWith(TimetableRestricted value, $Res Function(TimetableRestricted) _then) = _$TimetableRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$TimetableRestrictedCopyWithImpl<$Res>
    implements $TimetableRestrictedCopyWith<$Res> {
  _$TimetableRestrictedCopyWithImpl(this._self, this._then);

  final TimetableRestricted _self;
  final $Res Function(TimetableRestricted) _then;

/// Create a copy of TimetableState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(TimetableRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of TimetableState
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
