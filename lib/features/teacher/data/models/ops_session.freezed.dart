// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ops_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpsSession {

 int get id;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt;@JsonKey(name: 'group_name') String get groupName;@JsonKey(name: 'course_name') String? get courseName; String get kind;/// `regular` (counts in the subject's %), `support` or `assessment`.
 String get pool; String get period; String? get room; String? get teacher;@JsonKey(name: 'is_online') bool get isOnline;/// The rota's marker for the day, by name (for display only).
 String? get marker;/// What the caller may do with this class's register: `adm` (any
/// class), `marker` (on its rota that day) or `null` (read only).
@JsonKey(name: 'your_role') String? get yourRole; String get state;@JsonKey(name: 'roster_size') int get rosterSize; Map<String, int> get tally;@JsonKey(name: 'actual_start') String? get actualStart;@JsonKey(name: 'actual_end') String? get actualEnd;@JsonKey(name: 'cancellation_reason') String get cancellationReason;
/// Create a copy of OpsSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpsSessionCopyWith<OpsSession> get copyWith => _$OpsSessionCopyWithImpl<OpsSession>(this as OpsSession, _$identity);

  /// Serializes this OpsSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OpsSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpsSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.groupName, _this.groupName) || other.groupName == _this.groupName)&&(identical(other.courseName, _this.courseName) || other.courseName == _this.courseName)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.pool, _this.pool) || other.pool == _this.pool)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.teacher, _this.teacher) || other.teacher == _this.teacher)&&(identical(other.isOnline, _this.isOnline) || other.isOnline == _this.isOnline)&&(identical(other.marker, _this.marker) || other.marker == _this.marker)&&(identical(other.yourRole, _this.yourRole) || other.yourRole == _this.yourRole)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.rosterSize, _this.rosterSize) || other.rosterSize == _this.rosterSize)&&const DeepCollectionEquality().equals(other.tally, _this.tally)&&(identical(other.actualStart, _this.actualStart) || other.actualStart == _this.actualStart)&&(identical(other.actualEnd, _this.actualEnd) || other.actualEnd == _this.actualEnd)&&(identical(other.cancellationReason, _this.cancellationReason) || other.cancellationReason == _this.cancellationReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OpsSession;
  return Object.hashAll([runtimeType,_this.id,_this.startsAt,_this.endsAt,_this.groupName,_this.courseName,_this.kind,_this.pool,_this.period,_this.room,_this.teacher,_this.isOnline,_this.marker,_this.yourRole,_this.state,_this.rosterSize,const DeepCollectionEquality().hash(_this.tally),_this.actualStart,_this.actualEnd,_this.cancellationReason]);
}

@override
String toString() {
  final _this = this as OpsSession;
  return 'OpsSession(id: ${_this.id}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, groupName: ${_this.groupName}, courseName: ${_this.courseName}, kind: ${_this.kind}, pool: ${_this.pool}, period: ${_this.period}, room: ${_this.room}, teacher: ${_this.teacher}, isOnline: ${_this.isOnline}, marker: ${_this.marker}, yourRole: ${_this.yourRole}, state: ${_this.state}, rosterSize: ${_this.rosterSize}, tally: ${_this.tally}, actualStart: ${_this.actualStart}, actualEnd: ${_this.actualEnd}, cancellationReason: ${_this.cancellationReason})';
}


}

