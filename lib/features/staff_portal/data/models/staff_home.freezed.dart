// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_home.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CampusRef {

 int get id; String get name;
/// Create a copy of CampusRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampusRefCopyWith<CampusRef> get copyWith => _$CampusRefCopyWithImpl<CampusRef>(this as CampusRef, _$identity);

  /// Serializes this CampusRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CampusRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampusRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CampusRef;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as CampusRef;
  return 'CampusRef(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $CampusRefCopyWith<$Res>  {
  factory $CampusRefCopyWith(CampusRef value, $Res Function(CampusRef) _then) = _$CampusRefCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$CampusRefCopyWithImpl<$Res>
    implements $CampusRefCopyWith<$Res> {
  _$CampusRefCopyWithImpl(this._self, this._then);

  final CampusRef _self;
  final $Res Function(CampusRef) _then;

/// Create a copy of CampusRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(CampusRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CampusRef].
extension CampusRefPatterns on CampusRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampusRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampusRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampusRef value)  $default,){
final _that = this;
switch (_that) {
case _CampusRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampusRef value)?  $default,){
final _that = this;
switch (_that) {
case _CampusRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampusRef() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _CampusRef():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _CampusRef() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CampusRef implements CampusRef {
  const _CampusRef({required this.id, this.name = ''});
  factory _CampusRef.fromJson(Map<String, dynamic> json) => _$CampusRefFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;

/// Create a copy of CampusRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampusRefCopyWith<_CampusRef> get copyWith => __$CampusRefCopyWithImpl<_CampusRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CampusRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampusRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'CampusRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CampusRefCopyWith<$Res> implements $CampusRefCopyWith<$Res> {
  factory _$CampusRefCopyWith(_CampusRef value, $Res Function(_CampusRef) _then) = __$CampusRefCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$CampusRefCopyWithImpl<$Res>
    implements _$CampusRefCopyWith<$Res> {
  __$CampusRefCopyWithImpl(this._self, this._then);

  final _CampusRef _self;
  final $Res Function(_CampusRef) _then;

/// Create a copy of CampusRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_CampusRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BoardTally {

/// The group's key for the drill-down (`null` for the campus).
 String? get key; String get label; int get strength;@JsonKey(name: 'in') int get inNow; int get out; int get late; int get absent; int get leave;
/// Create a copy of BoardTally
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardTallyCopyWith<BoardTally> get copyWith => _$BoardTallyCopyWithImpl<BoardTally>(this as BoardTally, _$identity);

  /// Serializes this BoardTally to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BoardTally;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardTally&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.strength, _this.strength) || other.strength == _this.strength)&&(identical(other.inNow, _this.inNow) || other.inNow == _this.inNow)&&(identical(other.out, _this.out) || other.out == _this.out)&&(identical(other.late, _this.late) || other.late == _this.late)&&(identical(other.absent, _this.absent) || other.absent == _this.absent)&&(identical(other.leave, _this.leave) || other.leave == _this.leave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BoardTally;
  return Object.hash(runtimeType,_this.key,_this.label,_this.strength,_this.inNow,_this.out,_this.late,_this.absent,_this.leave);
}

@override
String toString() {
  final _this = this as BoardTally;
  return 'BoardTally(key: ${_this.key}, label: ${_this.label}, strength: ${_this.strength}, inNow: ${_this.inNow}, out: ${_this.out}, late: ${_this.late}, absent: ${_this.absent}, leave: ${_this.leave})';
}


}

/// @nodoc
abstract mixin class $BoardTallyCopyWith<$Res>  {
  factory $BoardTallyCopyWith(BoardTally value, $Res Function(BoardTally) _then) = _$BoardTallyCopyWithImpl;
@useResult
$Res call({
 String? key, String label, int strength,@JsonKey(name: 'in') int inNow, int out, int late, int absent, int leave
});




}
/// @nodoc
class _$BoardTallyCopyWithImpl<$Res>
    implements $BoardTallyCopyWith<$Res> {
  _$BoardTallyCopyWithImpl(this._self, this._then);

  final BoardTally _self;
  final $Res Function(BoardTally) _then;

/// Create a copy of BoardTally
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = freezed,Object? label = null,Object? strength = null,Object? inNow = null,Object? out = null,Object? late = null,Object? absent = null,Object? leave = null,}) {
  return _then(BoardTally(
key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,inNow: null == inNow ? _self.inNow : inNow // ignore: cast_nullable_to_non_nullable
as int,out: null == out ? _self.out : out // ignore: cast_nullable_to_non_nullable
as int,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as int,absent: null == absent ? _self.absent : absent // ignore: cast_nullable_to_non_nullable
as int,leave: null == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BoardTally].
extension BoardTallyPatterns on BoardTally {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BoardTally value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BoardTally() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BoardTally value)  $default,){
final _that = this;
switch (_that) {
case _BoardTally():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BoardTally value)?  $default,){
final _that = this;
switch (_that) {
case _BoardTally() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? key,  String label,  int strength, @JsonKey(name: 'in')  int inNow,  int out,  int late,  int absent,  int leave)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BoardTally() when $default != null:
return $default(_that.key,_that.label,_that.strength,_that.inNow,_that.out,_that.late,_that.absent,_that.leave);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? key,  String label,  int strength, @JsonKey(name: 'in')  int inNow,  int out,  int late,  int absent,  int leave)  $default,) {final _that = this;
switch (_that) {
case _BoardTally():
return $default(_that.key,_that.label,_that.strength,_that.inNow,_that.out,_that.late,_that.absent,_that.leave);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? key,  String label,  int strength, @JsonKey(name: 'in')  int inNow,  int out,  int late,  int absent,  int leave)?  $default,) {final _that = this;
switch (_that) {
case _BoardTally() when $default != null:
return $default(_that.key,_that.label,_that.strength,_that.inNow,_that.out,_that.late,_that.absent,_that.leave);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BoardTally implements BoardTally {
  const _BoardTally({this.key, this.label = '', this.strength = 0, @JsonKey(name: 'in') this.inNow = 0, this.out = 0, this.late = 0, this.absent = 0, this.leave = 0});
  factory _BoardTally.fromJson(Map<String, dynamic> json) => _$BoardTallyFromJson(json);

/// The group's key for the drill-down (`null` for the campus).
@override final  String? key;
@override@JsonKey() final  String label;
@override@JsonKey() final  int strength;
@override@JsonKey(name: 'in') final  int inNow;
@override@JsonKey() final  int out;
@override@JsonKey() final  int late;
@override@JsonKey() final  int absent;
@override@JsonKey() final  int leave;

/// Create a copy of BoardTally
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BoardTallyCopyWith<_BoardTally> get copyWith => __$BoardTallyCopyWithImpl<_BoardTally>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BoardTallyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BoardTally&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.inNow, inNow) || other.inNow == inNow)&&(identical(other.out, out) || other.out == out)&&(identical(other.late, late) || other.late == late)&&(identical(other.absent, absent) || other.absent == absent)&&(identical(other.leave, leave) || other.leave == leave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,label,strength,inNow,out,late,absent,leave);
}

@override
String toString() {
    return 'BoardTally(key: $key, label: $label, strength: $strength, inNow: $inNow, out: $out, late: $late, absent: $absent, leave: $leave)';
}


}

