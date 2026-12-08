// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_security.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Authenticator {

 String get type;@JsonKey(name: 'created_at') double? get createdAt;@JsonKey(name: 'last_used_at') double? get lastUsedAt;@JsonKey(name: 'total_code_count') int? get totalCodeCount;@JsonKey(name: 'unused_code_count') int? get unusedCodeCount;
/// Create a copy of Authenticator
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthenticatorCopyWith<Authenticator> get copyWith => _$AuthenticatorCopyWithImpl<Authenticator>(this as Authenticator, _$identity);

  /// Serializes this Authenticator to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Authenticator;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Authenticator&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastUsedAt, _this.lastUsedAt) || other.lastUsedAt == _this.lastUsedAt)&&(identical(other.totalCodeCount, _this.totalCodeCount) || other.totalCodeCount == _this.totalCodeCount)&&(identical(other.unusedCodeCount, _this.unusedCodeCount) || other.unusedCodeCount == _this.unusedCodeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Authenticator;
  return Object.hash(runtimeType,_this.type,_this.createdAt,_this.lastUsedAt,_this.totalCodeCount,_this.unusedCodeCount);
}

@override
String toString() {
  final _this = this as Authenticator;
  return 'Authenticator(type: ${_this.type}, createdAt: ${_this.createdAt}, lastUsedAt: ${_this.lastUsedAt}, totalCodeCount: ${_this.totalCodeCount}, unusedCodeCount: ${_this.unusedCodeCount})';
}


}

