// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_class.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TodayClass {

 String get date;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt; String get subject; String? get period; String? get group; String? get pool; String? get room; String? get teacher; String? get kind; bool get cancelled; bool get online; bool get extra; bool get changed;/// Career Readiness Program label ("Medicine readiness · Group 1").
 Object? get crp;@JsonKey(name: 'peer_learning') Object? get peerLearning;@JsonKey(name: 'guided_study') bool get guidedStudy;/// The class session, only in a teacher's week (it opens the register).
@JsonKey(name: 'session_id') int? get sessionId;
/// Create a copy of TodayClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayClassCopyWith<TodayClass> get copyWith => _$TodayClassCopyWithImpl<TodayClass>(this as TodayClass, _$identity);

  /// Serializes this TodayClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TodayClass;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayClass&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.pool, _this.pool) || other.pool == _this.pool)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.teacher, _this.teacher) || other.teacher == _this.teacher)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.cancelled, _this.cancelled) || other.cancelled == _this.cancelled)&&(identical(other.online, _this.online) || other.online == _this.online)&&(identical(other.extra, _this.extra) || other.extra == _this.extra)&&(identical(other.changed, _this.changed) || other.changed == _this.changed)&&const DeepCollectionEquality().equals(other.crp, _this.crp)&&const DeepCollectionEquality().equals(other.peerLearning, _this.peerLearning)&&(identical(other.guidedStudy, _this.guidedStudy) || other.guidedStudy == _this.guidedStudy)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TodayClass;
  return Object.hash(runtimeType,_this.date,_this.startsAt,_this.endsAt,_this.subject,_this.period,_this.group,_this.pool,_this.room,_this.teacher,_this.kind,_this.cancelled,_this.online,_this.extra,_this.changed,const DeepCollectionEquality().hash(_this.crp),const DeepCollectionEquality().hash(_this.peerLearning),_this.guidedStudy,_this.sessionId);
}

@override
String toString() {
  final _this = this as TodayClass;
  return 'TodayClass(date: ${_this.date}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, subject: ${_this.subject}, period: ${_this.period}, group: ${_this.group}, pool: ${_this.pool}, room: ${_this.room}, teacher: ${_this.teacher}, kind: ${_this.kind}, cancelled: ${_this.cancelled}, online: ${_this.online}, extra: ${_this.extra}, changed: ${_this.changed}, crp: ${_this.crp}, peerLearning: ${_this.peerLearning}, guidedStudy: ${_this.guidedStudy}, sessionId: ${_this.sessionId})';
}


}

