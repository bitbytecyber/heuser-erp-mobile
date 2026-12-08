// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaffCard {

@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'photo_url') String? get photoUrl;@JsonKey(name: 'employee_code') String get employeeCode; String get designation; String get department; String get barcode;@JsonKey(name: 'barcode_value') String get barcodeValue;
/// Create a copy of StaffCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffCardCopyWith<StaffCard> get copyWith => _$StaffCardCopyWithImpl<StaffCard>(this as StaffCard, _$identity);

  /// Serializes this StaffCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffCard&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.employeeCode, _this.employeeCode) || other.employeeCode == _this.employeeCode)&&(identical(other.designation, _this.designation) || other.designation == _this.designation)&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.barcodeValue, _this.barcodeValue) || other.barcodeValue == _this.barcodeValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffCard;
  return Object.hash(runtimeType,_this.fullName,_this.photoUrl,_this.employeeCode,_this.designation,_this.department,_this.barcode,_this.barcodeValue);
}

@override
String toString() {
  final _this = this as StaffCard;
  return 'StaffCard(fullName: ${_this.fullName}, photoUrl: ${_this.photoUrl}, employeeCode: ${_this.employeeCode}, designation: ${_this.designation}, department: ${_this.department}, barcode: ${_this.barcode}, barcodeValue: ${_this.barcodeValue})';
}


}