/// @nodoc
abstract mixin class $AuthenticatorCopyWith<$Res>  {
  factory $AuthenticatorCopyWith(Authenticator value, $Res Function(Authenticator) _then) = _$AuthenticatorCopyWithImpl;
@useResult
$Res call({
 String type,@JsonKey(name: 'created_at') double? createdAt,@JsonKey(name: 'last_used_at') double? lastUsedAt,@JsonKey(name: 'total_code_count') int? totalCodeCount,@JsonKey(name: 'unused_code_count') int? unusedCodeCount
});




}
/// @nodoc
class _$AuthenticatorCopyWithImpl<$Res>
    implements $AuthenticatorCopyWith<$Res> {
  _$AuthenticatorCopyWithImpl(this._self, this._then);

  final Authenticator _self;
  final $Res Function(Authenticator) _then;

/// Create a copy of Authenticator
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? createdAt = freezed,Object? lastUsedAt = freezed,Object? totalCodeCount = freezed,Object? unusedCodeCount = freezed,}) {
  return _then(Authenticator(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as double?,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as double?,totalCodeCount: freezed == totalCodeCount ? _self.totalCodeCount : totalCodeCount // ignore: cast_nullable_to_non_nullable
as int?,unusedCodeCount: freezed == unusedCodeCount ? _self.unusedCodeCount : unusedCodeCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Authenticator].
extension AuthenticatorPatterns on Authenticator {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Authenticator value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Authenticator() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Authenticator value)  $default,){
final _that = this;
switch (_that) {
case _Authenticator():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Authenticator value)?  $default,){
final _that = this;
switch (_that) {
case _Authenticator() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type, @JsonKey(name: 'created_at')  double? createdAt, @JsonKey(name: 'last_used_at')  double? lastUsedAt, @JsonKey(name: 'total_code_count')  int? totalCodeCount, @JsonKey(name: 'unused_code_count')  int? unusedCodeCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Authenticator() when $default != null:
return $default(_that.type,_that.createdAt,_that.lastUsedAt,_that.totalCodeCount,_that.unusedCodeCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type, @JsonKey(name: 'created_at')  double? createdAt, @JsonKey(name: 'last_used_at')  double? lastUsedAt, @JsonKey(name: 'total_code_count')  int? totalCodeCount, @JsonKey(name: 'unused_code_count')  int? unusedCodeCount)  $default,) {final _that = this;
switch (_that) {
case _Authenticator():
return $default(_that.type,_that.createdAt,_that.lastUsedAt,_that.totalCodeCount,_that.unusedCodeCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type, @JsonKey(name: 'created_at')  double? createdAt, @JsonKey(name: 'last_used_at')  double? lastUsedAt, @JsonKey(name: 'total_code_count')  int? totalCodeCount, @JsonKey(name: 'unused_code_count')  int? unusedCodeCount)?  $default,) {final _that = this;
switch (_that) {
case _Authenticator() when $default != null:
return $default(_that.type,_that.createdAt,_that.lastUsedAt,_that.totalCodeCount,_that.unusedCodeCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Authenticator implements Authenticator {
  const _Authenticator({required this.type, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'last_used_at') this.lastUsedAt, @JsonKey(name: 'total_code_count') this.totalCodeCount, @JsonKey(name: 'unused_code_count') this.unusedCodeCount});
  factory _Authenticator.fromJson(Map<String, dynamic> json) => _$AuthenticatorFromJson(json);

@override final  String type;
@override@JsonKey(name: 'created_at') final  double? createdAt;
@override@JsonKey(name: 'last_used_at') final  double? lastUsedAt;
@override@JsonKey(name: 'total_code_count') final  int? totalCodeCount;
@override@JsonKey(name: 'unused_code_count') final  int? unusedCodeCount;

/// Create a copy of Authenticator
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticatorCopyWith<_Authenticator> get copyWith => __$AuthenticatorCopyWithImpl<_Authenticator>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthenticatorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Authenticator&&(identical(other.type, type) || other.type == type)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastUsedAt, lastUsedAt) || other.lastUsedAt == lastUsedAt)&&(identical(other.totalCodeCount, totalCodeCount) || other.totalCodeCount == totalCodeCount)&&(identical(other.unusedCodeCount, unusedCodeCount) || other.unusedCodeCount == unusedCodeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,createdAt,lastUsedAt,totalCodeCount,unusedCodeCount);
}

@override
String toString() {
    return 'Authenticator(type: $type, createdAt: $createdAt, lastUsedAt: $lastUsedAt, totalCodeCount: $totalCodeCount, unusedCodeCount: $unusedCodeCount)';
}


}

/// @nodoc
abstract mixin class _$AuthenticatorCopyWith<$Res> implements $AuthenticatorCopyWith<$Res> {
  factory _$AuthenticatorCopyWith(_Authenticator value, $Res Function(_Authenticator) _then) = __$AuthenticatorCopyWithImpl;
@override @useResult
$Res call({
 String type,@JsonKey(name: 'created_at') double? createdAt,@JsonKey(name: 'last_used_at') double? lastUsedAt,@JsonKey(name: 'total_code_count') int? totalCodeCount,@JsonKey(name: 'unused_code_count') int? unusedCodeCount
});




}
/// @nodoc
class __$AuthenticatorCopyWithImpl<$Res>
    implements _$AuthenticatorCopyWith<$Res> {
  __$AuthenticatorCopyWithImpl(this._self, this._then);

  final _Authenticator _self;
  final $Res Function(_Authenticator) _then;

/// Create a copy of Authenticator
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? createdAt = freezed,Object? lastUsedAt = freezed,Object? totalCodeCount = freezed,Object? unusedCodeCount = freezed,}) {
  return _then(_Authenticator(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as double?,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as double?,totalCodeCount: freezed == totalCodeCount ? _self.totalCodeCount : totalCodeCount // ignore: cast_nullable_to_non_nullable
as int?,unusedCodeCount: freezed == unusedCodeCount ? _self.unusedCodeCount : unusedCodeCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TotpSetup {

 String get secret;@JsonKey(name: 'totp_url') String get totpUrl;
/// Create a copy of TotpSetup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotpSetupCopyWith<TotpSetup> get copyWith => _$TotpSetupCopyWithImpl<TotpSetup>(this as TotpSetup, _$identity);

  /// Serializes this TotpSetup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TotpSetup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotpSetup&&(identical(other.secret, _this.secret) || other.secret == _this.secret)&&(identical(other.totpUrl, _this.totpUrl) || other.totpUrl == _this.totpUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TotpSetup;
  return Object.hash(runtimeType,_this.secret,_this.totpUrl);
}

@override
String toString() {
  final _this = this as TotpSetup;
  return 'TotpSetup(secret: ${_this.secret}, totpUrl: ${_this.totpUrl})';
}


}

/// @nodoc
abstract mixin class $TotpSetupCopyWith<$Res>  {
  factory $TotpSetupCopyWith(TotpSetup value, $Res Function(TotpSetup) _then) = _$TotpSetupCopyWithImpl;
@useResult
$Res call({
 String secret,@JsonKey(name: 'totp_url') String totpUrl
});




}
/// @nodoc
class _$TotpSetupCopyWithImpl<$Res>
    implements $TotpSetupCopyWith<$Res> {
  _$TotpSetupCopyWithImpl(this._self, this._then);

  final TotpSetup _self;
  final $Res Function(TotpSetup) _then;

/// Create a copy of TotpSetup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? secret = null,Object? totpUrl = null,}) {
  return _then(TotpSetup(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,totpUrl: null == totpUrl ? _self.totpUrl : totpUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TotpSetup].
extension TotpSetupPatterns on TotpSetup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotpSetup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotpSetup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotpSetup value)  $default,){
final _that = this;
switch (_that) {
case _TotpSetup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotpSetup value)?  $default,){
final _that = this;
switch (_that) {
case _TotpSetup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String secret, @JsonKey(name: 'totp_url')  String totpUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotpSetup() when $default != null:
return $default(_that.secret,_that.totpUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String secret, @JsonKey(name: 'totp_url')  String totpUrl)  $default,) {final _that = this;
switch (_that) {
case _TotpSetup():
return $default(_that.secret,_that.totpUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String secret, @JsonKey(name: 'totp_url')  String totpUrl)?  $default,) {final _that = this;
switch (_that) {
case _TotpSetup() when $default != null:
return $default(_that.secret,_that.totpUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TotpSetup implements TotpSetup {
  const _TotpSetup({required this.secret, @JsonKey(name: 'totp_url') required this.totpUrl});
  factory _TotpSetup.fromJson(Map<String, dynamic> json) => _$TotpSetupFromJson(json);

@override final  String secret;
@override@JsonKey(name: 'totp_url') final  String totpUrl;

/// Create a copy of TotpSetup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotpSetupCopyWith<_TotpSetup> get copyWith => __$TotpSetupCopyWithImpl<_TotpSetup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TotpSetupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotpSetup&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.totpUrl, totpUrl) || other.totpUrl == totpUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,secret,totpUrl);
}

@override
String toString() {
    return 'TotpSetup(secret: $secret, totpUrl: $totpUrl)';
}


}

/// @nodoc
abstract mixin class _$TotpSetupCopyWith<$Res> implements $TotpSetupCopyWith<$Res> {
  factory _$TotpSetupCopyWith(_TotpSetup value, $Res Function(_TotpSetup) _then) = __$TotpSetupCopyWithImpl;
@override @useResult
$Res call({
 String secret,@JsonKey(name: 'totp_url') String totpUrl
});




}
/// @nodoc
class __$TotpSetupCopyWithImpl<$Res>
    implements _$TotpSetupCopyWith<$Res> {
  __$TotpSetupCopyWithImpl(this._self, this._then);

  final _TotpSetup _self;
  final $Res Function(_TotpSetup) _then;

/// Create a copy of TotpSetup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? secret = null,Object? totpUrl = null,}) {
  return _then(_TotpSetup(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,totpUrl: null == totpUrl ? _self.totpUrl : totpUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RecoveryCodes {

@JsonKey(name: 'unused_codes') List<String> get unusedCodes;@JsonKey(name: 'total_code_count') int get totalCodeCount;@JsonKey(name: 'unused_code_count') int get unusedCodeCount;
/// Create a copy of RecoveryCodes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecoveryCodesCopyWith<RecoveryCodes> get copyWith => _$RecoveryCodesCopyWithImpl<RecoveryCodes>(this as RecoveryCodes, _$identity);

  /// Serializes this RecoveryCodes to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecoveryCodes;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecoveryCodes&&const DeepCollectionEquality().equals(other.unusedCodes, _this.unusedCodes)&&(identical(other.totalCodeCount, _this.totalCodeCount) || other.totalCodeCount == _this.totalCodeCount)&&(identical(other.unusedCodeCount, _this.unusedCodeCount) || other.unusedCodeCount == _this.unusedCodeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecoveryCodes;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.unusedCodes),_this.totalCodeCount,_this.unusedCodeCount);
}

@override
String toString() {
  final _this = this as RecoveryCodes;
  return 'RecoveryCodes(unusedCodes: ${_this.unusedCodes}, totalCodeCount: ${_this.totalCodeCount}, unusedCodeCount: ${_this.unusedCodeCount})';
}


}

/// @nodoc
abstract mixin class $RecoveryCodesCopyWith<$Res>  {
  factory $RecoveryCodesCopyWith(RecoveryCodes value, $Res Function(RecoveryCodes) _then) = _$RecoveryCodesCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'unused_codes') List<String> unusedCodes,@JsonKey(name: 'total_code_count') int totalCodeCount,@JsonKey(name: 'unused_code_count') int unusedCodeCount
});




}
/// @nodoc
class _$RecoveryCodesCopyWithImpl<$Res>
    implements $RecoveryCodesCopyWith<$Res> {
  _$RecoveryCodesCopyWithImpl(this._self, this._then);

  final RecoveryCodes _self;
  final $Res Function(RecoveryCodes) _then;

/// Create a copy of RecoveryCodes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unusedCodes = null,Object? totalCodeCount = null,Object? unusedCodeCount = null,}) {
  return _then(RecoveryCodes(
unusedCodes: null == unusedCodes ? _self.unusedCodes : unusedCodes // ignore: cast_nullable_to_non_nullable
as List<String>,totalCodeCount: null == totalCodeCount ? _self.totalCodeCount : totalCodeCount // ignore: cast_nullable_to_non_nullable
as int,unusedCodeCount: null == unusedCodeCount ? _self.unusedCodeCount : unusedCodeCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RecoveryCodes].
extension RecoveryCodesPatterns on RecoveryCodes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecoveryCodes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecoveryCodes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecoveryCodes value)  $default,){
final _that = this;
switch (_that) {
case _RecoveryCodes():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecoveryCodes value)?  $default,){
final _that = this;
switch (_that) {
case _RecoveryCodes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'unused_codes')  List<String> unusedCodes, @JsonKey(name: 'total_code_count')  int totalCodeCount, @JsonKey(name: 'unused_code_count')  int unusedCodeCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecoveryCodes() when $default != null:
return $default(_that.unusedCodes,_that.totalCodeCount,_that.unusedCodeCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'unused_codes')  List<String> unusedCodes, @JsonKey(name: 'total_code_count')  int totalCodeCount, @JsonKey(name: 'unused_code_count')  int unusedCodeCount)  $default,) {final _that = this;
switch (_that) {
case _RecoveryCodes():
return $default(_that.unusedCodes,_that.totalCodeCount,_that.unusedCodeCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'unused_codes')  List<String> unusedCodes, @JsonKey(name: 'total_code_count')  int totalCodeCount, @JsonKey(name: 'unused_code_count')  int unusedCodeCount)?  $default,) {final _that = this;
switch (_that) {
case _RecoveryCodes() when $default != null:
return $default(_that.unusedCodes,_that.totalCodeCount,_that.unusedCodeCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecoveryCodes implements RecoveryCodes {
  const _RecoveryCodes({@JsonKey(name: 'unused_codes')  List<String> unusedCodes = const <String>[], @JsonKey(name: 'total_code_count') this.totalCodeCount = 0, @JsonKey(name: 'unused_code_count') this.unusedCodeCount = 0}): _unusedCodes = unusedCodes;
  factory _RecoveryCodes.fromJson(Map<String, dynamic> json) => _$RecoveryCodesFromJson(json);

 final  List<String> _unusedCodes;
@override@JsonKey(name: 'unused_codes') List<String> get unusedCodes {
  if (_unusedCodes is EqualUnmodifiableListView) return _unusedCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unusedCodes);
}

@override@JsonKey(name: 'total_code_count') final  int totalCodeCount;
@override@JsonKey(name: 'unused_code_count') final  int unusedCodeCount;

/// Create a copy of RecoveryCodes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecoveryCodesCopyWith<_RecoveryCodes> get copyWith => __$RecoveryCodesCopyWithImpl<_RecoveryCodes>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecoveryCodesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecoveryCodes&&const DeepCollectionEquality().equals(other.unusedCodes, _unusedCodes)&&(identical(other.totalCodeCount, totalCodeCount) || other.totalCodeCount == totalCodeCount)&&(identical(other.unusedCodeCount, unusedCodeCount) || other.unusedCodeCount == unusedCodeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_unusedCodes),totalCodeCount,unusedCodeCount);
}

@override
String toString() {
    return 'RecoveryCodes(unusedCodes: $unusedCodes, totalCodeCount: $totalCodeCount, unusedCodeCount: $unusedCodeCount)';
}


}

/// @nodoc
abstract mixin class _$RecoveryCodesCopyWith<$Res> implements $RecoveryCodesCopyWith<$Res> {
  factory _$RecoveryCodesCopyWith(_RecoveryCodes value, $Res Function(_RecoveryCodes) _then) = __$RecoveryCodesCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'unused_codes') List<String> unusedCodes,@JsonKey(name: 'total_code_count') int totalCodeCount,@JsonKey(name: 'unused_code_count') int unusedCodeCount
});




}
/// @nodoc
class __$RecoveryCodesCopyWithImpl<$Res>
    implements _$RecoveryCodesCopyWith<$Res> {
  __$RecoveryCodesCopyWithImpl(this._self, this._then);

  final _RecoveryCodes _self;
  final $Res Function(_RecoveryCodes) _then;

/// Create a copy of RecoveryCodes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unusedCodes = null,Object? totalCodeCount = null,Object? unusedCodeCount = null,}) {
  return _then(_RecoveryCodes(
unusedCodes: null == unusedCodes ? _self._unusedCodes : unusedCodes // ignore: cast_nullable_to_non_nullable
as List<String>,totalCodeCount: null == totalCodeCount ? _self.totalCodeCount : totalCodeCount // ignore: cast_nullable_to_non_nullable
as int,unusedCodeCount: null == unusedCodeCount ? _self.unusedCodeCount : unusedCodeCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SignedInSession {

 int get id;@JsonKey(name: 'is_current') bool get isCurrent; String get ip;@JsonKey(name: 'user_agent') String get userAgent;@JsonKey(name: 'created_at') double? get createdAt;@JsonKey(name: 'last_seen_at') double? get lastSeenAt;
/// Create a copy of SignedInSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignedInSessionCopyWith<SignedInSession> get copyWith => _$SignedInSessionCopyWithImpl<SignedInSession>(this as SignedInSession, _$identity);

  /// Serializes this SignedInSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SignedInSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignedInSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.isCurrent, _this.isCurrent) || other.isCurrent == _this.isCurrent)&&(identical(other.ip, _this.ip) || other.ip == _this.ip)&&(identical(other.userAgent, _this.userAgent) || other.userAgent == _this.userAgent)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastSeenAt, _this.lastSeenAt) || other.lastSeenAt == _this.lastSeenAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SignedInSession;
  return Object.hash(runtimeType,_this.id,_this.isCurrent,_this.ip,_this.userAgent,_this.createdAt,_this.lastSeenAt);
}

@override
String toString() {
  final _this = this as SignedInSession;
  return 'SignedInSession(id: ${_this.id}, isCurrent: ${_this.isCurrent}, ip: ${_this.ip}, userAgent: ${_this.userAgent}, createdAt: ${_this.createdAt}, lastSeenAt: ${_this.lastSeenAt})';
}


}

/// @nodoc
abstract mixin class $SignedInSessionCopyWith<$Res>  {
  factory $SignedInSessionCopyWith(SignedInSession value, $Res Function(SignedInSession) _then) = _$SignedInSessionCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'is_current') bool isCurrent, String ip,@JsonKey(name: 'user_agent') String userAgent,@JsonKey(name: 'created_at') double? createdAt,@JsonKey(name: 'last_seen_at') double? lastSeenAt
});




}
/// @nodoc
class _$SignedInSessionCopyWithImpl<$Res>
    implements $SignedInSessionCopyWith<$Res> {
  _$SignedInSessionCopyWithImpl(this._self, this._then);

  final SignedInSession _self;
  final $Res Function(SignedInSession) _then;

/// Create a copy of SignedInSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isCurrent = null,Object? ip = null,Object? userAgent = null,Object? createdAt = freezed,Object? lastSeenAt = freezed,}) {
  return _then(SignedInSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,ip: null == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String,userAgent: null == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as double?,lastSeenAt: freezed == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SignedInSession].
extension SignedInSessionPatterns on SignedInSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignedInSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignedInSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignedInSession value)  $default,){
final _that = this;
switch (_that) {
case _SignedInSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignedInSession value)?  $default,){
final _that = this;
switch (_that) {
case _SignedInSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'is_current')  bool isCurrent,  String ip, @JsonKey(name: 'user_agent')  String userAgent, @JsonKey(name: 'created_at')  double? createdAt, @JsonKey(name: 'last_seen_at')  double? lastSeenAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignedInSession() when $default != null:
return $default(_that.id,_that.isCurrent,_that.ip,_that.userAgent,_that.createdAt,_that.lastSeenAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'is_current')  bool isCurrent,  String ip, @JsonKey(name: 'user_agent')  String userAgent, @JsonKey(name: 'created_at')  double? createdAt, @JsonKey(name: 'last_seen_at')  double? lastSeenAt)  $default,) {final _that = this;
switch (_that) {
case _SignedInSession():
return $default(_that.id,_that.isCurrent,_that.ip,_that.userAgent,_that.createdAt,_that.lastSeenAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'is_current')  bool isCurrent,  String ip, @JsonKey(name: 'user_agent')  String userAgent, @JsonKey(name: 'created_at')  double? createdAt, @JsonKey(name: 'last_seen_at')  double? lastSeenAt)?  $default,) {final _that = this;
switch (_that) {
case _SignedInSession() when $default != null:
return $default(_that.id,_that.isCurrent,_that.ip,_that.userAgent,_that.createdAt,_that.lastSeenAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignedInSession implements SignedInSession {
  const _SignedInSession({required this.id, @JsonKey(name: 'is_current') this.isCurrent = false, this.ip = '', @JsonKey(name: 'user_agent') this.userAgent = '', @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'last_seen_at') this.lastSeenAt});
  factory _SignedInSession.fromJson(Map<String, dynamic> json) => _$SignedInSessionFromJson(json);

@override final  int id;
@override@JsonKey(name: 'is_current') final  bool isCurrent;
@override@JsonKey() final  String ip;
@override@JsonKey(name: 'user_agent') final  String userAgent;
@override@JsonKey(name: 'created_at') final  double? createdAt;
@override@JsonKey(name: 'last_seen_at') final  double? lastSeenAt;

/// Create a copy of SignedInSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignedInSessionCopyWith<_SignedInSession> get copyWith => __$SignedInSessionCopyWithImpl<_SignedInSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignedInSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignedInSession&&(identical(other.id, id) || other.id == id)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent)&&(identical(other.ip, ip) || other.ip == ip)&&(identical(other.userAgent, userAgent) || other.userAgent == userAgent)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isCurrent,ip,userAgent,createdAt,lastSeenAt);
}

@override
String toString() {
    return 'SignedInSession(id: $id, isCurrent: $isCurrent, ip: $ip, userAgent: $userAgent, createdAt: $createdAt, lastSeenAt: $lastSeenAt)';
}


}

/// @nodoc
abstract mixin class _$SignedInSessionCopyWith<$Res> implements $SignedInSessionCopyWith<$Res> {
  factory _$SignedInSessionCopyWith(_SignedInSession value, $Res Function(_SignedInSession) _then) = __$SignedInSessionCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'is_current') bool isCurrent, String ip,@JsonKey(name: 'user_agent') String userAgent,@JsonKey(name: 'created_at') double? createdAt,@JsonKey(name: 'last_seen_at') double? lastSeenAt
});




}
/// @nodoc
class __$SignedInSessionCopyWithImpl<$Res>
    implements _$SignedInSessionCopyWith<$Res> {
  __$SignedInSessionCopyWithImpl(this._self, this._then);

  final _SignedInSession _self;
  final $Res Function(_SignedInSession) _then;

/// Create a copy of SignedInSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isCurrent = null,Object? ip = null,Object? userAgent = null,Object? createdAt = freezed,Object? lastSeenAt = freezed,}) {
  return _then(_SignedInSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,ip: null == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String,userAgent: null == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as double?,lastSeenAt: freezed == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$SecurityOverview {

 bool get hasUsablePassword; List<Authenticator> get authenticators; List<SignedInSession> get sessions;
/// Create a copy of SecurityOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityOverviewCopyWith<SecurityOverview> get copyWith => _$SecurityOverviewCopyWithImpl<SecurityOverview>(this as SecurityOverview, _$identity);

  /// Serializes this SecurityOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityOverview&&(identical(other.hasUsablePassword, _this.hasUsablePassword) || other.hasUsablePassword == _this.hasUsablePassword)&&const DeepCollectionEquality().equals(other.authenticators, _this.authenticators)&&const DeepCollectionEquality().equals(other.sessions, _this.sessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityOverview;
  return Object.hash(runtimeType,_this.hasUsablePassword,const DeepCollectionEquality().hash(_this.authenticators),const DeepCollectionEquality().hash(_this.sessions));
}

@override
String toString() {
  final _this = this as SecurityOverview;
  return 'SecurityOverview(hasUsablePassword: ${_this.hasUsablePassword}, authenticators: ${_this.authenticators}, sessions: ${_this.sessions})';
}


}

/// @nodoc
abstract mixin class $SecurityOverviewCopyWith<$Res>  {
  factory $SecurityOverviewCopyWith(SecurityOverview value, $Res Function(SecurityOverview) _then) = _$SecurityOverviewCopyWithImpl;
@useResult
$Res call({
 bool hasUsablePassword, List<Authenticator> authenticators, List<SignedInSession> sessions
});




}
/// @nodoc
class _$SecurityOverviewCopyWithImpl<$Res>
    implements $SecurityOverviewCopyWith<$Res> {
  _$SecurityOverviewCopyWithImpl(this._self, this._then);

  final SecurityOverview _self;
  final $Res Function(SecurityOverview) _then;

/// Create a copy of SecurityOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hasUsablePassword = null,Object? authenticators = null,Object? sessions = null,}) {
  return _then(SecurityOverview(
hasUsablePassword: null == hasUsablePassword ? _self.hasUsablePassword : hasUsablePassword // ignore: cast_nullable_to_non_nullable
as bool,authenticators: null == authenticators ? _self.authenticators : authenticators // ignore: cast_nullable_to_non_nullable
as List<Authenticator>,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<SignedInSession>,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityOverview].
extension SecurityOverviewPatterns on SecurityOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityOverview value)  $default,){
final _that = this;
switch (_that) {
case _SecurityOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityOverview value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool hasUsablePassword,  List<Authenticator> authenticators,  List<SignedInSession> sessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityOverview() when $default != null:
return $default(_that.hasUsablePassword,_that.authenticators,_that.sessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool hasUsablePassword,  List<Authenticator> authenticators,  List<SignedInSession> sessions)  $default,) {final _that = this;
switch (_that) {
case _SecurityOverview():
return $default(_that.hasUsablePassword,_that.authenticators,_that.sessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool hasUsablePassword,  List<Authenticator> authenticators,  List<SignedInSession> sessions)?  $default,) {final _that = this;
switch (_that) {
case _SecurityOverview() when $default != null:
return $default(_that.hasUsablePassword,_that.authenticators,_that.sessions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityOverview extends SecurityOverview {
  const _SecurityOverview({this.hasUsablePassword = true,  List<Authenticator> authenticators = const <Authenticator>[],  List<SignedInSession> sessions = const <SignedInSession>[]}): _authenticators = authenticators,_sessions = sessions,super._();
  factory _SecurityOverview.fromJson(Map<String, dynamic> json) => _$SecurityOverviewFromJson(json);

@override@JsonKey() final  bool hasUsablePassword;
 final  List<Authenticator> _authenticators;
@override@JsonKey() List<Authenticator> get authenticators {
  if (_authenticators is EqualUnmodifiableListView) return _authenticators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authenticators);
}

 final  List<SignedInSession> _sessions;
@override@JsonKey() List<SignedInSession> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}


/// Create a copy of SecurityOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityOverviewCopyWith<_SecurityOverview> get copyWith => __$SecurityOverviewCopyWithImpl<_SecurityOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityOverview&&(identical(other.hasUsablePassword, hasUsablePassword) || other.hasUsablePassword == hasUsablePassword)&&const DeepCollectionEquality().equals(other.authenticators, _authenticators)&&const DeepCollectionEquality().equals(other.sessions, _sessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hasUsablePassword,const DeepCollectionEquality().hash(_authenticators),const DeepCollectionEquality().hash(_sessions));
}

@override
String toString() {
    return 'SecurityOverview(hasUsablePassword: $hasUsablePassword, authenticators: $authenticators, sessions: $sessions)';
}


}

/// @nodoc
abstract mixin class _$SecurityOverviewCopyWith<$Res> implements $SecurityOverviewCopyWith<$Res> {
  factory _$SecurityOverviewCopyWith(_SecurityOverview value, $Res Function(_SecurityOverview) _then) = __$SecurityOverviewCopyWithImpl;
@override @useResult
$Res call({
 bool hasUsablePassword, List<Authenticator> authenticators, List<SignedInSession> sessions
});




}
/// @nodoc
class __$SecurityOverviewCopyWithImpl<$Res>
    implements _$SecurityOverviewCopyWith<$Res> {
  __$SecurityOverviewCopyWithImpl(this._self, this._then);

  final _SecurityOverview _self;
  final $Res Function(_SecurityOverview) _then;

/// Create a copy of SecurityOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hasUsablePassword = null,Object? authenticators = null,Object? sessions = null,}) {
  return _then(_SecurityOverview(
hasUsablePassword: null == hasUsablePassword ? _self.hasUsablePassword : hasUsablePassword // ignore: cast_nullable_to_non_nullable
as bool,authenticators: null == authenticators ? _self._authenticators : authenticators // ignore: cast_nullable_to_non_nullable
as List<Authenticator>,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<SignedInSession>,
  ));
}


}

// dart format on
