// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_month.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceMonth {

 String get month; List<CalendarDay> get days; Map<String, int> get counts;
/// Create a copy of AttendanceMonth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceMonthCopyWith<AttendanceMonth> get copyWith => _$AttendanceMonthCopyWithImpl<AttendanceMonth>(this as AttendanceMonth, _$identity);

  /// Serializes this AttendanceMonth to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttendanceMonth;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceMonth&&(identical(other.month, _this.month) || other.month == _this.month)&&const DeepCollectionEquality().equals(other.days, _this.days)&&const DeepCollectionEquality().equals(other.counts, _this.counts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceMonth;
  return Object.hash(runtimeType,_this.month,const DeepCollectionEquality().hash(_this.days),const DeepCollectionEquality().hash(_this.counts));
}

@override
String toString() {
  final _this = this as AttendanceMonth;
  return 'AttendanceMonth(month: ${_this.month}, days: ${_this.days}, counts: ${_this.counts})';
}


}

/// @nodoc
abstract mixin class $AttendanceMonthCopyWith<$Res>  {
  factory $AttendanceMonthCopyWith(AttendanceMonth value, $Res Function(AttendanceMonth) _then) = _$AttendanceMonthCopyWithImpl;
@useResult
$Res call({
 String month, List<CalendarDay> days, Map<String, int> counts
});




}
/// @nodoc
class _$AttendanceMonthCopyWithImpl<$Res>
    implements $AttendanceMonthCopyWith<$Res> {
  _$AttendanceMonthCopyWithImpl(this._self, this._then);

  final AttendanceMonth _self;
  final $Res Function(AttendanceMonth) _then;

/// Create a copy of AttendanceMonth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? days = null,Object? counts = null,}) {
  return _then(AttendanceMonth(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<CalendarDay>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceMonth].
extension AttendanceMonthPatterns on AttendanceMonth {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceMonth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceMonth() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceMonth value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceMonth():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceMonth value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceMonth() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month,  List<CalendarDay> days,  Map<String, int> counts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceMonth() when $default != null:
return $default(_that.month,_that.days,_that.counts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month,  List<CalendarDay> days,  Map<String, int> counts)  $default,) {final _that = this;
switch (_that) {
case _AttendanceMonth():
return $default(_that.month,_that.days,_that.counts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month,  List<CalendarDay> days,  Map<String, int> counts)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceMonth() when $default != null:
return $default(_that.month,_that.days,_that.counts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceMonth implements AttendanceMonth {
  const _AttendanceMonth({required this.month,  List<CalendarDay> days = const <CalendarDay>[],  Map<String, int> counts = const <String, int>{}}): _days = days,_counts = counts;
  factory _AttendanceMonth.fromJson(Map<String, dynamic> json) => _$AttendanceMonthFromJson(json);

@override final  String month;
 final  List<CalendarDay> _days;
@override@JsonKey() List<CalendarDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  Map<String, int> _counts;
@override@JsonKey() Map<String, int> get counts {
  if (_counts is EqualUnmodifiableMapView) return _counts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_counts);
}


/// Create a copy of AttendanceMonth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceMonthCopyWith<_AttendanceMonth> get copyWith => __$AttendanceMonthCopyWithImpl<_AttendanceMonth>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceMonthToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceMonth&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other.days, _days)&&const DeepCollectionEquality().equals(other.counts, _counts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,month,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_counts));
}

@override
String toString() {
    return 'AttendanceMonth(month: $month, days: $days, counts: $counts)';
}


}

/// @nodoc
abstract mixin class _$AttendanceMonthCopyWith<$Res> implements $AttendanceMonthCopyWith<$Res> {
  factory _$AttendanceMonthCopyWith(_AttendanceMonth value, $Res Function(_AttendanceMonth) _then) = __$AttendanceMonthCopyWithImpl;
@override @useResult
$Res call({
 String month, List<CalendarDay> days, Map<String, int> counts
});




}
/// @nodoc
class __$AttendanceMonthCopyWithImpl<$Res>
    implements _$AttendanceMonthCopyWith<$Res> {
  __$AttendanceMonthCopyWithImpl(this._self, this._then);

  final _AttendanceMonth _self;
  final $Res Function(_AttendanceMonth) _then;

/// Create a copy of AttendanceMonth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? days = null,Object? counts = null,}) {
  return _then(_AttendanceMonth(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<CalendarDay>,counts: null == counts ? _self._counts : counts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}


/// @nodoc
mixin _$CalendarDay {

 String get date; bool get working; bool get holiday; bool get closed;/// `absent`, `bunk`, `late`, `suspended`, `excused`, `present`, or `null`.
 String? get worst; List<MarkedClass> get classes;
/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarDayCopyWith<CalendarDay> get copyWith => _$CalendarDayCopyWithImpl<CalendarDay>(this as CalendarDay, _$identity);

  /// Serializes this CalendarDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.working, _this.working) || other.working == _this.working)&&(identical(other.holiday, _this.holiday) || other.holiday == _this.holiday)&&(identical(other.closed, _this.closed) || other.closed == _this.closed)&&(identical(other.worst, _this.worst) || other.worst == _this.worst)&&const DeepCollectionEquality().equals(other.classes, _this.classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarDay;
  return Object.hash(runtimeType,_this.date,_this.working,_this.holiday,_this.closed,_this.worst,const DeepCollectionEquality().hash(_this.classes));
}

@override
String toString() {
  final _this = this as CalendarDay;
  return 'CalendarDay(date: ${_this.date}, working: ${_this.working}, holiday: ${_this.holiday}, closed: ${_this.closed}, worst: ${_this.worst}, classes: ${_this.classes})';
}


}

/// @nodoc
abstract mixin class $CalendarDayCopyWith<$Res>  {
  factory $CalendarDayCopyWith(CalendarDay value, $Res Function(CalendarDay) _then) = _$CalendarDayCopyWithImpl;
@useResult
$Res call({
 String date, bool working, bool holiday, bool closed, String? worst, List<MarkedClass> classes
});




}
/// @nodoc
class _$CalendarDayCopyWithImpl<$Res>
    implements $CalendarDayCopyWith<$Res> {
  _$CalendarDayCopyWithImpl(this._self, this._then);

  final CalendarDay _self;
  final $Res Function(CalendarDay) _then;

/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? working = null,Object? holiday = null,Object? closed = null,Object? worst = freezed,Object? classes = null,}) {
  return _then(CalendarDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,working: null == working ? _self.working : working // ignore: cast_nullable_to_non_nullable
as bool,holiday: null == holiday ? _self.holiday : holiday // ignore: cast_nullable_to_non_nullable
as bool,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,worst: freezed == worst ? _self.worst : worst // ignore: cast_nullable_to_non_nullable
as String?,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<MarkedClass>,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarDay].
extension CalendarDayPatterns on CalendarDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarDay value)  $default,){
final _that = this;
switch (_that) {
case _CalendarDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarDay value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  bool working,  bool holiday,  bool closed,  String? worst,  List<MarkedClass> classes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
return $default(_that.date,_that.working,_that.holiday,_that.closed,_that.worst,_that.classes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  bool working,  bool holiday,  bool closed,  String? worst,  List<MarkedClass> classes)  $default,) {final _that = this;
switch (_that) {
case _CalendarDay():
return $default(_that.date,_that.working,_that.holiday,_that.closed,_that.worst,_that.classes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  bool working,  bool holiday,  bool closed,  String? worst,  List<MarkedClass> classes)?  $default,) {final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
return $default(_that.date,_that.working,_that.holiday,_that.closed,_that.worst,_that.classes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarDay extends CalendarDay {
  const _CalendarDay({required this.date, this.working = false, this.holiday = false, this.closed = false, this.worst,  List<MarkedClass> classes = const <MarkedClass>[]}): _classes = classes,super._();
  factory _CalendarDay.fromJson(Map<String, dynamic> json) => _$CalendarDayFromJson(json);

@override final  String date;
@override@JsonKey() final  bool working;
@override@JsonKey() final  bool holiday;
@override@JsonKey() final  bool closed;
/// `absent`, `bunk`, `late`, `suspended`, `excused`, `present`, or `null`.
@override final  String? worst;
 final  List<MarkedClass> _classes;
@override@JsonKey() List<MarkedClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}


/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarDayCopyWith<_CalendarDay> get copyWith => __$CalendarDayCopyWithImpl<_CalendarDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarDay&&(identical(other.date, date) || other.date == date)&&(identical(other.working, working) || other.working == working)&&(identical(other.holiday, holiday) || other.holiday == holiday)&&(identical(other.closed, closed) || other.closed == closed)&&(identical(other.worst, worst) || other.worst == worst)&&const DeepCollectionEquality().equals(other.classes, _classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,working,holiday,closed,worst,const DeepCollectionEquality().hash(_classes));
}

@override
String toString() {
    return 'CalendarDay(date: $date, working: $working, holiday: $holiday, closed: $closed, worst: $worst, classes: $classes)';
}


}

/// @nodoc
abstract mixin class _$CalendarDayCopyWith<$Res> implements $CalendarDayCopyWith<$Res> {
  factory _$CalendarDayCopyWith(_CalendarDay value, $Res Function(_CalendarDay) _then) = __$CalendarDayCopyWithImpl;
@override @useResult
$Res call({
 String date, bool working, bool holiday, bool closed, String? worst, List<MarkedClass> classes
});




}
/// @nodoc
class __$CalendarDayCopyWithImpl<$Res>
    implements _$CalendarDayCopyWith<$Res> {
  __$CalendarDayCopyWithImpl(this._self, this._then);

  final _CalendarDay _self;
  final $Res Function(_CalendarDay) _then;

/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? working = null,Object? holiday = null,Object? closed = null,Object? worst = freezed,Object? classes = null,}) {
  return _then(_CalendarDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,working: null == working ? _self.working : working // ignore: cast_nullable_to_non_nullable
as bool,holiday: null == holiday ? _self.holiday : holiday // ignore: cast_nullable_to_non_nullable
as bool,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,worst: freezed == worst ? _self.worst : worst // ignore: cast_nullable_to_non_nullable
as String?,classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<MarkedClass>,
  ));
}


}


/// @nodoc
mixin _$MarkedClass {

 String get period;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String? get endsAt;/// The subject, or the CRP's name for a CRP class.
 String get subject;/// `null` for a CRP class (it belongs to no subject, ADR 0004).
 int? get course; String get group; String get kind;/// `regular`, `support`, `assessment`, `crp`.
 String get pool; String get state;@JsonKey(name: 'peer_learning') bool get peerLearning; bool get crp;/// What an Excused mark stands on (ADR 0002); `null` otherwise.
@JsonKey(name: 'excused_by') ExcusedBy? get excusedBy;
/// Create a copy of MarkedClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkedClassCopyWith<MarkedClass> get copyWith => _$MarkedClassCopyWithImpl<MarkedClass>(this as MarkedClass, _$identity);

  /// Serializes this MarkedClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkedClass;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkedClass&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.pool, _this.pool) || other.pool == _this.pool)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.peerLearning, _this.peerLearning) || other.peerLearning == _this.peerLearning)&&(identical(other.crp, _this.crp) || other.crp == _this.crp)&&(identical(other.excusedBy, _this.excusedBy) || other.excusedBy == _this.excusedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkedClass;
  return Object.hash(runtimeType,_this.period,_this.startsAt,_this.endsAt,_this.subject,_this.course,_this.group,_this.kind,_this.pool,_this.state,_this.peerLearning,_this.crp,_this.excusedBy);
}

@override
String toString() {
  final _this = this as MarkedClass;
  return 'MarkedClass(period: ${_this.period}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, subject: ${_this.subject}, course: ${_this.course}, group: ${_this.group}, kind: ${_this.kind}, pool: ${_this.pool}, state: ${_this.state}, peerLearning: ${_this.peerLearning}, crp: ${_this.crp}, excusedBy: ${_this.excusedBy})';
}


}

