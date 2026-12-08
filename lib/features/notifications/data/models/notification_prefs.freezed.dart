// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_prefs.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationCategory {

 int get id; String get key; String get label; String get description;/// Transports the college sends this category on. Empty means the
/// backend default (`in_app` + `websocket`).
@JsonKey(name: 'default_transports') List<String> get defaultTransports;/// `false`: the college requires it; a user row cannot switch it off.
@JsonKey(name: 'allow_user_disable') bool get allowUserDisable;@JsonKey(name: 'is_active') bool get isActive;
/// Create a copy of NotificationCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationCategoryCopyWith<NotificationCategory> get copyWith => _$NotificationCategoryCopyWithImpl<NotificationCategory>(this as NotificationCategory, _$identity);

  /// Serializes this NotificationCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationCategory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.defaultTransports, _this.defaultTransports)&&(identical(other.allowUserDisable, _this.allowUserDisable) || other.allowUserDisable == _this.allowUserDisable)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationCategory;
  return Object.hash(runtimeType,_this.id,_this.key,_this.label,_this.description,const DeepCollectionEquality().hash(_this.defaultTransports),_this.allowUserDisable,_this.isActive);
}

@override
String toString() {
  final _this = this as NotificationCategory;
  return 'NotificationCategory(id: ${_this.id}, key: ${_this.key}, label: ${_this.label}, description: ${_this.description}, defaultTransports: ${_this.defaultTransports}, allowUserDisable: ${_this.allowUserDisable}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $NotificationCategoryCopyWith<$Res>  {
  factory $NotificationCategoryCopyWith(NotificationCategory value, $Res Function(NotificationCategory) _then) = _$NotificationCategoryCopyWithImpl;
@useResult
$Res call({
 int id, String key, String label, String description,@JsonKey(name: 'default_transports') List<String> defaultTransports,@JsonKey(name: 'allow_user_disable') bool allowUserDisable,@JsonKey(name: 'is_active') bool isActive
});




}
/// @nodoc
class _$NotificationCategoryCopyWithImpl<$Res>
    implements $NotificationCategoryCopyWith<$Res> {
  _$NotificationCategoryCopyWithImpl(this._self, this._then);

  final NotificationCategory _self;
  final $Res Function(NotificationCategory) _then;

/// Create a copy of NotificationCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? key = null,Object? label = null,Object? description = null,Object? defaultTransports = null,Object? allowUserDisable = null,Object? isActive = null,}) {
  return _then(NotificationCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,defaultTransports: null == defaultTransports ? _self.defaultTransports : defaultTransports // ignore: cast_nullable_to_non_nullable
as List<String>,allowUserDisable: null == allowUserDisable ? _self.allowUserDisable : allowUserDisable // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationCategory].
extension NotificationCategoryPatterns on NotificationCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationCategory value)  $default,){
final _that = this;
switch (_that) {
case _NotificationCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationCategory value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String key,  String label,  String description, @JsonKey(name: 'default_transports')  List<String> defaultTransports, @JsonKey(name: 'allow_user_disable')  bool allowUserDisable, @JsonKey(name: 'is_active')  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationCategory() when $default != null:
return $default(_that.id,_that.key,_that.label,_that.description,_that.defaultTransports,_that.allowUserDisable,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String key,  String label,  String description, @JsonKey(name: 'default_transports')  List<String> defaultTransports, @JsonKey(name: 'allow_user_disable')  bool allowUserDisable, @JsonKey(name: 'is_active')  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _NotificationCategory():
return $default(_that.id,_that.key,_that.label,_that.description,_that.defaultTransports,_that.allowUserDisable,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String key,  String label,  String description, @JsonKey(name: 'default_transports')  List<String> defaultTransports, @JsonKey(name: 'allow_user_disable')  bool allowUserDisable, @JsonKey(name: 'is_active')  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _NotificationCategory() when $default != null:
return $default(_that.id,_that.key,_that.label,_that.description,_that.defaultTransports,_that.allowUserDisable,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationCategory implements NotificationCategory {
  const _NotificationCategory({required this.id, required this.key, required this.label, this.description = '', @JsonKey(name: 'default_transports')  List<String> defaultTransports = const <String>[], @JsonKey(name: 'allow_user_disable') this.allowUserDisable = true, @JsonKey(name: 'is_active') this.isActive = true}): _defaultTransports = defaultTransports;
  factory _NotificationCategory.fromJson(Map<String, dynamic> json) => _$NotificationCategoryFromJson(json);

@override final  int id;
@override final  String key;
@override final  String label;
@override@JsonKey() final  String description;
/// Transports the college sends this category on. Empty means the
/// backend default (`in_app` + `websocket`).
 final  List<String> _defaultTransports;
/// Transports the college sends this category on. Empty means the
/// backend default (`in_app` + `websocket`).
@override@JsonKey(name: 'default_transports') List<String> get defaultTransports {
  if (_defaultTransports is EqualUnmodifiableListView) return _defaultTransports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_defaultTransports);
}

/// `false`: the college requires it; a user row cannot switch it off.
@override@JsonKey(name: 'allow_user_disable') final  bool allowUserDisable;
@override@JsonKey(name: 'is_active') final  bool isActive;

/// Create a copy of NotificationCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationCategoryCopyWith<_NotificationCategory> get copyWith => __$NotificationCategoryCopyWithImpl<_NotificationCategory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationCategoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.defaultTransports, _defaultTransports)&&(identical(other.allowUserDisable, allowUserDisable) || other.allowUserDisable == allowUserDisable)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,key,label,description,const DeepCollectionEquality().hash(_defaultTransports),allowUserDisable,isActive);
}

@override
String toString() {
    return 'NotificationCategory(id: $id, key: $key, label: $label, description: $description, defaultTransports: $defaultTransports, allowUserDisable: $allowUserDisable, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$NotificationCategoryCopyWith<$Res> implements $NotificationCategoryCopyWith<$Res> {
  factory _$NotificationCategoryCopyWith(_NotificationCategory value, $Res Function(_NotificationCategory) _then) = __$NotificationCategoryCopyWithImpl;
@override @useResult
$Res call({
 int id, String key, String label, String description,@JsonKey(name: 'default_transports') List<String> defaultTransports,@JsonKey(name: 'allow_user_disable') bool allowUserDisable,@JsonKey(name: 'is_active') bool isActive
});




}
/// @nodoc
class __$NotificationCategoryCopyWithImpl<$Res>
    implements _$NotificationCategoryCopyWith<$Res> {
  __$NotificationCategoryCopyWithImpl(this._self, this._then);

  final _NotificationCategory _self;
  final $Res Function(_NotificationCategory) _then;

/// Create a copy of NotificationCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? key = null,Object? label = null,Object? description = null,Object? defaultTransports = null,Object? allowUserDisable = null,Object? isActive = null,}) {
  return _then(_NotificationCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,defaultTransports: null == defaultTransports ? _self._defaultTransports : defaultTransports // ignore: cast_nullable_to_non_nullable
as List<String>,allowUserDisable: null == allowUserDisable ? _self.allowUserDisable : allowUserDisable // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PreferenceRow {

 String get transport; bool get enabled;@JsonKey(name: 'category_key') String? get categoryKey;
/// Create a copy of PreferenceRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreferenceRowCopyWith<PreferenceRow> get copyWith => _$PreferenceRowCopyWithImpl<PreferenceRow>(this as PreferenceRow, _$identity);

  /// Serializes this PreferenceRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PreferenceRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreferenceRow&&(identical(other.transport, _this.transport) || other.transport == _this.transport)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.categoryKey, _this.categoryKey) || other.categoryKey == _this.categoryKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PreferenceRow;
  return Object.hash(runtimeType,_this.transport,_this.enabled,_this.categoryKey);
}

@override
String toString() {
  final _this = this as PreferenceRow;
  return 'PreferenceRow(transport: ${_this.transport}, enabled: ${_this.enabled}, categoryKey: ${_this.categoryKey})';
}


}

/// @nodoc
abstract mixin class $PreferenceRowCopyWith<$Res>  {
  factory $PreferenceRowCopyWith(PreferenceRow value, $Res Function(PreferenceRow) _then) = _$PreferenceRowCopyWithImpl;
@useResult
$Res call({
 String transport, bool enabled,@JsonKey(name: 'category_key') String? categoryKey
});




}
/// @nodoc
class _$PreferenceRowCopyWithImpl<$Res>
    implements $PreferenceRowCopyWith<$Res> {
  _$PreferenceRowCopyWithImpl(this._self, this._then);

  final PreferenceRow _self;
  final $Res Function(PreferenceRow) _then;

/// Create a copy of PreferenceRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transport = null,Object? enabled = null,Object? categoryKey = freezed,}) {
  return _then(PreferenceRow(
transport: null == transport ? _self.transport : transport // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,categoryKey: freezed == categoryKey ? _self.categoryKey : categoryKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PreferenceRow].
extension PreferenceRowPatterns on PreferenceRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreferenceRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreferenceRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreferenceRow value)  $default,){
final _that = this;
switch (_that) {
case _PreferenceRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreferenceRow value)?  $default,){
final _that = this;
switch (_that) {
case _PreferenceRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String transport,  bool enabled, @JsonKey(name: 'category_key')  String? categoryKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreferenceRow() when $default != null:
return $default(_that.transport,_that.enabled,_that.categoryKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String transport,  bool enabled, @JsonKey(name: 'category_key')  String? categoryKey)  $default,) {final _that = this;
switch (_that) {
case _PreferenceRow():
return $default(_that.transport,_that.enabled,_that.categoryKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String transport,  bool enabled, @JsonKey(name: 'category_key')  String? categoryKey)?  $default,) {final _that = this;
switch (_that) {
case _PreferenceRow() when $default != null:
return $default(_that.transport,_that.enabled,_that.categoryKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PreferenceRow implements PreferenceRow {
  const _PreferenceRow({required this.transport, required this.enabled, @JsonKey(name: 'category_key') this.categoryKey});
  factory _PreferenceRow.fromJson(Map<String, dynamic> json) => _$PreferenceRowFromJson(json);

@override final  String transport;
@override final  bool enabled;
@override@JsonKey(name: 'category_key') final  String? categoryKey;

/// Create a copy of PreferenceRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreferenceRowCopyWith<_PreferenceRow> get copyWith => __$PreferenceRowCopyWithImpl<_PreferenceRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PreferenceRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreferenceRow&&(identical(other.transport, transport) || other.transport == transport)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.categoryKey, categoryKey) || other.categoryKey == categoryKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,transport,enabled,categoryKey);
}

@override
String toString() {
    return 'PreferenceRow(transport: $transport, enabled: $enabled, categoryKey: $categoryKey)';
}


}

/// @nodoc
abstract mixin class _$PreferenceRowCopyWith<$Res> implements $PreferenceRowCopyWith<$Res> {
  factory _$PreferenceRowCopyWith(_PreferenceRow value, $Res Function(_PreferenceRow) _then) = __$PreferenceRowCopyWithImpl;
@override @useResult
$Res call({
 String transport, bool enabled,@JsonKey(name: 'category_key') String? categoryKey
});




}
/// @nodoc
class __$PreferenceRowCopyWithImpl<$Res>
    implements _$PreferenceRowCopyWith<$Res> {
  __$PreferenceRowCopyWithImpl(this._self, this._then);

  final _PreferenceRow _self;
  final $Res Function(_PreferenceRow) _then;

/// Create a copy of PreferenceRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transport = null,Object? enabled = null,Object? categoryKey = freezed,}) {
  return _then(_PreferenceRow(
transport: null == transport ? _self.transport : transport // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,categoryKey: freezed == categoryKey ? _self.categoryKey : categoryKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NotificationSettings {

@JsonKey(name: 'quiet_hours_enabled') bool get quietHoursEnabled;@JsonKey(name: 'quiet_hours_start') String? get quietHoursStart;@JsonKey(name: 'quiet_hours_end') String? get quietHoursEnd;/// `off`, `daily` or `weekly`.
@JsonKey(name: 'digest_mode') String get digestMode;
/// Create a copy of NotificationSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationSettingsCopyWith<NotificationSettings> get copyWith => _$NotificationSettingsCopyWithImpl<NotificationSettings>(this as NotificationSettings, _$identity);

  /// Serializes this NotificationSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationSettings&&(identical(other.quietHoursEnabled, _this.quietHoursEnabled) || other.quietHoursEnabled == _this.quietHoursEnabled)&&(identical(other.quietHoursStart, _this.quietHoursStart) || other.quietHoursStart == _this.quietHoursStart)&&(identical(other.quietHoursEnd, _this.quietHoursEnd) || other.quietHoursEnd == _this.quietHoursEnd)&&(identical(other.digestMode, _this.digestMode) || other.digestMode == _this.digestMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationSettings;
  return Object.hash(runtimeType,_this.quietHoursEnabled,_this.quietHoursStart,_this.quietHoursEnd,_this.digestMode);
}

@override
String toString() {
  final _this = this as NotificationSettings;
  return 'NotificationSettings(quietHoursEnabled: ${_this.quietHoursEnabled}, quietHoursStart: ${_this.quietHoursStart}, quietHoursEnd: ${_this.quietHoursEnd}, digestMode: ${_this.digestMode})';
}


}

/// @nodoc
abstract mixin class $NotificationSettingsCopyWith<$Res>  {
  factory $NotificationSettingsCopyWith(NotificationSettings value, $Res Function(NotificationSettings) _then) = _$NotificationSettingsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'quiet_hours_enabled') bool quietHoursEnabled,@JsonKey(name: 'quiet_hours_start') String? quietHoursStart,@JsonKey(name: 'quiet_hours_end') String? quietHoursEnd,@JsonKey(name: 'digest_mode') String digestMode
});




}
/// @nodoc
class _$NotificationSettingsCopyWithImpl<$Res>
    implements $NotificationSettingsCopyWith<$Res> {
  _$NotificationSettingsCopyWithImpl(this._self, this._then);

  final NotificationSettings _self;
  final $Res Function(NotificationSettings) _then;

/// Create a copy of NotificationSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quietHoursEnabled = null,Object? quietHoursStart = freezed,Object? quietHoursEnd = freezed,Object? digestMode = null,}) {
  return _then(NotificationSettings(
quietHoursEnabled: null == quietHoursEnabled ? _self.quietHoursEnabled : quietHoursEnabled // ignore: cast_nullable_to_non_nullable
as bool,quietHoursStart: freezed == quietHoursStart ? _self.quietHoursStart : quietHoursStart // ignore: cast_nullable_to_non_nullable
as String?,quietHoursEnd: freezed == quietHoursEnd ? _self.quietHoursEnd : quietHoursEnd // ignore: cast_nullable_to_non_nullable
as String?,digestMode: null == digestMode ? _self.digestMode : digestMode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationSettings].
extension NotificationSettingsPatterns on NotificationSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationSettings value)  $default,){
final _that = this;
switch (_that) {
case _NotificationSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationSettings value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'quiet_hours_enabled')  bool quietHoursEnabled, @JsonKey(name: 'quiet_hours_start')  String? quietHoursStart, @JsonKey(name: 'quiet_hours_end')  String? quietHoursEnd, @JsonKey(name: 'digest_mode')  String digestMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationSettings() when $default != null:
return $default(_that.quietHoursEnabled,_that.quietHoursStart,_that.quietHoursEnd,_that.digestMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'quiet_hours_enabled')  bool quietHoursEnabled, @JsonKey(name: 'quiet_hours_start')  String? quietHoursStart, @JsonKey(name: 'quiet_hours_end')  String? quietHoursEnd, @JsonKey(name: 'digest_mode')  String digestMode)  $default,) {final _that = this;
switch (_that) {
case _NotificationSettings():
return $default(_that.quietHoursEnabled,_that.quietHoursStart,_that.quietHoursEnd,_that.digestMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'quiet_hours_enabled')  bool quietHoursEnabled, @JsonKey(name: 'quiet_hours_start')  String? quietHoursStart, @JsonKey(name: 'quiet_hours_end')  String? quietHoursEnd, @JsonKey(name: 'digest_mode')  String digestMode)?  $default,) {final _that = this;
switch (_that) {
case _NotificationSettings() when $default != null:
return $default(_that.quietHoursEnabled,_that.quietHoursStart,_that.quietHoursEnd,_that.digestMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationSettings implements NotificationSettings {
  const _NotificationSettings({@JsonKey(name: 'quiet_hours_enabled') this.quietHoursEnabled = false, @JsonKey(name: 'quiet_hours_start') this.quietHoursStart, @JsonKey(name: 'quiet_hours_end') this.quietHoursEnd, @JsonKey(name: 'digest_mode') this.digestMode = 'off'});
  factory _NotificationSettings.fromJson(Map<String, dynamic> json) => _$NotificationSettingsFromJson(json);

@override@JsonKey(name: 'quiet_hours_enabled') final  bool quietHoursEnabled;
@override@JsonKey(name: 'quiet_hours_start') final  String? quietHoursStart;
@override@JsonKey(name: 'quiet_hours_end') final  String? quietHoursEnd;
/// `off`, `daily` or `weekly`.
@override@JsonKey(name: 'digest_mode') final  String digestMode;

/// Create a copy of NotificationSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationSettingsCopyWith<_NotificationSettings> get copyWith => __$NotificationSettingsCopyWithImpl<_NotificationSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationSettings&&(identical(other.quietHoursEnabled, quietHoursEnabled) || other.quietHoursEnabled == quietHoursEnabled)&&(identical(other.quietHoursStart, quietHoursStart) || other.quietHoursStart == quietHoursStart)&&(identical(other.quietHoursEnd, quietHoursEnd) || other.quietHoursEnd == quietHoursEnd)&&(identical(other.digestMode, digestMode) || other.digestMode == digestMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quietHoursEnabled,quietHoursStart,quietHoursEnd,digestMode);
}

@override
String toString() {
    return 'NotificationSettings(quietHoursEnabled: $quietHoursEnabled, quietHoursStart: $quietHoursStart, quietHoursEnd: $quietHoursEnd, digestMode: $digestMode)';
}


}

/// @nodoc
abstract mixin class _$NotificationSettingsCopyWith<$Res> implements $NotificationSettingsCopyWith<$Res> {
  factory _$NotificationSettingsCopyWith(_NotificationSettings value, $Res Function(_NotificationSettings) _then) = __$NotificationSettingsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'quiet_hours_enabled') bool quietHoursEnabled,@JsonKey(name: 'quiet_hours_start') String? quietHoursStart,@JsonKey(name: 'quiet_hours_end') String? quietHoursEnd,@JsonKey(name: 'digest_mode') String digestMode
});




}
/// @nodoc
class __$NotificationSettingsCopyWithImpl<$Res>
    implements _$NotificationSettingsCopyWith<$Res> {
  __$NotificationSettingsCopyWithImpl(this._self, this._then);

  final _NotificationSettings _self;
  final $Res Function(_NotificationSettings) _then;

/// Create a copy of NotificationSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quietHoursEnabled = null,Object? quietHoursStart = freezed,Object? quietHoursEnd = freezed,Object? digestMode = null,}) {
  return _then(_NotificationSettings(
quietHoursEnabled: null == quietHoursEnabled ? _self.quietHoursEnabled : quietHoursEnabled // ignore: cast_nullable_to_non_nullable
as bool,quietHoursStart: freezed == quietHoursStart ? _self.quietHoursStart : quietHoursStart // ignore: cast_nullable_to_non_nullable
as String?,quietHoursEnd: freezed == quietHoursEnd ? _self.quietHoursEnd : quietHoursEnd // ignore: cast_nullable_to_non_nullable
as String?,digestMode: null == digestMode ? _self.digestMode : digestMode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$NotificationPrefs {

 List<NotificationCategory> get categories; List<PreferenceRow> get preferences; NotificationSettings get settings;
/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPrefsCopyWith<NotificationPrefs> get copyWith => _$NotificationPrefsCopyWithImpl<NotificationPrefs>(this as NotificationPrefs, _$identity);

  /// Serializes this NotificationPrefs to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationPrefs;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefs&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&const DeepCollectionEquality().equals(other.preferences, _this.preferences)&&(identical(other.settings, _this.settings) || other.settings == _this.settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationPrefs;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.categories),const DeepCollectionEquality().hash(_this.preferences),_this.settings);
}

@override
String toString() {
  final _this = this as NotificationPrefs;
  return 'NotificationPrefs(categories: ${_this.categories}, preferences: ${_this.preferences}, settings: ${_this.settings})';
}


}

/// @nodoc
abstract mixin class $NotificationPrefsCopyWith<$Res>  {
  factory $NotificationPrefsCopyWith(NotificationPrefs value, $Res Function(NotificationPrefs) _then) = _$NotificationPrefsCopyWithImpl;
@useResult
$Res call({
 List<NotificationCategory> categories, List<PreferenceRow> preferences, NotificationSettings settings
});


$NotificationSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$NotificationPrefsCopyWithImpl<$Res>
    implements $NotificationPrefsCopyWith<$Res> {
  _$NotificationPrefsCopyWithImpl(this._self, this._then);

  final NotificationPrefs _self;
  final $Res Function(NotificationPrefs) _then;

/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categories = null,Object? preferences = null,Object? settings = null,}) {
  return _then(NotificationPrefs(
categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<NotificationCategory>,preferences: null == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as List<PreferenceRow>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as NotificationSettings,
  ));
}
/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationSettingsCopyWith<$Res> get settings {
  
  return $NotificationSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationPrefs].
extension NotificationPrefsPatterns on NotificationPrefs {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationPrefs value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationPrefs() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationPrefs value)  $default,){
final _that = this;
switch (_that) {
case _NotificationPrefs():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationPrefs value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationPrefs() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NotificationCategory> categories,  List<PreferenceRow> preferences,  NotificationSettings settings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationPrefs() when $default != null:
return $default(_that.categories,_that.preferences,_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NotificationCategory> categories,  List<PreferenceRow> preferences,  NotificationSettings settings)  $default,) {final _that = this;
switch (_that) {
case _NotificationPrefs():
return $default(_that.categories,_that.preferences,_that.settings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NotificationCategory> categories,  List<PreferenceRow> preferences,  NotificationSettings settings)?  $default,) {final _that = this;
switch (_that) {
case _NotificationPrefs() when $default != null:
return $default(_that.categories,_that.preferences,_that.settings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationPrefs implements NotificationPrefs {
  const _NotificationPrefs({ List<NotificationCategory> categories = const <NotificationCategory>[],  List<PreferenceRow> preferences = const <PreferenceRow>[], this.settings = const NotificationSettings()}): _categories = categories,_preferences = preferences;
  factory _NotificationPrefs.fromJson(Map<String, dynamic> json) => _$NotificationPrefsFromJson(json);

 final  List<NotificationCategory> _categories;
@override@JsonKey() List<NotificationCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<PreferenceRow> _preferences;
@override@JsonKey() List<PreferenceRow> get preferences {
  if (_preferences is EqualUnmodifiableListView) return _preferences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preferences);
}

@override@JsonKey() final  NotificationSettings settings;

/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationPrefsCopyWith<_NotificationPrefs> get copyWith => __$NotificationPrefsCopyWithImpl<_NotificationPrefs>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationPrefsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationPrefs&&const DeepCollectionEquality().equals(other.categories, _categories)&&const DeepCollectionEquality().equals(other.preferences, _preferences)&&(identical(other.settings, settings) || other.settings == settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_preferences),settings);
}

@override
String toString() {
    return 'NotificationPrefs(categories: $categories, preferences: $preferences, settings: $settings)';
}


}

/// @nodoc
abstract mixin class _$NotificationPrefsCopyWith<$Res> implements $NotificationPrefsCopyWith<$Res> {
  factory _$NotificationPrefsCopyWith(_NotificationPrefs value, $Res Function(_NotificationPrefs) _then) = __$NotificationPrefsCopyWithImpl;
@override @useResult
$Res call({
 List<NotificationCategory> categories, List<PreferenceRow> preferences, NotificationSettings settings
});


@override $NotificationSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$NotificationPrefsCopyWithImpl<$Res>
    implements _$NotificationPrefsCopyWith<$Res> {
  __$NotificationPrefsCopyWithImpl(this._self, this._then);

  final _NotificationPrefs _self;
  final $Res Function(_NotificationPrefs) _then;

/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categories = null,Object? preferences = null,Object? settings = null,}) {
  return _then(_NotificationPrefs(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<NotificationCategory>,preferences: null == preferences ? _self._preferences : preferences // ignore: cast_nullable_to_non_nullable
as List<PreferenceRow>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as NotificationSettings,
  ));
}

/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationSettingsCopyWith<$Res> get settings {
  
  return $NotificationSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
