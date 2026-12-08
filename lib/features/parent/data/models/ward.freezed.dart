// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ward.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardList {

 List<Ward> get children;
/// Create a copy of WardList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardListCopyWith<WardList> get copyWith => _$WardListCopyWithImpl<WardList>(this as WardList, _$identity);

  /// Serializes this WardList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardList&&const DeepCollectionEquality().equals(other.children, _this.children));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.children));
}

@override
String toString() {
  final _this = this as WardList;
  return 'WardList(children: ${_this.children})';
}


}

/// @nodoc
abstract mixin class $WardListCopyWith<$Res>  {
  factory $WardListCopyWith(WardList value, $Res Function(WardList) _then) = _$WardListCopyWithImpl;
@useResult
$Res call({
 List<Ward> children
});




}
/// @nodoc
class _$WardListCopyWithImpl<$Res>
    implements $WardListCopyWith<$Res> {
  _$WardListCopyWithImpl(this._self, this._then);

  final WardList _self;
  final $Res Function(WardList) _then;

/// Create a copy of WardList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? children = null,}) {
  return _then(WardList(
children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as List<Ward>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardList].
extension WardListPatterns on WardList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardList value)  $default,){
final _that = this;
switch (_that) {
case _WardList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardList value)?  $default,){
final _that = this;
switch (_that) {
case _WardList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Ward> children)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardList() when $default != null:
return $default(_that.children);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Ward> children)  $default,) {final _that = this;
switch (_that) {
case _WardList():
return $default(_that.children);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Ward> children)?  $default,) {final _that = this;
switch (_that) {
case _WardList() when $default != null:
return $default(_that.children);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardList implements WardList {
  const _WardList({ List<Ward> children = const <Ward>[]}): _children = children;
  factory _WardList.fromJson(Map<String, dynamic> json) => _$WardListFromJson(json);

 final  List<Ward> _children;
@override@JsonKey() List<Ward> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}


/// Create a copy of WardList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardListCopyWith<_WardList> get copyWith => __$WardListCopyWithImpl<_WardList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardList&&const DeepCollectionEquality().equals(other.children, _children));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_children));
}

@override
String toString() {
    return 'WardList(children: $children)';
}


}

/// @nodoc
abstract mixin class _$WardListCopyWith<$Res> implements $WardListCopyWith<$Res> {
  factory _$WardListCopyWith(_WardList value, $Res Function(_WardList) _then) = __$WardListCopyWithImpl;
@override @useResult
$Res call({
 List<Ward> children
});




}
/// @nodoc
class __$WardListCopyWithImpl<$Res>
    implements _$WardListCopyWith<$Res> {
  __$WardListCopyWithImpl(this._self, this._then);

  final _WardList _self;
  final $Res Function(_WardList) _then;

/// Create a copy of WardList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? children = null,}) {
  return _then(_WardList(
children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<Ward>,
  ));
}


}


/// @nodoc
mixin _$Ward {

 int get id; String get name;@JsonKey(name: 'std_id') String get stdId;@JsonKey(unknownEnumValue: WardAccess.unknown) WardAccess get access; String? get year; String? get program;@JsonKey(name: 'campus_id') int? get campusId;
/// Create a copy of Ward
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardCopyWith<Ward> get copyWith => _$WardCopyWithImpl<Ward>(this as Ward, _$identity);

  /// Serializes this Ward to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Ward;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ward&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.access, _this.access) || other.access == _this.access)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.program, _this.program) || other.program == _this.program)&&(identical(other.campusId, _this.campusId) || other.campusId == _this.campusId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Ward;
  return Object.hash(runtimeType,_this.id,_this.name,_this.stdId,_this.access,_this.year,_this.program,_this.campusId);
}

@override
String toString() {
  final _this = this as Ward;
  return 'Ward(id: ${_this.id}, name: ${_this.name}, stdId: ${_this.stdId}, access: ${_this.access}, year: ${_this.year}, program: ${_this.program}, campusId: ${_this.campusId})';
}


}