/// @nodoc
abstract mixin class $MarkedClassCopyWith<$Res>  {
  factory $MarkedClassCopyWith(MarkedClass value, $Res Function(MarkedClass) _then) = _$MarkedClassCopyWithImpl;
@useResult
$Res call({
 String period,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String? endsAt, String subject, int? course, String group, String kind, String pool, String state,@JsonKey(name: 'peer_learning') bool peerLearning, bool crp,@JsonKey(name: 'excused_by') ExcusedBy? excusedBy
});


$ExcusedByCopyWith<$Res>? get excusedBy;

}
/// @nodoc
class _$MarkedClassCopyWithImpl<$Res>
    implements $MarkedClassCopyWith<$Res> {
  _$MarkedClassCopyWithImpl(this._self, this._then);

  final MarkedClass _self;
  final $Res Function(MarkedClass) _then;

/// Create a copy of MarkedClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? startsAt = null,Object? endsAt = freezed,Object? subject = null,Object? course = freezed,Object? group = null,Object? kind = null,Object? pool = null,Object? state = null,Object? peerLearning = null,Object? crp = null,Object? excusedBy = freezed,}) {
  return _then(MarkedClass(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,pool: null == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,peerLearning: null == peerLearning ? _self.peerLearning : peerLearning // ignore: cast_nullable_to_non_nullable
as bool,crp: null == crp ? _self.crp : crp // ignore: cast_nullable_to_non_nullable
as bool,excusedBy: freezed == excusedBy ? _self.excusedBy : excusedBy // ignore: cast_nullable_to_non_nullable
as ExcusedBy?,
  ));
}
/// Create a copy of MarkedClass
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExcusedByCopyWith<$Res>? get excusedBy {
    if (_self.excusedBy == null) {
    return null;
  }

  return $ExcusedByCopyWith<$Res>(_self.excusedBy!, (value) {
    return _then(_self.copyWith(excusedBy: value));
  });
}
}


