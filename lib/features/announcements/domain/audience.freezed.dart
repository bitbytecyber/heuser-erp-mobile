// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audience.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Audience {

 Map<int, String> get people; Map<String, String> get roles;
/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudienceCopyWith<Audience> get copyWith => _$AudienceCopyWithImpl<Audience>(this as Audience, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Audience;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Audience&&const DeepCollectionEquality().equals(other.people, _this.people)&&const DeepCollectionEquality().equals(other.roles, _this.roles));
}


@override
int get hashCode {
  final _this = this as Audience;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.people),const DeepCollectionEquality().hash(_this.roles));
}

@override
String toString() {
  final _this = this as Audience;
  return 'Audience(people: ${_this.people}, roles: ${_this.roles})';
}


}

/// @nodoc
abstract mixin class $AudienceCopyWith<$Res>  {
  factory $AudienceCopyWith(Audience value, $Res Function(Audience) _then) = _$AudienceCopyWithImpl;
@useResult
$Res call({
 Map<int, String> people, Map<String, String> roles
});




}
/// @nodoc
class _$AudienceCopyWithImpl<$Res>
    implements $AudienceCopyWith<$Res> {
  _$AudienceCopyWithImpl(this._self, this._then);

  final Audience _self;
  final $Res Function(Audience) _then;

/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? people = null,Object? roles = null,}) {
  return _then(Audience(
people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as Map<int, String>,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Audience].
extension AudiencePatterns on Audience {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Audience value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Audience() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Audience value)  $default,){
final _that = this;
switch (_that) {
case _Audience():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Audience value)?  $default,){
final _that = this;
switch (_that) {
case _Audience() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<int, String> people,  Map<String, String> roles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Audience() when $default != null:
return $default(_that.people,_that.roles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<int, String> people,  Map<String, String> roles)  $default,) {final _that = this;
switch (_that) {
case _Audience():
return $default(_that.people,_that.roles);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<int, String> people,  Map<String, String> roles)?  $default,) {final _that = this;
switch (_that) {
case _Audience() when $default != null:
return $default(_that.people,_that.roles);case _:
  return null;

}
}

}

/// @nodoc


class _Audience extends Audience {
  const _Audience({ Map<int, String> people = const <int, String>{},  Map<String, String> roles = const <String, String>{}}): _people = people,_roles = roles,super._();
  

 final  Map<int, String> _people;
@override@JsonKey() Map<int, String> get people {
  if (_people is EqualUnmodifiableMapView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_people);
}

 final  Map<String, String> _roles;
@override@JsonKey() Map<String, String> get roles {
  if (_roles is EqualUnmodifiableMapView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_roles);
}


/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudienceCopyWith<_Audience> get copyWith => __$AudienceCopyWithImpl<_Audience>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Audience&&const DeepCollectionEquality().equals(other.people, _people)&&const DeepCollectionEquality().equals(other.roles, _roles));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_people),const DeepCollectionEquality().hash(_roles));
}

@override
String toString() {
    return 'Audience(people: $people, roles: $roles)';
}


}

/// @nodoc
abstract mixin class _$AudienceCopyWith<$Res> implements $AudienceCopyWith<$Res> {
  factory _$AudienceCopyWith(_Audience value, $Res Function(_Audience) _then) = __$AudienceCopyWithImpl;
@override @useResult
$Res call({
 Map<int, String> people, Map<String, String> roles
});




}
/// @nodoc
class __$AudienceCopyWithImpl<$Res>
    implements _$AudienceCopyWith<$Res> {
  __$AudienceCopyWithImpl(this._self, this._then);

  final _Audience _self;
  final $Res Function(_Audience) _then;

/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? people = null,Object? roles = null,}) {
  return _then(_Audience(
people: null == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as Map<int, String>,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
