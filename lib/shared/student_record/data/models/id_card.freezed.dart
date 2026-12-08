// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'id_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IdCard {

@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'std_id') String get stdId;@JsonKey(name: 'photo_url') String? get photoUrl;@JsonKey(name: 'photo_missing') bool get photoMissing;@JsonKey(name: 'class_label') String get classLabel; String get section; String get grade;@JsonKey(name: 'gr_no') String get grNo; String get barcode;@JsonKey(name: 'barcode_value') String get barcodeValue;
/// Create a copy of IdCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdCardCopyWith<IdCard> get copyWith => _$IdCardCopyWithImpl<IdCard>(this as IdCard, _$identity);

  /// Serializes this IdCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IdCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IdCard&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.photoMissing, _this.photoMissing) || other.photoMissing == _this.photoMissing)&&(identical(other.classLabel, _this.classLabel) || other.classLabel == _this.classLabel)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.grade, _this.grade) || other.grade == _this.grade)&&(identical(other.grNo, _this.grNo) || other.grNo == _this.grNo)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.barcodeValue, _this.barcodeValue) || other.barcodeValue == _this.barcodeValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IdCard;
  return Object.hash(runtimeType,_this.fullName,_this.stdId,_this.photoUrl,_this.photoMissing,_this.classLabel,_this.section,_this.grade,_this.grNo,_this.barcode,_this.barcodeValue);
}

@override
String toString() {
  final _this = this as IdCard;
  return 'IdCard(fullName: ${_this.fullName}, stdId: ${_this.stdId}, photoUrl: ${_this.photoUrl}, photoMissing: ${_this.photoMissing}, classLabel: ${_this.classLabel}, section: ${_this.section}, grade: ${_this.grade}, grNo: ${_this.grNo}, barcode: ${_this.barcode}, barcodeValue: ${_this.barcodeValue})';
}


}

