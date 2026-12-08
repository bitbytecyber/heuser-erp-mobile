// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restriction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Restriction {

@JsonKey(unknownEnumValue: RestrictionCode.unknown) RestrictionCode get code; String get detail; Map<String, dynamic>? get suspension; Map<String, dynamic>? get hold; Map<String, dynamic>? get frozen;@JsonKey(name: 'crp_block') Map<String, dynamic>? get crpBlock;
/// Create a copy of Restriction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestrictionCopyWith<Restriction> get copyWith => _$RestrictionCopyWithImpl<Restriction>(this as Restriction, _$identity);

  /// Serializes this Restriction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Restriction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Restriction&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.detail, _this.detail) || other.detail == _this.detail)&&const DeepCollectionEquality().equals(other.suspension, _this.suspension)&&const DeepCollectionEquality().equals(other.hold, _this.hold)&&const DeepCollectionEquality().equals(other.frozen, _this.frozen)&&const DeepCollectionEquality().equals(other.crpBlock, _this.crpBlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Restriction;
  return Object.hash(runtimeType,_this.code,_this.detail,const DeepCollectionEquality().hash(_this.suspension),const DeepCollectionEquality().hash(_this.hold),const DeepCollectionEquality().hash(_this.frozen),const DeepCollectionEquality().hash(_this.crpBlock));
}

@override
String toString() {
  final _this = this as Restriction;
  return 'Restriction(code: ${_this.code}, detail: ${_this.detail}, suspension: ${_this.suspension}, hold: ${_this.hold}, frozen: ${_this.frozen}, crpBlock: ${_this.crpBlock})';
}


}

