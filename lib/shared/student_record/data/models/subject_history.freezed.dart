// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subject_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubjectHistory {

 int get course; List<SubjectClass> get classes; List<WeekPoint> get series; List<SubjectStep> get steps;
/// Create a copy of SubjectHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectHistoryCopyWith<SubjectHistory> get copyWith => _$SubjectHistoryCopyWithImpl<SubjectHistory>(this as SubjectHistory, _$identity);

  /// Serializes this SubjectHistory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubjectHistory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectHistory&&(identical(other.course, _this.course) || other.course == _this.course)&&const DeepCollectionEquality().equals(other.classes, _this.classes)&&const DeepCollectionEquality().equals(other.series, _this.series)&&const DeepCollectionEquality().equals(other.steps, _this.steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubjectHistory;
  return Object.hash(runtimeType,_this.course,const DeepCollectionEquality().hash(_this.classes),const DeepCollectionEquality().hash(_this.series),const DeepCollectionEquality().hash(_this.steps));
}

@override
String toString() {
  final _this = this as SubjectHistory;
  return 'SubjectHistory(course: ${_this.course}, classes: ${_this.classes}, series: ${_this.series}, steps: ${_this.steps})';
}


}

/// @nodoc
abstract mixin class $SubjectHistoryCopyWith<$Res>  {
  factory $SubjectHistoryCopyWith(SubjectHistory value, $Res Function(SubjectHistory) _then) = _$SubjectHistoryCopyWithImpl;
@useResult
$Res call({
 int course, List<SubjectClass> classes, List<WeekPoint> series, List<SubjectStep> steps
});




}
/// @nodoc
class _$SubjectHistoryCopyWithImpl<$Res>
    implements $SubjectHistoryCopyWith<$Res> {
  _$SubjectHistoryCopyWithImpl(this._self, this._then);

  final SubjectHistory _self;
  final $Res Function(SubjectHistory) _then;

/// Create a copy of SubjectHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,Object? classes = null,Object? series = null,Object? steps = null,}) {
  return _then(SubjectHistory(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<SubjectClass>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<WeekPoint>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<SubjectStep>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubjectHistory].
extension SubjectHistoryPatterns on SubjectHistory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectHistory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectHistory value)  $default,){
final _that = this;
switch (_that) {
case _SubjectHistory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectHistory value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectHistory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int course,  List<SubjectClass> classes,  List<WeekPoint> series,  List<SubjectStep> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectHistory() when $default != null:
return $default(_that.course,_that.classes,_that.series,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int course,  List<SubjectClass> classes,  List<WeekPoint> series,  List<SubjectStep> steps)  $default,) {final _that = this;
switch (_that) {
case _SubjectHistory():
return $default(_that.course,_that.classes,_that.series,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int course,  List<SubjectClass> classes,  List<WeekPoint> series,  List<SubjectStep> steps)?  $default,) {final _that = this;
switch (_that) {
case _SubjectHistory() when $default != null:
return $default(_that.course,_that.classes,_that.series,_that.steps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubjectHistory implements SubjectHistory {
  const _SubjectHistory({required this.course,  List<SubjectClass> classes = const <SubjectClass>[],  List<WeekPoint> series = const <WeekPoint>[],  List<SubjectStep> steps = const <SubjectStep>[]}): _classes = classes,_series = series,_steps = steps;
  factory _SubjectHistory.fromJson(Map<String, dynamic> json) => _$SubjectHistoryFromJson(json);

@override final  int course;
 final  List<SubjectClass> _classes;
@override@JsonKey() List<SubjectClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}

 final  List<WeekPoint> _series;
@override@JsonKey() List<WeekPoint> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

 final  List<SubjectStep> _steps;
@override@JsonKey() List<SubjectStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of SubjectHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectHistoryCopyWith<_SubjectHistory> get copyWith => __$SubjectHistoryCopyWithImpl<_SubjectHistory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubjectHistoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectHistory&&(identical(other.course, course) || other.course == course)&&const DeepCollectionEquality().equals(other.classes, _classes)&&const DeepCollectionEquality().equals(other.series, _series)&&const DeepCollectionEquality().equals(other.steps, _steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,course,const DeepCollectionEquality().hash(_classes),const DeepCollectionEquality().hash(_series),const DeepCollectionEquality().hash(_steps));
}

@override
String toString() {
    return 'SubjectHistory(course: $course, classes: $classes, series: $series, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$SubjectHistoryCopyWith<$Res> implements $SubjectHistoryCopyWith<$Res> {
  factory _$SubjectHistoryCopyWith(_SubjectHistory value, $Res Function(_SubjectHistory) _then) = __$SubjectHistoryCopyWithImpl;
@override @useResult
$Res call({
 int course, List<SubjectClass> classes, List<WeekPoint> series, List<SubjectStep> steps
});




}
/// @nodoc
class __$SubjectHistoryCopyWithImpl<$Res>
    implements _$SubjectHistoryCopyWith<$Res> {
  __$SubjectHistoryCopyWithImpl(this._self, this._then);

  final _SubjectHistory _self;
  final $Res Function(_SubjectHistory) _then;

/// Create a copy of SubjectHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? classes = null,Object? series = null,Object? steps = null,}) {
  return _then(_SubjectHistory(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<SubjectClass>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<WeekPoint>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<SubjectStep>,
  ));
}


}


/// @nodoc
mixin _$SubjectClass {

 String get date; String get period;@JsonKey(name: 'starts_at') String get startsAt; String get kind; String get pool; String get group; String get state;/// Whether it counts towards the % (a regular class on a closed day,
/// not excused).
 bool get counted;@JsonKey(name: 'excused_by') ExcusedBy? get excusedBy;
/// Create a copy of SubjectClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectClassCopyWith<SubjectClass> get copyWith => _$SubjectClassCopyWithImpl<SubjectClass>(this as SubjectClass, _$identity);

  /// Serializes this SubjectClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubjectClass;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectClass&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.pool, _this.pool) || other.pool == _this.pool)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.counted, _this.counted) || other.counted == _this.counted)&&(identical(other.excusedBy, _this.excusedBy) || other.excusedBy == _this.excusedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubjectClass;
  return Object.hash(runtimeType,_this.date,_this.period,_this.startsAt,_this.kind,_this.pool,_this.group,_this.state,_this.counted,_this.excusedBy);
}

@override
String toString() {
  final _this = this as SubjectClass;
  return 'SubjectClass(date: ${_this.date}, period: ${_this.period}, startsAt: ${_this.startsAt}, kind: ${_this.kind}, pool: ${_this.pool}, group: ${_this.group}, state: ${_this.state}, counted: ${_this.counted}, excusedBy: ${_this.excusedBy})';
}


}

/// @nodoc
abstract mixin class $SubjectClassCopyWith<$Res>  {
  factory $SubjectClassCopyWith(SubjectClass value, $Res Function(SubjectClass) _then) = _$SubjectClassCopyWithImpl;
@useResult
$Res call({
 String date, String period,@JsonKey(name: 'starts_at') String startsAt, String kind, String pool, String group, String state, bool counted,@JsonKey(name: 'excused_by') ExcusedBy? excusedBy
});


$ExcusedByCopyWith<$Res>? get excusedBy;

}
/// @nodoc
class _$SubjectClassCopyWithImpl<$Res>
    implements $SubjectClassCopyWith<$Res> {
  _$SubjectClassCopyWithImpl(this._self, this._then);

  final SubjectClass _self;
  final $Res Function(SubjectClass) _then;

/// Create a copy of SubjectClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? period = null,Object? startsAt = null,Object? kind = null,Object? pool = null,Object? group = null,Object? state = null,Object? counted = null,Object? excusedBy = freezed,}) {
  return _then(SubjectClass(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,pool: null == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,counted: null == counted ? _self.counted : counted // ignore: cast_nullable_to_non_nullable
as bool,excusedBy: freezed == excusedBy ? _self.excusedBy : excusedBy // ignore: cast_nullable_to_non_nullable
as ExcusedBy?,
  ));
}
/// Create a copy of SubjectClass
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


/// Adds pattern-matching-related methods to [SubjectClass].
extension SubjectClassPatterns on SubjectClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectClass value)  $default,){
final _that = this;
switch (_that) {
case _SubjectClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectClass value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String period, @JsonKey(name: 'starts_at')  String startsAt,  String kind,  String pool,  String group,  String state,  bool counted, @JsonKey(name: 'excused_by')  ExcusedBy? excusedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectClass() when $default != null:
return $default(_that.date,_that.period,_that.startsAt,_that.kind,_that.pool,_that.group,_that.state,_that.counted,_that.excusedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String period, @JsonKey(name: 'starts_at')  String startsAt,  String kind,  String pool,  String group,  String state,  bool counted, @JsonKey(name: 'excused_by')  ExcusedBy? excusedBy)  $default,) {final _that = this;
switch (_that) {
case _SubjectClass():
return $default(_that.date,_that.period,_that.startsAt,_that.kind,_that.pool,_that.group,_that.state,_that.counted,_that.excusedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String period, @JsonKey(name: 'starts_at')  String startsAt,  String kind,  String pool,  String group,  String state,  bool counted, @JsonKey(name: 'excused_by')  ExcusedBy? excusedBy)?  $default,) {final _that = this;
switch (_that) {
case _SubjectClass() when $default != null:
return $default(_that.date,_that.period,_that.startsAt,_that.kind,_that.pool,_that.group,_that.state,_that.counted,_that.excusedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubjectClass implements SubjectClass {
  const _SubjectClass({required this.date, this.period = '', @JsonKey(name: 'starts_at') this.startsAt = '', this.kind = '', this.pool = 'regular', this.group = '', this.state = '', this.counted = false, @JsonKey(name: 'excused_by') this.excusedBy});
  factory _SubjectClass.fromJson(Map<String, dynamic> json) => _$SubjectClassFromJson(json);

@override final  String date;
@override@JsonKey() final  String period;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey() final  String kind;
@override@JsonKey() final  String pool;
@override@JsonKey() final  String group;
@override@JsonKey() final  String state;
/// Whether it counts towards the % (a regular class on a closed day,
/// not excused).
@override@JsonKey() final  bool counted;
@override@JsonKey(name: 'excused_by') final  ExcusedBy? excusedBy;

/// Create a copy of SubjectClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectClassCopyWith<_SubjectClass> get copyWith => __$SubjectClassCopyWithImpl<_SubjectClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubjectClassToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectClass&&(identical(other.date, date) || other.date == date)&&(identical(other.period, period) || other.period == period)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.pool, pool) || other.pool == pool)&&(identical(other.group, group) || other.group == group)&&(identical(other.state, state) || other.state == state)&&(identical(other.counted, counted) || other.counted == counted)&&(identical(other.excusedBy, excusedBy) || other.excusedBy == excusedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,period,startsAt,kind,pool,group,state,counted,excusedBy);
}

@override
String toString() {
    return 'SubjectClass(date: $date, period: $period, startsAt: $startsAt, kind: $kind, pool: $pool, group: $group, state: $state, counted: $counted, excusedBy: $excusedBy)';
}


}

/// @nodoc
abstract mixin class _$SubjectClassCopyWith<$Res> implements $SubjectClassCopyWith<$Res> {
  factory _$SubjectClassCopyWith(_SubjectClass value, $Res Function(_SubjectClass) _then) = __$SubjectClassCopyWithImpl;
@override @useResult
$Res call({
 String date, String period,@JsonKey(name: 'starts_at') String startsAt, String kind, String pool, String group, String state, bool counted,@JsonKey(name: 'excused_by') ExcusedBy? excusedBy
});


@override $ExcusedByCopyWith<$Res>? get excusedBy;

}
/// @nodoc
class __$SubjectClassCopyWithImpl<$Res>
    implements _$SubjectClassCopyWith<$Res> {
  __$SubjectClassCopyWithImpl(this._self, this._then);

  final _SubjectClass _self;
  final $Res Function(_SubjectClass) _then;

/// Create a copy of SubjectClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? period = null,Object? startsAt = null,Object? kind = null,Object? pool = null,Object? group = null,Object? state = null,Object? counted = null,Object? excusedBy = freezed,}) {
  return _then(_SubjectClass(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,pool: null == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,counted: null == counted ? _self.counted : counted // ignore: cast_nullable_to_non_nullable
as bool,excusedBy: freezed == excusedBy ? _self.excusedBy : excusedBy // ignore: cast_nullable_to_non_nullable
as ExcusedBy?,
  ));
}

/// Create a copy of SubjectClass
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
mixin _$WeekPoint {

@JsonKey(name: 'week_of') String get weekOf; double get percent; int get delivered;
/// Create a copy of WeekPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeekPointCopyWith<WeekPoint> get copyWith => _$WeekPointCopyWithImpl<WeekPoint>(this as WeekPoint, _$identity);

  /// Serializes this WeekPoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WeekPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeekPoint&&(identical(other.weekOf, _this.weekOf) || other.weekOf == _this.weekOf)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.delivered, _this.delivered) || other.delivered == _this.delivered));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WeekPoint;
  return Object.hash(runtimeType,_this.weekOf,_this.percent,_this.delivered);
}

@override
String toString() {
  final _this = this as WeekPoint;
  return 'WeekPoint(weekOf: ${_this.weekOf}, percent: ${_this.percent}, delivered: ${_this.delivered})';
}


}

/// @nodoc
abstract mixin class $WeekPointCopyWith<$Res>  {
  factory $WeekPointCopyWith(WeekPoint value, $Res Function(WeekPoint) _then) = _$WeekPointCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'week_of') String weekOf, double percent, int delivered
});




}
/// @nodoc
class _$WeekPointCopyWithImpl<$Res>
    implements $WeekPointCopyWith<$Res> {
  _$WeekPointCopyWithImpl(this._self, this._then);

  final WeekPoint _self;
  final $Res Function(WeekPoint) _then;

/// Create a copy of WeekPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weekOf = null,Object? percent = null,Object? delivered = null,}) {
  return _then(WeekPoint(
weekOf: null == weekOf ? _self.weekOf : weekOf // ignore: cast_nullable_to_non_nullable
as String,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WeekPoint].
extension WeekPointPatterns on WeekPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeekPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeekPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeekPoint value)  $default,){
final _that = this;
switch (_that) {
case _WeekPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeekPoint value)?  $default,){
final _that = this;
switch (_that) {
case _WeekPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'week_of')  String weekOf,  double percent,  int delivered)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeekPoint() when $default != null:
return $default(_that.weekOf,_that.percent,_that.delivered);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'week_of')  String weekOf,  double percent,  int delivered)  $default,) {final _that = this;
switch (_that) {
case _WeekPoint():
return $default(_that.weekOf,_that.percent,_that.delivered);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'week_of')  String weekOf,  double percent,  int delivered)?  $default,) {final _that = this;
switch (_that) {
case _WeekPoint() when $default != null:
return $default(_that.weekOf,_that.percent,_that.delivered);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeekPoint implements WeekPoint {
  const _WeekPoint({@JsonKey(name: 'week_of') required this.weekOf, required this.percent, this.delivered = 0});
  factory _WeekPoint.fromJson(Map<String, dynamic> json) => _$WeekPointFromJson(json);

@override@JsonKey(name: 'week_of') final  String weekOf;
@override final  double percent;
@override@JsonKey() final  int delivered;

/// Create a copy of WeekPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeekPointCopyWith<_WeekPoint> get copyWith => __$WeekPointCopyWithImpl<_WeekPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeekPointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeekPoint&&(identical(other.weekOf, weekOf) || other.weekOf == weekOf)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.delivered, delivered) || other.delivered == delivered));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weekOf,percent,delivered);
}

@override
String toString() {
    return 'WeekPoint(weekOf: $weekOf, percent: $percent, delivered: $delivered)';
}


}

/// @nodoc
abstract mixin class _$WeekPointCopyWith<$Res> implements $WeekPointCopyWith<$Res> {
  factory _$WeekPointCopyWith(_WeekPoint value, $Res Function(_WeekPoint) _then) = __$WeekPointCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'week_of') String weekOf, double percent, int delivered
});




}
/// @nodoc
class __$WeekPointCopyWithImpl<$Res>
    implements _$WeekPointCopyWith<$Res> {
  __$WeekPointCopyWithImpl(this._self, this._then);

  final _WeekPoint _self;
  final $Res Function(_WeekPoint) _then;

/// Create a copy of WeekPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weekOf = null,Object? percent = null,Object? delivered = null,}) {
  return _then(_WeekPoint(
weekOf: null == weekOf ? _self.weekOf : weekOf // ignore: cast_nullable_to_non_nullable
as String,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SubjectStep {

/// `ladder` or `threshold`.
 String get type;@JsonKey(name: 'kind_label') String get kindLabel; int get level; String? get on; String get action;/// A threshold flag's `open` / `recovering` / `lifted`.
 String? get status; String get rule;/// The notices emailed for this step (student and parents).
 List<StepNotice> get emails;
/// Create a copy of SubjectStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectStepCopyWith<SubjectStep> get copyWith => _$SubjectStepCopyWithImpl<SubjectStep>(this as SubjectStep, _$identity);

  /// Serializes this SubjectStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubjectStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectStep&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.kindLabel, _this.kindLabel) || other.kindLabel == _this.kindLabel)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.on, _this.on) || other.on == _this.on)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&const DeepCollectionEquality().equals(other.emails, _this.emails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubjectStep;
  return Object.hash(runtimeType,_this.type,_this.kindLabel,_this.level,_this.on,_this.action,_this.status,_this.rule,const DeepCollectionEquality().hash(_this.emails));
}

@override
String toString() {
  final _this = this as SubjectStep;
  return 'SubjectStep(type: ${_this.type}, kindLabel: ${_this.kindLabel}, level: ${_this.level}, on: ${_this.on}, action: ${_this.action}, status: ${_this.status}, rule: ${_this.rule}, emails: ${_this.emails})';
}


}

/// @nodoc
abstract mixin class $SubjectStepCopyWith<$Res>  {
  factory $SubjectStepCopyWith(SubjectStep value, $Res Function(SubjectStep) _then) = _$SubjectStepCopyWithImpl;
@useResult
$Res call({
 String type,@JsonKey(name: 'kind_label') String kindLabel, int level, String? on, String action, String? status, String rule, List<StepNotice> emails
});




}
/// @nodoc
class _$SubjectStepCopyWithImpl<$Res>
    implements $SubjectStepCopyWith<$Res> {
  _$SubjectStepCopyWithImpl(this._self, this._then);

  final SubjectStep _self;
  final $Res Function(SubjectStep) _then;

/// Create a copy of SubjectStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? kindLabel = null,Object? level = null,Object? on = freezed,Object? action = null,Object? status = freezed,Object? rule = null,Object? emails = null,}) {
  return _then(SubjectStep(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,on: freezed == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,emails: null == emails ? _self.emails : emails // ignore: cast_nullable_to_non_nullable
as List<StepNotice>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubjectStep].
extension SubjectStepPatterns on SubjectStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectStep value)  $default,){
final _that = this;
switch (_that) {
case _SubjectStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectStep value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type, @JsonKey(name: 'kind_label')  String kindLabel,  int level,  String? on,  String action,  String? status,  String rule,  List<StepNotice> emails)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectStep() when $default != null:
return $default(_that.type,_that.kindLabel,_that.level,_that.on,_that.action,_that.status,_that.rule,_that.emails);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type, @JsonKey(name: 'kind_label')  String kindLabel,  int level,  String? on,  String action,  String? status,  String rule,  List<StepNotice> emails)  $default,) {final _that = this;
switch (_that) {
case _SubjectStep():
return $default(_that.type,_that.kindLabel,_that.level,_that.on,_that.action,_that.status,_that.rule,_that.emails);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type, @JsonKey(name: 'kind_label')  String kindLabel,  int level,  String? on,  String action,  String? status,  String rule,  List<StepNotice> emails)?  $default,) {final _that = this;
switch (_that) {
case _SubjectStep() when $default != null:
return $default(_that.type,_that.kindLabel,_that.level,_that.on,_that.action,_that.status,_that.rule,_that.emails);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubjectStep implements SubjectStep {
  const _SubjectStep({this.type = 'ladder', @JsonKey(name: 'kind_label') this.kindLabel = '', this.level = 0, this.on, this.action = '', this.status, this.rule = '',  List<StepNotice> emails = const <StepNotice>[]}): _emails = emails;
  factory _SubjectStep.fromJson(Map<String, dynamic> json) => _$SubjectStepFromJson(json);

/// `ladder` or `threshold`.
@override@JsonKey() final  String type;
@override@JsonKey(name: 'kind_label') final  String kindLabel;
@override@JsonKey() final  int level;
@override final  String? on;
@override@JsonKey() final  String action;
/// A threshold flag's `open` / `recovering` / `lifted`.
@override final  String? status;
@override@JsonKey() final  String rule;
/// The notices emailed for this step (student and parents).
 final  List<StepNotice> _emails;
/// The notices emailed for this step (student and parents).
@override@JsonKey() List<StepNotice> get emails {
  if (_emails is EqualUnmodifiableListView) return _emails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_emails);
}


/// Create a copy of SubjectStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectStepCopyWith<_SubjectStep> get copyWith => __$SubjectStepCopyWithImpl<_SubjectStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubjectStepToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectStep&&(identical(other.type, type) || other.type == type)&&(identical(other.kindLabel, kindLabel) || other.kindLabel == kindLabel)&&(identical(other.level, level) || other.level == level)&&(identical(other.on, on) || other.on == on)&&(identical(other.action, action) || other.action == action)&&(identical(other.status, status) || other.status == status)&&(identical(other.rule, rule) || other.rule == rule)&&const DeepCollectionEquality().equals(other.emails, _emails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,kindLabel,level,on,action,status,rule,const DeepCollectionEquality().hash(_emails));
}

@override
String toString() {
    return 'SubjectStep(type: $type, kindLabel: $kindLabel, level: $level, on: $on, action: $action, status: $status, rule: $rule, emails: $emails)';
}


}

/// @nodoc
abstract mixin class _$SubjectStepCopyWith<$Res> implements $SubjectStepCopyWith<$Res> {
  factory _$SubjectStepCopyWith(_SubjectStep value, $Res Function(_SubjectStep) _then) = __$SubjectStepCopyWithImpl;
@override @useResult
$Res call({
 String type,@JsonKey(name: 'kind_label') String kindLabel, int level, String? on, String action, String? status, String rule, List<StepNotice> emails
});




}
/// @nodoc
class __$SubjectStepCopyWithImpl<$Res>
    implements _$SubjectStepCopyWith<$Res> {
  __$SubjectStepCopyWithImpl(this._self, this._then);

  final _SubjectStep _self;
  final $Res Function(_SubjectStep) _then;

/// Create a copy of SubjectStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? kindLabel = null,Object? level = null,Object? on = freezed,Object? action = null,Object? status = freezed,Object? rule = null,Object? emails = null,}) {
  return _then(_SubjectStep(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,on: freezed == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,emails: null == emails ? _self._emails : emails // ignore: cast_nullable_to_non_nullable
as List<StepNotice>,
  ));
}


}


