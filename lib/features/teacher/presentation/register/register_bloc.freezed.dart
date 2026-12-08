// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegisterEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RegisterEvent()';
}


}

/// @nodoc
class $RegisterEventCopyWith<$Res>  {
$RegisterEventCopyWith(RegisterEvent _, $Res Function(RegisterEvent) __);
}


/// Adds pattern-matching-related methods to [RegisterEvent].
extension RegisterEventPatterns on RegisterEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RegisterStarted value)?  started,TResult Function( RegisterRefreshed value)?  refreshed,TResult Function( RegisterMarked value)?  marked,TResult Function( RegisterRestPresent value)?  restPresent,TResult Function( RegisterDoorClosedSet value)?  doorClosedSet,TResult Function( RegisterClassEndedSet value)?  classEndedSet,TResult Function( RegisterSaved value)?  saved,TResult Function( RegisterConnectivityChanged value)?  connectivityChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RegisterStarted() when started != null:
return started(_that);case RegisterRefreshed() when refreshed != null:
return refreshed(_that);case RegisterMarked() when marked != null:
return marked(_that);case RegisterRestPresent() when restPresent != null:
return restPresent(_that);case RegisterDoorClosedSet() when doorClosedSet != null:
return doorClosedSet(_that);case RegisterClassEndedSet() when classEndedSet != null:
return classEndedSet(_that);case RegisterSaved() when saved != null:
return saved(_that);case RegisterConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RegisterStarted value)  started,required TResult Function( RegisterRefreshed value)  refreshed,required TResult Function( RegisterMarked value)  marked,required TResult Function( RegisterRestPresent value)  restPresent,required TResult Function( RegisterDoorClosedSet value)  doorClosedSet,required TResult Function( RegisterClassEndedSet value)  classEndedSet,required TResult Function( RegisterSaved value)  saved,required TResult Function( RegisterConnectivityChanged value)  connectivityChanged,}){
final _that = this;
switch (_that) {
case RegisterStarted():
return started(_that);case RegisterRefreshed():
return refreshed(_that);case RegisterMarked():
return marked(_that);case RegisterRestPresent():
return restPresent(_that);case RegisterDoorClosedSet():
return doorClosedSet(_that);case RegisterClassEndedSet():
return classEndedSet(_that);case RegisterSaved():
return saved(_that);case RegisterConnectivityChanged():
return connectivityChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RegisterStarted value)?  started,TResult? Function( RegisterRefreshed value)?  refreshed,TResult? Function( RegisterMarked value)?  marked,TResult? Function( RegisterRestPresent value)?  restPresent,TResult? Function( RegisterDoorClosedSet value)?  doorClosedSet,TResult? Function( RegisterClassEndedSet value)?  classEndedSet,TResult? Function( RegisterSaved value)?  saved,TResult? Function( RegisterConnectivityChanged value)?  connectivityChanged,}){
final _that = this;
switch (_that) {
case RegisterStarted() when started != null:
return started(_that);case RegisterRefreshed() when refreshed != null:
return refreshed(_that);case RegisterMarked() when marked != null:
return marked(_that);case RegisterRestPresent() when restPresent != null:
return restPresent(_that);case RegisterDoorClosedSet() when doorClosedSet != null:
return doorClosedSet(_that);case RegisterClassEndedSet() when classEndedSet != null:
return classEndedSet(_that);case RegisterSaved() when saved != null:
return saved(_that);case RegisterConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( int student,  MarkState state)?  marked,TResult Function()?  restPresent,TResult Function( int? minutes)?  doorClosedSet,TResult Function( int? minutes)?  classEndedSet,TResult Function( bool auto)?  saved,TResult Function( bool online)?  connectivityChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RegisterStarted() when started != null:
return started();case RegisterRefreshed() when refreshed != null:
return refreshed();case RegisterMarked() when marked != null:
return marked(_that.student,_that.state);case RegisterRestPresent() when restPresent != null:
return restPresent();case RegisterDoorClosedSet() when doorClosedSet != null:
return doorClosedSet(_that.minutes);case RegisterClassEndedSet() when classEndedSet != null:
return classEndedSet(_that.minutes);case RegisterSaved() when saved != null:
return saved(_that.auto);case RegisterConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that.online);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( int student,  MarkState state)  marked,required TResult Function()  restPresent,required TResult Function( int? minutes)  doorClosedSet,required TResult Function( int? minutes)  classEndedSet,required TResult Function( bool auto)  saved,required TResult Function( bool online)  connectivityChanged,}) {final _that = this;
switch (_that) {
case RegisterStarted():
return started();case RegisterRefreshed():
return refreshed();case RegisterMarked():
return marked(_that.student,_that.state);case RegisterRestPresent():
return restPresent();case RegisterDoorClosedSet():
return doorClosedSet(_that.minutes);case RegisterClassEndedSet():
return classEndedSet(_that.minutes);case RegisterSaved():
return saved(_that.auto);case RegisterConnectivityChanged():
return connectivityChanged(_that.online);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( int student,  MarkState state)?  marked,TResult? Function()?  restPresent,TResult? Function( int? minutes)?  doorClosedSet,TResult? Function( int? minutes)?  classEndedSet,TResult? Function( bool auto)?  saved,TResult? Function( bool online)?  connectivityChanged,}) {final _that = this;
switch (_that) {
case RegisterStarted() when started != null:
return started();case RegisterRefreshed() when refreshed != null:
return refreshed();case RegisterMarked() when marked != null:
return marked(_that.student,_that.state);case RegisterRestPresent() when restPresent != null:
return restPresent();case RegisterDoorClosedSet() when doorClosedSet != null:
return doorClosedSet(_that.minutes);case RegisterClassEndedSet() when classEndedSet != null:
return classEndedSet(_that.minutes);case RegisterSaved() when saved != null:
return saved(_that.auto);case RegisterConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that.online);case _:
  return null;

}
}

}