/// @nodoc
abstract mixin class $WardCopyWith<$Res>  {
  factory $WardCopyWith(Ward value, $Res Function(Ward) _then) = _$WardCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'std_id') String stdId,@JsonKey(unknownEnumValue: WardAccess.unknown) WardAccess access, String? year, String? program,@JsonKey(name: 'campus_id') int? campusId
});




}
/// @nodoc
class _$WardCopyWithImpl<$Res>
    implements $WardCopyWith<$Res> {
  _$WardCopyWithImpl(this._self, this._then);

  final Ward _self;
  final $Res Function(Ward) _then;

/// Create a copy of Ward
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? stdId = null,Object? access = null,Object? year = freezed,Object? program = freezed,Object? campusId = freezed,}) {
  return _then(Ward(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as WardAccess,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String?,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,campusId: freezed == campusId ? _self.campusId : campusId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Ward].
extension WardPatterns on Ward {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Ward value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ward() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Ward value)  $default,){
final _that = this;
switch (_that) {
case _Ward():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Ward value)?  $default,){
final _that = this;
switch (_that) {
case _Ward() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'std_id')  String stdId, @JsonKey(unknownEnumValue: WardAccess.unknown)  WardAccess access,  String? year,  String? program, @JsonKey(name: 'campus_id')  int? campusId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ward() when $default != null:
return $default(_that.id,_that.name,_that.stdId,_that.access,_that.year,_that.program,_that.campusId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'std_id')  String stdId, @JsonKey(unknownEnumValue: WardAccess.unknown)  WardAccess access,  String? year,  String? program, @JsonKey(name: 'campus_id')  int? campusId)  $default,) {final _that = this;
switch (_that) {
case _Ward():
return $default(_that.id,_that.name,_that.stdId,_that.access,_that.year,_that.program,_that.campusId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'std_id')  String stdId, @JsonKey(unknownEnumValue: WardAccess.unknown)  WardAccess access,  String? year,  String? program, @JsonKey(name: 'campus_id')  int? campusId)?  $default,) {final _that = this;
switch (_that) {
case _Ward() when $default != null:
return $default(_that.id,_that.name,_that.stdId,_that.access,_that.year,_that.program,_that.campusId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Ward extends Ward {
  const _Ward({required this.id, this.name = '', @JsonKey(name: 'std_id') this.stdId = '', @JsonKey(unknownEnumValue: WardAccess.unknown) this.access = WardAccess.full, this.year, this.program, @JsonKey(name: 'campus_id') this.campusId}): super._();
  factory _Ward.fromJson(Map<String, dynamic> json) => _$WardFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey(unknownEnumValue: WardAccess.unknown) final  WardAccess access;
@override final  String? year;
@override final  String? program;
@override@JsonKey(name: 'campus_id') final  int? campusId;

/// Create a copy of Ward
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardCopyWith<_Ward> get copyWith => __$WardCopyWithImpl<_Ward>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ward&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.access, access) || other.access == access)&&(identical(other.year, year) || other.year == year)&&(identical(other.program, program) || other.program == program)&&(identical(other.campusId, campusId) || other.campusId == campusId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,stdId,access,year,program,campusId);
}

@override
String toString() {
    return 'Ward(id: $id, name: $name, stdId: $stdId, access: $access, year: $year, program: $program, campusId: $campusId)';
}


}

/// @nodoc
abstract mixin class _$WardCopyWith<$Res> implements $WardCopyWith<$Res> {
  factory _$WardCopyWith(_Ward value, $Res Function(_Ward) _then) = __$WardCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'std_id') String stdId,@JsonKey(unknownEnumValue: WardAccess.unknown) WardAccess access, String? year, String? program,@JsonKey(name: 'campus_id') int? campusId
});




}
/// @nodoc
class __$WardCopyWithImpl<$Res>
    implements _$WardCopyWith<$Res> {
  __$WardCopyWithImpl(this._self, this._then);

  final _Ward _self;
  final $Res Function(_Ward) _then;

/// Create a copy of Ward
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? stdId = null,Object? access = null,Object? year = freezed,Object? program = freezed,Object? campusId = freezed,}) {
  return _then(_Ward(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as WardAccess,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String?,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,campusId: freezed == campusId ? _self.campusId : campusId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