/// @nodoc
mixin _$StepNotice {

/// `student` or `parent`.
 String get audience;@JsonKey(name: 'recipient_name') String get recipientName; String get subject; String get body;/// `queued`, `sent`, `failed`, `no_address`.
 String get status;@JsonKey(name: 'sent_at') String? get sentAt;
/// Create a copy of StepNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StepNoticeCopyWith<StepNotice> get copyWith => _$StepNoticeCopyWithImpl<StepNotice>(this as StepNotice, _$identity);

  /// Serializes this StepNotice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StepNotice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StepNotice&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.recipientName, _this.recipientName) || other.recipientName == _this.recipientName)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.sentAt, _this.sentAt) || other.sentAt == _this.sentAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StepNotice;
  return Object.hash(runtimeType,_this.audience,_this.recipientName,_this.subject,_this.body,_this.status,_this.sentAt);
}

@override
String toString() {
  final _this = this as StepNotice;
  return 'StepNotice(audience: ${_this.audience}, recipientName: ${_this.recipientName}, subject: ${_this.subject}, body: ${_this.body}, status: ${_this.status}, sentAt: ${_this.sentAt})';
}


}

/// @nodoc
abstract mixin class $StepNoticeCopyWith<$Res>  {
  factory $StepNoticeCopyWith(StepNotice value, $Res Function(StepNotice) _then) = _$StepNoticeCopyWithImpl;
@useResult
$Res call({
 String audience,@JsonKey(name: 'recipient_name') String recipientName, String subject, String body, String status,@JsonKey(name: 'sent_at') String? sentAt
});




}
/// @nodoc
class _$StepNoticeCopyWithImpl<$Res>
    implements $StepNoticeCopyWith<$Res> {
  _$StepNoticeCopyWithImpl(this._self, this._then);

  final StepNotice _self;
  final $Res Function(StepNotice) _then;

/// Create a copy of StepNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? audience = null,Object? recipientName = null,Object? subject = null,Object? body = null,Object? status = null,Object? sentAt = freezed,}) {
  return _then(StepNotice(
audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,recipientName: null == recipientName ? _self.recipientName : recipientName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StepNotice].
extension StepNoticePatterns on StepNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StepNotice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StepNotice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StepNotice value)  $default,){
final _that = this;
switch (_that) {
case _StepNotice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StepNotice value)?  $default,){
final _that = this;
switch (_that) {
case _StepNotice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String audience, @JsonKey(name: 'recipient_name')  String recipientName,  String subject,  String body,  String status, @JsonKey(name: 'sent_at')  String? sentAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StepNotice() when $default != null:
return $default(_that.audience,_that.recipientName,_that.subject,_that.body,_that.status,_that.sentAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String audience, @JsonKey(name: 'recipient_name')  String recipientName,  String subject,  String body,  String status, @JsonKey(name: 'sent_at')  String? sentAt)  $default,) {final _that = this;
switch (_that) {
case _StepNotice():
return $default(_that.audience,_that.recipientName,_that.subject,_that.body,_that.status,_that.sentAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String audience, @JsonKey(name: 'recipient_name')  String recipientName,  String subject,  String body,  String status, @JsonKey(name: 'sent_at')  String? sentAt)?  $default,) {final _that = this;
switch (_that) {
case _StepNotice() when $default != null:
return $default(_that.audience,_that.recipientName,_that.subject,_that.body,_that.status,_that.sentAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StepNotice implements StepNotice {
  const _StepNotice({this.audience = 'student', @JsonKey(name: 'recipient_name') this.recipientName = '', this.subject = '', this.body = '', this.status = '', @JsonKey(name: 'sent_at') this.sentAt});
  factory _StepNotice.fromJson(Map<String, dynamic> json) => _$StepNoticeFromJson(json);

/// `student` or `parent`.
@override@JsonKey() final  String audience;
@override@JsonKey(name: 'recipient_name') final  String recipientName;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String body;
/// `queued`, `sent`, `failed`, `no_address`.
@override@JsonKey() final  String status;
@override@JsonKey(name: 'sent_at') final  String? sentAt;

/// Create a copy of StepNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StepNoticeCopyWith<_StepNotice> get copyWith => __$StepNoticeCopyWithImpl<_StepNotice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StepNoticeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StepNotice&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.recipientName, recipientName) || other.recipientName == recipientName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.body, body) || other.body == body)&&(identical(other.status, status) || other.status == status)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,audience,recipientName,subject,body,status,sentAt);
}

@override
String toString() {
    return 'StepNotice(audience: $audience, recipientName: $recipientName, subject: $subject, body: $body, status: $status, sentAt: $sentAt)';
}


}

/// @nodoc
abstract mixin class _$StepNoticeCopyWith<$Res> implements $StepNoticeCopyWith<$Res> {
  factory _$StepNoticeCopyWith(_StepNotice value, $Res Function(_StepNotice) _then) = __$StepNoticeCopyWithImpl;
@override @useResult
$Res call({
 String audience,@JsonKey(name: 'recipient_name') String recipientName, String subject, String body, String status,@JsonKey(name: 'sent_at') String? sentAt
});




}
/// @nodoc
class __$StepNoticeCopyWithImpl<$Res>
    implements _$StepNoticeCopyWith<$Res> {
  __$StepNoticeCopyWithImpl(this._self, this._then);

  final _StepNotice _self;
  final $Res Function(_StepNotice) _then;

/// Create a copy of StepNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? audience = null,Object? recipientName = null,Object? subject = null,Object? body = null,Object? status = null,Object? sentAt = freezed,}) {
  return _then(_StepNotice(
audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,recipientName: null == recipientName ? _self.recipientName : recipientName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