/// Adds pattern-matching-related methods to [MarkedClass].
extension MarkedClassPatterns on MarkedClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkedClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkedClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkedClass value)  $default,){
final _that = this;
switch (_that) {
case _MarkedClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkedClass value)?  $default,){
final _that = this;
switch (_that) {
case _MarkedClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String period, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String subject,  int? course,  String group,  String kind,  String pool,  String state, @JsonKey(name: 'peer_learning')  bool peerLearning,  bool crp, @JsonKey(name: 'excused_by')  ExcusedBy? excusedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkedClass() when $default != null:
return $default(_that.period,_that.startsAt,_that.endsAt,_that.subject,_that.course,_that.group,_that.kind,_that.pool,_that.state,_that.peerLearning,_that.crp,_that.excusedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String period, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String subject,  int? course,  String group,  String kind,  String pool,  String state, @JsonKey(name: 'peer_learning')  bool peerLearning,  bool crp, @JsonKey(name: 'excused_by')  ExcusedBy? excusedBy)  $default,) {final _that = this;
switch (_that) {
case _MarkedClass():
return $default(_that.period,_that.startsAt,_that.endsAt,_that.subject,_that.course,_that.group,_that.kind,_that.pool,_that.state,_that.peerLearning,_that.crp,_that.excusedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String period, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String subject,  int? course,  String group,  String kind,  String pool,  String state, @JsonKey(name: 'peer_learning')  bool peerLearning,  bool crp, @JsonKey(name: 'excused_by')  ExcusedBy? excusedBy)?  $default,) {final _that = this;
switch (_that) {
case _MarkedClass() when $default != null:
return $default(_that.period,_that.startsAt,_that.endsAt,_that.subject,_that.course,_that.group,_that.kind,_that.pool,_that.state,_that.peerLearning,_that.crp,_that.excusedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkedClass implements MarkedClass {
  const _MarkedClass({this.period = '', @JsonKey(name: 'starts_at') this.startsAt = '', @JsonKey(name: 'ends_at') this.endsAt, this.subject = '', this.course, this.group = '', this.kind = '', this.pool = 'regular', this.state = '', @JsonKey(name: 'peer_learning') this.peerLearning = false, this.crp = false, @JsonKey(name: 'excused_by') this.excusedBy});
  factory _MarkedClass.fromJson(Map<String, dynamic> json) => _$MarkedClassFromJson(json);

@override@JsonKey() final  String period;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String? endsAt;
/// The subject, or the CRP's name for a CRP class.
@override@JsonKey() final  String subject;
/// `null` for a CRP class (it belongs to no subject, ADR 0004).
@override final  int? course;
@override@JsonKey() final  String group;
@override@JsonKey() final  String kind;
/// `regular`, `support`, `assessment`, `crp`.
@override@JsonKey() final  String pool;
@override@JsonKey() final  String state;
@override@JsonKey(name: 'peer_learning') final  bool peerLearning;
@override@JsonKey() final  bool crp;
/// What an Excused mark stands on (ADR 0002); `null` otherwise.
@override@JsonKey(name: 'excused_by') final  ExcusedBy? excusedBy;

/// Create a copy of MarkedClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkedClassCopyWith<_MarkedClass> get copyWith => __$MarkedClassCopyWithImpl<_MarkedClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkedClassToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkedClass&&(identical(other.period, period) || other.period == period)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.course, course) || other.course == course)&&(identical(other.group, group) || other.group == group)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.pool, pool) || other.pool == pool)&&(identical(other.state, state) || other.state == state)&&(identical(other.peerLearning, peerLearning) || other.peerLearning == peerLearning)&&(identical(other.crp, crp) || other.crp == crp)&&(identical(other.excusedBy, excusedBy) || other.excusedBy == excusedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,period,startsAt,endsAt,subject,course,group,kind,pool,state,peerLearning,crp,excusedBy);
}

@override
String toString() {
    return 'MarkedClass(period: $period, startsAt: $startsAt, endsAt: $endsAt, subject: $subject, course: $course, group: $group, kind: $kind, pool: $pool, state: $state, peerLearning: $peerLearning, crp: $crp, excusedBy: $excusedBy)';
}


}

/// @nodoc
abstract mixin class _$MarkedClassCopyWith<$Res> implements $MarkedClassCopyWith<$Res> {
  factory _$MarkedClassCopyWith(_MarkedClass value, $Res Function(_MarkedClass) _then) = __$MarkedClassCopyWithImpl;
@override @useResult
$Res call({
 String period,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String? endsAt, String subject, int? course, String group, String kind, String pool, String state,@JsonKey(name: 'peer_learning') bool peerLearning, bool crp,@JsonKey(name: 'excused_by') ExcusedBy? excusedBy
});


@override $ExcusedByCopyWith<$Res>? get excusedBy;

}
/// @nodoc
class __$MarkedClassCopyWithImpl<$Res>
    implements _$MarkedClassCopyWith<$Res> {
  __$MarkedClassCopyWithImpl(this._self, this._then);

  final _MarkedClass _self;
  final $Res Function(_MarkedClass) _then;

/// Create a copy of MarkedClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? startsAt = null,Object? endsAt = freezed,Object? subject = null,Object? course = freezed,Object? group = null,Object? kind = null,Object? pool = null,Object? state = null,Object? peerLearning = null,Object? crp = null,Object? excusedBy = freezed,}) {
  return _then(_MarkedClass(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,pool: null == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,peerLearning: null == peerLearning ? _self.peerLearning : peerLearning // ignore: cast_nullable_to_non_nullable
as bool,crp: null == crp ? _self.crp : crp // ignore: cast_nullable_to_non_nullable
as bool,excusedBy: freezed == excusedBy ? _self.excusedBy : excusedBy // ignore: cast_nullable_to_non_nullable
as ExcusedBy?,
  ));
}

/// Create a copy of MarkedClass
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExcusedByCopyWith<$Res>? get excusedBy {
    if (_self.excusedBy == null) {
    return null;
  }

  return $ExcusedByCopyWith<$Res>(_self.excusedBy!, (value) {
    return _then(_self.copyWith(excusedBy: value));
  });
}
}


/// @nodoc
mixin _$ExcusedBy {

 String get kind; String? get department; String? get reason;@JsonKey(name: 'off_campus') bool get offCampus;/// The leave request's id (`kind: leave`).
 int? get leave;@JsonKey(name: 'start_date') String? get startDate;@JsonKey(name: 'end_date') String? get endDate; String? get label;
/// Create a copy of ExcusedBy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExcusedByCopyWith<ExcusedBy> get copyWith => _$ExcusedByCopyWithImpl<ExcusedBy>(this as ExcusedBy, _$identity);

  /// Serializes this ExcusedBy to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExcusedBy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExcusedBy&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.offCampus, _this.offCampus) || other.offCampus == _this.offCampus)&&(identical(other.leave, _this.leave) || other.leave == _this.leave)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExcusedBy;
  return Object.hash(runtimeType,_this.kind,_this.department,_this.reason,_this.offCampus,_this.leave,_this.startDate,_this.endDate,_this.label);
}

@override
String toString() {
  final _this = this as ExcusedBy;
  return 'ExcusedBy(kind: ${_this.kind}, department: ${_this.department}, reason: ${_this.reason}, offCampus: ${_this.offCampus}, leave: ${_this.leave}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $ExcusedByCopyWith<$Res>  {
  factory $ExcusedByCopyWith(ExcusedBy value, $Res Function(ExcusedBy) _then) = _$ExcusedByCopyWithImpl;
@useResult
$Res call({
 String kind, String? department, String? reason,@JsonKey(name: 'off_campus') bool offCampus, int? leave,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'end_date') String? endDate, String? label
});




}
/// @nodoc
class _$ExcusedByCopyWithImpl<$Res>
    implements $ExcusedByCopyWith<$Res> {
  _$ExcusedByCopyWithImpl(this._self, this._then);

  final ExcusedBy _self;
  final $Res Function(ExcusedBy) _then;

/// Create a copy of ExcusedBy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? department = freezed,Object? reason = freezed,Object? offCampus = null,Object? leave = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? label = freezed,}) {
  return _then(ExcusedBy(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,offCampus: null == offCampus ? _self.offCampus : offCampus // ignore: cast_nullable_to_non_nullable
as bool,leave: freezed == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as int?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExcusedBy].
extension ExcusedByPatterns on ExcusedBy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExcusedBy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExcusedBy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExcusedBy value)  $default,){
final _that = this;
switch (_that) {
case _ExcusedBy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExcusedBy value)?  $default,){
final _that = this;
switch (_that) {
case _ExcusedBy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String? department,  String? reason, @JsonKey(name: 'off_campus')  bool offCampus,  int? leave, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate,  String? label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExcusedBy() when $default != null:
return $default(_that.kind,_that.department,_that.reason,_that.offCampus,_that.leave,_that.startDate,_that.endDate,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String? department,  String? reason, @JsonKey(name: 'off_campus')  bool offCampus,  int? leave, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate,  String? label)  $default,) {final _that = this;
switch (_that) {
case _ExcusedBy():
return $default(_that.kind,_that.department,_that.reason,_that.offCampus,_that.leave,_that.startDate,_that.endDate,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String? department,  String? reason, @JsonKey(name: 'off_campus')  bool offCampus,  int? leave, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate,  String? label)?  $default,) {final _that = this;
switch (_that) {
case _ExcusedBy() when $default != null:
return $default(_that.kind,_that.department,_that.reason,_that.offCampus,_that.leave,_that.startDate,_that.endDate,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExcusedBy implements ExcusedBy {
  const _ExcusedBy({required this.kind, this.department, this.reason, @JsonKey(name: 'off_campus') this.offCampus = false, this.leave, @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'end_date') this.endDate, this.label});
  factory _ExcusedBy.fromJson(Map<String, dynamic> json) => _$ExcusedByFromJson(json);

@override final  String kind;
@override final  String? department;
@override final  String? reason;
@override@JsonKey(name: 'off_campus') final  bool offCampus;
/// The leave request's id (`kind: leave`).
@override final  int? leave;
@override@JsonKey(name: 'start_date') final  String? startDate;
@override@JsonKey(name: 'end_date') final  String? endDate;
@override final  String? label;

/// Create a copy of ExcusedBy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExcusedByCopyWith<_ExcusedBy> get copyWith => __$ExcusedByCopyWithImpl<_ExcusedBy>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExcusedByToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExcusedBy&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.department, department) || other.department == department)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.offCampus, offCampus) || other.offCampus == offCampus)&&(identical(other.leave, leave) || other.leave == leave)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,department,reason,offCampus,leave,startDate,endDate,label);
}

@override
String toString() {
    return 'ExcusedBy(kind: $kind, department: $department, reason: $reason, offCampus: $offCampus, leave: $leave, startDate: $startDate, endDate: $endDate, label: $label)';
}


}

/// @nodoc
abstract mixin class _$ExcusedByCopyWith<$Res> implements $ExcusedByCopyWith<$Res> {
  factory _$ExcusedByCopyWith(_ExcusedBy value, $Res Function(_ExcusedBy) _then) = __$ExcusedByCopyWithImpl;
@override @useResult
$Res call({
 String kind, String? department, String? reason,@JsonKey(name: 'off_campus') bool offCampus, int? leave,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'end_date') String? endDate, String? label
});




}
/// @nodoc
class __$ExcusedByCopyWithImpl<$Res>
    implements _$ExcusedByCopyWith<$Res> {
  __$ExcusedByCopyWithImpl(this._self, this._then);

  final _ExcusedBy _self;
  final $Res Function(_ExcusedBy) _then;

/// Create a copy of ExcusedBy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? department = freezed,Object? reason = freezed,Object? offCampus = null,Object? leave = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? label = freezed,}) {
  return _then(_ExcusedBy(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,offCampus: null == offCampus ? _self.offCampus : offCampus // ignore: cast_nullable_to_non_nullable
as bool,leave: freezed == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as int?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