/// @nodoc


class RegisterStarted implements RegisterEvent {
  const RegisterStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RegisterEvent.started()';
}


}




/// @nodoc


class RegisterRefreshed implements RegisterEvent {
  const RegisterRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RegisterEvent.refreshed()';
}


}




/// @nodoc


class RegisterMarked implements RegisterEvent {
  const RegisterMarked(this.student, this.state);
  

 final  int student;
 final  MarkState state;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterMarkedCopyWith<RegisterMarked> get copyWith => _$RegisterMarkedCopyWithImpl<RegisterMarked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterMarked&&(identical(other.student, student) || other.student == student)&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode {
    return Object.hash(runtimeType,student,state);
}

@override
String toString() {
    return 'RegisterEvent.marked(student: $student, state: $state)';
}


}

/// @nodoc
abstract mixin class $RegisterMarkedCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory $RegisterMarkedCopyWith(RegisterMarked value, $Res Function(RegisterMarked) _then) = _$RegisterMarkedCopyWithImpl;
@useResult
$Res call({
 int student, MarkState state
});




}
/// @nodoc
class _$RegisterMarkedCopyWithImpl<$Res>
    implements $RegisterMarkedCopyWith<$Res> {
  _$RegisterMarkedCopyWithImpl(this._self, this._then);

  final RegisterMarked _self;
  final $Res Function(RegisterMarked) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? student = null,Object? state = null,}) {
  return _then(RegisterMarked(
null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MarkState,
  ));
}


}

/// @nodoc


class RegisterRestPresent implements RegisterEvent {
  const RegisterRestPresent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterRestPresent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RegisterEvent.restPresent()';
}


}




/// @nodoc


class RegisterDoorClosedSet implements RegisterEvent {
  const RegisterDoorClosedSet(this.minutes);
  

 final  int? minutes;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterDoorClosedSetCopyWith<RegisterDoorClosedSet> get copyWith => _$RegisterDoorClosedSetCopyWithImpl<RegisterDoorClosedSet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterDoorClosedSet&&(identical(other.minutes, minutes) || other.minutes == minutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,minutes);
}

