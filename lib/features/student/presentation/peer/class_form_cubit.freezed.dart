// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'class_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClassFormState {

 int? get approval; String get title; int? get period; RoomOption? get room; DateTime? get startsOn; DateTime? get until; String get capacity; bool get sending; Map<String, ClassFormProblem> get problems;/// The server's refusal (room taken, a clash with the tutor's own
/// class, a closed day…), in its own words.
 String? get serverError; Failure? get failure;/// The class as created; the page closes with it.
 PeerClassRow? get created;
/// Create a copy of ClassFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClassFormStateCopyWith<ClassFormState> get copyWith => _$ClassFormStateCopyWithImpl<ClassFormState>(this as ClassFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ClassFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClassFormState&&(identical(other.approval, _this.approval) || other.approval == _this.approval)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.until, _this.until) || other.until == _this.until)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&const DeepCollectionEquality().equals(other.problems, _this.problems)&&(identical(other.serverError, _this.serverError) || other.serverError == _this.serverError)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.created, _this.created) || other.created == _this.created));
}


@override
int get hashCode {
  final _this = this as ClassFormState;
  return Object.hash(runtimeType,_this.approval,_this.title,_this.period,_this.room,_this.startsOn,_this.until,_this.capacity,_this.sending,const DeepCollectionEquality().hash(_this.problems),_this.serverError,_this.failure,_this.created);
}

@override
String toString() {
  final _this = this as ClassFormState;
  return 'ClassFormState(approval: ${_this.approval}, title: ${_this.title}, period: ${_this.period}, room: ${_this.room}, startsOn: ${_this.startsOn}, until: ${_this.until}, capacity: ${_this.capacity}, sending: ${_this.sending}, problems: ${_this.problems}, serverError: ${_this.serverError}, failure: ${_this.failure}, created: ${_this.created})';
}


}

/// @nodoc
abstract mixin class $ClassFormStateCopyWith<$Res>  {
  factory $ClassFormStateCopyWith(ClassFormState value, $Res Function(ClassFormState) _then) = _$ClassFormStateCopyWithImpl;
@useResult
$Res call({
 int? approval, String title, int? period, RoomOption? room, DateTime? startsOn, DateTime? until, String capacity, bool sending, Map<String, ClassFormProblem> problems, String? serverError, Failure? failure, PeerClassRow? created
});


$RoomOptionCopyWith<$Res>? get room;$FailureCopyWith<$Res>? get failure;$PeerClassRowCopyWith<$Res>? get created;

}
/// @nodoc
class _$ClassFormStateCopyWithImpl<$Res>
    implements $ClassFormStateCopyWith<$Res> {
  _$ClassFormStateCopyWithImpl(this._self, this._then);

  final ClassFormState _self;
  final $Res Function(ClassFormState) _then;

/// Create a copy of ClassFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? approval = freezed,Object? title = null,Object? period = freezed,Object? room = freezed,Object? startsOn = freezed,Object? until = freezed,Object? capacity = null,Object? sending = null,Object? problems = null,Object? serverError = freezed,Object? failure = freezed,Object? created = freezed,}) {
  return _then(ClassFormState(
approval: freezed == approval ? _self.approval : approval // ignore: cast_nullable_to_non_nullable
as int?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as int?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as RoomOption?,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as String,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as Map<String, ClassFormProblem>,serverError: freezed == serverError ? _self.serverError : serverError // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as PeerClassRow?,
  ));
}
/// Create a copy of ClassFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoomOptionCopyWith<$Res>? get room {
    if (_self.room == null) {
    return null;
  }

  return $RoomOptionCopyWith<$Res>(_self.room!, (value) {
    return _then(_self.copyWith(room: value));
  });
}/// Create a copy of ClassFormState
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
}/// Create a copy of ClassFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerClassRowCopyWith<$Res>? get created {
    if (_self.created == null) {
    return null;
  }

  return $PeerClassRowCopyWith<$Res>(_self.created!, (value) {
    return _then(_self.copyWith(created: value));
  });
}
}


/// Adds pattern-matching-related methods to [ClassFormState].
extension ClassFormStatePatterns on ClassFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClassFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClassFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClassFormState value)  $default,){
final _that = this;
switch (_that) {
case _ClassFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClassFormState value)?  $default,){
final _that = this;
switch (_that) {
case _ClassFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? approval,  String title,  int? period,  RoomOption? room,  DateTime? startsOn,  DateTime? until,  String capacity,  bool sending,  Map<String, ClassFormProblem> problems,  String? serverError,  Failure? failure,  PeerClassRow? created)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClassFormState() when $default != null:
return $default(_that.approval,_that.title,_that.period,_that.room,_that.startsOn,_that.until,_that.capacity,_that.sending,_that.problems,_that.serverError,_that.failure,_that.created);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? approval,  String title,  int? period,  RoomOption? room,  DateTime? startsOn,  DateTime? until,  String capacity,  bool sending,  Map<String, ClassFormProblem> problems,  String? serverError,  Failure? failure,  PeerClassRow? created)  $default,) {final _that = this;
switch (_that) {
case _ClassFormState():
return $default(_that.approval,_that.title,_that.period,_that.room,_that.startsOn,_that.until,_that.capacity,_that.sending,_that.problems,_that.serverError,_that.failure,_that.created);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? approval,  String title,  int? period,  RoomOption? room,  DateTime? startsOn,  DateTime? until,  String capacity,  bool sending,  Map<String, ClassFormProblem> problems,  String? serverError,  Failure? failure,  PeerClassRow? created)?  $default,) {final _that = this;
switch (_that) {
case _ClassFormState() when $default != null:
return $default(_that.approval,_that.title,_that.period,_that.room,_that.startsOn,_that.until,_that.capacity,_that.sending,_that.problems,_that.serverError,_that.failure,_that.created);case _:
  return null;

}
}

}

