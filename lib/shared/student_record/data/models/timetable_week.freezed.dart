// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timetable_week.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimetableWeek {

@JsonKey(name: 'week_of') String get weekOf; List<TodayClass> get classes;
/// Create a copy of TimetableWeek
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableWeekCopyWith<TimetableWeek> get copyWith => _$TimetableWeekCopyWithImpl<TimetableWeek>(this as TimetableWeek, _$identity);

  /// Serializes this TimetableWeek to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimetableWeek;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableWeek&&(identical(other.weekOf, _this.weekOf) || other.weekOf == _this.weekOf)&&const DeepCollectionEquality().equals(other.classes, _this.classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimetableWeek;
  return Object.hash(runtimeType,_this.weekOf,const DeepCollectionEquality().hash(_this.classes));
}

@override
String toString() {
  final _this = this as TimetableWeek;
  return 'TimetableWeek(weekOf: ${_this.weekOf}, classes: ${_this.classes})';
}


}

/// @nodoc
abstract mixin class $TimetableWeekCopyWith<$Res>  {
  factory $TimetableWeekCopyWith(TimetableWeek value, $Res Function(TimetableWeek) _then) = _$TimetableWeekCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'week_of') String weekOf, List<TodayClass> classes
});




}
/// @nodoc
class _$TimetableWeekCopyWithImpl<$Res>
    implements $TimetableWeekCopyWith<$Res> {
  _$TimetableWeekCopyWithImpl(this._self, this._then);

  final TimetableWeek _self;
  final $Res Function(TimetableWeek) _then;

/// Create a copy of TimetableWeek
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weekOf = null,Object? classes = null,}) {
  return _then(TimetableWeek(
weekOf: null == weekOf ? _self.weekOf : weekOf // ignore: cast_nullable_to_non_nullable
as String,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<TodayClass>,
  ));
}

}


/// Adds pattern-matching-related methods to [TimetableWeek].
extension TimetableWeekPatterns on TimetableWeek {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimetableWeek value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimetableWeek() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimetableWeek value)  $default,){
final _that = this;
switch (_that) {
case _TimetableWeek():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimetableWeek value)?  $default,){
final _that = this;
switch (_that) {
case _TimetableWeek() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'week_of')  String weekOf,  List<TodayClass> classes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimetableWeek() when $default != null:
return $default(_that.weekOf,_that.classes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'week_of')  String weekOf,  List<TodayClass> classes)  $default,) {final _that = this;
switch (_that) {
case _TimetableWeek():
return $default(_that.weekOf,_that.classes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'week_of')  String weekOf,  List<TodayClass> classes)?  $default,) {final _that = this;
switch (_that) {
case _TimetableWeek() when $default != null:
return $default(_that.weekOf,_that.classes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimetableWeek implements TimetableWeek {
  const _TimetableWeek({@JsonKey(name: 'week_of') required this.weekOf,  List<TodayClass> classes = const <TodayClass>[]}): _classes = classes;
  factory _TimetableWeek.fromJson(Map<String, dynamic> json) => _$TimetableWeekFromJson(json);

@override@JsonKey(name: 'week_of') final  String weekOf;
 final  List<TodayClass> _classes;
@override@JsonKey() List<TodayClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}


/// Create a copy of TimetableWeek
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimetableWeekCopyWith<_TimetableWeek> get copyWith => __$TimetableWeekCopyWithImpl<_TimetableWeek>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimetableWeekToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimetableWeek&&(identical(other.weekOf, weekOf) || other.weekOf == weekOf)&&const DeepCollectionEquality().equals(other.classes, _classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weekOf,const DeepCollectionEquality().hash(_classes));
}

@override
String toString() {
    return 'TimetableWeek(weekOf: $weekOf, classes: $classes)';
}


}

/// @nodoc
abstract mixin class _$TimetableWeekCopyWith<$Res> implements $TimetableWeekCopyWith<$Res> {
  factory _$TimetableWeekCopyWith(_TimetableWeek value, $Res Function(_TimetableWeek) _then) = __$TimetableWeekCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'week_of') String weekOf, List<TodayClass> classes
});




}
/// @nodoc
class __$TimetableWeekCopyWithImpl<$Res>
    implements _$TimetableWeekCopyWith<$Res> {
  __$TimetableWeekCopyWithImpl(this._self, this._then);

  final _TimetableWeek _self;
  final $Res Function(_TimetableWeek) _then;

/// Create a copy of TimetableWeek
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weekOf = null,Object? classes = null,}) {
  return _then(_TimetableWeek(
weekOf: null == weekOf ? _self.weekOf : weekOf // ignore: cast_nullable_to_non_nullable
as String,classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<TodayClass>,
  ));
}


}

// dart format on