@override
String toString() {
    return 'RegisterEvent.doorClosedSet(minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class $RegisterDoorClosedSetCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory $RegisterDoorClosedSetCopyWith(RegisterDoorClosedSet value, $Res Function(RegisterDoorClosedSet) _then) = _$RegisterDoorClosedSetCopyWithImpl;
@useResult
$Res call({
 int? minutes
});




}
/// @nodoc
class _$RegisterDoorClosedSetCopyWithImpl<$Res>
    implements $RegisterDoorClosedSetCopyWith<$Res> {
  _$RegisterDoorClosedSetCopyWithImpl(this._self, this._then);

  final RegisterDoorClosedSet _self;
  final $Res Function(RegisterDoorClosedSet) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? minutes = freezed,}) {
  return _then(RegisterDoorClosedSet(
freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class RegisterClassEndedSet implements RegisterEvent {
  const RegisterClassEndedSet(this.minutes);
  

 final  int? minutes;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterClassEndedSetCopyWith<RegisterClassEndedSet> get copyWith => _$RegisterClassEndedSetCopyWithImpl<RegisterClassEndedSet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterClassEndedSet&&(identical(other.minutes, minutes) || other.minutes == minutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,minutes);
}

@override
String toString() {
    return 'RegisterEvent.classEndedSet(minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class $RegisterClassEndedSetCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory $RegisterClassEndedSetCopyWith(RegisterClassEndedSet value, $Res Function(RegisterClassEndedSet) _then) = _$RegisterClassEndedSetCopyWithImpl;
@useResult
$Res call({
 int? minutes
});




}
/// @nodoc
class _$RegisterClassEndedSetCopyWithImpl<$Res>
    implements $RegisterClassEndedSetCopyWith<$Res> {
  _$RegisterClassEndedSetCopyWithImpl(this._self, this._then);

  final RegisterClassEndedSet _self;
  final $Res Function(RegisterClassEndedSet) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? minutes = freezed,}) {
  return _then(RegisterClassEndedSet(
freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class RegisterSaved implements RegisterEvent {
  const RegisterSaved({this.auto = false});
  

@JsonKey() final  bool auto;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterSavedCopyWith<RegisterSaved> get copyWith => _$RegisterSavedCopyWithImpl<RegisterSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterSaved&&(identical(other.auto, auto) || other.auto == auto));
}


@override
int get hashCode {
    return Object.hash(runtimeType,auto);
}

@override
String toString() {
    return 'RegisterEvent.saved(auto: $auto)';
}


}

/// @nodoc
abstract mixin class $RegisterSavedCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory $RegisterSavedCopyWith(RegisterSaved value, $Res Function(RegisterSaved) _then) = _$RegisterSavedCopyWithImpl;
@useResult
$Res call({
 bool auto
});




}
/// @nodoc
class _$RegisterSavedCopyWithImpl<$Res>
    implements $RegisterSavedCopyWith<$Res> {
  _$RegisterSavedCopyWithImpl(this._self, this._then);

  final RegisterSaved _self;
  final $Res Function(RegisterSaved) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? auto = null,}) {
  return _then(RegisterSaved(
auto: null == auto ? _self.auto : auto // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class RegisterConnectivityChanged implements RegisterEvent {
  const RegisterConnectivityChanged({required this.online});
  

 final  bool online;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterConnectivityChangedCopyWith<RegisterConnectivityChanged> get copyWith => _$RegisterConnectivityChangedCopyWithImpl<RegisterConnectivityChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterConnectivityChanged&&(identical(other.online, online) || other.online == online));
}


@override
int get hashCode {
    return Object.hash(runtimeType,online);
}

@override
String toString() {
    return 'RegisterEvent.connectivityChanged(online: $online)';
}


}

/// @nodoc
abstract mixin class $RegisterConnectivityChangedCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory $RegisterConnectivityChangedCopyWith(RegisterConnectivityChanged value, $Res Function(RegisterConnectivityChanged) _then) = _$RegisterConnectivityChangedCopyWithImpl;
@useResult
$Res call({
 bool online
});




}
/// @nodoc
class _$RegisterConnectivityChangedCopyWithImpl<$Res>
    implements $RegisterConnectivityChangedCopyWith<$Res> {
  _$RegisterConnectivityChangedCopyWithImpl(this._self, this._then);

  final RegisterConnectivityChanged _self;
  final $Res Function(RegisterConnectivityChanged) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? online = null,}) {
  return _then(RegisterConnectivityChanged(
online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$RegisterState {

/// Nothing to show yet (no cached copy).
 bool get loading;/// A read behind what is on screen.
 bool get refreshing; SessionRegister? get register;/// The first read failed with nothing cached.
 Failure? get loadFailure;/// A refresh failed behind the cached register.
 Failure? get refreshFailure;/// Each row's mark as entered here (open rows), or where it stands.
 Map<int, MarkState> get draft;/// Door closed (actual start), minutes after midnight.
 int? get doorClosed;/// Class ended, minutes after midnight.
 int? get classEnded; SendStatus get send; Failure? get sendFailure; MarkResult? get result;/// When the server last took marks.
 DateTime? get sentAt;
/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterStateCopyWith<RegisterState> get copyWith => _$RegisterStateCopyWithImpl<RegisterState>(this as RegisterState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RegisterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.refreshing, _this.refreshing) || other.refreshing == _this.refreshing)&&(identical(other.register, _this.register) || other.register == _this.register)&&(identical(other.loadFailure, _this.loadFailure) || other.loadFailure == _this.loadFailure)&&(identical(other.refreshFailure, _this.refreshFailure) || other.refreshFailure == _this.refreshFailure)&&const DeepCollectionEquality().equals(other.draft, _this.draft)&&(identical(other.doorClosed, _this.doorClosed) || other.doorClosed == _this.doorClosed)&&(identical(other.classEnded, _this.classEnded) || other.classEnded == _this.classEnded)&&(identical(other.send, _this.send) || other.send == _this.send)&&(identical(other.sendFailure, _this.sendFailure) || other.sendFailure == _this.sendFailure)&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.sentAt, _this.sentAt) || other.sentAt == _this.sentAt));
}