/// @nodoc
abstract mixin class _$BoardTallyCopyWith<$Res> implements $BoardTallyCopyWith<$Res> {
  factory _$BoardTallyCopyWith(_BoardTally value, $Res Function(_BoardTally) _then) = __$BoardTallyCopyWithImpl;
@override @useResult
$Res call({
 String? key, String label, int strength,@JsonKey(name: 'in') int inNow, int out, int late, int absent, int leave
});




}
/// @nodoc
class __$BoardTallyCopyWithImpl<$Res>
    implements _$BoardTallyCopyWith<$Res> {
  __$BoardTallyCopyWithImpl(this._self, this._then);

  final _BoardTally _self;
  final $Res Function(_BoardTally) _then;

/// Create a copy of BoardTally
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = freezed,Object? label = null,Object? strength = null,Object? inNow = null,Object? out = null,Object? late = null,Object? absent = null,Object? leave = null,}) {
  return _then(_BoardTally(
key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,inNow: null == inNow ? _self.inNow : inNow // ignore: cast_nullable_to_non_nullable
as int,out: null == out ? _self.out : out // ignore: cast_nullable_to_non_nullable
as int,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as int,absent: null == absent ? _self.absent : absent // ignore: cast_nullable_to_non_nullable
as int,leave: null == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LiveBoard {

@JsonKey(name: 'as_of') String get asOf; BoardTally get totals; List<BoardTally> get groups;
/// Create a copy of LiveBoard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveBoardCopyWith<LiveBoard> get copyWith => _$LiveBoardCopyWithImpl<LiveBoard>(this as LiveBoard, _$identity);

  /// Serializes this LiveBoard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LiveBoard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveBoard&&(identical(other.asOf, _this.asOf) || other.asOf == _this.asOf)&&(identical(other.totals, _this.totals) || other.totals == _this.totals)&&const DeepCollectionEquality().equals(other.groups, _this.groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LiveBoard;
  return Object.hash(runtimeType,_this.asOf,_this.totals,const DeepCollectionEquality().hash(_this.groups));
}

@override
String toString() {
  final _this = this as LiveBoard;
  return 'LiveBoard(asOf: ${_this.asOf}, totals: ${_this.totals}, groups: ${_this.groups})';
}


}

/// @nodoc
abstract mixin class $LiveBoardCopyWith<$Res>  {
  factory $LiveBoardCopyWith(LiveBoard value, $Res Function(LiveBoard) _then) = _$LiveBoardCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'as_of') String asOf, BoardTally totals, List<BoardTally> groups
});


$BoardTallyCopyWith<$Res> get totals;

}
/// @nodoc
class _$LiveBoardCopyWithImpl<$Res>
    implements $LiveBoardCopyWith<$Res> {
  _$LiveBoardCopyWithImpl(this._self, this._then);

  final LiveBoard _self;
  final $Res Function(LiveBoard) _then;

/// Create a copy of LiveBoard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asOf = null,Object? totals = null,Object? groups = null,}) {
  return _then(LiveBoard(
asOf: null == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as BoardTally,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<BoardTally>,
  ));
}
/// Create a copy of LiveBoard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardTallyCopyWith<$Res> get totals {
  
  return $BoardTallyCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [LiveBoard].
extension LiveBoardPatterns on LiveBoard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveBoard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveBoard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveBoard value)  $default,){
final _that = this;
switch (_that) {
case _LiveBoard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveBoard value)?  $default,){
final _that = this;
switch (_that) {
case _LiveBoard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'as_of')  String asOf,  BoardTally totals,  List<BoardTally> groups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveBoard() when $default != null:
return $default(_that.asOf,_that.totals,_that.groups);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'as_of')  String asOf,  BoardTally totals,  List<BoardTally> groups)  $default,) {final _that = this;
switch (_that) {
case _LiveBoard():
return $default(_that.asOf,_that.totals,_that.groups);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'as_of')  String asOf,  BoardTally totals,  List<BoardTally> groups)?  $default,) {final _that = this;
switch (_that) {
case _LiveBoard() when $default != null:
return $default(_that.asOf,_that.totals,_that.groups);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LiveBoard implements LiveBoard {
  const _LiveBoard({@JsonKey(name: 'as_of') required this.asOf, required this.totals,  List<BoardTally> groups = const <BoardTally>[]}): _groups = groups;
  factory _LiveBoard.fromJson(Map<String, dynamic> json) => _$LiveBoardFromJson(json);

@override@JsonKey(name: 'as_of') final  String asOf;
@override final  BoardTally totals;
 final  List<BoardTally> _groups;
@override@JsonKey() List<BoardTally> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}


/// Create a copy of LiveBoard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveBoardCopyWith<_LiveBoard> get copyWith => __$LiveBoardCopyWithImpl<_LiveBoard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LiveBoardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveBoard&&(identical(other.asOf, asOf) || other.asOf == asOf)&&(identical(other.totals, totals) || other.totals == totals)&&const DeepCollectionEquality().equals(other.groups, _groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,asOf,totals,const DeepCollectionEquality().hash(_groups));
}

@override
String toString() {
    return 'LiveBoard(asOf: $asOf, totals: $totals, groups: $groups)';
}


}