/// @nodoc
abstract mixin class $RestrictionCopyWith<$Res>  {
  factory $RestrictionCopyWith(Restriction value, $Res Function(Restriction) _then) = _$RestrictionCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: RestrictionCode.unknown) RestrictionCode code, String detail, Map<String, dynamic>? suspension, Map<String, dynamic>? hold, Map<String, dynamic>? frozen,@JsonKey(name: 'crp_block') Map<String, dynamic>? crpBlock
});




}
/// @nodoc
class _$RestrictionCopyWithImpl<$Res>
    implements $RestrictionCopyWith<$Res> {
  _$RestrictionCopyWithImpl(this._self, this._then);

  final Restriction _self;
  final $Res Function(Restriction) _then;

/// Create a copy of Restriction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? detail = null,Object? suspension = freezed,Object? hold = freezed,Object? frozen = freezed,Object? crpBlock = freezed,}) {
  return _then(Restriction(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as RestrictionCode,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,suspension: freezed == suspension ? _self.suspension : suspension // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,hold: freezed == hold ? _self.hold : hold // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,frozen: freezed == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,crpBlock: freezed == crpBlock ? _self.crpBlock : crpBlock // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [Restriction].
extension RestrictionPatterns on Restriction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Restriction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Restriction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Restriction value)  $default,){
final _that = this;
switch (_that) {
case _Restriction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Restriction value)?  $default,){
final _that = this;
switch (_that) {
case _Restriction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: RestrictionCode.unknown)  RestrictionCode code,  String detail,  Map<String, dynamic>? suspension,  Map<String, dynamic>? hold,  Map<String, dynamic>? frozen, @JsonKey(name: 'crp_block')  Map<String, dynamic>? crpBlock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Restriction() when $default != null:
return $default(_that.code,_that.detail,_that.suspension,_that.hold,_that.frozen,_that.crpBlock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: RestrictionCode.unknown)  RestrictionCode code,  String detail,  Map<String, dynamic>? suspension,  Map<String, dynamic>? hold,  Map<String, dynamic>? frozen, @JsonKey(name: 'crp_block')  Map<String, dynamic>? crpBlock)  $default,) {final _that = this;
switch (_that) {
case _Restriction():
return $default(_that.code,_that.detail,_that.suspension,_that.hold,_that.frozen,_that.crpBlock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: RestrictionCode.unknown)  RestrictionCode code,  String detail,  Map<String, dynamic>? suspension,  Map<String, dynamic>? hold,  Map<String, dynamic>? frozen, @JsonKey(name: 'crp_block')  Map<String, dynamic>? crpBlock)?  $default,) {final _that = this;
switch (_that) {
case _Restriction() when $default != null:
return $default(_that.code,_that.detail,_that.suspension,_that.hold,_that.frozen,_that.crpBlock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Restriction extends Restriction {
  const _Restriction({@JsonKey(unknownEnumValue: RestrictionCode.unknown) this.code = RestrictionCode.unknown, this.detail = '',  Map<String, dynamic>? suspension,  Map<String, dynamic>? hold,  Map<String, dynamic>? frozen, @JsonKey(name: 'crp_block')  Map<String, dynamic>? crpBlock}): _suspension = suspension,_hold = hold,_frozen = frozen,_crpBlock = crpBlock,super._();
  factory _Restriction.fromJson(Map<String, dynamic> json) => _$RestrictionFromJson(json);

@override@JsonKey(unknownEnumValue: RestrictionCode.unknown) final  RestrictionCode code;
@override@JsonKey() final  String detail;
 final  Map<String, dynamic>? _suspension;
@override Map<String, dynamic>? get suspension {
  final value = _suspension;
  if (value == null) return null;
  if (_suspension is EqualUnmodifiableMapView) return _suspension;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _hold;
@override Map<String, dynamic>? get hold {
  final value = _hold;
  if (value == null) return null;
  if (_hold is EqualUnmodifiableMapView) return _hold;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _frozen;
@override Map<String, dynamic>? get frozen {
  final value = _frozen;
  if (value == null) return null;
  if (_frozen is EqualUnmodifiableMapView) return _frozen;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _crpBlock;
@override@JsonKey(name: 'crp_block') Map<String, dynamic>? get crpBlock {
  final value = _crpBlock;
  if (value == null) return null;
  if (_crpBlock is EqualUnmodifiableMapView) return _crpBlock;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of Restriction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestrictionCopyWith<_Restriction> get copyWith => __$RestrictionCopyWithImpl<_Restriction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RestrictionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Restriction&&(identical(other.code, code) || other.code == code)&&(identical(other.detail, detail) || other.detail == detail)&&const DeepCollectionEquality().equals(other.suspension, _suspension)&&const DeepCollectionEquality().equals(other.hold, _hold)&&const DeepCollectionEquality().equals(other.frozen, _frozen)&&const DeepCollectionEquality().equals(other.crpBlock, _crpBlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,detail,const DeepCollectionEquality().hash(_suspension),const DeepCollectionEquality().hash(_hold),const DeepCollectionEquality().hash(_frozen),const DeepCollectionEquality().hash(_crpBlock));
}

@override
String toString() {
    return 'Restriction(code: $code, detail: $detail, suspension: $suspension, hold: $hold, frozen: $frozen, crpBlock: $crpBlock)';
}


}

/// @nodoc
abstract mixin class _$RestrictionCopyWith<$Res> implements $RestrictionCopyWith<$Res> {
  factory _$RestrictionCopyWith(_Restriction value, $Res Function(_Restriction) _then) = __$RestrictionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: RestrictionCode.unknown) RestrictionCode code, String detail, Map<String, dynamic>? suspension, Map<String, dynamic>? hold, Map<String, dynamic>? frozen,@JsonKey(name: 'crp_block') Map<String, dynamic>? crpBlock
});




}
/// @nodoc
class __$RestrictionCopyWithImpl<$Res>
    implements _$RestrictionCopyWith<$Res> {
  __$RestrictionCopyWithImpl(this._self, this._then);

  final _Restriction _self;
  final $Res Function(_Restriction) _then;

/// Create a copy of Restriction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? detail = null,Object? suspension = freezed,Object? hold = freezed,Object? frozen = freezed,Object? crpBlock = freezed,}) {
  return _then(_Restriction(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as RestrictionCode,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,suspension: freezed == suspension ? _self._suspension : suspension // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,hold: freezed == hold ? _self._hold : hold // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,frozen: freezed == frozen ? _self._frozen : frozen // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,crpBlock: freezed == crpBlock ? _self._crpBlock : crpBlock // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
