// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalendarEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CalendarEvent()';
}


}

/// @nodoc
class $CalendarEventCopyWith<$Res>  {
$CalendarEventCopyWith(CalendarEvent _, $Res Function(CalendarEvent) __);
}


/// Adds pattern-matching-related methods to [CalendarEvent].
extension CalendarEventPatterns on CalendarEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CalendarStarted value)?  started,TResult Function( CalendarMonthShifted value)?  monthShifted,TResult Function( CalendarDaySelected value)?  daySelected,TResult Function( CalendarRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CalendarStarted() when started != null:
return started(_that);case CalendarMonthShifted() when monthShifted != null:
return monthShifted(_that);case CalendarDaySelected() when daySelected != null:
return daySelected(_that);case CalendarRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CalendarStarted value)  started,required TResult Function( CalendarMonthShifted value)  monthShifted,required TResult Function( CalendarDaySelected value)  daySelected,required TResult Function( CalendarRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case CalendarStarted():
return started(_that);case CalendarMonthShifted():
return monthShifted(_that);case CalendarDaySelected():
return daySelected(_that);case CalendarRefreshed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CalendarStarted value)?  started,TResult? Function( CalendarMonthShifted value)?  monthShifted,TResult? Function( CalendarDaySelected value)?  daySelected,TResult? Function( CalendarRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case CalendarStarted() when started != null:
return started(_that);case CalendarMonthShifted() when monthShifted != null:
return monthShifted(_that);case CalendarDaySelected() when daySelected != null:
return daySelected(_that);case CalendarRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( int delta)?  monthShifted,TResult Function( DateTime day)?  daySelected,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CalendarStarted() when started != null:
return started();case CalendarMonthShifted() when monthShifted != null:
return monthShifted(_that.delta);case CalendarDaySelected() when daySelected != null:
return daySelected(_that.day);case CalendarRefreshed() when refreshed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( int delta)  monthShifted,required TResult Function( DateTime day)  daySelected,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case CalendarStarted():
return started();case CalendarMonthShifted():
return monthShifted(_that.delta);case CalendarDaySelected():
return daySelected(_that.day);case CalendarRefreshed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( int delta)?  monthShifted,TResult? Function( DateTime day)?  daySelected,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case CalendarStarted() when started != null:
return started();case CalendarMonthShifted() when monthShifted != null:
return monthShifted(_that.delta);case CalendarDaySelected() when daySelected != null:
return daySelected(_that.day);case CalendarRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class CalendarStarted implements CalendarEvent {
  const CalendarStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CalendarEvent.started()';
}


}




/// @nodoc


class CalendarMonthShifted implements CalendarEvent {
  const CalendarMonthShifted(this.delta);
  

 final  int delta;

/// Create a copy of CalendarEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarMonthShiftedCopyWith<CalendarMonthShifted> get copyWith => _$CalendarMonthShiftedCopyWithImpl<CalendarMonthShifted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarMonthShifted&&(identical(other.delta, delta) || other.delta == delta));
}


@override
int get hashCode {
    return Object.hash(runtimeType,delta);
}

@override
String toString() {
    return 'CalendarEvent.monthShifted(delta: $delta)';
}


}