/// @nodoc
abstract mixin class $OpsSessionCopyWith<$Res>  {
  factory $OpsSessionCopyWith(OpsSession value, $Res Function(OpsSession) _then) = _$OpsSessionCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt,@JsonKey(name: 'group_name') String groupName,@JsonKey(name: 'course_name') String? courseName, String kind, String pool, String period, String? room, String? teacher,@JsonKey(name: 'is_online') bool isOnline, String? marker,@JsonKey(name: 'your_role') String? yourRole, String state,@JsonKey(name: 'roster_size') int rosterSize, Map<String, int> tally,@JsonKey(name: 'actual_start') String? actualStart,@JsonKey(name: 'actual_end') String? actualEnd,@JsonKey(name: 'cancellation_reason') String cancellationReason
});




}
/// @nodoc
class _$OpsSessionCopyWithImpl<$Res>
    implements $OpsSessionCopyWith<$Res> {
  _$OpsSessionCopyWithImpl(this._self, this._then);

  final OpsSession _self;
  final $Res Function(OpsSession) _then;

/// Create a copy of OpsSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startsAt = null,Object? endsAt = null,Object? groupName = null,Object? courseName = freezed,Object? kind = null,Object? pool = null,Object? period = null,Object? room = freezed,Object? teacher = freezed,Object? isOnline = null,Object? marker = freezed,Object? yourRole = freezed,Object? state = null,Object? rosterSize = null,Object? tally = null,Object? actualStart = freezed,Object? actualEnd = freezed,Object? cancellationReason = null,}) {
  return _then(OpsSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,courseName: freezed == courseName ? _self.courseName : courseName // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,pool: null == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,marker: freezed == marker ? _self.marker : marker // ignore: cast_nullable_to_non_nullable
as String?,yourRole: freezed == yourRole ? _self.yourRole : yourRole // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,rosterSize: null == rosterSize ? _self.rosterSize : rosterSize // ignore: cast_nullable_to_non_nullable
as int,tally: null == tally ? _self.tally : tally // ignore: cast_nullable_to_non_nullable
as Map<String, int>,actualStart: freezed == actualStart ? _self.actualStart : actualStart // ignore: cast_nullable_to_non_nullable
as String?,actualEnd: freezed == actualEnd ? _self.actualEnd : actualEnd // ignore: cast_nullable_to_non_nullable
as String?,cancellationReason: null == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OpsSession].
extension OpsSessionPatterns on OpsSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpsSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpsSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpsSession value)  $default,){
final _that = this;
switch (_that) {
case _OpsSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpsSession value)?  $default,){
final _that = this;
switch (_that) {
case _OpsSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt, @JsonKey(name: 'group_name')  String groupName, @JsonKey(name: 'course_name')  String? courseName,  String kind,  String pool,  String period,  String? room,  String? teacher, @JsonKey(name: 'is_online')  bool isOnline,  String? marker, @JsonKey(name: 'your_role')  String? yourRole,  String state, @JsonKey(name: 'roster_size')  int rosterSize,  Map<String, int> tally, @JsonKey(name: 'actual_start')  String? actualStart, @JsonKey(name: 'actual_end')  String? actualEnd, @JsonKey(name: 'cancellation_reason')  String cancellationReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpsSession() when $default != null:
return $default(_that.id,_that.startsAt,_that.endsAt,_that.groupName,_that.courseName,_that.kind,_that.pool,_that.period,_that.room,_that.teacher,_that.isOnline,_that.marker,_that.yourRole,_that.state,_that.rosterSize,_that.tally,_that.actualStart,_that.actualEnd,_that.cancellationReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt, @JsonKey(name: 'group_name')  String groupName, @JsonKey(name: 'course_name')  String? courseName,  String kind,  String pool,  String period,  String? room,  String? teacher, @JsonKey(name: 'is_online')  bool isOnline,  String? marker, @JsonKey(name: 'your_role')  String? yourRole,  String state, @JsonKey(name: 'roster_size')  int rosterSize,  Map<String, int> tally, @JsonKey(name: 'actual_start')  String? actualStart, @JsonKey(name: 'actual_end')  String? actualEnd, @JsonKey(name: 'cancellation_reason')  String cancellationReason)  $default,) {final _that = this;
switch (_that) {
case _OpsSession():
return $default(_that.id,_that.startsAt,_that.endsAt,_that.groupName,_that.courseName,_that.kind,_that.pool,_that.period,_that.room,_that.teacher,_that.isOnline,_that.marker,_that.yourRole,_that.state,_that.rosterSize,_that.tally,_that.actualStart,_that.actualEnd,_that.cancellationReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt, @JsonKey(name: 'group_name')  String groupName, @JsonKey(name: 'course_name')  String? courseName,  String kind,  String pool,  String period,  String? room,  String? teacher, @JsonKey(name: 'is_online')  bool isOnline,  String? marker, @JsonKey(name: 'your_role')  String? yourRole,  String state, @JsonKey(name: 'roster_size')  int rosterSize,  Map<String, int> tally, @JsonKey(name: 'actual_start')  String? actualStart, @JsonKey(name: 'actual_end')  String? actualEnd, @JsonKey(name: 'cancellation_reason')  String cancellationReason)?  $default,) {final _that = this;
switch (_that) {
case _OpsSession() when $default != null:
return $default(_that.id,_that.startsAt,_that.endsAt,_that.groupName,_that.courseName,_that.kind,_that.pool,_that.period,_that.room,_that.teacher,_that.isOnline,_that.marker,_that.yourRole,_that.state,_that.rosterSize,_that.tally,_that.actualStart,_that.actualEnd,_that.cancellationReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpsSession extends OpsSession {
  const _OpsSession({required this.id, @JsonKey(name: 'starts_at') required this.startsAt, @JsonKey(name: 'ends_at') required this.endsAt, @JsonKey(name: 'group_name') this.groupName = '', @JsonKey(name: 'course_name') this.courseName, this.kind = '', this.pool = 'regular', this.period = '', this.room, this.teacher, @JsonKey(name: 'is_online') this.isOnline = false, this.marker, @JsonKey(name: 'your_role') this.yourRole, this.state = 'unmarked', @JsonKey(name: 'roster_size') this.rosterSize = 0,  Map<String, int> tally = const <String, int>{}, @JsonKey(name: 'actual_start') this.actualStart, @JsonKey(name: 'actual_end') this.actualEnd, @JsonKey(name: 'cancellation_reason') this.cancellationReason = ''}): _tally = tally,super._();
  factory _OpsSession.fromJson(Map<String, dynamic> json) => _$OpsSessionFromJson(json);

@override final  int id;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
@override@JsonKey(name: 'group_name') final  String groupName;
@override@JsonKey(name: 'course_name') final  String? courseName;
@override@JsonKey() final  String kind;
/// `regular` (counts in the subject's %), `support` or `assessment`.
@override@JsonKey() final  String pool;
@override@JsonKey() final  String period;
@override final  String? room;
@override final  String? teacher;
@override@JsonKey(name: 'is_online') final  bool isOnline;
/// The rota's marker for the day, by name (for display only).
@override final  String? marker;
/// What the caller may do with this class's register: `adm` (any
/// class), `marker` (on its rota that day) or `null` (read only).
@override@JsonKey(name: 'your_role') final  String? yourRole;
@override@JsonKey() final  String state;
@override@JsonKey(name: 'roster_size') final  int rosterSize;
 final  Map<String, int> _tally;
@override@JsonKey() Map<String, int> get tally {
  if (_tally is EqualUnmodifiableMapView) return _tally;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tally);
}

@override@JsonKey(name: 'actual_start') final  String? actualStart;
@override@JsonKey(name: 'actual_end') final  String? actualEnd;
@override@JsonKey(name: 'cancellation_reason') final  String cancellationReason;

/// Create a copy of OpsSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpsSessionCopyWith<_OpsSession> get copyWith => __$OpsSessionCopyWithImpl<_OpsSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpsSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpsSession&&(identical(other.id, id) || other.id == id)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.courseName, courseName) || other.courseName == courseName)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.pool, pool) || other.pool == pool)&&(identical(other.period, period) || other.period == period)&&(identical(other.room, room) || other.room == room)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.marker, marker) || other.marker == marker)&&(identical(other.yourRole, yourRole) || other.yourRole == yourRole)&&(identical(other.state, state) || other.state == state)&&(identical(other.rosterSize, rosterSize) || other.rosterSize == rosterSize)&&const DeepCollectionEquality().equals(other.tally, _tally)&&(identical(other.actualStart, actualStart) || other.actualStart == actualStart)&&(identical(other.actualEnd, actualEnd) || other.actualEnd == actualEnd)&&(identical(other.cancellationReason, cancellationReason) || other.cancellationReason == cancellationReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,startsAt,endsAt,groupName,courseName,kind,pool,period,room,teacher,isOnline,marker,yourRole,state,rosterSize,const DeepCollectionEquality().hash(_tally),actualStart,actualEnd,cancellationReason]);
}

@override
String toString() {
    return 'OpsSession(id: $id, startsAt: $startsAt, endsAt: $endsAt, groupName: $groupName, courseName: $courseName, kind: $kind, pool: $pool, period: $period, room: $room, teacher: $teacher, isOnline: $isOnline, marker: $marker, yourRole: $yourRole, state: $state, rosterSize: $rosterSize, tally: $tally, actualStart: $actualStart, actualEnd: $actualEnd, cancellationReason: $cancellationReason)';
}


}

/// @nodoc
abstract mixin class _$OpsSessionCopyWith<$Res> implements $OpsSessionCopyWith<$Res> {
  factory _$OpsSessionCopyWith(_OpsSession value, $Res Function(_OpsSession) _then) = __$OpsSessionCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt,@JsonKey(name: 'group_name') String groupName,@JsonKey(name: 'course_name') String? courseName, String kind, String pool, String period, String? room, String? teacher,@JsonKey(name: 'is_online') bool isOnline, String? marker,@JsonKey(name: 'your_role') String? yourRole, String state,@JsonKey(name: 'roster_size') int rosterSize, Map<String, int> tally,@JsonKey(name: 'actual_start') String? actualStart,@JsonKey(name: 'actual_end') String? actualEnd,@JsonKey(name: 'cancellation_reason') String cancellationReason
});




}
/// @nodoc
class __$OpsSessionCopyWithImpl<$Res>
    implements _$OpsSessionCopyWith<$Res> {
  __$OpsSessionCopyWithImpl(this._self, this._then);

  final _OpsSession _self;
  final $Res Function(_OpsSession) _then;

/// Create a copy of OpsSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startsAt = null,Object? endsAt = null,Object? groupName = null,Object? courseName = freezed,Object? kind = null,Object? pool = null,Object? period = null,Object? room = freezed,Object? teacher = freezed,Object? isOnline = null,Object? marker = freezed,Object? yourRole = freezed,Object? state = null,Object? rosterSize = null,Object? tally = null,Object? actualStart = freezed,Object? actualEnd = freezed,Object? cancellationReason = null,}) {
  return _then(_OpsSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,courseName: freezed == courseName ? _self.courseName : courseName // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,pool: null == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,marker: freezed == marker ? _self.marker : marker // ignore: cast_nullable_to_non_nullable
as String?,yourRole: freezed == yourRole ? _self.yourRole : yourRole // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,rosterSize: null == rosterSize ? _self.rosterSize : rosterSize // ignore: cast_nullable_to_non_nullable
as int,tally: null == tally ? _self._tally : tally // ignore: cast_nullable_to_non_nullable
as Map<String, int>,actualStart: freezed == actualStart ? _self.actualStart : actualStart // ignore: cast_nullable_to_non_nullable
as String?,actualEnd: freezed == actualEnd ? _self.actualEnd : actualEnd // ignore: cast_nullable_to_non_nullable
as String?,cancellationReason: null == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SessionsDay {

 String get date;@JsonKey(name: 'day_status') String get dayStatus; List<OpsSession> get sessions;
/// Create a copy of SessionsDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionsDayCopyWith<SessionsDay> get copyWith => _$SessionsDayCopyWithImpl<SessionsDay>(this as SessionsDay, _$identity);

  /// Serializes this SessionsDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionsDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionsDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.dayStatus, _this.dayStatus) || other.dayStatus == _this.dayStatus)&&const DeepCollectionEquality().equals(other.sessions, _this.sessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionsDay;
  return Object.hash(runtimeType,_this.date,_this.dayStatus,const DeepCollectionEquality().hash(_this.sessions));
}

@override
String toString() {
  final _this = this as SessionsDay;
  return 'SessionsDay(date: ${_this.date}, dayStatus: ${_this.dayStatus}, sessions: ${_this.sessions})';
}


}

/// @nodoc
abstract mixin class $SessionsDayCopyWith<$Res>  {
  factory $SessionsDayCopyWith(SessionsDay value, $Res Function(SessionsDay) _then) = _$SessionsDayCopyWithImpl;
@useResult
$Res call({
 String date,@JsonKey(name: 'day_status') String dayStatus, List<OpsSession> sessions
});




}
/// @nodoc
class _$SessionsDayCopyWithImpl<$Res>
    implements $SessionsDayCopyWith<$Res> {
  _$SessionsDayCopyWithImpl(this._self, this._then);

  final SessionsDay _self;
  final $Res Function(SessionsDay) _then;

/// Create a copy of SessionsDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? dayStatus = null,Object? sessions = null,}) {
  return _then(SessionsDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dayStatus: null == dayStatus ? _self.dayStatus : dayStatus // ignore: cast_nullable_to_non_nullable
as String,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<OpsSession>,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionsDay].
extension SessionsDayPatterns on SessionsDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionsDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionsDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionsDay value)  $default,){
final _that = this;
switch (_that) {
case _SessionsDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionsDay value)?  $default,){
final _that = this;
switch (_that) {
case _SessionsDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'day_status')  String dayStatus,  List<OpsSession> sessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionsDay() when $default != null:
return $default(_that.date,_that.dayStatus,_that.sessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'day_status')  String dayStatus,  List<OpsSession> sessions)  $default,) {final _that = this;
switch (_that) {
case _SessionsDay():
return $default(_that.date,_that.dayStatus,_that.sessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date, @JsonKey(name: 'day_status')  String dayStatus,  List<OpsSession> sessions)?  $default,) {final _that = this;
switch (_that) {
case _SessionsDay() when $default != null:
return $default(_that.date,_that.dayStatus,_that.sessions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionsDay implements SessionsDay {
  const _SessionsDay({required this.date, @JsonKey(name: 'day_status') this.dayStatus = 'open',  List<OpsSession> sessions = const <OpsSession>[]}): _sessions = sessions;
  factory _SessionsDay.fromJson(Map<String, dynamic> json) => _$SessionsDayFromJson(json);

@override final  String date;
@override@JsonKey(name: 'day_status') final  String dayStatus;
 final  List<OpsSession> _sessions;
@override@JsonKey() List<OpsSession> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}


/// Create a copy of SessionsDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionsDayCopyWith<_SessionsDay> get copyWith => __$SessionsDayCopyWithImpl<_SessionsDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionsDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionsDay&&(identical(other.date, date) || other.date == date)&&(identical(other.dayStatus, dayStatus) || other.dayStatus == dayStatus)&&const DeepCollectionEquality().equals(other.sessions, _sessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,dayStatus,const DeepCollectionEquality().hash(_sessions));
}

@override
String toString() {
    return 'SessionsDay(date: $date, dayStatus: $dayStatus, sessions: $sessions)';
}


}

/// @nodoc
abstract mixin class _$SessionsDayCopyWith<$Res> implements $SessionsDayCopyWith<$Res> {
  factory _$SessionsDayCopyWith(_SessionsDay value, $Res Function(_SessionsDay) _then) = __$SessionsDayCopyWithImpl;
@override @useResult
$Res call({
 String date,@JsonKey(name: 'day_status') String dayStatus, List<OpsSession> sessions
});




}
/// @nodoc
class __$SessionsDayCopyWithImpl<$Res>
    implements _$SessionsDayCopyWith<$Res> {
  __$SessionsDayCopyWithImpl(this._self, this._then);

  final _SessionsDay _self;
  final $Res Function(_SessionsDay) _then;

/// Create a copy of SessionsDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? dayStatus = null,Object? sessions = null,}) {
  return _then(_SessionsDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dayStatus: null == dayStatus ? _self.dayStatus : dayStatus // ignore: cast_nullable_to_non_nullable
as String,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<OpsSession>,
  ));
}


}

// dart format on
