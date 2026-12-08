// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teaching_context.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeachingContext {

@JsonKey(name: 'campus_id') int get campusId;@JsonKey(name: 'campus_name') String get campusName;@JsonKey(name: 'year_id') int? get yearId;
/// Create a copy of TeachingContext
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeachingContextCopyWith<TeachingContext> get copyWith => _$TeachingContextCopyWithImpl<TeachingContext>(this as TeachingContext, _$identity);

  /// Serializes this TeachingContext to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TeachingContext;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeachingContext&&(identical(other.campusId, _this.campusId) || other.campusId == _this.campusId)&&(identical(other.campusName, _this.campusName) || other.campusName == _this.campusName)&&(identical(other.yearId, _this.yearId) || other.yearId == _this.yearId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TeachingContext;
  return Object.hash(runtimeType,_this.campusId,_this.campusName,_this.yearId);
}

@override
String toString() {
  final _this = this as TeachingContext;
  return 'TeachingContext(campusId: ${_this.campusId}, campusName: ${_this.campusName}, yearId: ${_this.yearId})';
}


}

/// @nodoc
abstract mixin class $TeachingContextCopyWith<$Res>  {
  factory $TeachingContextCopyWith(TeachingContext value, $Res Function(TeachingContext) _then) = _$TeachingContextCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'campus_id') int campusId,@JsonKey(name: 'campus_name') String campusName,@JsonKey(name: 'year_id') int? yearId
});




}
/// @nodoc
class _$TeachingContextCopyWithImpl<$Res>
    implements $TeachingContextCopyWith<$Res> {
  _$TeachingContextCopyWithImpl(this._self, this._then);

  final TeachingContext _self;
  final $Res Function(TeachingContext) _then;

/// Create a copy of TeachingContext
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? campusId = null,Object? campusName = null,Object? yearId = freezed,}) {
  return _then(TeachingContext(
campusId: null == campusId ? _self.campusId : campusId // ignore: cast_nullable_to_non_nullable
as int,campusName: null == campusName ? _self.campusName : campusName // ignore: cast_nullable_to_non_nullable
as String,yearId: freezed == yearId ? _self.yearId : yearId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TeachingContext].
extension TeachingContextPatterns on TeachingContext {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeachingContext value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeachingContext() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeachingContext value)  $default,){
final _that = this;
switch (_that) {
case _TeachingContext():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeachingContext value)?  $default,){
final _that = this;
switch (_that) {
case _TeachingContext() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'campus_id')  int campusId, @JsonKey(name: 'campus_name')  String campusName, @JsonKey(name: 'year_id')  int? yearId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeachingContext() when $default != null:
return $default(_that.campusId,_that.campusName,_that.yearId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'campus_id')  int campusId, @JsonKey(name: 'campus_name')  String campusName, @JsonKey(name: 'year_id')  int? yearId)  $default,) {final _that = this;
switch (_that) {
case _TeachingContext():
return $default(_that.campusId,_that.campusName,_that.yearId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'campus_id')  int campusId, @JsonKey(name: 'campus_name')  String campusName, @JsonKey(name: 'year_id')  int? yearId)?  $default,) {final _that = this;
switch (_that) {
case _TeachingContext() when $default != null:
return $default(_that.campusId,_that.campusName,_that.yearId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeachingContext implements TeachingContext {
  const _TeachingContext({@JsonKey(name: 'campus_id') required this.campusId, @JsonKey(name: 'campus_name') this.campusName = '', @JsonKey(name: 'year_id') this.yearId});
  factory _TeachingContext.fromJson(Map<String, dynamic> json) => _$TeachingContextFromJson(json);

@override@JsonKey(name: 'campus_id') final  int campusId;
@override@JsonKey(name: 'campus_name') final  String campusName;
@override@JsonKey(name: 'year_id') final  int? yearId;

/// Create a copy of TeachingContext
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeachingContextCopyWith<_TeachingContext> get copyWith => __$TeachingContextCopyWithImpl<_TeachingContext>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeachingContextToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeachingContext&&(identical(other.campusId, campusId) || other.campusId == campusId)&&(identical(other.campusName, campusName) || other.campusName == campusName)&&(identical(other.yearId, yearId) || other.yearId == yearId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,campusId,campusName,yearId);
}

@override
String toString() {
    return 'TeachingContext(campusId: $campusId, campusName: $campusName, yearId: $yearId)';
}


}

/// @nodoc
abstract mixin class _$TeachingContextCopyWith<$Res> implements $TeachingContextCopyWith<$Res> {
  factory _$TeachingContextCopyWith(_TeachingContext value, $Res Function(_TeachingContext) _then) = __$TeachingContextCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'campus_id') int campusId,@JsonKey(name: 'campus_name') String campusName,@JsonKey(name: 'year_id') int? yearId
});




}
/// @nodoc
class __$TeachingContextCopyWithImpl<$Res>
    implements _$TeachingContextCopyWith<$Res> {
  __$TeachingContextCopyWithImpl(this._self, this._then);

  final _TeachingContext _self;
  final $Res Function(_TeachingContext) _then;

/// Create a copy of TeachingContext
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? campusId = null,Object? campusName = null,Object? yearId = freezed,}) {
  return _then(_TeachingContext(
campusId: null == campusId ? _self.campusId : campusId // ignore: cast_nullable_to_non_nullable
as int,campusName: null == campusName ? _self.campusName : campusName // ignore: cast_nullable_to_non_nullable
as String,yearId: freezed == yearId ? _self.yearId : yearId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