/// @nodoc
abstract mixin class _$LiveBoardCopyWith<$Res> implements $LiveBoardCopyWith<$Res> {
  factory _$LiveBoardCopyWith(_LiveBoard value, $Res Function(_LiveBoard) _then) = __$LiveBoardCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'as_of') String asOf, BoardTally totals, List<BoardTally> groups
});


@override $BoardTallyCopyWith<$Res> get totals;

}
/// @nodoc
class __$LiveBoardCopyWithImpl<$Res>
    implements _$LiveBoardCopyWith<$Res> {
  __$LiveBoardCopyWithImpl(this._self, this._then);

  final _LiveBoard _self;
  final $Res Function(_LiveBoard) _then;

/// Create a copy of LiveBoard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asOf = null,Object? totals = null,Object? groups = null,}) {
  return _then(_LiveBoard(
asOf: null == asOf ? _self.asOf : asOf // ignore: cast_nullable_to_non_nullable
as String,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as BoardTally,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<BoardTally>,
  ));
}

/// Create a copy of LiveBoard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardTallyCopyWith<$Res> get totals {
  
  return $BoardTallyCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// @nodoc
mixin _$RegisterToday {

 double? get percent; int get classes;@JsonKey(name: 'classes_marked') int get classesMarked;
/// Create a copy of RegisterToday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterTodayCopyWith<RegisterToday> get copyWith => _$RegisterTodayCopyWithImpl<RegisterToday>(this as RegisterToday, _$identity);

  /// Serializes this RegisterToday to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RegisterToday;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterToday&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.classes, _this.classes) || other.classes == _this.classes)&&(identical(other.classesMarked, _this.classesMarked) || other.classesMarked == _this.classesMarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RegisterToday;
  return Object.hash(runtimeType,_this.percent,_this.classes,_this.classesMarked);
}

@override
String toString() {
  final _this = this as RegisterToday;
  return 'RegisterToday(percent: ${_this.percent}, classes: ${_this.classes}, classesMarked: ${_this.classesMarked})';
}


}

