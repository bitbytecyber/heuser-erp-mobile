// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offer_lines.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OfferGrant {

 String get name; String get percent; String get reason;
/// Create a copy of OfferGrant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferGrantCopyWith<OfferGrant> get copyWith => _$OfferGrantCopyWithImpl<OfferGrant>(this as OfferGrant, _$identity);

  /// Serializes this OfferGrant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OfferGrant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferGrant&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OfferGrant;
  return Object.hash(runtimeType,_this.name,_this.percent,_this.reason);
}

@override
String toString() {
  final _this = this as OfferGrant;
  return 'OfferGrant(name: ${_this.name}, percent: ${_this.percent}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $OfferGrantCopyWith<$Res>  {
  factory $OfferGrantCopyWith(OfferGrant value, $Res Function(OfferGrant) _then) = _$OfferGrantCopyWithImpl;
@useResult
$Res call({
 String name, String percent, String reason
});




}
/// @nodoc
class _$OfferGrantCopyWithImpl<$Res>
    implements $OfferGrantCopyWith<$Res> {
  _$OfferGrantCopyWithImpl(this._self, this._then);

  final OfferGrant _self;
  final $Res Function(OfferGrant) _then;

/// Create a copy of OfferGrant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? percent = null,Object? reason = null,}) {
  return _then(OfferGrant(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OfferGrant].
extension OfferGrantPatterns on OfferGrant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfferGrant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfferGrant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfferGrant value)  $default,){
final _that = this;
switch (_that) {
case _OfferGrant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfferGrant value)?  $default,){
final _that = this;
switch (_that) {
case _OfferGrant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String percent,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfferGrant() when $default != null:
return $default(_that.name,_that.percent,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String percent,  String reason)  $default,) {final _that = this;
switch (_that) {
case _OfferGrant():
return $default(_that.name,_that.percent,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String percent,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _OfferGrant() when $default != null:
return $default(_that.name,_that.percent,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfferGrant implements OfferGrant {
  const _OfferGrant({this.name = '', this.percent = '0', this.reason = ''});
  factory _OfferGrant.fromJson(Map<String, dynamic> json) => _$OfferGrantFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey() final  String percent;
@override@JsonKey() final  String reason;

/// Create a copy of OfferGrant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferGrantCopyWith<_OfferGrant> get copyWith => __$OfferGrantCopyWithImpl<_OfferGrant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferGrantToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferGrant&&(identical(other.name, name) || other.name == name)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,percent,reason);
}

@override
String toString() {
    return 'OfferGrant(name: $name, percent: $percent, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$OfferGrantCopyWith<$Res> implements $OfferGrantCopyWith<$Res> {
  factory _$OfferGrantCopyWith(_OfferGrant value, $Res Function(_OfferGrant) _then) = __$OfferGrantCopyWithImpl;
@override @useResult
$Res call({
 String name, String percent, String reason
});




}
/// @nodoc
class __$OfferGrantCopyWithImpl<$Res>
    implements _$OfferGrantCopyWith<$Res> {
  __$OfferGrantCopyWithImpl(this._self, this._then);

  final _OfferGrant _self;
  final $Res Function(_OfferGrant) _then;

/// Create a copy of OfferGrant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? percent = null,Object? reason = null,}) {
  return _then(_OfferGrant(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OfferFeeLine {

 String get label; String? get amount; String? get net; String get recurrence;
/// Create a copy of OfferFeeLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferFeeLineCopyWith<OfferFeeLine> get copyWith => _$OfferFeeLineCopyWithImpl<OfferFeeLine>(this as OfferFeeLine, _$identity);

  /// Serializes this OfferFeeLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OfferFeeLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferFeeLine&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.net, _this.net) || other.net == _this.net)&&(identical(other.recurrence, _this.recurrence) || other.recurrence == _this.recurrence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OfferFeeLine;
  return Object.hash(runtimeType,_this.label,_this.amount,_this.net,_this.recurrence);
}

@override
String toString() {
  final _this = this as OfferFeeLine;
  return 'OfferFeeLine(label: ${_this.label}, amount: ${_this.amount}, net: ${_this.net}, recurrence: ${_this.recurrence})';
}


}

/// @nodoc
abstract mixin class $OfferFeeLineCopyWith<$Res>  {
  factory $OfferFeeLineCopyWith(OfferFeeLine value, $Res Function(OfferFeeLine) _then) = _$OfferFeeLineCopyWithImpl;
@useResult
$Res call({
 String label, String? amount, String? net, String recurrence
});




}
/// @nodoc
class _$OfferFeeLineCopyWithImpl<$Res>
    implements $OfferFeeLineCopyWith<$Res> {
  _$OfferFeeLineCopyWithImpl(this._self, this._then);

  final OfferFeeLine _self;
  final $Res Function(OfferFeeLine) _then;

/// Create a copy of OfferFeeLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? amount = freezed,Object? net = freezed,Object? recurrence = null,}) {
  return _then(OfferFeeLine(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,net: freezed == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String?,recurrence: null == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OfferFeeLine].
extension OfferFeeLinePatterns on OfferFeeLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfferFeeLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfferFeeLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfferFeeLine value)  $default,){
final _that = this;
switch (_that) {
case _OfferFeeLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfferFeeLine value)?  $default,){
final _that = this;
switch (_that) {
case _OfferFeeLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String? amount,  String? net,  String recurrence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfferFeeLine() when $default != null:
return $default(_that.label,_that.amount,_that.net,_that.recurrence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String? amount,  String? net,  String recurrence)  $default,) {final _that = this;
switch (_that) {
case _OfferFeeLine():
return $default(_that.label,_that.amount,_that.net,_that.recurrence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String? amount,  String? net,  String recurrence)?  $default,) {final _that = this;
switch (_that) {
case _OfferFeeLine() when $default != null:
return $default(_that.label,_that.amount,_that.net,_that.recurrence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfferFeeLine implements OfferFeeLine {
  const _OfferFeeLine({this.label = '', this.amount, this.net, this.recurrence = ''});
  factory _OfferFeeLine.fromJson(Map<String, dynamic> json) => _$OfferFeeLineFromJson(json);

@override@JsonKey() final  String label;
@override final  String? amount;
@override final  String? net;
@override@JsonKey() final  String recurrence;

/// Create a copy of OfferFeeLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferFeeLineCopyWith<_OfferFeeLine> get copyWith => __$OfferFeeLineCopyWithImpl<_OfferFeeLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferFeeLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferFeeLine&&(identical(other.label, label) || other.label == label)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.net, net) || other.net == net)&&(identical(other.recurrence, recurrence) || other.recurrence == recurrence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,amount,net,recurrence);
}

@override
String toString() {
    return 'OfferFeeLine(label: $label, amount: $amount, net: $net, recurrence: $recurrence)';
}


}

/// @nodoc
abstract mixin class _$OfferFeeLineCopyWith<$Res> implements $OfferFeeLineCopyWith<$Res> {
  factory _$OfferFeeLineCopyWith(_OfferFeeLine value, $Res Function(_OfferFeeLine) _then) = __$OfferFeeLineCopyWithImpl;
@override @useResult
$Res call({
 String label, String? amount, String? net, String recurrence
});




}
/// @nodoc
class __$OfferFeeLineCopyWithImpl<$Res>
    implements _$OfferFeeLineCopyWith<$Res> {
  __$OfferFeeLineCopyWithImpl(this._self, this._then);

  final _OfferFeeLine _self;
  final $Res Function(_OfferFeeLine) _then;

/// Create a copy of OfferFeeLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? amount = freezed,Object? net = freezed,Object? recurrence = null,}) {
  return _then(_OfferFeeLine(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,net: freezed == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String?,recurrence: null == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
