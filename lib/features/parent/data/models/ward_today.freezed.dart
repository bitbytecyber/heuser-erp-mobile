// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ward_today.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardToday {

 String get date; GateTimes get gate; List<TodayClass> get classes; List<CollegeTrip> get trips;
/// Create a copy of WardToday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardTodayCopyWith<WardToday> get copyWith => _$WardTodayCopyWithImpl<WardToday>(this as WardToday, _$identity);

  /// Serializes this WardToday to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardToday;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardToday&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.gate, _this.gate) || other.gate == _this.gate)&&const DeepCollectionEquality().equals(other.classes, _this.classes)&&const DeepCollectionEquality().equals(other.trips, _this.trips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardToday;
  return Object.hash(runtimeType,_this.date,_this.gate,const DeepCollectionEquality().hash(_this.classes),const DeepCollectionEquality().hash(_this.trips));
}

@override
String toString() {
  final _this = this as WardToday;
  return 'WardToday(date: ${_this.date}, gate: ${_this.gate}, classes: ${_this.classes}, trips: ${_this.trips})';
}


}

/// @nodoc
abstract mixin class $WardTodayCopyWith<$Res>  {
  factory $WardTodayCopyWith(WardToday value, $Res Function(WardToday) _then) = _$WardTodayCopyWithImpl;
@useResult
$Res call({
 String date, GateTimes gate, List<TodayClass> classes, List<CollegeTrip> trips
});


$GateTimesCopyWith<$Res> get gate;

}
/// @nodoc
class _$WardTodayCopyWithImpl<$Res>
    implements $WardTodayCopyWith<$Res> {
  _$WardTodayCopyWithImpl(this._self, this._then);

  final WardToday _self;
  final $Res Function(WardToday) _then;

/// Create a copy of WardToday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? gate = null,Object? classes = null,Object? trips = null,}) {
  return _then(WardToday(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,gate: null == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as GateTimes,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<TodayClass>,trips: null == trips ? _self.trips : trips // ignore: cast_nullable_to_non_nullable
as List<CollegeTrip>,
  ));
}
/// Create a copy of WardToday
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GateTimesCopyWith<$Res> get gate {
  
  return $GateTimesCopyWith<$Res>(_self.gate, (value) {
    return _then(_self.copyWith(gate: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardToday].
extension WardTodayPatterns on WardToday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardToday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardToday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardToday value)  $default,){
final _that = this;
switch (_that) {
case _WardToday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardToday value)?  $default,){
final _that = this;
switch (_that) {
case _WardToday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  GateTimes gate,  List<TodayClass> classes,  List<CollegeTrip> trips)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardToday() when $default != null:
return $default(_that.date,_that.gate,_that.classes,_that.trips);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  GateTimes gate,  List<TodayClass> classes,  List<CollegeTrip> trips)  $default,) {final _that = this;
switch (_that) {
case _WardToday():
return $default(_that.date,_that.gate,_that.classes,_that.trips);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  GateTimes gate,  List<TodayClass> classes,  List<CollegeTrip> trips)?  $default,) {final _that = this;
switch (_that) {
case _WardToday() when $default != null:
return $default(_that.date,_that.gate,_that.classes,_that.trips);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardToday extends WardToday {
  const _WardToday({required this.date, this.gate = const GateTimes(),  List<TodayClass> classes = const <TodayClass>[],  List<CollegeTrip> trips = const <CollegeTrip>[]}): _classes = classes,_trips = trips,super._();
  factory _WardToday.fromJson(Map<String, dynamic> json) => _$WardTodayFromJson(json);

@override final  String date;
@override@JsonKey() final  GateTimes gate;
 final  List<TodayClass> _classes;
@override@JsonKey() List<TodayClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}

 final  List<CollegeTrip> _trips;
@override@JsonKey() List<CollegeTrip> get trips {
  if (_trips is EqualUnmodifiableListView) return _trips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trips);
}


/// Create a copy of WardToday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardTodayCopyWith<_WardToday> get copyWith => __$WardTodayCopyWithImpl<_WardToday>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardTodayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardToday&&(identical(other.date, date) || other.date == date)&&(identical(other.gate, gate) || other.gate == gate)&&const DeepCollectionEquality().equals(other.classes, _classes)&&const DeepCollectionEquality().equals(other.trips, _trips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,gate,const DeepCollectionEquality().hash(_classes),const DeepCollectionEquality().hash(_trips));
}

@override
String toString() {
    return 'WardToday(date: $date, gate: $gate, classes: $classes, trips: $trips)';
}


}

/// @nodoc
abstract mixin class _$WardTodayCopyWith<$Res> implements $WardTodayCopyWith<$Res> {
  factory _$WardTodayCopyWith(_WardToday value, $Res Function(_WardToday) _then) = __$WardTodayCopyWithImpl;
@override @useResult
$Res call({
 String date, GateTimes gate, List<TodayClass> classes, List<CollegeTrip> trips
});


@override $GateTimesCopyWith<$Res> get gate;

}
/// @nodoc
class __$WardTodayCopyWithImpl<$Res>
    implements _$WardTodayCopyWith<$Res> {
  __$WardTodayCopyWithImpl(this._self, this._then);

  final _WardToday _self;
  final $Res Function(_WardToday) _then;

/// Create a copy of WardToday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? gate = null,Object? classes = null,Object? trips = null,}) {
  return _then(_WardToday(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,gate: null == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as GateTimes,classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<TodayClass>,trips: null == trips ? _self._trips : trips // ignore: cast_nullable_to_non_nullable
as List<CollegeTrip>,
  ));
}