/// @nodoc
abstract mixin class $RegisterTodayCopyWith<$Res>  {
  factory $RegisterTodayCopyWith(RegisterToday value, $Res Function(RegisterToday) _then) = _$RegisterTodayCopyWithImpl;
@useResult
$Res call({
 double? percent, int classes,@JsonKey(name: 'classes_marked') int classesMarked
});




}
/// @nodoc
class _$RegisterTodayCopyWithImpl<$Res>
    implements $RegisterTodayCopyWith<$Res> {
  _$RegisterTodayCopyWithImpl(this._self, this._then);

  final RegisterToday _self;
  final $Res Function(RegisterToday) _then;

/// Create a copy of RegisterToday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? percent = freezed,Object? classes = null,Object? classesMarked = null,}) {
  return _then(RegisterToday(
percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as int,classesMarked: null == classesMarked ? _self.classesMarked : classesMarked // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterToday].
extension RegisterTodayPatterns on RegisterToday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterToday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterToday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterToday value)  $default,){
final _that = this;
switch (_that) {
case _RegisterToday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterToday value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterToday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? percent,  int classes, @JsonKey(name: 'classes_marked')  int classesMarked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterToday() when $default != null:
return $default(_that.percent,_that.classes,_that.classesMarked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? percent,  int classes, @JsonKey(name: 'classes_marked')  int classesMarked)  $default,) {final _that = this;
switch (_that) {
case _RegisterToday():
return $default(_that.percent,_that.classes,_that.classesMarked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? percent,  int classes, @JsonKey(name: 'classes_marked')  int classesMarked)?  $default,) {final _that = this;
switch (_that) {
case _RegisterToday() when $default != null:
return $default(_that.percent,_that.classes,_that.classesMarked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegisterToday implements RegisterToday {
  const _RegisterToday({this.percent, this.classes = 0, @JsonKey(name: 'classes_marked') this.classesMarked = 0});
  factory _RegisterToday.fromJson(Map<String, dynamic> json) => _$RegisterTodayFromJson(json);

@override final  double? percent;
@override@JsonKey() final  int classes;
@override@JsonKey(name: 'classes_marked') final  int classesMarked;

/// Create a copy of RegisterToday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterTodayCopyWith<_RegisterToday> get copyWith => __$RegisterTodayCopyWithImpl<_RegisterToday>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegisterTodayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterToday&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.classes, classes) || other.classes == classes)&&(identical(other.classesMarked, classesMarked) || other.classesMarked == classesMarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,percent,classes,classesMarked);
}

@override
String toString() {
    return 'RegisterToday(percent: $percent, classes: $classes, classesMarked: $classesMarked)';
}


}

/// @nodoc
abstract mixin class _$RegisterTodayCopyWith<$Res> implements $RegisterTodayCopyWith<$Res> {
  factory _$RegisterTodayCopyWith(_RegisterToday value, $Res Function(_RegisterToday) _then) = __$RegisterTodayCopyWithImpl;
@override @useResult
$Res call({
 double? percent, int classes,@JsonKey(name: 'classes_marked') int classesMarked
});




}
/// @nodoc
class __$RegisterTodayCopyWithImpl<$Res>
    implements _$RegisterTodayCopyWith<$Res> {
  __$RegisterTodayCopyWithImpl(this._self, this._then);

  final _RegisterToday _self;
  final $Res Function(_RegisterToday) _then;

/// Create a copy of RegisterToday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? percent = freezed,Object? classes = null,Object? classesMarked = null,}) {
  return _then(_RegisterToday(
percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as int,classesMarked: null == classesMarked ? _self.classesMarked : classesMarked // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ApprovalCounts {

 List<String> get kinds; Map<String, int> get counts; int get total;
/// Create a copy of ApprovalCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApprovalCountsCopyWith<ApprovalCounts> get copyWith => _$ApprovalCountsCopyWithImpl<ApprovalCounts>(this as ApprovalCounts, _$identity);

  /// Serializes this ApprovalCounts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApprovalCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApprovalCounts&&const DeepCollectionEquality().equals(other.kinds, _this.kinds)&&const DeepCollectionEquality().equals(other.counts, _this.counts)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApprovalCounts;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.kinds),const DeepCollectionEquality().hash(_this.counts),_this.total);
}

@override
String toString() {
  final _this = this as ApprovalCounts;
  return 'ApprovalCounts(kinds: ${_this.kinds}, counts: ${_this.counts}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $ApprovalCountsCopyWith<$Res>  {
  factory $ApprovalCountsCopyWith(ApprovalCounts value, $Res Function(ApprovalCounts) _then) = _$ApprovalCountsCopyWithImpl;
@useResult
$Res call({
 List<String> kinds, Map<String, int> counts, int total
});




}
/// @nodoc
class _$ApprovalCountsCopyWithImpl<$Res>
    implements $ApprovalCountsCopyWith<$Res> {
  _$ApprovalCountsCopyWithImpl(this._self, this._then);

  final ApprovalCounts _self;
  final $Res Function(ApprovalCounts) _then;

/// Create a copy of ApprovalCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kinds = null,Object? counts = null,Object? total = null,}) {
  return _then(ApprovalCounts(
kinds: null == kinds ? _self.kinds : kinds // ignore: cast_nullable_to_non_nullable
as List<String>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ApprovalCounts].
extension ApprovalCountsPatterns on ApprovalCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApprovalCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApprovalCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApprovalCounts value)  $default,){
final _that = this;
switch (_that) {
case _ApprovalCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApprovalCounts value)?  $default,){
final _that = this;
switch (_that) {
case _ApprovalCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> kinds,  Map<String, int> counts,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApprovalCounts() when $default != null:
return $default(_that.kinds,_that.counts,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> kinds,  Map<String, int> counts,  int total)  $default,) {final _that = this;
switch (_that) {
case _ApprovalCounts():
return $default(_that.kinds,_that.counts,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> kinds,  Map<String, int> counts,  int total)?  $default,) {final _that = this;
switch (_that) {
case _ApprovalCounts() when $default != null:
return $default(_that.kinds,_that.counts,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApprovalCounts implements ApprovalCounts {
  const _ApprovalCounts({ List<String> kinds = const <String>[],  Map<String, int> counts = const <String, int>{}, this.total = 0}): _kinds = kinds,_counts = counts;
  factory _ApprovalCounts.fromJson(Map<String, dynamic> json) => _$ApprovalCountsFromJson(json);

 final  List<String> _kinds;
@override@JsonKey() List<String> get kinds {
  if (_kinds is EqualUnmodifiableListView) return _kinds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_kinds);
}

 final  Map<String, int> _counts;
@override@JsonKey() Map<String, int> get counts {
  if (_counts is EqualUnmodifiableMapView) return _counts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_counts);
}

@override@JsonKey() final  int total;

/// Create a copy of ApprovalCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApprovalCountsCopyWith<_ApprovalCounts> get copyWith => __$ApprovalCountsCopyWithImpl<_ApprovalCounts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApprovalCountsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApprovalCounts&&const DeepCollectionEquality().equals(other.kinds, _kinds)&&const DeepCollectionEquality().equals(other.counts, _counts)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_kinds),const DeepCollectionEquality().hash(_counts),total);
}

@override
String toString() {
    return 'ApprovalCounts(kinds: $kinds, counts: $counts, total: $total)';
}


}

/// @nodoc
abstract mixin class _$ApprovalCountsCopyWith<$Res> implements $ApprovalCountsCopyWith<$Res> {
  factory _$ApprovalCountsCopyWith(_ApprovalCounts value, $Res Function(_ApprovalCounts) _then) = __$ApprovalCountsCopyWithImpl;
@override @useResult
$Res call({
 List<String> kinds, Map<String, int> counts, int total
});




}
/// @nodoc
class __$ApprovalCountsCopyWithImpl<$Res>
    implements _$ApprovalCountsCopyWith<$Res> {
  __$ApprovalCountsCopyWithImpl(this._self, this._then);

  final _ApprovalCounts _self;
  final $Res Function(_ApprovalCounts) _then;

/// Create a copy of ApprovalCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kinds = null,Object? counts = null,Object? total = null,}) {
  return _then(_ApprovalCounts(
kinds: null == kinds ? _self._kinds : kinds // ignore: cast_nullable_to_non_nullable
as List<String>,counts: null == counts ? _self._counts : counts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AdmissionsToday {

 int get pipeline;@JsonKey(name: 'interviews_today') int get interviewsToday;@JsonKey(name: 'offers_to_approve') int get offersToApprove;@JsonKey(name: 'to_enrol') int get toEnrol;
/// Create a copy of AdmissionsToday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdmissionsTodayCopyWith<AdmissionsToday> get copyWith => _$AdmissionsTodayCopyWithImpl<AdmissionsToday>(this as AdmissionsToday, _$identity);

  /// Serializes this AdmissionsToday to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdmissionsToday;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdmissionsToday&&(identical(other.pipeline, _this.pipeline) || other.pipeline == _this.pipeline)&&(identical(other.interviewsToday, _this.interviewsToday) || other.interviewsToday == _this.interviewsToday)&&(identical(other.offersToApprove, _this.offersToApprove) || other.offersToApprove == _this.offersToApprove)&&(identical(other.toEnrol, _this.toEnrol) || other.toEnrol == _this.toEnrol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdmissionsToday;
  return Object.hash(runtimeType,_this.pipeline,_this.interviewsToday,_this.offersToApprove,_this.toEnrol);
}

@override
String toString() {
  final _this = this as AdmissionsToday;
  return 'AdmissionsToday(pipeline: ${_this.pipeline}, interviewsToday: ${_this.interviewsToday}, offersToApprove: ${_this.offersToApprove}, toEnrol: ${_this.toEnrol})';
}


}

/// @nodoc
abstract mixin class $AdmissionsTodayCopyWith<$Res>  {
  factory $AdmissionsTodayCopyWith(AdmissionsToday value, $Res Function(AdmissionsToday) _then) = _$AdmissionsTodayCopyWithImpl;
@useResult
$Res call({
 int pipeline,@JsonKey(name: 'interviews_today') int interviewsToday,@JsonKey(name: 'offers_to_approve') int offersToApprove,@JsonKey(name: 'to_enrol') int toEnrol
});




}
/// @nodoc
class _$AdmissionsTodayCopyWithImpl<$Res>
    implements $AdmissionsTodayCopyWith<$Res> {
  _$AdmissionsTodayCopyWithImpl(this._self, this._then);

  final AdmissionsToday _self;
  final $Res Function(AdmissionsToday) _then;

/// Create a copy of AdmissionsToday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pipeline = null,Object? interviewsToday = null,Object? offersToApprove = null,Object? toEnrol = null,}) {
  return _then(AdmissionsToday(
pipeline: null == pipeline ? _self.pipeline : pipeline // ignore: cast_nullable_to_non_nullable
as int,interviewsToday: null == interviewsToday ? _self.interviewsToday : interviewsToday // ignore: cast_nullable_to_non_nullable
as int,offersToApprove: null == offersToApprove ? _self.offersToApprove : offersToApprove // ignore: cast_nullable_to_non_nullable
as int,toEnrol: null == toEnrol ? _self.toEnrol : toEnrol // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AdmissionsToday].
extension AdmissionsTodayPatterns on AdmissionsToday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdmissionsToday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdmissionsToday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdmissionsToday value)  $default,){
final _that = this;
switch (_that) {
case _AdmissionsToday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdmissionsToday value)?  $default,){
final _that = this;
switch (_that) {
case _AdmissionsToday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pipeline, @JsonKey(name: 'interviews_today')  int interviewsToday, @JsonKey(name: 'offers_to_approve')  int offersToApprove, @JsonKey(name: 'to_enrol')  int toEnrol)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdmissionsToday() when $default != null:
return $default(_that.pipeline,_that.interviewsToday,_that.offersToApprove,_that.toEnrol);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pipeline, @JsonKey(name: 'interviews_today')  int interviewsToday, @JsonKey(name: 'offers_to_approve')  int offersToApprove, @JsonKey(name: 'to_enrol')  int toEnrol)  $default,) {final _that = this;
switch (_that) {
case _AdmissionsToday():
return $default(_that.pipeline,_that.interviewsToday,_that.offersToApprove,_that.toEnrol);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pipeline, @JsonKey(name: 'interviews_today')  int interviewsToday, @JsonKey(name: 'offers_to_approve')  int offersToApprove, @JsonKey(name: 'to_enrol')  int toEnrol)?  $default,) {final _that = this;
switch (_that) {
case _AdmissionsToday() when $default != null:
return $default(_that.pipeline,_that.interviewsToday,_that.offersToApprove,_that.toEnrol);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdmissionsToday implements AdmissionsToday {
  const _AdmissionsToday({this.pipeline = 0, @JsonKey(name: 'interviews_today') this.interviewsToday = 0, @JsonKey(name: 'offers_to_approve') this.offersToApprove = 0, @JsonKey(name: 'to_enrol') this.toEnrol = 0});
  factory _AdmissionsToday.fromJson(Map<String, dynamic> json) => _$AdmissionsTodayFromJson(json);

@override@JsonKey() final  int pipeline;
@override@JsonKey(name: 'interviews_today') final  int interviewsToday;
@override@JsonKey(name: 'offers_to_approve') final  int offersToApprove;
@override@JsonKey(name: 'to_enrol') final  int toEnrol;

/// Create a copy of AdmissionsToday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdmissionsTodayCopyWith<_AdmissionsToday> get copyWith => __$AdmissionsTodayCopyWithImpl<_AdmissionsToday>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdmissionsTodayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdmissionsToday&&(identical(other.pipeline, pipeline) || other.pipeline == pipeline)&&(identical(other.interviewsToday, interviewsToday) || other.interviewsToday == interviewsToday)&&(identical(other.offersToApprove, offersToApprove) || other.offersToApprove == offersToApprove)&&(identical(other.toEnrol, toEnrol) || other.toEnrol == toEnrol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pipeline,interviewsToday,offersToApprove,toEnrol);
}

@override
String toString() {
    return 'AdmissionsToday(pipeline: $pipeline, interviewsToday: $interviewsToday, offersToApprove: $offersToApprove, toEnrol: $toEnrol)';
}


}

/// @nodoc
abstract mixin class _$AdmissionsTodayCopyWith<$Res> implements $AdmissionsTodayCopyWith<$Res> {
  factory _$AdmissionsTodayCopyWith(_AdmissionsToday value, $Res Function(_AdmissionsToday) _then) = __$AdmissionsTodayCopyWithImpl;
@override @useResult
$Res call({
 int pipeline,@JsonKey(name: 'interviews_today') int interviewsToday,@JsonKey(name: 'offers_to_approve') int offersToApprove,@JsonKey(name: 'to_enrol') int toEnrol
});




}
/// @nodoc
class __$AdmissionsTodayCopyWithImpl<$Res>
    implements _$AdmissionsTodayCopyWith<$Res> {
  __$AdmissionsTodayCopyWithImpl(this._self, this._then);

  final _AdmissionsToday _self;
  final $Res Function(_AdmissionsToday) _then;

/// Create a copy of AdmissionsToday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pipeline = null,Object? interviewsToday = null,Object? offersToApprove = null,Object? toEnrol = null,}) {
  return _then(_AdmissionsToday(
pipeline: null == pipeline ? _self.pipeline : pipeline // ignore: cast_nullable_to_non_nullable
as int,interviewsToday: null == interviewsToday ? _self.interviewsToday : interviewsToday // ignore: cast_nullable_to_non_nullable
as int,offersToApprove: null == offersToApprove ? _self.offersToApprove : offersToApprove // ignore: cast_nullable_to_non_nullable
as int,toEnrol: null == toEnrol ? _self.toEnrol : toEnrol // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$HelpdeskToday {

 bool get queue;
/// Create a copy of HelpdeskToday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelpdeskTodayCopyWith<HelpdeskToday> get copyWith => _$HelpdeskTodayCopyWithImpl<HelpdeskToday>(this as HelpdeskToday, _$identity);

  /// Serializes this HelpdeskToday to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HelpdeskToday;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpdeskToday&&(identical(other.queue, _this.queue) || other.queue == _this.queue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HelpdeskToday;
  return Object.hash(runtimeType,_this.queue);
}

@override
String toString() {
  final _this = this as HelpdeskToday;
  return 'HelpdeskToday(queue: ${_this.queue})';
}


}

/// @nodoc
abstract mixin class $HelpdeskTodayCopyWith<$Res>  {
  factory $HelpdeskTodayCopyWith(HelpdeskToday value, $Res Function(HelpdeskToday) _then) = _$HelpdeskTodayCopyWithImpl;
@useResult
$Res call({
 bool queue
});




}
/// @nodoc
class _$HelpdeskTodayCopyWithImpl<$Res>
    implements $HelpdeskTodayCopyWith<$Res> {
  _$HelpdeskTodayCopyWithImpl(this._self, this._then);

  final HelpdeskToday _self;
  final $Res Function(HelpdeskToday) _then;

/// Create a copy of HelpdeskToday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? queue = null,}) {
  return _then(HelpdeskToday(
queue: null == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HelpdeskToday].
extension HelpdeskTodayPatterns on HelpdeskToday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HelpdeskToday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HelpdeskToday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HelpdeskToday value)  $default,){
final _that = this;
switch (_that) {
case _HelpdeskToday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HelpdeskToday value)?  $default,){
final _that = this;
switch (_that) {
case _HelpdeskToday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool queue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HelpdeskToday() when $default != null:
return $default(_that.queue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool queue)  $default,) {final _that = this;
switch (_that) {
case _HelpdeskToday():
return $default(_that.queue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool queue)?  $default,) {final _that = this;
switch (_that) {
case _HelpdeskToday() when $default != null:
return $default(_that.queue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HelpdeskToday implements HelpdeskToday {
  const _HelpdeskToday({this.queue = false});
  factory _HelpdeskToday.fromJson(Map<String, dynamic> json) => _$HelpdeskTodayFromJson(json);

@override@JsonKey() final  bool queue;

/// Create a copy of HelpdeskToday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HelpdeskTodayCopyWith<_HelpdeskToday> get copyWith => __$HelpdeskTodayCopyWithImpl<_HelpdeskToday>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HelpdeskTodayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HelpdeskToday&&(identical(other.queue, queue) || other.queue == queue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,queue);
}

@override
String toString() {
    return 'HelpdeskToday(queue: $queue)';
}


}

/// @nodoc
abstract mixin class _$HelpdeskTodayCopyWith<$Res> implements $HelpdeskTodayCopyWith<$Res> {
  factory _$HelpdeskTodayCopyWith(_HelpdeskToday value, $Res Function(_HelpdeskToday) _then) = __$HelpdeskTodayCopyWithImpl;
@override @useResult
$Res call({
 bool queue
});




}
/// @nodoc
class __$HelpdeskTodayCopyWithImpl<$Res>
    implements _$HelpdeskTodayCopyWith<$Res> {
  __$HelpdeskTodayCopyWithImpl(this._self, this._then);

  final _HelpdeskToday _self;
  final $Res Function(_HelpdeskToday) _then;

/// Create a copy of HelpdeskToday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? queue = null,}) {
  return _then(_HelpdeskToday(
queue: null == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$StaffHome {

 String get date; CampusRef get campus; LiveBoard? get board; RegisterToday? get register; ApprovalCounts get approvals; AdmissionsToday? get admissions; HelpdeskToday? get helpdesk;
/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffHomeCopyWith<StaffHome> get copyWith => _$StaffHomeCopyWithImpl<StaffHome>(this as StaffHome, _$identity);

  /// Serializes this StaffHome to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffHome;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffHome&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.campus, _this.campus) || other.campus == _this.campus)&&(identical(other.board, _this.board) || other.board == _this.board)&&(identical(other.register, _this.register) || other.register == _this.register)&&(identical(other.approvals, _this.approvals) || other.approvals == _this.approvals)&&(identical(other.admissions, _this.admissions) || other.admissions == _this.admissions)&&(identical(other.helpdesk, _this.helpdesk) || other.helpdesk == _this.helpdesk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffHome;
  return Object.hash(runtimeType,_this.date,_this.campus,_this.board,_this.register,_this.approvals,_this.admissions,_this.helpdesk);
}

@override
String toString() {
  final _this = this as StaffHome;
  return 'StaffHome(date: ${_this.date}, campus: ${_this.campus}, board: ${_this.board}, register: ${_this.register}, approvals: ${_this.approvals}, admissions: ${_this.admissions}, helpdesk: ${_this.helpdesk})';
}


}

/// @nodoc
abstract mixin class $StaffHomeCopyWith<$Res>  {
  factory $StaffHomeCopyWith(StaffHome value, $Res Function(StaffHome) _then) = _$StaffHomeCopyWithImpl;
@useResult
$Res call({
 String date, CampusRef campus, LiveBoard? board, RegisterToday? register, ApprovalCounts approvals, AdmissionsToday? admissions, HelpdeskToday? helpdesk
});


$CampusRefCopyWith<$Res> get campus;$LiveBoardCopyWith<$Res>? get board;$RegisterTodayCopyWith<$Res>? get register;$ApprovalCountsCopyWith<$Res> get approvals;$AdmissionsTodayCopyWith<$Res>? get admissions;$HelpdeskTodayCopyWith<$Res>? get helpdesk;

}
/// @nodoc
class _$StaffHomeCopyWithImpl<$Res>
    implements $StaffHomeCopyWith<$Res> {
  _$StaffHomeCopyWithImpl(this._self, this._then);

  final StaffHome _self;
  final $Res Function(StaffHome) _then;

/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? campus = null,Object? board = freezed,Object? register = freezed,Object? approvals = null,Object? admissions = freezed,Object? helpdesk = freezed,}) {
  return _then(StaffHome(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,campus: null == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as CampusRef,board: freezed == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as LiveBoard?,register: freezed == register ? _self.register : register // ignore: cast_nullable_to_non_nullable
as RegisterToday?,approvals: null == approvals ? _self.approvals : approvals // ignore: cast_nullable_to_non_nullable
as ApprovalCounts,admissions: freezed == admissions ? _self.admissions : admissions // ignore: cast_nullable_to_non_nullable
as AdmissionsToday?,helpdesk: freezed == helpdesk ? _self.helpdesk : helpdesk // ignore: cast_nullable_to_non_nullable
as HelpdeskToday?,
  ));
}
/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CampusRefCopyWith<$Res> get campus {
  
  return $CampusRefCopyWith<$Res>(_self.campus, (value) {
    return _then(_self.copyWith(campus: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LiveBoardCopyWith<$Res>? get board {
    if (_self.board == null) {
    return null;
  }

  return $LiveBoardCopyWith<$Res>(_self.board!, (value) {
    return _then(_self.copyWith(board: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegisterTodayCopyWith<$Res>? get register {
    if (_self.register == null) {
    return null;
  }

  return $RegisterTodayCopyWith<$Res>(_self.register!, (value) {
    return _then(_self.copyWith(register: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApprovalCountsCopyWith<$Res> get approvals {
  
  return $ApprovalCountsCopyWith<$Res>(_self.approvals, (value) {
    return _then(_self.copyWith(approvals: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdmissionsTodayCopyWith<$Res>? get admissions {
    if (_self.admissions == null) {
    return null;
  }

  return $AdmissionsTodayCopyWith<$Res>(_self.admissions!, (value) {
    return _then(_self.copyWith(admissions: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HelpdeskTodayCopyWith<$Res>? get helpdesk {
    if (_self.helpdesk == null) {
    return null;
  }

  return $HelpdeskTodayCopyWith<$Res>(_self.helpdesk!, (value) {
    return _then(_self.copyWith(helpdesk: value));
  });
}
}


/// Adds pattern-matching-related methods to [StaffHome].
extension StaffHomePatterns on StaffHome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffHome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffHome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffHome value)  $default,){
final _that = this;
switch (_that) {
case _StaffHome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffHome value)?  $default,){
final _that = this;
switch (_that) {
case _StaffHome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  CampusRef campus,  LiveBoard? board,  RegisterToday? register,  ApprovalCounts approvals,  AdmissionsToday? admissions,  HelpdeskToday? helpdesk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffHome() when $default != null:
return $default(_that.date,_that.campus,_that.board,_that.register,_that.approvals,_that.admissions,_that.helpdesk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  CampusRef campus,  LiveBoard? board,  RegisterToday? register,  ApprovalCounts approvals,  AdmissionsToday? admissions,  HelpdeskToday? helpdesk)  $default,) {final _that = this;
switch (_that) {
case _StaffHome():
return $default(_that.date,_that.campus,_that.board,_that.register,_that.approvals,_that.admissions,_that.helpdesk);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  CampusRef campus,  LiveBoard? board,  RegisterToday? register,  ApprovalCounts approvals,  AdmissionsToday? admissions,  HelpdeskToday? helpdesk)?  $default,) {final _that = this;
switch (_that) {
case _StaffHome() when $default != null:
return $default(_that.date,_that.campus,_that.board,_that.register,_that.approvals,_that.admissions,_that.helpdesk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffHome implements StaffHome {
  const _StaffHome({required this.date, required this.campus, this.board, this.register, this.approvals = const ApprovalCounts(), this.admissions, this.helpdesk});
  factory _StaffHome.fromJson(Map<String, dynamic> json) => _$StaffHomeFromJson(json);

@override final  String date;
@override final  CampusRef campus;
@override final  LiveBoard? board;
@override final  RegisterToday? register;
@override@JsonKey() final  ApprovalCounts approvals;
@override final  AdmissionsToday? admissions;
@override final  HelpdeskToday? helpdesk;

/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffHomeCopyWith<_StaffHome> get copyWith => __$StaffHomeCopyWithImpl<_StaffHome>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffHomeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffHome&&(identical(other.date, date) || other.date == date)&&(identical(other.campus, campus) || other.campus == campus)&&(identical(other.board, board) || other.board == board)&&(identical(other.register, register) || other.register == register)&&(identical(other.approvals, approvals) || other.approvals == approvals)&&(identical(other.admissions, admissions) || other.admissions == admissions)&&(identical(other.helpdesk, helpdesk) || other.helpdesk == helpdesk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,campus,board,register,approvals,admissions,helpdesk);
}

@override
String toString() {
    return 'StaffHome(date: $date, campus: $campus, board: $board, register: $register, approvals: $approvals, admissions: $admissions, helpdesk: $helpdesk)';
}


}

/// @nodoc
abstract mixin class _$StaffHomeCopyWith<$Res> implements $StaffHomeCopyWith<$Res> {
  factory _$StaffHomeCopyWith(_StaffHome value, $Res Function(_StaffHome) _then) = __$StaffHomeCopyWithImpl;
@override @useResult
$Res call({
 String date, CampusRef campus, LiveBoard? board, RegisterToday? register, ApprovalCounts approvals, AdmissionsToday? admissions, HelpdeskToday? helpdesk
});


@override $CampusRefCopyWith<$Res> get campus;@override $LiveBoardCopyWith<$Res>? get board;@override $RegisterTodayCopyWith<$Res>? get register;@override $ApprovalCountsCopyWith<$Res> get approvals;@override $AdmissionsTodayCopyWith<$Res>? get admissions;@override $HelpdeskTodayCopyWith<$Res>? get helpdesk;

}
/// @nodoc
class __$StaffHomeCopyWithImpl<$Res>
    implements _$StaffHomeCopyWith<$Res> {
  __$StaffHomeCopyWithImpl(this._self, this._then);

  final _StaffHome _self;
  final $Res Function(_StaffHome) _then;

/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? campus = null,Object? board = freezed,Object? register = freezed,Object? approvals = null,Object? admissions = freezed,Object? helpdesk = freezed,}) {
  return _then(_StaffHome(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,campus: null == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as CampusRef,board: freezed == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as LiveBoard?,register: freezed == register ? _self.register : register // ignore: cast_nullable_to_non_nullable
as RegisterToday?,approvals: null == approvals ? _self.approvals : approvals // ignore: cast_nullable_to_non_nullable
as ApprovalCounts,admissions: freezed == admissions ? _self.admissions : admissions // ignore: cast_nullable_to_non_nullable
as AdmissionsToday?,helpdesk: freezed == helpdesk ? _self.helpdesk : helpdesk // ignore: cast_nullable_to_non_nullable
as HelpdeskToday?,
  ));
}

/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CampusRefCopyWith<$Res> get campus {
  
  return $CampusRefCopyWith<$Res>(_self.campus, (value) {
    return _then(_self.copyWith(campus: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LiveBoardCopyWith<$Res>? get board {
    if (_self.board == null) {
    return null;
  }

  return $LiveBoardCopyWith<$Res>(_self.board!, (value) {
    return _then(_self.copyWith(board: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegisterTodayCopyWith<$Res>? get register {
    if (_self.register == null) {
    return null;
  }

  return $RegisterTodayCopyWith<$Res>(_self.register!, (value) {
    return _then(_self.copyWith(register: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApprovalCountsCopyWith<$Res> get approvals {
  
  return $ApprovalCountsCopyWith<$Res>(_self.approvals, (value) {
    return _then(_self.copyWith(approvals: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdmissionsTodayCopyWith<$Res>? get admissions {
    if (_self.admissions == null) {
    return null;
  }

  return $AdmissionsTodayCopyWith<$Res>(_self.admissions!, (value) {
    return _then(_self.copyWith(admissions: value));
  });
}/// Create a copy of StaffHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HelpdeskTodayCopyWith<$Res>? get helpdesk {
    if (_self.helpdesk == null) {
    return null;
  }

  return $HelpdeskTodayCopyWith<$Res>(_self.helpdesk!, (value) {
    return _then(_self.copyWith(helpdesk: value));
  });
}
}


/// @nodoc
mixin _$BoardStudent {

 int get id; String get name;@JsonKey(name: 'std_id') String get stdId; String get group;/// Their last gate event today, if any.
 String? get at;
/// Create a copy of BoardStudent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardStudentCopyWith<BoardStudent> get copyWith => _$BoardStudentCopyWithImpl<BoardStudent>(this as BoardStudent, _$identity);

  /// Serializes this BoardStudent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BoardStudent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardStudent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.at, _this.at) || other.at == _this.at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BoardStudent;
  return Object.hash(runtimeType,_this.id,_this.name,_this.stdId,_this.group,_this.at);
}

@override
String toString() {
  final _this = this as BoardStudent;
  return 'BoardStudent(id: ${_this.id}, name: ${_this.name}, stdId: ${_this.stdId}, group: ${_this.group}, at: ${_this.at})';
}


}

/// @nodoc
abstract mixin class $BoardStudentCopyWith<$Res>  {
  factory $BoardStudentCopyWith(BoardStudent value, $Res Function(BoardStudent) _then) = _$BoardStudentCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'std_id') String stdId, String group, String? at
});




}
/// @nodoc
class _$BoardStudentCopyWithImpl<$Res>
    implements $BoardStudentCopyWith<$Res> {
  _$BoardStudentCopyWithImpl(this._self, this._then);

  final BoardStudent _self;
  final $Res Function(BoardStudent) _then;

/// Create a copy of BoardStudent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? stdId = null,Object? group = null,Object? at = freezed,}) {
  return _then(BoardStudent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BoardStudent].
extension BoardStudentPatterns on BoardStudent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BoardStudent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BoardStudent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BoardStudent value)  $default,){
final _that = this;
switch (_that) {
case _BoardStudent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BoardStudent value)?  $default,){
final _that = this;
switch (_that) {
case _BoardStudent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'std_id')  String stdId,  String group,  String? at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BoardStudent() when $default != null:
return $default(_that.id,_that.name,_that.stdId,_that.group,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'std_id')  String stdId,  String group,  String? at)  $default,) {final _that = this;
switch (_that) {
case _BoardStudent():
return $default(_that.id,_that.name,_that.stdId,_that.group,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'std_id')  String stdId,  String group,  String? at)?  $default,) {final _that = this;
switch (_that) {
case _BoardStudent() when $default != null:
return $default(_that.id,_that.name,_that.stdId,_that.group,_that.at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BoardStudent implements BoardStudent {
  const _BoardStudent({required this.id, this.name = '', @JsonKey(name: 'std_id') this.stdId = '', this.group = '', this.at});
  factory _BoardStudent.fromJson(Map<String, dynamic> json) => _$BoardStudentFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey() final  String group;
/// Their last gate event today, if any.
@override final  String? at;

/// Create a copy of BoardStudent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BoardStudentCopyWith<_BoardStudent> get copyWith => __$BoardStudentCopyWithImpl<_BoardStudent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BoardStudentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BoardStudent&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.group, group) || other.group == group)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,stdId,group,at);
}

@override
String toString() {
    return 'BoardStudent(id: $id, name: $name, stdId: $stdId, group: $group, at: $at)';
}


}

/// @nodoc
abstract mixin class _$BoardStudentCopyWith<$Res> implements $BoardStudentCopyWith<$Res> {
  factory _$BoardStudentCopyWith(_BoardStudent value, $Res Function(_BoardStudent) _then) = __$BoardStudentCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'std_id') String stdId, String group, String? at
});




}
/// @nodoc
class __$BoardStudentCopyWithImpl<$Res>
    implements _$BoardStudentCopyWith<$Res> {
  __$BoardStudentCopyWithImpl(this._self, this._then);

  final _BoardStudent _self;
  final $Res Function(_BoardStudent) _then;

/// Create a copy of BoardStudent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? stdId = null,Object? group = null,Object? at = freezed,}) {
  return _then(_BoardStudent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