/// @nodoc
abstract mixin class $StaffCardCopyWith<$Res>  {
  factory $StaffCardCopyWith(StaffCard value, $Res Function(StaffCard) _then) = _$StaffCardCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'photo_url') String? photoUrl,@JsonKey(name: 'employee_code') String employeeCode, String designation, String department, String barcode,@JsonKey(name: 'barcode_value') String barcodeValue
});




}
/// @nodoc
class _$StaffCardCopyWithImpl<$Res>
    implements $StaffCardCopyWith<$Res> {
  _$StaffCardCopyWithImpl(this._self, this._then);

  final StaffCard _self;
  final $Res Function(StaffCard) _then;

/// Create a copy of StaffCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = null,Object? photoUrl = freezed,Object? employeeCode = null,Object? designation = null,Object? department = null,Object? barcode = null,Object? barcodeValue = null,}) {
  return _then(StaffCard(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,employeeCode: null == employeeCode ? _self.employeeCode : employeeCode // ignore: cast_nullable_to_non_nullable
as String,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,barcodeValue: null == barcodeValue ? _self.barcodeValue : barcodeValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffCard].
extension StaffCardPatterns on StaffCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffCard value)  $default,){
final _that = this;
switch (_that) {
case _StaffCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffCard value)?  $default,){
final _that = this;
switch (_that) {
case _StaffCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'photo_url')  String? photoUrl, @JsonKey(name: 'employee_code')  String employeeCode,  String designation,  String department,  String barcode, @JsonKey(name: 'barcode_value')  String barcodeValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffCard() when $default != null:
return $default(_that.fullName,_that.photoUrl,_that.employeeCode,_that.designation,_that.department,_that.barcode,_that.barcodeValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'photo_url')  String? photoUrl, @JsonKey(name: 'employee_code')  String employeeCode,  String designation,  String department,  String barcode, @JsonKey(name: 'barcode_value')  String barcodeValue)  $default,) {final _that = this;
switch (_that) {
case _StaffCard():
return $default(_that.fullName,_that.photoUrl,_that.employeeCode,_that.designation,_that.department,_that.barcode,_that.barcodeValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'photo_url')  String? photoUrl, @JsonKey(name: 'employee_code')  String employeeCode,  String designation,  String department,  String barcode, @JsonKey(name: 'barcode_value')  String barcodeValue)?  $default,) {final _that = this;
switch (_that) {
case _StaffCard() when $default != null:
return $default(_that.fullName,_that.photoUrl,_that.employeeCode,_that.designation,_that.department,_that.barcode,_that.barcodeValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffCard extends StaffCard {
  const _StaffCard({@JsonKey(name: 'full_name') this.fullName = '', @JsonKey(name: 'photo_url') this.photoUrl, @JsonKey(name: 'employee_code') this.employeeCode = '', this.designation = '', this.department = '', this.barcode = '', @JsonKey(name: 'barcode_value') this.barcodeValue = ''}): super._();
  factory _StaffCard.fromJson(Map<String, dynamic> json) => _$StaffCardFromJson(json);

@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'photo_url') final  String? photoUrl;
@override@JsonKey(name: 'employee_code') final  String employeeCode;
@override@JsonKey() final  String designation;
@override@JsonKey() final  String department;
@override@JsonKey() final  String barcode;
@override@JsonKey(name: 'barcode_value') final  String barcodeValue;

/// Create a copy of StaffCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffCardCopyWith<_StaffCard> get copyWith => __$StaffCardCopyWithImpl<_StaffCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffCard&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.employeeCode, employeeCode) || other.employeeCode == employeeCode)&&(identical(other.designation, designation) || other.designation == designation)&&(identical(other.department, department) || other.department == department)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.barcodeValue, barcodeValue) || other.barcodeValue == barcodeValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fullName,photoUrl,employeeCode,designation,department,barcode,barcodeValue);
}

@override
String toString() {
    return 'StaffCard(fullName: $fullName, photoUrl: $photoUrl, employeeCode: $employeeCode, designation: $designation, department: $department, barcode: $barcode, barcodeValue: $barcodeValue)';
}


}

/// @nodoc
abstract mixin class _$StaffCardCopyWith<$Res> implements $StaffCardCopyWith<$Res> {
  factory _$StaffCardCopyWith(_StaffCard value, $Res Function(_StaffCard) _then) = __$StaffCardCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'photo_url') String? photoUrl,@JsonKey(name: 'employee_code') String employeeCode, String designation, String department, String barcode,@JsonKey(name: 'barcode_value') String barcodeValue
});




}
/// @nodoc
class __$StaffCardCopyWithImpl<$Res>
    implements _$StaffCardCopyWith<$Res> {
  __$StaffCardCopyWithImpl(this._self, this._then);

  final _StaffCard _self;
  final $Res Function(_StaffCard) _then;

/// Create a copy of StaffCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? photoUrl = freezed,Object? employeeCode = null,Object? designation = null,Object? department = null,Object? barcode = null,Object? barcodeValue = null,}) {
  return _then(_StaffCard(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,employeeCode: null == employeeCode ? _self.employeeCode : employeeCode // ignore: cast_nullable_to_non_nullable
as String,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,barcodeValue: null == barcodeValue ? _self.barcodeValue : barcodeValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StaffCardBundle {

 StaffCard get card; String? get barcodeSvg;
/// Create a copy of StaffCardBundle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffCardBundleCopyWith<StaffCardBundle> get copyWith => _$StaffCardBundleCopyWithImpl<StaffCardBundle>(this as StaffCardBundle, _$identity);

  /// Serializes this StaffCardBundle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffCardBundle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffCardBundle&&(identical(other.card, _this.card) || other.card == _this.card)&&(identical(other.barcodeSvg, _this.barcodeSvg) || other.barcodeSvg == _this.barcodeSvg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffCardBundle;
  return Object.hash(runtimeType,_this.card,_this.barcodeSvg);
}

@override
String toString() {
  final _this = this as StaffCardBundle;
  return 'StaffCardBundle(card: ${_this.card}, barcodeSvg: ${_this.barcodeSvg})';
}


}

/// @nodoc
abstract mixin class $StaffCardBundleCopyWith<$Res>  {
  factory $StaffCardBundleCopyWith(StaffCardBundle value, $Res Function(StaffCardBundle) _then) = _$StaffCardBundleCopyWithImpl;
@useResult
$Res call({
 StaffCard card, String? barcodeSvg
});


$StaffCardCopyWith<$Res> get card;

}
/// @nodoc
class _$StaffCardBundleCopyWithImpl<$Res>
    implements $StaffCardBundleCopyWith<$Res> {
  _$StaffCardBundleCopyWithImpl(this._self, this._then);

  final StaffCardBundle _self;
  final $Res Function(StaffCardBundle) _then;

/// Create a copy of StaffCardBundle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? card = null,Object? barcodeSvg = freezed,}) {
  return _then(StaffCardBundle(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as StaffCard,barcodeSvg: freezed == barcodeSvg ? _self.barcodeSvg : barcodeSvg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of StaffCardBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffCardCopyWith<$Res> get card {
  
  return $StaffCardCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}


/// Adds pattern-matching-related methods to [StaffCardBundle].
extension StaffCardBundlePatterns on StaffCardBundle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffCardBundle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffCardBundle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffCardBundle value)  $default,){
final _that = this;
switch (_that) {
case _StaffCardBundle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffCardBundle value)?  $default,){
final _that = this;
switch (_that) {
case _StaffCardBundle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StaffCard card,  String? barcodeSvg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffCardBundle() when $default != null:
return $default(_that.card,_that.barcodeSvg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StaffCard card,  String? barcodeSvg)  $default,) {final _that = this;
switch (_that) {
case _StaffCardBundle():
return $default(_that.card,_that.barcodeSvg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StaffCard card,  String? barcodeSvg)?  $default,) {final _that = this;
switch (_that) {
case _StaffCardBundle() when $default != null:
return $default(_that.card,_that.barcodeSvg);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffCardBundle implements StaffCardBundle {
  const _StaffCardBundle({required this.card, this.barcodeSvg});
  factory _StaffCardBundle.fromJson(Map<String, dynamic> json) => _$StaffCardBundleFromJson(json);

@override final  StaffCard card;
@override final  String? barcodeSvg;

/// Create a copy of StaffCardBundle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffCardBundleCopyWith<_StaffCardBundle> get copyWith => __$StaffCardBundleCopyWithImpl<_StaffCardBundle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffCardBundleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffCardBundle&&(identical(other.card, card) || other.card == card)&&(identical(other.barcodeSvg, barcodeSvg) || other.barcodeSvg == barcodeSvg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,card,barcodeSvg);
}

@override
String toString() {
    return 'StaffCardBundle(card: $card, barcodeSvg: $barcodeSvg)';
}


}

/// @nodoc
abstract mixin class _$StaffCardBundleCopyWith<$Res> implements $StaffCardBundleCopyWith<$Res> {
  factory _$StaffCardBundleCopyWith(_StaffCardBundle value, $Res Function(_StaffCardBundle) _then) = __$StaffCardBundleCopyWithImpl;
@override @useResult
$Res call({
 StaffCard card, String? barcodeSvg
});


@override $StaffCardCopyWith<$Res> get card;

}
/// @nodoc
class __$StaffCardBundleCopyWithImpl<$Res>
    implements _$StaffCardBundleCopyWith<$Res> {
  __$StaffCardBundleCopyWithImpl(this._self, this._then);

  final _StaffCardBundle _self;
  final $Res Function(_StaffCardBundle) _then;

/// Create a copy of StaffCardBundle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? card = null,Object? barcodeSvg = freezed,}) {
  return _then(_StaffCardBundle(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as StaffCard,barcodeSvg: freezed == barcodeSvg ? _self.barcodeSvg : barcodeSvg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of StaffCardBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffCardCopyWith<$Res> get card {
  
  return $StaffCardCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}

// dart format on
