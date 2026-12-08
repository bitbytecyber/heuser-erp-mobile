// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'office_rows.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OfficeSession {

 int get application; String get kind; int? get id; String get name; String get reference; String get level; String? get at; int get minutes; String get state; SessionWho? get who; String get bucket; String get outcome; bool get locked; String? get sport;
/// Create a copy of OfficeSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficeSessionCopyWith<OfficeSession> get copyWith => _$OfficeSessionCopyWithImpl<OfficeSession>(this as OfficeSession, _$identity);

  /// Serializes this OfficeSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OfficeSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeSession&&(identical(other.application, _this.application) || other.application == _this.application)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.who, _this.who) || other.who == _this.who)&&(identical(other.bucket, _this.bucket) || other.bucket == _this.bucket)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.locked, _this.locked) || other.locked == _this.locked)&&(identical(other.sport, _this.sport) || other.sport == _this.sport));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OfficeSession;
  return Object.hash(runtimeType,_this.application,_this.kind,_this.id,_this.name,_this.reference,_this.level,_this.at,_this.minutes,_this.state,_this.who,_this.bucket,_this.outcome,_this.locked,_this.sport);
}

@override
String toString() {
  final _this = this as OfficeSession;
  return 'OfficeSession(application: ${_this.application}, kind: ${_this.kind}, id: ${_this.id}, name: ${_this.name}, reference: ${_this.reference}, level: ${_this.level}, at: ${_this.at}, minutes: ${_this.minutes}, state: ${_this.state}, who: ${_this.who}, bucket: ${_this.bucket}, outcome: ${_this.outcome}, locked: ${_this.locked}, sport: ${_this.sport})';
}


}