@override
int get hashCode {
  final _this = this as RegisterState;
  return Object.hash(runtimeType,_this.loading,_this.refreshing,_this.register,_this.loadFailure,_this.refreshFailure,const DeepCollectionEquality().hash(_this.draft),_this.doorClosed,_this.classEnded,_this.send,_this.sendFailure,_this.result,_this.sentAt);
}

@override
String toString() {
  final _this = this as RegisterState;
  return 'RegisterState(loading: ${_this.loading}, refreshing: ${_this.refreshing}, register: ${_this.register}, loadFailure: ${_this.loadFailure}, refreshFailure: ${_this.refreshFailure}, draft: ${_this.draft}, doorClosed: ${_this.doorClosed}, classEnded: ${_this.classEnded}, send: ${_this.send}, sendFailure: ${_this.sendFailure}, result: ${_this.result}, sentAt: ${_this.sentAt})';
}


}

/// @nodoc
abstract mixin class $RegisterStateCopyWith<$Res>  {
  factory $RegisterStateCopyWith(RegisterState value, $Res Function(RegisterState) _then) = _$RegisterStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool refreshing, SessionRegister? register, Failure? loadFailure, Failure? refreshFailure, Map<int, MarkState> draft, int? doorClosed, int? classEnded, SendStatus send, Failure? sendFailure, MarkResult? result, DateTime? sentAt
});


