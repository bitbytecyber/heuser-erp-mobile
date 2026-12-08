// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audience_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudiencePreview {

 int get count;@JsonKey(name: 'sample_users') List<PreviewPerson> get sampleUsers;
/// Create a copy of AudiencePreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudiencePreviewCopyWith<AudiencePreview> get copyWith => _$AudiencePreviewCopyWithImpl<AudiencePreview>(this as AudiencePreview, _$identity);

  /// Serializes this AudiencePreview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudiencePreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudiencePreview&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.sampleUsers, _this.sampleUsers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudiencePreview;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.sampleUsers));
}

@override
String toString() {
  final _this = this as AudiencePreview;
  return 'AudiencePreview(count: ${_this.count}, sampleUsers: ${_this.sampleUsers})';
}


}

/// @nodoc
abstract mixin class $AudiencePreviewCopyWith<$Res>  {
  factory $AudiencePreviewCopyWith(AudiencePreview value, $Res Function(AudiencePreview) _then) = _$AudiencePreviewCopyWithImpl;
@useResult
$Res call({
 int count,@JsonKey(name: 'sample_users') List<PreviewPerson> sampleUsers
});




}
/// @nodoc
class _$AudiencePreviewCopyWithImpl<$Res>
    implements $AudiencePreviewCopyWith<$Res> {
  _$AudiencePreviewCopyWithImpl(this._self, this._then);

  final AudiencePreview _self;
  final $Res Function(AudiencePreview) _then;

/// Create a copy of AudiencePreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? sampleUsers = null,}) {
  return _then(AudiencePreview(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,sampleUsers: null == sampleUsers ? _self.sampleUsers : sampleUsers // ignore: cast_nullable_to_non_nullable
as List<PreviewPerson>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudiencePreview].
extension AudiencePreviewPatterns on AudiencePreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudiencePreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudiencePreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudiencePreview value)  $default,){
final _that = this;
switch (_that) {
case _AudiencePreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudiencePreview value)?  $default,){
final _that = this;
switch (_that) {
case _AudiencePreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count, @JsonKey(name: 'sample_users')  List<PreviewPerson> sampleUsers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudiencePreview() when $default != null:
return $default(_that.count,_that.sampleUsers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count, @JsonKey(name: 'sample_users')  List<PreviewPerson> sampleUsers)  $default,) {final _that = this;
switch (_that) {
case _AudiencePreview():
return $default(_that.count,_that.sampleUsers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count, @JsonKey(name: 'sample_users')  List<PreviewPerson> sampleUsers)?  $default,) {final _that = this;
switch (_that) {
case _AudiencePreview() when $default != null:
return $default(_that.count,_that.sampleUsers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudiencePreview implements AudiencePreview {
  const _AudiencePreview({this.count = 0, @JsonKey(name: 'sample_users')  List<PreviewPerson> sampleUsers = const <PreviewPerson>[]}): _sampleUsers = sampleUsers;
  factory _AudiencePreview.fromJson(Map<String, dynamic> json) => _$AudiencePreviewFromJson(json);

@override@JsonKey() final  int count;
 final  List<PreviewPerson> _sampleUsers;
@override@JsonKey(name: 'sample_users') List<PreviewPerson> get sampleUsers {
  if (_sampleUsers is EqualUnmodifiableListView) return _sampleUsers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sampleUsers);
}


/// Create a copy of AudiencePreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudiencePreviewCopyWith<_AudiencePreview> get copyWith => __$AudiencePreviewCopyWithImpl<_AudiencePreview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudiencePreviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudiencePreview&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.sampleUsers, _sampleUsers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_sampleUsers));
}

@override
String toString() {
    return 'AudiencePreview(count: $count, sampleUsers: $sampleUsers)';
}


}

/// @nodoc
abstract mixin class _$AudiencePreviewCopyWith<$Res> implements $AudiencePreviewCopyWith<$Res> {
  factory _$AudiencePreviewCopyWith(_AudiencePreview value, $Res Function(_AudiencePreview) _then) = __$AudiencePreviewCopyWithImpl;
@override @useResult
$Res call({
 int count,@JsonKey(name: 'sample_users') List<PreviewPerson> sampleUsers
});




}
/// @nodoc
class __$AudiencePreviewCopyWithImpl<$Res>
    implements _$AudiencePreviewCopyWith<$Res> {
  __$AudiencePreviewCopyWithImpl(this._self, this._then);

  final _AudiencePreview _self;
  final $Res Function(_AudiencePreview) _then;

/// Create a copy of AudiencePreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? sampleUsers = null,}) {
  return _then(_AudiencePreview(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,sampleUsers: null == sampleUsers ? _self._sampleUsers : sampleUsers // ignore: cast_nullable_to_non_nullable
as List<PreviewPerson>,
  ));
}


}


/// @nodoc
mixin _$PreviewPerson {

 int get id;@JsonKey(name: 'display_name') String get displayName; String get role;
/// Create a copy of PreviewPerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreviewPersonCopyWith<PreviewPerson> get copyWith => _$PreviewPersonCopyWithImpl<PreviewPerson>(this as PreviewPerson, _$identity);

  /// Serializes this PreviewPerson to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PreviewPerson;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreviewPerson&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.role, _this.role) || other.role == _this.role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PreviewPerson;
  return Object.hash(runtimeType,_this.id,_this.displayName,_this.role);
}

@override
String toString() {
  final _this = this as PreviewPerson;
  return 'PreviewPerson(id: ${_this.id}, displayName: ${_this.displayName}, role: ${_this.role})';
}


}

/// @nodoc
abstract mixin class $PreviewPersonCopyWith<$Res>  {
  factory $PreviewPersonCopyWith(PreviewPerson value, $Res Function(PreviewPerson) _then) = _$PreviewPersonCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'display_name') String displayName, String role
});




}
/// @nodoc
class _$PreviewPersonCopyWithImpl<$Res>
    implements $PreviewPersonCopyWith<$Res> {
  _$PreviewPersonCopyWithImpl(this._self, this._then);

  final PreviewPerson _self;
  final $Res Function(PreviewPerson) _then;

/// Create a copy of PreviewPerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayName = null,Object? role = null,}) {
  return _then(PreviewPerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PreviewPerson].
extension PreviewPersonPatterns on PreviewPerson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreviewPerson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreviewPerson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreviewPerson value)  $default,){
final _that = this;
switch (_that) {
case _PreviewPerson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreviewPerson value)?  $default,){
final _that = this;
switch (_that) {
case _PreviewPerson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'display_name')  String displayName,  String role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreviewPerson() when $default != null:
return $default(_that.id,_that.displayName,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'display_name')  String displayName,  String role)  $default,) {final _that = this;
switch (_that) {
case _PreviewPerson():
return $default(_that.id,_that.displayName,_that.role);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'display_name')  String displayName,  String role)?  $default,) {final _that = this;
switch (_that) {
case _PreviewPerson() when $default != null:
return $default(_that.id,_that.displayName,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PreviewPerson implements PreviewPerson {
  const _PreviewPerson({required this.id, @JsonKey(name: 'display_name') this.displayName = '', this.role = ''});
  factory _PreviewPerson.fromJson(Map<String, dynamic> json) => _$PreviewPersonFromJson(json);

@override final  int id;
@override@JsonKey(name: 'display_name') final  String displayName;
@override@JsonKey() final  String role;

/// Create a copy of PreviewPerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreviewPersonCopyWith<_PreviewPerson> get copyWith => __$PreviewPersonCopyWithImpl<_PreviewPerson>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PreviewPersonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviewPerson&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,displayName,role);
}

@override
String toString() {
    return 'PreviewPerson(id: $id, displayName: $displayName, role: $role)';
}


}

/// @nodoc
abstract mixin class _$PreviewPersonCopyWith<$Res> implements $PreviewPersonCopyWith<$Res> {
  factory _$PreviewPersonCopyWith(_PreviewPerson value, $Res Function(_PreviewPerson) _then) = __$PreviewPersonCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'display_name') String displayName, String role
});




}
/// @nodoc
class __$PreviewPersonCopyWithImpl<$Res>
    implements _$PreviewPersonCopyWith<$Res> {
  __$PreviewPersonCopyWithImpl(this._self, this._then);

  final _PreviewPerson _self;
  final $Res Function(_PreviewPerson) _then;

/// Create a copy of PreviewPerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayName = null,Object? role = null,}) {
  return _then(_PreviewPerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RoleOption {

 String get slug; String get name;
/// Create a copy of RoleOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoleOptionCopyWith<RoleOption> get copyWith => _$RoleOptionCopyWithImpl<RoleOption>(this as RoleOption, _$identity);

  /// Serializes this RoleOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoleOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoleOption&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoleOption;
  return Object.hash(runtimeType,_this.slug,_this.name);
}

@override
String toString() {
  final _this = this as RoleOption;
  return 'RoleOption(slug: ${_this.slug}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $RoleOptionCopyWith<$Res>  {
  factory $RoleOptionCopyWith(RoleOption value, $Res Function(RoleOption) _then) = _$RoleOptionCopyWithImpl;
@useResult
$Res call({
 String slug, String name
});




}
/// @nodoc
class _$RoleOptionCopyWithImpl<$Res>
    implements $RoleOptionCopyWith<$Res> {
  _$RoleOptionCopyWithImpl(this._self, this._then);

  final RoleOption _self;
  final $Res Function(RoleOption) _then;

/// Create a copy of RoleOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? name = null,}) {
  return _then(RoleOption(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RoleOption].
extension RoleOptionPatterns on RoleOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoleOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoleOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoleOption value)  $default,){
final _that = this;
switch (_that) {
case _RoleOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoleOption value)?  $default,){
final _that = this;
switch (_that) {
case _RoleOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoleOption() when $default != null:
return $default(_that.slug,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String name)  $default,) {final _that = this;
switch (_that) {
case _RoleOption():
return $default(_that.slug,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String name)?  $default,) {final _that = this;
switch (_that) {
case _RoleOption() when $default != null:
return $default(_that.slug,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoleOption implements RoleOption {
  const _RoleOption({required this.slug, this.name = ''});
  factory _RoleOption.fromJson(Map<String, dynamic> json) => _$RoleOptionFromJson(json);

@override final  String slug;
@override@JsonKey() final  String name;

/// Create a copy of RoleOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoleOptionCopyWith<_RoleOption> get copyWith => __$RoleOptionCopyWithImpl<_RoleOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoleOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoleOption&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slug,name);
}

@override
String toString() {
    return 'RoleOption(slug: $slug, name: $name)';
}


}

/// @nodoc
abstract mixin class _$RoleOptionCopyWith<$Res> implements $RoleOptionCopyWith<$Res> {
  factory _$RoleOptionCopyWith(_RoleOption value, $Res Function(_RoleOption) _then) = __$RoleOptionCopyWithImpl;
@override @useResult
$Res call({
 String slug, String name
});




}
/// @nodoc
class __$RoleOptionCopyWithImpl<$Res>
    implements _$RoleOptionCopyWith<$Res> {
  __$RoleOptionCopyWithImpl(this._self, this._then);

  final _RoleOption _self;
  final $Res Function(_RoleOption) _then;

/// Create a copy of RoleOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? name = null,}) {
  return _then(_RoleOption(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PersonOption {

 int get id; String get fullname; String get email;
/// Create a copy of PersonOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonOptionCopyWith<PersonOption> get copyWith => _$PersonOptionCopyWithImpl<PersonOption>(this as PersonOption, _$identity);

  /// Serializes this PersonOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PersonOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullname, _this.fullname) || other.fullname == _this.fullname)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PersonOption;
  return Object.hash(runtimeType,_this.id,_this.fullname,_this.email);
}

@override
String toString() {
  final _this = this as PersonOption;
  return 'PersonOption(id: ${_this.id}, fullname: ${_this.fullname}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $PersonOptionCopyWith<$Res>  {
  factory $PersonOptionCopyWith(PersonOption value, $Res Function(PersonOption) _then) = _$PersonOptionCopyWithImpl;
@useResult
$Res call({
 int id, String fullname, String email
});




}
/// @nodoc
class _$PersonOptionCopyWithImpl<$Res>
    implements $PersonOptionCopyWith<$Res> {
  _$PersonOptionCopyWithImpl(this._self, this._then);

  final PersonOption _self;
  final $Res Function(PersonOption) _then;

/// Create a copy of PersonOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullname = null,Object? email = null,}) {
  return _then(PersonOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullname: null == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonOption].
extension PersonOptionPatterns on PersonOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonOption value)  $default,){
final _that = this;
switch (_that) {
case _PersonOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonOption value)?  $default,){
final _that = this;
switch (_that) {
case _PersonOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String fullname,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonOption() when $default != null:
return $default(_that.id,_that.fullname,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String fullname,  String email)  $default,) {final _that = this;
switch (_that) {
case _PersonOption():
return $default(_that.id,_that.fullname,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String fullname,  String email)?  $default,) {final _that = this;
switch (_that) {
case _PersonOption() when $default != null:
return $default(_that.id,_that.fullname,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PersonOption implements PersonOption {
  const _PersonOption({required this.id, this.fullname = '', this.email = ''});
  factory _PersonOption.fromJson(Map<String, dynamic> json) => _$PersonOptionFromJson(json);

@override final  int id;
@override@JsonKey() final  String fullname;
@override@JsonKey() final  String email;

/// Create a copy of PersonOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonOptionCopyWith<_PersonOption> get copyWith => __$PersonOptionCopyWithImpl<_PersonOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonOption&&(identical(other.id, id) || other.id == id)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fullname,email);
}

@override
String toString() {
    return 'PersonOption(id: $id, fullname: $fullname, email: $email)';
}


}

/// @nodoc
abstract mixin class _$PersonOptionCopyWith<$Res> implements $PersonOptionCopyWith<$Res> {
  factory _$PersonOptionCopyWith(_PersonOption value, $Res Function(_PersonOption) _then) = __$PersonOptionCopyWithImpl;
@override @useResult
$Res call({
 int id, String fullname, String email
});




}
/// @nodoc
class __$PersonOptionCopyWithImpl<$Res>
    implements _$PersonOptionCopyWith<$Res> {
  __$PersonOptionCopyWithImpl(this._self, this._then);

  final _PersonOption _self;
  final $Res Function(_PersonOption) _then;

/// Create a copy of PersonOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullname = null,Object? email = null,}) {
  return _then(_PersonOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullname: null == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