/// @nodoc
abstract mixin class $OfficeSessionCopyWith<$Res>  {
  factory $OfficeSessionCopyWith(OfficeSession value, $Res Function(OfficeSession) _then) = _$OfficeSessionCopyWithImpl;
@useResult
$Res call({
 int application, String kind, int? id, String name, String reference, String level, String? at, int minutes, String state, SessionWho? who, String bucket, String outcome, bool locked, String? sport
});


$SessionWhoCopyWith<$Res>? get who;

}
/// @nodoc
class _$OfficeSessionCopyWithImpl<$Res>
    implements $OfficeSessionCopyWith<$Res> {
  _$OfficeSessionCopyWithImpl(this._self, this._then);

  final OfficeSession _self;
  final $Res Function(OfficeSession) _then;

/// Create a copy of OfficeSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? application = null,Object? kind = null,Object? id = freezed,Object? name = null,Object? reference = null,Object? level = null,Object? at = freezed,Object? minutes = null,Object? state = null,Object? who = freezed,Object? bucket = null,Object? outcome = null,Object? locked = null,Object? sport = freezed,}) {
  return _then(OfficeSession(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,who: freezed == who ? _self.who : who // ignore: cast_nullable_to_non_nullable
as SessionWho?,bucket: null == bucket ? _self.bucket : bucket // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,sport: freezed == sport ? _self.sport : sport // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OfficeSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionWhoCopyWith<$Res>? get who {
    if (_self.who == null) {
    return null;
  }

  return $SessionWhoCopyWith<$Res>(_self.who!, (value) {
    return _then(_self.copyWith(who: value));
  });
}
}


/// Adds pattern-matching-related methods to [OfficeSession].
extension OfficeSessionPatterns on OfficeSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfficeSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfficeSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfficeSession value)  $default,){
final _that = this;
switch (_that) {
case _OfficeSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfficeSession value)?  $default,){
final _that = this;
switch (_that) {
case _OfficeSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int application,  String kind,  int? id,  String name,  String reference,  String level,  String? at,  int minutes,  String state,  SessionWho? who,  String bucket,  String outcome,  bool locked,  String? sport)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfficeSession() when $default != null:
return $default(_that.application,_that.kind,_that.id,_that.name,_that.reference,_that.level,_that.at,_that.minutes,_that.state,_that.who,_that.bucket,_that.outcome,_that.locked,_that.sport);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int application,  String kind,  int? id,  String name,  String reference,  String level,  String? at,  int minutes,  String state,  SessionWho? who,  String bucket,  String outcome,  bool locked,  String? sport)  $default,) {final _that = this;
switch (_that) {
case _OfficeSession():
return $default(_that.application,_that.kind,_that.id,_that.name,_that.reference,_that.level,_that.at,_that.minutes,_that.state,_that.who,_that.bucket,_that.outcome,_that.locked,_that.sport);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int application,  String kind,  int? id,  String name,  String reference,  String level,  String? at,  int minutes,  String state,  SessionWho? who,  String bucket,  String outcome,  bool locked,  String? sport)?  $default,) {final _that = this;
switch (_that) {
case _OfficeSession() when $default != null:
return $default(_that.application,_that.kind,_that.id,_that.name,_that.reference,_that.level,_that.at,_that.minutes,_that.state,_that.who,_that.bucket,_that.outcome,_that.locked,_that.sport);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfficeSession implements OfficeSession {
  const _OfficeSession({required this.application, this.kind = 'interview', this.id, this.name = '', this.reference = '', this.level = '', this.at, this.minutes = 30, this.state = '', this.who, this.bucket = '', this.outcome = '', this.locked = false, this.sport});
  factory _OfficeSession.fromJson(Map<String, dynamic> json) => _$OfficeSessionFromJson(json);

@override final  int application;
@override@JsonKey() final  String kind;
@override final  int? id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String reference;
@override@JsonKey() final  String level;
@override final  String? at;
@override@JsonKey() final  int minutes;
@override@JsonKey() final  String state;
@override final  SessionWho? who;
@override@JsonKey() final  String bucket;
@override@JsonKey() final  String outcome;
@override@JsonKey() final  bool locked;
@override final  String? sport;

/// Create a copy of OfficeSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfficeSessionCopyWith<_OfficeSession> get copyWith => __$OfficeSessionCopyWithImpl<_OfficeSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfficeSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfficeSession&&(identical(other.application, application) || other.application == application)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.level, level) || other.level == level)&&(identical(other.at, at) || other.at == at)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.state, state) || other.state == state)&&(identical(other.who, who) || other.who == who)&&(identical(other.bucket, bucket) || other.bucket == bucket)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.locked, locked) || other.locked == locked)&&(identical(other.sport, sport) || other.sport == sport));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,application,kind,id,name,reference,level,at,minutes,state,who,bucket,outcome,locked,sport);
}

@override
String toString() {
    return 'OfficeSession(application: $application, kind: $kind, id: $id, name: $name, reference: $reference, level: $level, at: $at, minutes: $minutes, state: $state, who: $who, bucket: $bucket, outcome: $outcome, locked: $locked, sport: $sport)';
}


}

/// @nodoc
abstract mixin class _$OfficeSessionCopyWith<$Res> implements $OfficeSessionCopyWith<$Res> {
  factory _$OfficeSessionCopyWith(_OfficeSession value, $Res Function(_OfficeSession) _then) = __$OfficeSessionCopyWithImpl;
@override @useResult
$Res call({
 int application, String kind, int? id, String name, String reference, String level, String? at, int minutes, String state, SessionWho? who, String bucket, String outcome, bool locked, String? sport
});


@override $SessionWhoCopyWith<$Res>? get who;

}
/// @nodoc
class __$OfficeSessionCopyWithImpl<$Res>
    implements _$OfficeSessionCopyWith<$Res> {
  __$OfficeSessionCopyWithImpl(this._self, this._then);

  final _OfficeSession _self;
  final $Res Function(_OfficeSession) _then;

/// Create a copy of OfficeSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? application = null,Object? kind = null,Object? id = freezed,Object? name = null,Object? reference = null,Object? level = null,Object? at = freezed,Object? minutes = null,Object? state = null,Object? who = freezed,Object? bucket = null,Object? outcome = null,Object? locked = null,Object? sport = freezed,}) {
  return _then(_OfficeSession(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,who: freezed == who ? _self.who : who // ignore: cast_nullable_to_non_nullable
as SessionWho?,bucket: null == bucket ? _self.bucket : bucket // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,sport: freezed == sport ? _self.sport : sport // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OfficeSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionWhoCopyWith<$Res>? get who {
    if (_self.who == null) {
    return null;
  }

  return $SessionWhoCopyWith<$Res>(_self.who!, (value) {
    return _then(_self.copyWith(who: value));
  });
}
}


/// @nodoc
mixin _$SessionWho {

 int? get id; String get name;
/// Create a copy of SessionWho
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionWhoCopyWith<SessionWho> get copyWith => _$SessionWhoCopyWithImpl<SessionWho>(this as SessionWho, _$identity);

  /// Serializes this SessionWho to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionWho;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionWho&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionWho;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as SessionWho;
  return 'SessionWho(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $SessionWhoCopyWith<$Res>  {
  factory $SessionWhoCopyWith(SessionWho value, $Res Function(SessionWho) _then) = _$SessionWhoCopyWithImpl;
@useResult
$Res call({
 int? id, String name
});




}
/// @nodoc
class _$SessionWhoCopyWithImpl<$Res>
    implements $SessionWhoCopyWith<$Res> {
  _$SessionWhoCopyWithImpl(this._self, this._then);

  final SessionWho _self;
  final $Res Function(SessionWho) _then;

/// Create a copy of SessionWho
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,}) {
  return _then(SessionWho(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionWho].
extension SessionWhoPatterns on SessionWho {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionWho value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionWho() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionWho value)  $default,){
final _that = this;
switch (_that) {
case _SessionWho():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionWho value)?  $default,){
final _that = this;
switch (_that) {
case _SessionWho() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionWho() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name)  $default,) {final _that = this;
switch (_that) {
case _SessionWho():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _SessionWho() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionWho implements SessionWho {
  const _SessionWho({this.id, this.name = ''});
  factory _SessionWho.fromJson(Map<String, dynamic> json) => _$SessionWhoFromJson(json);

@override final  int? id;
@override@JsonKey() final  String name;

/// Create a copy of SessionWho
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionWhoCopyWith<_SessionWho> get copyWith => __$SessionWhoCopyWithImpl<_SessionWho>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionWhoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionWho&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'SessionWho(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$SessionWhoCopyWith<$Res> implements $SessionWhoCopyWith<$Res> {
  factory _$SessionWhoCopyWith(_SessionWho value, $Res Function(_SessionWho) _then) = __$SessionWhoCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name
});




}
/// @nodoc
class __$SessionWhoCopyWithImpl<$Res>
    implements _$SessionWhoCopyWith<$Res> {
  __$SessionWhoCopyWithImpl(this._self, this._then);

  final _SessionWho _self;
  final $Res Function(_SessionWho) _then;

/// Create a copy of SessionWho
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,}) {
  return _then(_SessionWho(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ApplicationRow {

 int get id; String get reference;@JsonKey(name: 'full_name') String get fullName; String get level; String get status;@JsonKey(name: 'status_label') String get statusLabel; String? get round; String? get school;@JsonKey(name: 'officer_name') String? get officerName;@JsonKey(name: 'submitted_at') String? get submittedAt;
/// Create a copy of ApplicationRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationRowCopyWith<ApplicationRow> get copyWith => _$ApplicationRowCopyWithImpl<ApplicationRow>(this as ApplicationRow, _$identity);

  /// Serializes this ApplicationRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApplicationRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.round, _this.round) || other.round == _this.round)&&(identical(other.school, _this.school) || other.school == _this.school)&&(identical(other.officerName, _this.officerName) || other.officerName == _this.officerName)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApplicationRow;
  return Object.hash(runtimeType,_this.id,_this.reference,_this.fullName,_this.level,_this.status,_this.statusLabel,_this.round,_this.school,_this.officerName,_this.submittedAt);
}

@override
String toString() {
  final _this = this as ApplicationRow;
  return 'ApplicationRow(id: ${_this.id}, reference: ${_this.reference}, fullName: ${_this.fullName}, level: ${_this.level}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, round: ${_this.round}, school: ${_this.school}, officerName: ${_this.officerName}, submittedAt: ${_this.submittedAt})';
}


}

/// @nodoc
abstract mixin class $ApplicationRowCopyWith<$Res>  {
  factory $ApplicationRowCopyWith(ApplicationRow value, $Res Function(ApplicationRow) _then) = _$ApplicationRowCopyWithImpl;
@useResult
$Res call({
 int id, String reference,@JsonKey(name: 'full_name') String fullName, String level, String status,@JsonKey(name: 'status_label') String statusLabel, String? round, String? school,@JsonKey(name: 'officer_name') String? officerName,@JsonKey(name: 'submitted_at') String? submittedAt
});




}
/// @nodoc
class _$ApplicationRowCopyWithImpl<$Res>
    implements $ApplicationRowCopyWith<$Res> {
  _$ApplicationRowCopyWithImpl(this._self, this._then);

  final ApplicationRow _self;
  final $Res Function(ApplicationRow) _then;

/// Create a copy of ApplicationRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reference = null,Object? fullName = null,Object? level = null,Object? status = null,Object? statusLabel = null,Object? round = freezed,Object? school = freezed,Object? officerName = freezed,Object? submittedAt = freezed,}) {
  return _then(ApplicationRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,round: freezed == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as String?,school: freezed == school ? _self.school : school // ignore: cast_nullable_to_non_nullable
as String?,officerName: freezed == officerName ? _self.officerName : officerName // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicationRow].
extension ApplicationRowPatterns on ApplicationRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationRow value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationRow value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String reference, @JsonKey(name: 'full_name')  String fullName,  String level,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String? round,  String? school, @JsonKey(name: 'officer_name')  String? officerName, @JsonKey(name: 'submitted_at')  String? submittedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicationRow() when $default != null:
return $default(_that.id,_that.reference,_that.fullName,_that.level,_that.status,_that.statusLabel,_that.round,_that.school,_that.officerName,_that.submittedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String reference, @JsonKey(name: 'full_name')  String fullName,  String level,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String? round,  String? school, @JsonKey(name: 'officer_name')  String? officerName, @JsonKey(name: 'submitted_at')  String? submittedAt)  $default,) {final _that = this;
switch (_that) {
case _ApplicationRow():
return $default(_that.id,_that.reference,_that.fullName,_that.level,_that.status,_that.statusLabel,_that.round,_that.school,_that.officerName,_that.submittedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String reference, @JsonKey(name: 'full_name')  String fullName,  String level,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String? round,  String? school, @JsonKey(name: 'officer_name')  String? officerName, @JsonKey(name: 'submitted_at')  String? submittedAt)?  $default,) {final _that = this;
switch (_that) {
case _ApplicationRow() when $default != null:
return $default(_that.id,_that.reference,_that.fullName,_that.level,_that.status,_that.statusLabel,_that.round,_that.school,_that.officerName,_that.submittedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApplicationRow implements ApplicationRow {
  const _ApplicationRow({required this.id, this.reference = '', @JsonKey(name: 'full_name') this.fullName = '', this.level = '', this.status = '', @JsonKey(name: 'status_label') this.statusLabel = '', this.round, this.school, @JsonKey(name: 'officer_name') this.officerName, @JsonKey(name: 'submitted_at') this.submittedAt});
  factory _ApplicationRow.fromJson(Map<String, dynamic> json) => _$ApplicationRowFromJson(json);

@override final  int id;
@override@JsonKey() final  String reference;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey() final  String level;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override final  String? round;
@override final  String? school;
@override@JsonKey(name: 'officer_name') final  String? officerName;
@override@JsonKey(name: 'submitted_at') final  String? submittedAt;

/// Create a copy of ApplicationRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationRowCopyWith<_ApplicationRow> get copyWith => __$ApplicationRowCopyWithImpl<_ApplicationRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplicationRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicationRow&&(identical(other.id, id) || other.id == id)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.level, level) || other.level == level)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.round, round) || other.round == round)&&(identical(other.school, school) || other.school == school)&&(identical(other.officerName, officerName) || other.officerName == officerName)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,reference,fullName,level,status,statusLabel,round,school,officerName,submittedAt);
}

@override
String toString() {
    return 'ApplicationRow(id: $id, reference: $reference, fullName: $fullName, level: $level, status: $status, statusLabel: $statusLabel, round: $round, school: $school, officerName: $officerName, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class _$ApplicationRowCopyWith<$Res> implements $ApplicationRowCopyWith<$Res> {
  factory _$ApplicationRowCopyWith(_ApplicationRow value, $Res Function(_ApplicationRow) _then) = __$ApplicationRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String reference,@JsonKey(name: 'full_name') String fullName, String level, String status,@JsonKey(name: 'status_label') String statusLabel, String? round, String? school,@JsonKey(name: 'officer_name') String? officerName,@JsonKey(name: 'submitted_at') String? submittedAt
});




}
/// @nodoc
class __$ApplicationRowCopyWithImpl<$Res>
    implements _$ApplicationRowCopyWith<$Res> {
  __$ApplicationRowCopyWithImpl(this._self, this._then);

  final _ApplicationRow _self;
  final $Res Function(_ApplicationRow) _then;

/// Create a copy of ApplicationRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reference = null,Object? fullName = null,Object? level = null,Object? status = null,Object? statusLabel = null,Object? round = freezed,Object? school = freezed,Object? officerName = freezed,Object? submittedAt = freezed,}) {
  return _then(_ApplicationRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,round: freezed == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as String?,school: freezed == school ? _self.school : school // ignore: cast_nullable_to_non_nullable
as String?,officerName: freezed == officerName ? _self.officerName : officerName // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ApplicationRowsPage {

 int get count; String? get next; List<ApplicationRow> get results;
/// Create a copy of ApplicationRowsPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationRowsPageCopyWith<ApplicationRowsPage> get copyWith => _$ApplicationRowsPageCopyWithImpl<ApplicationRowsPage>(this as ApplicationRowsPage, _$identity);

  /// Serializes this ApplicationRowsPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApplicationRowsPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationRowsPage&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.next, _this.next) || other.next == _this.next)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApplicationRowsPage;
  return Object.hash(runtimeType,_this.count,_this.next,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as ApplicationRowsPage;
  return 'ApplicationRowsPage(count: ${_this.count}, next: ${_this.next}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $ApplicationRowsPageCopyWith<$Res>  {
  factory $ApplicationRowsPageCopyWith(ApplicationRowsPage value, $Res Function(ApplicationRowsPage) _then) = _$ApplicationRowsPageCopyWithImpl;
@useResult
$Res call({
 int count, String? next, List<ApplicationRow> results
});




}
/// @nodoc
class _$ApplicationRowsPageCopyWithImpl<$Res>
    implements $ApplicationRowsPageCopyWith<$Res> {
  _$ApplicationRowsPageCopyWithImpl(this._self, this._then);

  final ApplicationRowsPage _self;
  final $Res Function(ApplicationRowsPage) _then;

/// Create a copy of ApplicationRowsPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? next = freezed,Object? results = null,}) {
  return _then(ApplicationRowsPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<ApplicationRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicationRowsPage].
extension ApplicationRowsPagePatterns on ApplicationRowsPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationRowsPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationRowsPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationRowsPage value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationRowsPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationRowsPage value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationRowsPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  String? next,  List<ApplicationRow> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicationRowsPage() when $default != null:
return $default(_that.count,_that.next,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  String? next,  List<ApplicationRow> results)  $default,) {final _that = this;
switch (_that) {
case _ApplicationRowsPage():
return $default(_that.count,_that.next,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  String? next,  List<ApplicationRow> results)?  $default,) {final _that = this;
switch (_that) {
case _ApplicationRowsPage() when $default != null:
return $default(_that.count,_that.next,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApplicationRowsPage implements ApplicationRowsPage {
  const _ApplicationRowsPage({this.count = 0, this.next,  List<ApplicationRow> results = const <ApplicationRow>[]}): _results = results;
  factory _ApplicationRowsPage.fromJson(Map<String, dynamic> json) => _$ApplicationRowsPageFromJson(json);

@override@JsonKey() final  int count;
@override final  String? next;
 final  List<ApplicationRow> _results;
@override@JsonKey() List<ApplicationRow> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of ApplicationRowsPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationRowsPageCopyWith<_ApplicationRowsPage> get copyWith => __$ApplicationRowsPageCopyWithImpl<_ApplicationRowsPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplicationRowsPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicationRowsPage&&(identical(other.count, count) || other.count == count)&&(identical(other.next, next) || other.next == next)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,next,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'ApplicationRowsPage(count: $count, next: $next, results: $results)';
}


}

/// @nodoc
abstract mixin class _$ApplicationRowsPageCopyWith<$Res> implements $ApplicationRowsPageCopyWith<$Res> {
  factory _$ApplicationRowsPageCopyWith(_ApplicationRowsPage value, $Res Function(_ApplicationRowsPage) _then) = __$ApplicationRowsPageCopyWithImpl;
@override @useResult
$Res call({
 int count, String? next, List<ApplicationRow> results
});




}
/// @nodoc
class __$ApplicationRowsPageCopyWithImpl<$Res>
    implements _$ApplicationRowsPageCopyWith<$Res> {
  __$ApplicationRowsPageCopyWithImpl(this._self, this._then);

  final _ApplicationRowsPage _self;
  final $Res Function(_ApplicationRowsPage) _then;

/// Create a copy of ApplicationRowsPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? next = freezed,Object? results = null,}) {
  return _then(_ApplicationRowsPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<ApplicationRow>,
  ));
}


}


/// @nodoc
mixin _$AdmissionsApprovals {

 List<WaitingOffer> get offers; List<ProposedRejection> get rejections;
/// Create a copy of AdmissionsApprovals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdmissionsApprovalsCopyWith<AdmissionsApprovals> get copyWith => _$AdmissionsApprovalsCopyWithImpl<AdmissionsApprovals>(this as AdmissionsApprovals, _$identity);

  /// Serializes this AdmissionsApprovals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdmissionsApprovals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdmissionsApprovals&&const DeepCollectionEquality().equals(other.offers, _this.offers)&&const DeepCollectionEquality().equals(other.rejections, _this.rejections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdmissionsApprovals;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.offers),const DeepCollectionEquality().hash(_this.rejections));
}

@override
String toString() {
  final _this = this as AdmissionsApprovals;
  return 'AdmissionsApprovals(offers: ${_this.offers}, rejections: ${_this.rejections})';
}


}

/// @nodoc
abstract mixin class $AdmissionsApprovalsCopyWith<$Res>  {
  factory $AdmissionsApprovalsCopyWith(AdmissionsApprovals value, $Res Function(AdmissionsApprovals) _then) = _$AdmissionsApprovalsCopyWithImpl;
@useResult
$Res call({
 List<WaitingOffer> offers, List<ProposedRejection> rejections
});




}
/// @nodoc
class _$AdmissionsApprovalsCopyWithImpl<$Res>
    implements $AdmissionsApprovalsCopyWith<$Res> {
  _$AdmissionsApprovalsCopyWithImpl(this._self, this._then);

  final AdmissionsApprovals _self;
  final $Res Function(AdmissionsApprovals) _then;

/// Create a copy of AdmissionsApprovals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offers = null,Object? rejections = null,}) {
  return _then(AdmissionsApprovals(
offers: null == offers ? _self.offers : offers // ignore: cast_nullable_to_non_nullable
as List<WaitingOffer>,rejections: null == rejections ? _self.rejections : rejections // ignore: cast_nullable_to_non_nullable
as List<ProposedRejection>,
  ));
}

}


/// Adds pattern-matching-related methods to [AdmissionsApprovals].
extension AdmissionsApprovalsPatterns on AdmissionsApprovals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdmissionsApprovals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdmissionsApprovals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdmissionsApprovals value)  $default,){
final _that = this;
switch (_that) {
case _AdmissionsApprovals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdmissionsApprovals value)?  $default,){
final _that = this;
switch (_that) {
case _AdmissionsApprovals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WaitingOffer> offers,  List<ProposedRejection> rejections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdmissionsApprovals() when $default != null:
return $default(_that.offers,_that.rejections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WaitingOffer> offers,  List<ProposedRejection> rejections)  $default,) {final _that = this;
switch (_that) {
case _AdmissionsApprovals():
return $default(_that.offers,_that.rejections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WaitingOffer> offers,  List<ProposedRejection> rejections)?  $default,) {final _that = this;
switch (_that) {
case _AdmissionsApprovals() when $default != null:
return $default(_that.offers,_that.rejections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdmissionsApprovals implements AdmissionsApprovals {
  const _AdmissionsApprovals({ List<WaitingOffer> offers = const <WaitingOffer>[],  List<ProposedRejection> rejections = const <ProposedRejection>[]}): _offers = offers,_rejections = rejections;
  factory _AdmissionsApprovals.fromJson(Map<String, dynamic> json) => _$AdmissionsApprovalsFromJson(json);

 final  List<WaitingOffer> _offers;
@override@JsonKey() List<WaitingOffer> get offers {
  if (_offers is EqualUnmodifiableListView) return _offers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offers);
}

 final  List<ProposedRejection> _rejections;
@override@JsonKey() List<ProposedRejection> get rejections {
  if (_rejections is EqualUnmodifiableListView) return _rejections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rejections);
}


/// Create a copy of AdmissionsApprovals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdmissionsApprovalsCopyWith<_AdmissionsApprovals> get copyWith => __$AdmissionsApprovalsCopyWithImpl<_AdmissionsApprovals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdmissionsApprovalsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdmissionsApprovals&&const DeepCollectionEquality().equals(other.offers, _offers)&&const DeepCollectionEquality().equals(other.rejections, _rejections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_offers),const DeepCollectionEquality().hash(_rejections));
}

@override
String toString() {
    return 'AdmissionsApprovals(offers: $offers, rejections: $rejections)';
}


}

/// @nodoc
abstract mixin class _$AdmissionsApprovalsCopyWith<$Res> implements $AdmissionsApprovalsCopyWith<$Res> {
  factory _$AdmissionsApprovalsCopyWith(_AdmissionsApprovals value, $Res Function(_AdmissionsApprovals) _then) = __$AdmissionsApprovalsCopyWithImpl;
@override @useResult
$Res call({
 List<WaitingOffer> offers, List<ProposedRejection> rejections
});




}
/// @nodoc
class __$AdmissionsApprovalsCopyWithImpl<$Res>
    implements _$AdmissionsApprovalsCopyWith<$Res> {
  __$AdmissionsApprovalsCopyWithImpl(this._self, this._then);

  final _AdmissionsApprovals _self;
  final $Res Function(_AdmissionsApprovals) _then;

/// Create a copy of AdmissionsApprovals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offers = null,Object? rejections = null,}) {
  return _then(_AdmissionsApprovals(
offers: null == offers ? _self._offers : offers // ignore: cast_nullable_to_non_nullable
as List<WaitingOffer>,rejections: null == rejections ? _self._rejections : rejections // ignore: cast_nullable_to_non_nullable
as List<ProposedRejection>,
  ));
}


}


/// @nodoc
mixin _$WaitingOffer {

 int get id; int get application; String get candidate; String get reference; int get version;@JsonKey(name: 'submitted_at') String? get submittedAt; bool get held;
/// Create a copy of WaitingOffer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaitingOfferCopyWith<WaitingOffer> get copyWith => _$WaitingOfferCopyWithImpl<WaitingOffer>(this as WaitingOffer, _$identity);

  /// Serializes this WaitingOffer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WaitingOffer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaitingOffer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.application, _this.application) || other.application == _this.application)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.held, _this.held) || other.held == _this.held));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WaitingOffer;
  return Object.hash(runtimeType,_this.id,_this.application,_this.candidate,_this.reference,_this.version,_this.submittedAt,_this.held);
}

@override
String toString() {
  final _this = this as WaitingOffer;
  return 'WaitingOffer(id: ${_this.id}, application: ${_this.application}, candidate: ${_this.candidate}, reference: ${_this.reference}, version: ${_this.version}, submittedAt: ${_this.submittedAt}, held: ${_this.held})';
}


}

/// @nodoc
abstract mixin class $WaitingOfferCopyWith<$Res>  {
  factory $WaitingOfferCopyWith(WaitingOffer value, $Res Function(WaitingOffer) _then) = _$WaitingOfferCopyWithImpl;
@useResult
$Res call({
 int id, int application, String candidate, String reference, int version,@JsonKey(name: 'submitted_at') String? submittedAt, bool held
});




}
/// @nodoc
class _$WaitingOfferCopyWithImpl<$Res>
    implements $WaitingOfferCopyWith<$Res> {
  _$WaitingOfferCopyWithImpl(this._self, this._then);

  final WaitingOffer _self;
  final $Res Function(WaitingOffer) _then;

/// Create a copy of WaitingOffer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? application = null,Object? candidate = null,Object? reference = null,Object? version = null,Object? submittedAt = freezed,Object? held = null,}) {
  return _then(WaitingOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as int,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,held: null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WaitingOffer].
extension WaitingOfferPatterns on WaitingOffer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WaitingOffer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WaitingOffer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WaitingOffer value)  $default,){
final _that = this;
switch (_that) {
case _WaitingOffer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WaitingOffer value)?  $default,){
final _that = this;
switch (_that) {
case _WaitingOffer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int application,  String candidate,  String reference,  int version, @JsonKey(name: 'submitted_at')  String? submittedAt,  bool held)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WaitingOffer() when $default != null:
return $default(_that.id,_that.application,_that.candidate,_that.reference,_that.version,_that.submittedAt,_that.held);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int application,  String candidate,  String reference,  int version, @JsonKey(name: 'submitted_at')  String? submittedAt,  bool held)  $default,) {final _that = this;
switch (_that) {
case _WaitingOffer():
return $default(_that.id,_that.application,_that.candidate,_that.reference,_that.version,_that.submittedAt,_that.held);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int application,  String candidate,  String reference,  int version, @JsonKey(name: 'submitted_at')  String? submittedAt,  bool held)?  $default,) {final _that = this;
switch (_that) {
case _WaitingOffer() when $default != null:
return $default(_that.id,_that.application,_that.candidate,_that.reference,_that.version,_that.submittedAt,_that.held);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WaitingOffer implements WaitingOffer {
  const _WaitingOffer({required this.id, required this.application, this.candidate = '', this.reference = '', this.version = 1, @JsonKey(name: 'submitted_at') this.submittedAt, this.held = false});
  factory _WaitingOffer.fromJson(Map<String, dynamic> json) => _$WaitingOfferFromJson(json);

@override final  int id;
@override final  int application;
@override@JsonKey() final  String candidate;
@override@JsonKey() final  String reference;
@override@JsonKey() final  int version;
@override@JsonKey(name: 'submitted_at') final  String? submittedAt;
@override@JsonKey() final  bool held;

/// Create a copy of WaitingOffer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaitingOfferCopyWith<_WaitingOffer> get copyWith => __$WaitingOfferCopyWithImpl<_WaitingOffer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WaitingOfferToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaitingOffer&&(identical(other.id, id) || other.id == id)&&(identical(other.application, application) || other.application == application)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.version, version) || other.version == version)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.held, held) || other.held == held));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,application,candidate,reference,version,submittedAt,held);
}

@override
String toString() {
    return 'WaitingOffer(id: $id, application: $application, candidate: $candidate, reference: $reference, version: $version, submittedAt: $submittedAt, held: $held)';
}


}

/// @nodoc
abstract mixin class _$WaitingOfferCopyWith<$Res> implements $WaitingOfferCopyWith<$Res> {
  factory _$WaitingOfferCopyWith(_WaitingOffer value, $Res Function(_WaitingOffer) _then) = __$WaitingOfferCopyWithImpl;
@override @useResult
$Res call({
 int id, int application, String candidate, String reference, int version,@JsonKey(name: 'submitted_at') String? submittedAt, bool held
});




}
/// @nodoc
class __$WaitingOfferCopyWithImpl<$Res>
    implements _$WaitingOfferCopyWith<$Res> {
  __$WaitingOfferCopyWithImpl(this._self, this._then);

  final _WaitingOffer _self;
  final $Res Function(_WaitingOffer) _then;

/// Create a copy of WaitingOffer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? application = null,Object? candidate = null,Object? reference = null,Object? version = null,Object? submittedAt = freezed,Object? held = null,}) {
  return _then(_WaitingOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as int,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,held: null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ProposedRejection {

 int get application; String get candidate; String get reference; String? get reason;
/// Create a copy of ProposedRejection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProposedRejectionCopyWith<ProposedRejection> get copyWith => _$ProposedRejectionCopyWithImpl<ProposedRejection>(this as ProposedRejection, _$identity);

  /// Serializes this ProposedRejection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProposedRejection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProposedRejection&&(identical(other.application, _this.application) || other.application == _this.application)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProposedRejection;
  return Object.hash(runtimeType,_this.application,_this.candidate,_this.reference,_this.reason);
}

@override
String toString() {
  final _this = this as ProposedRejection;
  return 'ProposedRejection(application: ${_this.application}, candidate: ${_this.candidate}, reference: ${_this.reference}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ProposedRejectionCopyWith<$Res>  {
  factory $ProposedRejectionCopyWith(ProposedRejection value, $Res Function(ProposedRejection) _then) = _$ProposedRejectionCopyWithImpl;
@useResult
$Res call({
 int application, String candidate, String reference, String? reason
});




}
/// @nodoc
class _$ProposedRejectionCopyWithImpl<$Res>
    implements $ProposedRejectionCopyWith<$Res> {
  _$ProposedRejectionCopyWithImpl(this._self, this._then);

  final ProposedRejection _self;
  final $Res Function(ProposedRejection) _then;

/// Create a copy of ProposedRejection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? application = null,Object? candidate = null,Object? reference = null,Object? reason = freezed,}) {
  return _then(ProposedRejection(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as int,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProposedRejection].
extension ProposedRejectionPatterns on ProposedRejection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProposedRejection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProposedRejection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProposedRejection value)  $default,){
final _that = this;
switch (_that) {
case _ProposedRejection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProposedRejection value)?  $default,){
final _that = this;
switch (_that) {
case _ProposedRejection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int application,  String candidate,  String reference,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProposedRejection() when $default != null:
return $default(_that.application,_that.candidate,_that.reference,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int application,  String candidate,  String reference,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _ProposedRejection():
return $default(_that.application,_that.candidate,_that.reference,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int application,  String candidate,  String reference,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _ProposedRejection() when $default != null:
return $default(_that.application,_that.candidate,_that.reference,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProposedRejection implements ProposedRejection {
  const _ProposedRejection({required this.application, this.candidate = '', this.reference = '', this.reason});
  factory _ProposedRejection.fromJson(Map<String, dynamic> json) => _$ProposedRejectionFromJson(json);

@override final  int application;
@override@JsonKey() final  String candidate;
@override@JsonKey() final  String reference;
@override final  String? reason;

/// Create a copy of ProposedRejection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProposedRejectionCopyWith<_ProposedRejection> get copyWith => __$ProposedRejectionCopyWithImpl<_ProposedRejection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProposedRejectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProposedRejection&&(identical(other.application, application) || other.application == application)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,application,candidate,reference,reason);
}

@override
String toString() {
    return 'ProposedRejection(application: $application, candidate: $candidate, reference: $reference, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ProposedRejectionCopyWith<$Res> implements $ProposedRejectionCopyWith<$Res> {
  factory _$ProposedRejectionCopyWith(_ProposedRejection value, $Res Function(_ProposedRejection) _then) = __$ProposedRejectionCopyWithImpl;
@override @useResult
$Res call({
 int application, String candidate, String reference, String? reason
});




}
/// @nodoc
class __$ProposedRejectionCopyWithImpl<$Res>
    implements _$ProposedRejectionCopyWith<$Res> {
  __$ProposedRejectionCopyWithImpl(this._self, this._then);

  final _ProposedRejection _self;
  final $Res Function(_ProposedRejection) _then;

/// Create a copy of ProposedRejection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? application = null,Object? candidate = null,Object? reference = null,Object? reason = freezed,}) {
  return _then(_ProposedRejection(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as int,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