/// @nodoc
abstract mixin class $CalendarMonthShiftedCopyWith<$Res> implements $CalendarEventCopyWith<$Res> {
  factory $CalendarMonthShiftedCopyWith(CalendarMonthShifted value, $Res Function(CalendarMonthShifted) _then) = _$CalendarMonthShiftedCopyWithImpl;
@useResult
$Res call({
 int delta
});




}
/// @nodoc
class _$CalendarMonthShiftedCopyWithImpl<$Res>
    implements $CalendarMonthShiftedCopyWith<$Res> {
  _$CalendarMonthShiftedCopyWithImpl(this._self, this._then);

  final CalendarMonthShifted _self;
  final $Res Function(CalendarMonthShifted) _then;

/// Create a copy of CalendarEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? delta = null,}) {
  return _then(CalendarMonthShifted(
null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CalendarDaySelected implements CalendarEvent {
  const CalendarDaySelected(this.day);
  

 final  DateTime day;

/// Create a copy of CalendarEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarDaySelectedCopyWith<CalendarDaySelected> get copyWith => _$CalendarDaySelectedCopyWithImpl<CalendarDaySelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarDaySelected&&(identical(other.day, day) || other.day == day));
}


@override
int get hashCode {
    return Object.hash(runtimeType,day);
}

@override
String toString() {
    return 'CalendarEvent.daySelected(day: $day)';
}


}

/// @nodoc
abstract mixin class $CalendarDaySelectedCopyWith<$Res> implements $CalendarEventCopyWith<$Res> {
  factory $CalendarDaySelectedCopyWith(CalendarDaySelected value, $Res Function(CalendarDaySelected) _then) = _$CalendarDaySelectedCopyWithImpl;
@useResult
$Res call({
 DateTime day
});




}
/// @nodoc
class _$CalendarDaySelectedCopyWithImpl<$Res>
    implements $CalendarDaySelectedCopyWith<$Res> {
  _$CalendarDaySelectedCopyWithImpl(this._self, this._then);

  final CalendarDaySelected _self;
  final $Res Function(CalendarDaySelected) _then;

/// Create a copy of CalendarEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? day = null,}) {
  return _then(CalendarDaySelected(
null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class CalendarRefreshed implements CalendarEvent {
  const CalendarRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CalendarEvent.refreshed()';
}


}




/// @nodoc
mixin _$CalendarState {

 DateTime get month;
/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarStateCopyWith<CalendarState> get copyWith => _$CalendarStateCopyWithImpl<CalendarState>(this as CalendarState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalendarState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarState&&(identical(other.month, _this.month) || other.month == _this.month));
}


@override
int get hashCode {
  final _this = this as CalendarState;
  return Object.hash(runtimeType,_this.month);
}

@override
String toString() {
  final _this = this as CalendarState;
  return 'CalendarState(month: ${_this.month})';
}


}

/// @nodoc
abstract mixin class $CalendarStateCopyWith<$Res>  {
  factory $CalendarStateCopyWith(CalendarState value, $Res Function(CalendarState) _then) = _$CalendarStateCopyWithImpl;
@useResult
$Res call({
 DateTime month
});




}
/// @nodoc
class _$CalendarStateCopyWithImpl<$Res>
    implements $CalendarStateCopyWith<$Res> {
  _$CalendarStateCopyWithImpl(this._self, this._then);

  final CalendarState _self;
  final $Res Function(CalendarState) _then;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarState].
extension CalendarStatePatterns on CalendarState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CalendarLoading value)?  loading,TResult Function( CalendarReady value)?  ready,TResult Function( CalendarFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CalendarLoading() when loading != null:
return loading(_that);case CalendarReady() when ready != null:
return ready(_that);case CalendarFailed() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CalendarLoading value)  loading,required TResult Function( CalendarReady value)  ready,required TResult Function( CalendarFailed value)  failure,}){
final _that = this;
switch (_that) {
case CalendarLoading():
return loading(_that);case CalendarReady():
return ready(_that);case CalendarFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CalendarLoading value)?  loading,TResult? Function( CalendarReady value)?  ready,TResult? Function( CalendarFailed value)?  failure,}){
final _that = this;
switch (_that) {
case CalendarLoading() when loading != null:
return loading(_that);case CalendarReady() when ready != null:
return ready(_that);case CalendarFailed() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DateTime month)?  loading,TResult Function( DateTime month,  AttendanceMonth data,  DateTime? selected,  bool refreshing,  Failure? failure)?  ready,TResult Function( DateTime month,  Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CalendarLoading() when loading != null:
return loading(_that.month);case CalendarReady() when ready != null:
return ready(_that.month,_that.data,_that.selected,_that.refreshing,_that.failure);case CalendarFailed() when failure != null:
return failure(_that.month,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DateTime month)  loading,required TResult Function( DateTime month,  AttendanceMonth data,  DateTime? selected,  bool refreshing,  Failure? failure)  ready,required TResult Function( DateTime month,  Failure failure)  failure,}) {final _that = this;
switch (_that) {
case CalendarLoading():
return loading(_that.month);case CalendarReady():
return ready(_that.month,_that.data,_that.selected,_that.refreshing,_that.failure);case CalendarFailed():
return failure(_that.month,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DateTime month)?  loading,TResult? Function( DateTime month,  AttendanceMonth data,  DateTime? selected,  bool refreshing,  Failure? failure)?  ready,TResult? Function( DateTime month,  Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case CalendarLoading() when loading != null:
return loading(_that.month);case CalendarReady() when ready != null:
return ready(_that.month,_that.data,_that.selected,_that.refreshing,_that.failure);case CalendarFailed() when failure != null:
return failure(_that.month,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class CalendarLoading implements CalendarState {
  const CalendarLoading({required this.month});
  

@override final  DateTime month;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarLoadingCopyWith<CalendarLoading> get copyWith => _$CalendarLoadingCopyWithImpl<CalendarLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarLoading&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month);
}

@override
String toString() {
    return 'CalendarState.loading(month: $month)';
}


}

/// @nodoc
abstract mixin class $CalendarLoadingCopyWith<$Res> implements $CalendarStateCopyWith<$Res> {
  factory $CalendarLoadingCopyWith(CalendarLoading value, $Res Function(CalendarLoading) _then) = _$CalendarLoadingCopyWithImpl;
@override @useResult
$Res call({
 DateTime month
});




}
/// @nodoc
class _$CalendarLoadingCopyWithImpl<$Res>
    implements $CalendarLoadingCopyWith<$Res> {
  _$CalendarLoadingCopyWithImpl(this._self, this._then);

  final CalendarLoading _self;
  final $Res Function(CalendarLoading) _then;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,}) {
  return _then(CalendarLoading(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class CalendarReady implements CalendarState {
  const CalendarReady({required this.month, required this.data, this.selected, this.refreshing = false, this.failure});
  

@override final  DateTime month;
 final  AttendanceMonth data;
 final  DateTime? selected;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarReadyCopyWith<CalendarReady> get copyWith => _$CalendarReadyCopyWithImpl<CalendarReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarReady&&(identical(other.month, month) || other.month == month)&&(identical(other.data, data) || other.data == data)&&(identical(other.selected, selected) || other.selected == selected)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,data,selected,refreshing,failure);
}

@override
String toString() {
    return 'CalendarState.ready(month: $month, data: $data, selected: $selected, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CalendarReadyCopyWith<$Res> implements $CalendarStateCopyWith<$Res> {
  factory $CalendarReadyCopyWith(CalendarReady value, $Res Function(CalendarReady) _then) = _$CalendarReadyCopyWithImpl;
@override @useResult
$Res call({
 DateTime month, AttendanceMonth data, DateTime? selected, bool refreshing, Failure? failure
});


$AttendanceMonthCopyWith<$Res> get data;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$CalendarReadyCopyWithImpl<$Res>
    implements $CalendarReadyCopyWith<$Res> {
  _$CalendarReadyCopyWithImpl(this._self, this._then);

  final CalendarReady _self;
  final $Res Function(CalendarReady) _then;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? data = null,Object? selected = freezed,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(CalendarReady(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AttendanceMonth,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as DateTime?,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceMonthCopyWith<$Res> get data {
  
  return $AttendanceMonthCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}/// Create a copy of CalendarState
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


class CalendarFailed implements CalendarState {
  const CalendarFailed({required this.month, required this.failure});
  

@override final  DateTime month;
 final  Failure failure;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarFailedCopyWith<CalendarFailed> get copyWith => _$CalendarFailedCopyWithImpl<CalendarFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarFailed&&(identical(other.month, month) || other.month == month)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,failure);
}

@override
String toString() {
    return 'CalendarState.failure(month: $month, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CalendarFailedCopyWith<$Res> implements $CalendarStateCopyWith<$Res> {
  factory $CalendarFailedCopyWith(CalendarFailed value, $Res Function(CalendarFailed) _then) = _$CalendarFailedCopyWithImpl;
@override @useResult
$Res call({
 DateTime month, Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CalendarFailedCopyWithImpl<$Res>
    implements $CalendarFailedCopyWith<$Res> {
  _$CalendarFailedCopyWithImpl(this._self, this._then);

  final CalendarFailed _self;
  final $Res Function(CalendarFailed) _then;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? failure = null,}) {
  return _then(CalendarFailed(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CalendarState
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