/// Create a copy of WardToday
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GateTimesCopyWith<$Res> get gate {
  
  return $GateTimesCopyWith<$Res>(_self.gate, (value) {
    return _then(_self.copyWith(gate: value));
  });
}
}


/// @nodoc
mixin _$CollegeTrip {

 String get date;@JsonKey(name: 'starts_at') String? get startsAt;@JsonKey(name: 'ends_at') String? get endsAt; String get department; String get category;/// When the Ward was released back (ISO date-time), or `null`.
@JsonKey(name: 'released_at') String? get releasedAt;
/// Create a copy of CollegeTrip
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollegeTripCopyWith<CollegeTrip> get copyWith => _$CollegeTripCopyWithImpl<CollegeTrip>(this as CollegeTrip, _$identity);

  /// Serializes this CollegeTrip to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CollegeTrip;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CollegeTrip&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.releasedAt, _this.releasedAt) || other.releasedAt == _this.releasedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CollegeTrip;
  return Object.hash(runtimeType,_this.date,_this.startsAt,_this.endsAt,_this.department,_this.category,_this.releasedAt);
}

@override
String toString() {
  final _this = this as CollegeTrip;
  return 'CollegeTrip(date: ${_this.date}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, department: ${_this.department}, category: ${_this.category}, releasedAt: ${_this.releasedAt})';
}


}

/// @nodoc
abstract mixin class $CollegeTripCopyWith<$Res>  {
  factory $CollegeTripCopyWith(CollegeTrip value, $Res Function(CollegeTrip) _then) = _$CollegeTripCopyWithImpl;
@useResult
$Res call({
 String date,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'ends_at') String? endsAt, String department, String category,@JsonKey(name: 'released_at') String? releasedAt
});




}
/// @nodoc
class _$CollegeTripCopyWithImpl<$Res>
    implements $CollegeTripCopyWith<$Res> {
  _$CollegeTripCopyWithImpl(this._self, this._then);

  final CollegeTrip _self;
  final $Res Function(CollegeTrip) _then;

/// Create a copy of CollegeTrip
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? department = null,Object? category = null,Object? releasedAt = freezed,}) {
  return _then(CollegeTrip(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,releasedAt: freezed == releasedAt ? _self.releasedAt : releasedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CollegeTrip].
extension CollegeTripPatterns on CollegeTrip {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CollegeTrip value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CollegeTrip() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CollegeTrip value)  $default,){
final _that = this;
switch (_that) {
case _CollegeTrip():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CollegeTrip value)?  $default,){
final _that = this;
switch (_that) {
case _CollegeTrip() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String department,  String category, @JsonKey(name: 'released_at')  String? releasedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CollegeTrip() when $default != null:
return $default(_that.date,_that.startsAt,_that.endsAt,_that.department,_that.category,_that.releasedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String department,  String category, @JsonKey(name: 'released_at')  String? releasedAt)  $default,) {final _that = this;
switch (_that) {
case _CollegeTrip():
return $default(_that.date,_that.startsAt,_that.endsAt,_that.department,_that.category,_that.releasedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String department,  String category, @JsonKey(name: 'released_at')  String? releasedAt)?  $default,) {final _that = this;
switch (_that) {
case _CollegeTrip() when $default != null:
return $default(_that.date,_that.startsAt,_that.endsAt,_that.department,_that.category,_that.releasedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CollegeTrip implements CollegeTrip {
  const _CollegeTrip({required this.date, @JsonKey(name: 'starts_at') this.startsAt, @JsonKey(name: 'ends_at') this.endsAt, this.department = '', this.category = '', @JsonKey(name: 'released_at') this.releasedAt});
  factory _CollegeTrip.fromJson(Map<String, dynamic> json) => _$CollegeTripFromJson(json);

@override final  String date;
@override@JsonKey(name: 'starts_at') final  String? startsAt;
@override@JsonKey(name: 'ends_at') final  String? endsAt;
@override@JsonKey() final  String department;
@override@JsonKey() final  String category;
/// When the Ward was released back (ISO date-time), or `null`.
@override@JsonKey(name: 'released_at') final  String? releasedAt;

/// Create a copy of CollegeTrip
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CollegeTripCopyWith<_CollegeTrip> get copyWith => __$CollegeTripCopyWithImpl<_CollegeTrip>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CollegeTripToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CollegeTrip&&(identical(other.date, date) || other.date == date)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.department, department) || other.department == department)&&(identical(other.category, category) || other.category == category)&&(identical(other.releasedAt, releasedAt) || other.releasedAt == releasedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,startsAt,endsAt,department,category,releasedAt);
}

@override
String toString() {
    return 'CollegeTrip(date: $date, startsAt: $startsAt, endsAt: $endsAt, department: $department, category: $category, releasedAt: $releasedAt)';
}


}

/// @nodoc
abstract mixin class _$CollegeTripCopyWith<$Res> implements $CollegeTripCopyWith<$Res> {
  factory _$CollegeTripCopyWith(_CollegeTrip value, $Res Function(_CollegeTrip) _then) = __$CollegeTripCopyWithImpl;
@override @useResult
$Res call({
 String date,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'ends_at') String? endsAt, String department, String category,@JsonKey(name: 'released_at') String? releasedAt
});




}
/// @nodoc
class __$CollegeTripCopyWithImpl<$Res>
    implements _$CollegeTripCopyWith<$Res> {
  __$CollegeTripCopyWithImpl(this._self, this._then);

  final _CollegeTrip _self;
  final $Res Function(_CollegeTrip) _then;

/// Create a copy of CollegeTrip
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? department = null,Object? category = null,Object? releasedAt = freezed,}) {
  return _then(_CollegeTrip(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,releasedAt: freezed == releasedAt ? _self.releasedAt : releasedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