/// @nodoc


class _ClassFormState implements ClassFormState {
  const _ClassFormState({this.approval, this.title = '', this.period, this.room, this.startsOn, this.until, this.capacity = '', this.sending = false,  Map<String, ClassFormProblem> problems = const <String, ClassFormProblem>{}, this.serverError, this.failure, this.created}): _problems = problems;
  

@override final  int? approval;
@override@JsonKey() final  String title;
@override final  int? period;
@override final  RoomOption? room;
@override final  DateTime? startsOn;
@override final  DateTime? until;
@override@JsonKey() final  String capacity;
@override@JsonKey() final  bool sending;
 final  Map<String, ClassFormProblem> _problems;
@override@JsonKey() Map<String, ClassFormProblem> get problems {
  if (_problems is EqualUnmodifiableMapView) return _problems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_problems);
}

/// The server's refusal (room taken, a clash with the tutor's own
/// class, a closed day…), in its own words.
@override final  String? serverError;
@override final  Failure? failure;
/// The class as created; the page closes with it.
@override final  PeerClassRow? created;

/// Create a copy of ClassFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClassFormStateCopyWith<_ClassFormState> get copyWith => __$ClassFormStateCopyWithImpl<_ClassFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClassFormState&&(identical(other.approval, approval) || other.approval == approval)&&(identical(other.title, title) || other.title == title)&&(identical(other.period, period) || other.period == period)&&(identical(other.room, room) || other.room == room)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.until, until) || other.until == until)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.sending, sending) || other.sending == sending)&&const DeepCollectionEquality().equals(other.problems, _problems)&&(identical(other.serverError, serverError) || other.serverError == serverError)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.created, created) || other.created == created));
}


@override
int get hashCode {
    return Object.hash(runtimeType,approval,title,period,room,startsOn,until,capacity,sending,const DeepCollectionEquality().hash(_problems),serverError,failure,created);
}

@override
String toString() {
    return 'ClassFormState(approval: $approval, title: $title, period: $period, room: $room, startsOn: $startsOn, until: $until, capacity: $capacity, sending: $sending, problems: $problems, serverError: $serverError, failure: $failure, created: $created)';
}


}

/// @nodoc
abstract mixin class _$ClassFormStateCopyWith<$Res> implements $ClassFormStateCopyWith<$Res> {
  factory _$ClassFormStateCopyWith(_ClassFormState value, $Res Function(_ClassFormState) _then) = __$ClassFormStateCopyWithImpl;
@override @useResult
$Res call({
 int? approval, String title, int? period, RoomOption? room, DateTime? startsOn, DateTime? until, String capacity, bool sending, Map<String, ClassFormProblem> problems, String? serverError, Failure? failure, PeerClassRow? created
});


@override $RoomOptionCopyWith<$Res>? get room;@override $FailureCopyWith<$Res>? get failure;@override $PeerClassRowCopyWith<$Res>? get created;

}
/// @nodoc
class __$ClassFormStateCopyWithImpl<$Res>
    implements _$ClassFormStateCopyWith<$Res> {
  __$ClassFormStateCopyWithImpl(this._self, this._then);

  final _ClassFormState _self;
  final $Res Function(_ClassFormState) _then;

/// Create a copy of ClassFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? approval = freezed,Object? title = null,Object? period = freezed,Object? room = freezed,Object? startsOn = freezed,Object? until = freezed,Object? capacity = null,Object? sending = null,Object? problems = null,Object? serverError = freezed,Object? failure = freezed,Object? created = freezed,}) {
  return _then(_ClassFormState(
approval: freezed == approval ? _self.approval : approval // ignore: cast_nullable_to_non_nullable
as int?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as int?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as RoomOption?,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as String,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,problems: null == problems ? _self._problems : problems // ignore: cast_nullable_to_non_nullable
as Map<String, ClassFormProblem>,serverError: freezed == serverError ? _self.serverError : serverError // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as PeerClassRow?,
  ));
}

/// Create a copy of ClassFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoomOptionCopyWith<$Res>? get room {
    if (_self.room == null) {
    return null;
  }

  return $RoomOptionCopyWith<$Res>(_self.room!, (value) {
    return _then(_self.copyWith(room: value));
  });
}/// Create a copy of ClassFormState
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
}/// Create a copy of ClassFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerClassRowCopyWith<$Res>? get created {
    if (_self.created == null) {
    return null;
  }

  return $PeerClassRowCopyWith<$Res>(_self.created!, (value) {
    return _then(_self.copyWith(created: value));
  });
}
}

// dart format on