/// @nodoc
abstract mixin class $IdCardCopyWith<$Res>  {
  factory $IdCardCopyWith(IdCard value, $Res Function(IdCard) _then) = _$IdCardCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'photo_url') String? photoUrl,@JsonKey(name: 'photo_missing') bool photoMissing,@JsonKey(name: 'class_label') String classLabel, String section, String grade,@JsonKey(name: 'gr_no') String grNo, String barcode,@JsonKey(name: 'barcode_value') String barcodeValue
});




}
/// @nodoc
class _$IdCardCopyWithImpl<$Res>
    implements $IdCardCopyWith<$Res> {
  _$IdCardCopyWithImpl(this._self, this._then);

  final IdCard _self;
  final $Res Function(IdCard) _then;

/// Create a copy of IdCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = null,Object? stdId = null,Object? photoUrl = freezed,Object? photoMissing = null,Object? classLabel = null,Object? section = null,Object? grade = null,Object? grNo = null,Object? barcode = null,Object? barcodeValue = null,}) {
  return _then(IdCard(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,photoMissing: null == photoMissing ? _self.photoMissing : photoMissing // ignore: cast_nullable_to_non_nullable
as bool,classLabel: null == classLabel ? _self.classLabel : classLabel // ignore: cast_nullable_to_non_nullable
as String,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,grNo: null == grNo ? _self.grNo : grNo // ignore: cast_nullable_to_non_nullable
as String,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,barcodeValue: null == barcodeValue ? _self.barcodeValue : barcodeValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [IdCard].
extension IdCardPatterns on IdCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IdCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IdCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IdCard value)  $default,){
final _that = this;
switch (_that) {
case _IdCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IdCard value)?  $default,){
final _that = this;
switch (_that) {
case _IdCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'photo_url')  String? photoUrl, @JsonKey(name: 'photo_missing')  bool photoMissing, @JsonKey(name: 'class_label')  String classLabel,  String section,  String grade, @JsonKey(name: 'gr_no')  String grNo,  String barcode, @JsonKey(name: 'barcode_value')  String barcodeValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IdCard() when $default != null:
return $default(_that.fullName,_that.stdId,_that.photoUrl,_that.photoMissing,_that.classLabel,_that.section,_that.grade,_that.grNo,_that.barcode,_that.barcodeValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'photo_url')  String? photoUrl, @JsonKey(name: 'photo_missing')  bool photoMissing, @JsonKey(name: 'class_label')  String classLabel,  String section,  String grade, @JsonKey(name: 'gr_no')  String grNo,  String barcode, @JsonKey(name: 'barcode_value')  String barcodeValue)  $default,) {final _that = this;
switch (_that) {
case _IdCard():
return $default(_that.fullName,_that.stdId,_that.photoUrl,_that.photoMissing,_that.classLabel,_that.section,_that.grade,_that.grNo,_that.barcode,_that.barcodeValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'photo_url')  String? photoUrl, @JsonKey(name: 'photo_missing')  bool photoMissing, @JsonKey(name: 'class_label')  String classLabel,  String section,  String grade, @JsonKey(name: 'gr_no')  String grNo,  String barcode, @JsonKey(name: 'barcode_value')  String barcodeValue)?  $default,) {final _that = this;
switch (_that) {
case _IdCard() when $default != null:
return $default(_that.fullName,_that.stdId,_that.photoUrl,_that.photoMissing,_that.classLabel,_that.section,_that.grade,_that.grNo,_that.barcode,_that.barcodeValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IdCard extends IdCard {
  const _IdCard({@JsonKey(name: 'full_name') this.fullName = '', @JsonKey(name: 'std_id') this.stdId = '', @JsonKey(name: 'photo_url') this.photoUrl, @JsonKey(name: 'photo_missing') this.photoMissing = true, @JsonKey(name: 'class_label') this.classLabel = '', this.section = '', this.grade = '', @JsonKey(name: 'gr_no') this.grNo = '', this.barcode = '', @JsonKey(name: 'barcode_value') this.barcodeValue = ''}): super._();
  factory _IdCard.fromJson(Map<String, dynamic> json) => _$IdCardFromJson(json);

@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey(name: 'photo_url') final  String? photoUrl;
@override@JsonKey(name: 'photo_missing') final  bool photoMissing;
@override@JsonKey(name: 'class_label') final  String classLabel;
@override@JsonKey() final  String section;
@override@JsonKey() final  String grade;
@override@JsonKey(name: 'gr_no') final  String grNo;
@override@JsonKey() final  String barcode;
@override@JsonKey(name: 'barcode_value') final  String barcodeValue;

/// Create a copy of IdCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdCardCopyWith<_IdCard> get copyWith => __$IdCardCopyWithImpl<_IdCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IdCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IdCard&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.photoMissing, photoMissing) || other.photoMissing == photoMissing)&&(identical(other.classLabel, classLabel) || other.classLabel == classLabel)&&(identical(other.section, section) || other.section == section)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.grNo, grNo) || other.grNo == grNo)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.barcodeValue, barcodeValue) || other.barcodeValue == barcodeValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fullName,stdId,photoUrl,photoMissing,classLabel,section,grade,grNo,barcode,barcodeValue);
}

@override
String toString() {
    return 'IdCard(fullName: $fullName, stdId: $stdId, photoUrl: $photoUrl, photoMissing: $photoMissing, classLabel: $classLabel, section: $section, grade: $grade, grNo: $grNo, barcode: $barcode, barcodeValue: $barcodeValue)';
}


}

/// @nodoc
abstract mixin class _$IdCardCopyWith<$Res> implements $IdCardCopyWith<$Res> {
  factory _$IdCardCopyWith(_IdCard value, $Res Function(_IdCard) _then) = __$IdCardCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'photo_url') String? photoUrl,@JsonKey(name: 'photo_missing') bool photoMissing,@JsonKey(name: 'class_label') String classLabel, String section, String grade,@JsonKey(name: 'gr_no') String grNo, String barcode,@JsonKey(name: 'barcode_value') String barcodeValue
});




}
/// @nodoc
class __$IdCardCopyWithImpl<$Res>
    implements _$IdCardCopyWith<$Res> {
  __$IdCardCopyWithImpl(this._self, this._then);

  final _IdCard _self;
  final $Res Function(_IdCard) _then;

/// Create a copy of IdCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? stdId = null,Object? photoUrl = freezed,Object? photoMissing = null,Object? classLabel = null,Object? section = null,Object? grade = null,Object? grNo = null,Object? barcode = null,Object? barcodeValue = null,}) {
  return _then(_IdCard(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,photoMissing: null == photoMissing ? _self.photoMissing : photoMissing // ignore: cast_nullable_to_non_nullable
as bool,classLabel: null == classLabel ? _self.classLabel : classLabel // ignore: cast_nullable_to_non_nullable
as String,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,grNo: null == grNo ? _self.grNo : grNo // ignore: cast_nullable_to_non_nullable
as String,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,barcodeValue: null == barcodeValue ? _self.barcodeValue : barcodeValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$IdCardBundle {

 IdCard get card; String? get barcodeSvg;
/// Create a copy of IdCardBundle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdCardBundleCopyWith<IdCardBundle> get copyWith => _$IdCardBundleCopyWithImpl<IdCardBundle>(this as IdCardBundle, _$identity);

  /// Serializes this IdCardBundle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IdCardBundle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IdCardBundle&&(identical(other.card, _this.card) || other.card == _this.card)&&(identical(other.barcodeSvg, _this.barcodeSvg) || other.barcodeSvg == _this.barcodeSvg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IdCardBundle;
  return Object.hash(runtimeType,_this.card,_this.barcodeSvg);
}

@override
String toString() {
  final _this = this as IdCardBundle;
  return 'IdCardBundle(card: ${_this.card}, barcodeSvg: ${_this.barcodeSvg})';
}


}

/// @nodoc
abstract mixin class $IdCardBundleCopyWith<$Res>  {
  factory $IdCardBundleCopyWith(IdCardBundle value, $Res Function(IdCardBundle) _then) = _$IdCardBundleCopyWithImpl;
@useResult
$Res call({
 IdCard card, String? barcodeSvg
});


$IdCardCopyWith<$Res> get card;

}
/// @nodoc
class _$IdCardBundleCopyWithImpl<$Res>
    implements $IdCardBundleCopyWith<$Res> {
  _$IdCardBundleCopyWithImpl(this._self, this._then);

  final IdCardBundle _self;
  final $Res Function(IdCardBundle) _then;

/// Create a copy of IdCardBundle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? card = null,Object? barcodeSvg = freezed,}) {
  return _then(IdCardBundle(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as IdCard,barcodeSvg: freezed == barcodeSvg ? _self.barcodeSvg : barcodeSvg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of IdCardBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdCardCopyWith<$Res> get card {
  
  return $IdCardCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}


/// Adds pattern-matching-related methods to [IdCardBundle].
extension IdCardBundlePatterns on IdCardBundle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IdCardBundle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IdCardBundle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IdCardBundle value)  $default,){
final _that = this;
switch (_that) {
case _IdCardBundle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IdCardBundle value)?  $default,){
final _that = this;
switch (_that) {
case _IdCardBundle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IdCard card,  String? barcodeSvg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IdCardBundle() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IdCard card,  String? barcodeSvg)  $default,) {final _that = this;
switch (_that) {
case _IdCardBundle():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IdCard card,  String? barcodeSvg)?  $default,) {final _that = this;
switch (_that) {
case _IdCardBundle() when $default != null:
return $default(_that.card,_that.barcodeSvg);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IdCardBundle implements IdCardBundle {
  const _IdCardBundle({required this.card, this.barcodeSvg});
  factory _IdCardBundle.fromJson(Map<String, dynamic> json) => _$IdCardBundleFromJson(json);

@override final  IdCard card;
@override final  String? barcodeSvg;

/// Create a copy of IdCardBundle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdCardBundleCopyWith<_IdCardBundle> get copyWith => __$IdCardBundleCopyWithImpl<_IdCardBundle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IdCardBundleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IdCardBundle&&(identical(other.card, card) || other.card == card)&&(identical(other.barcodeSvg, barcodeSvg) || other.barcodeSvg == barcodeSvg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,card,barcodeSvg);
}

@override
String toString() {
    return 'IdCardBundle(card: $card, barcodeSvg: $barcodeSvg)';
}


}

/// @nodoc
abstract mixin class _$IdCardBundleCopyWith<$Res> implements $IdCardBundleCopyWith<$Res> {
  factory _$IdCardBundleCopyWith(_IdCardBundle value, $Res Function(_IdCardBundle) _then) = __$IdCardBundleCopyWithImpl;
@override @useResult
$Res call({
 IdCard card, String? barcodeSvg
});


@override $IdCardCopyWith<$Res> get card;

}
/// @nodoc
class __$IdCardBundleCopyWithImpl<$Res>
    implements _$IdCardBundleCopyWith<$Res> {
  __$IdCardBundleCopyWithImpl(this._self, this._then);

  final _IdCardBundle _self;
  final $Res Function(_IdCardBundle) _then;

/// Create a copy of IdCardBundle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? card = null,Object? barcodeSvg = freezed,}) {
  return _then(_IdCardBundle(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as IdCard,barcodeSvg: freezed == barcodeSvg ? _self.barcodeSvg : barcodeSvg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of IdCardBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdCardCopyWith<$Res> get card {
  
  return $IdCardCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}

// dart format on