/// @nodoc
abstract mixin class $TodayClassCopyWith<$Res>  {
  factory $TodayClassCopyWith(TodayClass value, $Res Function(TodayClass) _then) = _$TodayClassCopyWithImpl;
@useResult
$Res call({
 String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, String subject, String? period, String? group, String? pool, String? room, String? teacher, String? kind, bool cancelled, bool online, bool extra, bool changed, Object? crp,@JsonKey(name: 'peer_learning') Object? peerLearning,@JsonKey(name: 'guided_study') bool guidedStudy,@JsonKey(name: 'session_id') int? sessionId
});




}
/// @nodoc
class _$TodayClassCopyWithImpl<$Res>
    implements $TodayClassCopyWith<$Res> {
  _$TodayClassCopyWithImpl(this._self, this._then);

  final TodayClass _self;
  final $Res Function(TodayClass) _then;

/// Create a copy of TodayClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? subject = null,Object? period = freezed,Object? group = freezed,Object? pool = freezed,Object? room = freezed,Object? teacher = freezed,Object? kind = freezed,Object? cancelled = null,Object? online = null,Object? extra = null,Object? changed = null,Object? crp = freezed,Object? peerLearning = freezed,Object? guidedStudy = null,Object? sessionId = freezed,}) {
  return _then(TodayClass(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String?,group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String?,pool: freezed == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,extra: null == extra ? _self.extra : extra // ignore: cast_nullable_to_non_nullable
as bool,changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as bool,crp: freezed == crp ? _self.crp : crp ,peerLearning: freezed == peerLearning ? _self.peerLearning : peerLearning ,guidedStudy: null == guidedStudy ? _self.guidedStudy : guidedStudy // ignore: cast_nullable_to_non_nullable
as bool,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayClass].
extension TodayClassPatterns on TodayClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayClass value)  $default,){
final _that = this;
switch (_that) {
case _TodayClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayClass value)?  $default,){
final _that = this;
switch (_that) {
case _TodayClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String subject,  String? period,  String? group,  String? pool,  String? room,  String? teacher,  String? kind,  bool cancelled,  bool online,  bool extra,  bool changed,  Object? crp, @JsonKey(name: 'peer_learning')  Object? peerLearning, @JsonKey(name: 'guided_study')  bool guidedStudy, @JsonKey(name: 'session_id')  int? sessionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayClass() when $default != null:
return $default(_that.date,_that.startsAt,_that.endsAt,_that.subject,_that.period,_that.group,_that.pool,_that.room,_that.teacher,_that.kind,_that.cancelled,_that.online,_that.extra,_that.changed,_that.crp,_that.peerLearning,_that.guidedStudy,_that.sessionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String subject,  String? period,  String? group,  String? pool,  String? room,  String? teacher,  String? kind,  bool cancelled,  bool online,  bool extra,  bool changed,  Object? crp, @JsonKey(name: 'peer_learning')  Object? peerLearning, @JsonKey(name: 'guided_study')  bool guidedStudy, @JsonKey(name: 'session_id')  int? sessionId)  $default,) {final _that = this;
switch (_that) {
case _TodayClass():
return $default(_that.date,_that.startsAt,_that.endsAt,_that.subject,_that.period,_that.group,_that.pool,_that.room,_that.teacher,_that.kind,_that.cancelled,_that.online,_that.extra,_that.changed,_that.crp,_that.peerLearning,_that.guidedStudy,_that.sessionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String subject,  String? period,  String? group,  String? pool,  String? room,  String? teacher,  String? kind,  bool cancelled,  bool online,  bool extra,  bool changed,  Object? crp, @JsonKey(name: 'peer_learning')  Object? peerLearning, @JsonKey(name: 'guided_study')  bool guidedStudy, @JsonKey(name: 'session_id')  int? sessionId)?  $default,) {final _that = this;
switch (_that) {
case _TodayClass() when $default != null:
return $default(_that.date,_that.startsAt,_that.endsAt,_that.subject,_that.period,_that.group,_that.pool,_that.room,_that.teacher,_that.kind,_that.cancelled,_that.online,_that.extra,_that.changed,_that.crp,_that.peerLearning,_that.guidedStudy,_that.sessionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TodayClass extends TodayClass {
  const _TodayClass({required this.date, @JsonKey(name: 'starts_at') required this.startsAt, @JsonKey(name: 'ends_at') required this.endsAt, this.subject = '', this.period, this.group, this.pool, this.room, this.teacher, this.kind, this.cancelled = false, this.online = false, this.extra = false, this.changed = false, this.crp, @JsonKey(name: 'peer_learning') this.peerLearning, @JsonKey(name: 'guided_study') this.guidedStudy = false, @JsonKey(name: 'session_id') this.sessionId}): super._();
  factory _TodayClass.fromJson(Map<String, dynamic> json) => _$TodayClassFromJson(json);

@override final  String date;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
@override@JsonKey() final  String subject;
@override final  String? period;
@override final  String? group;
@override final  String? pool;
@override final  String? room;
@override final  String? teacher;
@override final  String? kind;
@override@JsonKey() final  bool cancelled;
@override@JsonKey() final  bool online;
@override@JsonKey() final  bool extra;
@override@JsonKey() final  bool changed;
/// Career Readiness Program label ("Medicine readiness · Group 1").
@override final  Object? crp;
@override@JsonKey(name: 'peer_learning') final  Object? peerLearning;
@override@JsonKey(name: 'guided_study') final  bool guidedStudy;
/// The class session, only in a teacher's week (it opens the register).
@override@JsonKey(name: 'session_id') final  int? sessionId;

/// Create a copy of TodayClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayClassCopyWith<_TodayClass> get copyWith => __$TodayClassCopyWithImpl<_TodayClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TodayClassToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayClass&&(identical(other.date, date) || other.date == date)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.period, period) || other.period == period)&&(identical(other.group, group) || other.group == group)&&(identical(other.pool, pool) || other.pool == pool)&&(identical(other.room, room) || other.room == room)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.online, online) || other.online == online)&&(identical(other.extra, extra) || other.extra == extra)&&(identical(other.changed, changed) || other.changed == changed)&&const DeepCollectionEquality().equals(other.crp, crp)&&const DeepCollectionEquality().equals(other.peerLearning, peerLearning)&&(identical(other.guidedStudy, guidedStudy) || other.guidedStudy == guidedStudy)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,startsAt,endsAt,subject,period,group,pool,room,teacher,kind,cancelled,online,extra,changed,const DeepCollectionEquality().hash(crp),const DeepCollectionEquality().hash(peerLearning),guidedStudy,sessionId);
}

@override
String toString() {
    return 'TodayClass(date: $date, startsAt: $startsAt, endsAt: $endsAt, subject: $subject, period: $period, group: $group, pool: $pool, room: $room, teacher: $teacher, kind: $kind, cancelled: $cancelled, online: $online, extra: $extra, changed: $changed, crp: $crp, peerLearning: $peerLearning, guidedStudy: $guidedStudy, sessionId: $sessionId)';
}


}

/// @nodoc
abstract mixin class _$TodayClassCopyWith<$Res> implements $TodayClassCopyWith<$Res> {
  factory _$TodayClassCopyWith(_TodayClass value, $Res Function(_TodayClass) _then) = __$TodayClassCopyWithImpl;
@override @useResult
$Res call({
 String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, String subject, String? period, String? group, String? pool, String? room, String? teacher, String? kind, bool cancelled, bool online, bool extra, bool changed, Object? crp,@JsonKey(name: 'peer_learning') Object? peerLearning,@JsonKey(name: 'guided_study') bool guidedStudy,@JsonKey(name: 'session_id') int? sessionId
});




}
/// @nodoc
class __$TodayClassCopyWithImpl<$Res>
    implements _$TodayClassCopyWith<$Res> {
  __$TodayClassCopyWithImpl(this._self, this._then);

  final _TodayClass _self;
  final $Res Function(_TodayClass) _then;

/// Create a copy of TodayClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? subject = null,Object? period = freezed,Object? group = freezed,Object? pool = freezed,Object? room = freezed,Object? teacher = freezed,Object? kind = freezed,Object? cancelled = null,Object? online = null,Object? extra = null,Object? changed = null,Object? crp = freezed,Object? peerLearning = freezed,Object? guidedStudy = null,Object? sessionId = freezed,}) {
  return _then(_TodayClass(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String?,group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String?,pool: freezed == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,extra: null == extra ? _self.extra : extra // ignore: cast_nullable_to_non_nullable
as bool,changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as bool,crp: freezed == crp ? _self.crp : crp ,peerLearning: freezed == peerLearning ? _self.peerLearning : peerLearning ,guidedStudy: null == guidedStudy ? _self.guidedStudy : guidedStudy // ignore: cast_nullable_to_non_nullable
as bool,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