$SessionRegisterCopyWith<$Res>? get register;$FailureCopyWith<$Res>? get loadFailure;$FailureCopyWith<$Res>? get refreshFailure;$FailureCopyWith<$Res>? get sendFailure;$MarkResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$RegisterStateCopyWithImpl<$Res>
    implements $RegisterStateCopyWith<$Res> {
  _$RegisterStateCopyWithImpl(this._self, this._then);

  final RegisterState _self;
  final $Res Function(RegisterState) _then;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? refreshing = null,Object? register = freezed,Object? loadFailure = freezed,Object? refreshFailure = freezed,Object? draft = null,Object? doorClosed = freezed,Object? classEnded = freezed,Object? send = null,Object? sendFailure = freezed,Object? result = freezed,Object? sentAt = freezed,}) {
  return _then(RegisterState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,register: freezed == register ? _self.register : register // ignore: cast_nullable_to_non_nullable
as SessionRegister?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as Map<int, MarkState>,doorClosed: freezed == doorClosed ? _self.doorClosed : doorClosed // ignore: cast_nullable_to_non_nullable
as int?,classEnded: freezed == classEnded ? _self.classEnded : classEnded // ignore: cast_nullable_to_non_nullable
as int?,send: null == send ? _self.send : send // ignore: cast_nullable_to_non_nullable
as SendStatus,sendFailure: freezed == sendFailure ? _self.sendFailure : sendFailure // ignore: cast_nullable_to_non_nullable
as Failure?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as MarkResult?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionRegisterCopyWith<$Res>? get register {
    if (_self.register == null) {
    return null;
  }

  return $SessionRegisterCopyWith<$Res>(_self.register!, (value) {
    return _then(_self.copyWith(register: value));
  });
}/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get refreshFailure {
    if (_self.refreshFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.refreshFailure!, (value) {
    return _then(_self.copyWith(refreshFailure: value));
  });
}/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get sendFailure {
    if (_self.sendFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.sendFailure!, (value) {
    return _then(_self.copyWith(sendFailure: value));
  });
}/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarkResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $MarkResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [RegisterState].
extension RegisterStatePatterns on RegisterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterState value)  $default,){
final _that = this;
switch (_that) {
case _RegisterState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterState value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool refreshing,  SessionRegister? register,  Failure? loadFailure,  Failure? refreshFailure,  Map<int, MarkState> draft,  int? doorClosed,  int? classEnded,  SendStatus send,  Failure? sendFailure,  MarkResult? result,  DateTime? sentAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
return $default(_that.loading,_that.refreshing,_that.register,_that.loadFailure,_that.refreshFailure,_that.draft,_that.doorClosed,_that.classEnded,_that.send,_that.sendFailure,_that.result,_that.sentAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool refreshing,  SessionRegister? register,  Failure? loadFailure,  Failure? refreshFailure,  Map<int, MarkState> draft,  int? doorClosed,  int? classEnded,  SendStatus send,  Failure? sendFailure,  MarkResult? result,  DateTime? sentAt)  $default,) {final _that = this;
switch (_that) {
case _RegisterState():
return $default(_that.loading,_that.refreshing,_that.register,_that.loadFailure,_that.refreshFailure,_that.draft,_that.doorClosed,_that.classEnded,_that.send,_that.sendFailure,_that.result,_that.sentAt);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool refreshing,  SessionRegister? register,  Failure? loadFailure,  Failure? refreshFailure,  Map<int, MarkState> draft,  int? doorClosed,  int? classEnded,  SendStatus send,  Failure? sendFailure,  MarkResult? result,  DateTime? sentAt)?  $default,) {final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
return $default(_that.loading,_that.refreshing,_that.register,_that.loadFailure,_that.refreshFailure,_that.draft,_that.doorClosed,_that.classEnded,_that.send,_that.sendFailure,_that.result,_that.sentAt);case _:
  return null;

}
}

}

/// @nodoc


class _RegisterState extends RegisterState {
  const _RegisterState({this.loading = true, this.refreshing = false, this.register, this.loadFailure, this.refreshFailure,  Map<int, MarkState> draft = const <int, MarkState>{}, this.doorClosed, this.classEnded, this.send = SendStatus.idle, this.sendFailure, this.result, this.sentAt}): _draft = draft,super._();
  

/// Nothing to show yet (no cached copy).
@override@JsonKey() final  bool loading;
/// A read behind what is on screen.
@override@JsonKey() final  bool refreshing;
@override final  SessionRegister? register;
/// The first read failed with nothing cached.
@override final  Failure? loadFailure;
/// A refresh failed behind the cached register.
@override final  Failure? refreshFailure;
/// Each row's mark as entered here (open rows), or where it stands.
 final  Map<int, MarkState> _draft;
/// Each row's mark as entered here (open rows), or where it stands.
@override@JsonKey() Map<int, MarkState> get draft {
  if (_draft is EqualUnmodifiableMapView) return _draft;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_draft);
}

/// Door closed (actual start), minutes after midnight.
@override final  int? doorClosed;
/// Class ended, minutes after midnight.
@override final  int? classEnded;
@override@JsonKey() final  SendStatus send;
@override final  Failure? sendFailure;
@override final  MarkResult? result;
/// When the server last took marks.
@override final  DateTime? sentAt;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterStateCopyWith<_RegisterState> get copyWith => __$RegisterStateCopyWithImpl<_RegisterState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.register, register) || other.register == register)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure)&&(identical(other.refreshFailure, refreshFailure) || other.refreshFailure == refreshFailure)&&const DeepCollectionEquality().equals(other.draft, _draft)&&(identical(other.doorClosed, doorClosed) || other.doorClosed == doorClosed)&&(identical(other.classEnded, classEnded) || other.classEnded == classEnded)&&(identical(other.send, send) || other.send == send)&&(identical(other.sendFailure, sendFailure) || other.sendFailure == sendFailure)&&(identical(other.result, result) || other.result == result)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,refreshing,register,loadFailure,refreshFailure,const DeepCollectionEquality().hash(_draft),doorClosed,classEnded,send,sendFailure,result,sentAt);
}

@override
String toString() {
    return 'RegisterState(loading: $loading, refreshing: $refreshing, register: $register, loadFailure: $loadFailure, refreshFailure: $refreshFailure, draft: $draft, doorClosed: $doorClosed, classEnded: $classEnded, send: $send, sendFailure: $sendFailure, result: $result, sentAt: $sentAt)';
}


}

/// @nodoc
abstract mixin class _$RegisterStateCopyWith<$Res> implements $RegisterStateCopyWith<$Res> {
  factory _$RegisterStateCopyWith(_RegisterState value, $Res Function(_RegisterState) _then) = __$RegisterStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool refreshing, SessionRegister? register, Failure? loadFailure, Failure? refreshFailure, Map<int, MarkState> draft, int? doorClosed, int? classEnded, SendStatus send, Failure? sendFailure, MarkResult? result, DateTime? sentAt
});


@override $SessionRegisterCopyWith<$Res>? get register;@override $FailureCopyWith<$Res>? get loadFailure;@override $FailureCopyWith<$Res>? get refreshFailure;@override $FailureCopyWith<$Res>? get sendFailure;@override $MarkResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$RegisterStateCopyWithImpl<$Res>
    implements _$RegisterStateCopyWith<$Res> {
  __$RegisterStateCopyWithImpl(this._self, this._then);

  final _RegisterState _self;
  final $Res Function(_RegisterState) _then;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? refreshing = null,Object? register = freezed,Object? loadFailure = freezed,Object? refreshFailure = freezed,Object? draft = null,Object? doorClosed = freezed,Object? classEnded = freezed,Object? send = null,Object? sendFailure = freezed,Object? result = freezed,Object? sentAt = freezed,}) {
  return _then(_RegisterState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,register: freezed == register ? _self.register : register // ignore: cast_nullable_to_non_nullable
as SessionRegister?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,draft: null == draft ? _self._draft : draft // ignore: cast_nullable_to_non_nullable
as Map<int, MarkState>,doorClosed: freezed == doorClosed ? _self.doorClosed : doorClosed // ignore: cast_nullable_to_non_nullable
as int?,classEnded: freezed == classEnded ? _self.classEnded : classEnded // ignore: cast_nullable_to_non_nullable
as int?,send: null == send ? _self.send : send // ignore: cast_nullable_to_non_nullable
as SendStatus,sendFailure: freezed == sendFailure ? _self.sendFailure : sendFailure // ignore: cast_nullable_to_non_nullable
as Failure?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as MarkResult?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionRegisterCopyWith<$Res>? get register {
    if (_self.register == null) {
    return null;
  }

  return $SessionRegisterCopyWith<$Res>(_self.register!, (value) {
    return _then(_self.copyWith(register: value));
  });
}/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get refreshFailure {
    if (_self.refreshFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.refreshFailure!, (value) {
    return _then(_self.copyWith(refreshFailure: value));
  });
}/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get sendFailure {
    if (_self.sendFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.sendFailure!, (value) {
    return _then(_self.copyWith(sendFailure: value));
  });
}/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarkResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $MarkResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
