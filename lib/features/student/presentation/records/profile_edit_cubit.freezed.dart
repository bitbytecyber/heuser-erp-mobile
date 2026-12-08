// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_edit_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEditState {

 ProfileDraft get draft; Map<ProfileField, ProfileProblem> get problems;/// The server's own words for a field it refused.
 Map<ProfileField, String> get serverErrors; bool get saving;/// A failure that names no field (offline, server error, a message).
 Failure? get failure;/// Set once saved: the page closes with it.
 ProfileContact? get saved;
/// Create a copy of ProfileEditState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileEditStateCopyWith<ProfileEditState> get copyWith => _$ProfileEditStateCopyWithImpl<ProfileEditState>(this as ProfileEditState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileEditState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEditState&&const DeepCollectionEquality().equals(other.draft, _this.draft)&&const DeepCollectionEquality().equals(other.problems, _this.problems)&&const DeepCollectionEquality().equals(other.serverErrors, _this.serverErrors)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.saved, _this.saved) || other.saved == _this.saved));
}


@override
int get hashCode {
  final _this = this as ProfileEditState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.draft),const DeepCollectionEquality().hash(_this.problems),const DeepCollectionEquality().hash(_this.serverErrors),_this.saving,_this.failure,_this.saved);
}

@override
String toString() {
  final _this = this as ProfileEditState;
  return 'ProfileEditState(draft: ${_this.draft}, problems: ${_this.problems}, serverErrors: ${_this.serverErrors}, saving: ${_this.saving}, failure: ${_this.failure}, saved: ${_this.saved})';
}


}

/// @nodoc
abstract mixin class $ProfileEditStateCopyWith<$Res>  {
  factory $ProfileEditStateCopyWith(ProfileEditState value, $Res Function(ProfileEditState) _then) = _$ProfileEditStateCopyWithImpl;
@useResult
$Res call({
 ProfileDraft draft, Map<ProfileField, ProfileProblem> problems, Map<ProfileField, String> serverErrors, bool saving, Failure? failure, ProfileContact? saved
});


$FailureCopyWith<$Res>? get failure;$ProfileContactCopyWith<$Res>? get saved;

}
/// @nodoc
class _$ProfileEditStateCopyWithImpl<$Res>
    implements $ProfileEditStateCopyWith<$Res> {
  _$ProfileEditStateCopyWithImpl(this._self, this._then);

  final ProfileEditState _self;
  final $Res Function(ProfileEditState) _then;

/// Create a copy of ProfileEditState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? problems = null,Object? serverErrors = null,Object? saving = null,Object? failure = freezed,Object? saved = freezed,}) {
  return _then(ProfileEditState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as ProfileDraft,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as Map<ProfileField, ProfileProblem>,serverErrors: null == serverErrors ? _self.serverErrors : serverErrors // ignore: cast_nullable_to_non_nullable
as Map<ProfileField, String>,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as ProfileContact?,
  ));
}
/// Create a copy of ProfileEditState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of ProfileEditState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileContactCopyWith<$Res>? get saved {
    if (_self.saved == null) {
    return null;
  }

  return $ProfileContactCopyWith<$Res>(_self.saved!, (value) {
    return _then(_self.copyWith(saved: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileEditState].
extension ProfileEditStatePatterns on ProfileEditState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileEditState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileEditState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileEditState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileEditState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileEditState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileEditState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProfileDraft draft,  Map<ProfileField, ProfileProblem> problems,  Map<ProfileField, String> serverErrors,  bool saving,  Failure? failure,  ProfileContact? saved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileEditState() when $default != null:
return $default(_that.draft,_that.problems,_that.serverErrors,_that.saving,_that.failure,_that.saved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProfileDraft draft,  Map<ProfileField, ProfileProblem> problems,  Map<ProfileField, String> serverErrors,  bool saving,  Failure? failure,  ProfileContact? saved)  $default,) {final _that = this;
switch (_that) {
case _ProfileEditState():
return $default(_that.draft,_that.problems,_that.serverErrors,_that.saving,_that.failure,_that.saved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProfileDraft draft,  Map<ProfileField, ProfileProblem> problems,  Map<ProfileField, String> serverErrors,  bool saving,  Failure? failure,  ProfileContact? saved)?  $default,) {final _that = this;
switch (_that) {
case _ProfileEditState() when $default != null:
return $default(_that.draft,_that.problems,_that.serverErrors,_that.saving,_that.failure,_that.saved);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileEditState implements ProfileEditState {
  const _ProfileEditState({required  ProfileDraft draft,  Map<ProfileField, ProfileProblem> problems = const <ProfileField, ProfileProblem>{},  Map<ProfileField, String> serverErrors = const <ProfileField, String>{}, this.saving = false, this.failure, this.saved}): _draft = draft,_problems = problems,_serverErrors = serverErrors;
  

 final  ProfileDraft _draft;
@override ProfileDraft get draft {
  if (_draft is EqualUnmodifiableMapView) return _draft;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_draft);
}

 final  Map<ProfileField, ProfileProblem> _problems;
@override@JsonKey() Map<ProfileField, ProfileProblem> get problems {
  if (_problems is EqualUnmodifiableMapView) return _problems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_problems);
}

/// The server's own words for a field it refused.
 final  Map<ProfileField, String> _serverErrors;
/// The server's own words for a field it refused.
@override@JsonKey() Map<ProfileField, String> get serverErrors {
  if (_serverErrors is EqualUnmodifiableMapView) return _serverErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_serverErrors);
}

@override@JsonKey() final  bool saving;
/// A failure that names no field (offline, server error, a message).
@override final  Failure? failure;
/// Set once saved: the page closes with it.
@override final  ProfileContact? saved;

/// Create a copy of ProfileEditState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileEditStateCopyWith<_ProfileEditState> get copyWith => __$ProfileEditStateCopyWithImpl<_ProfileEditState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileEditState&&const DeepCollectionEquality().equals(other.draft, _draft)&&const DeepCollectionEquality().equals(other.problems, _problems)&&const DeepCollectionEquality().equals(other.serverErrors, _serverErrors)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_draft),const DeepCollectionEquality().hash(_problems),const DeepCollectionEquality().hash(_serverErrors),saving,failure,saved);
}

@override
String toString() {
    return 'ProfileEditState(draft: $draft, problems: $problems, serverErrors: $serverErrors, saving: $saving, failure: $failure, saved: $saved)';
}


}

/// @nodoc
abstract mixin class _$ProfileEditStateCopyWith<$Res> implements $ProfileEditStateCopyWith<$Res> {
  factory _$ProfileEditStateCopyWith(_ProfileEditState value, $Res Function(_ProfileEditState) _then) = __$ProfileEditStateCopyWithImpl;
@override @useResult
$Res call({
 ProfileDraft draft, Map<ProfileField, ProfileProblem> problems, Map<ProfileField, String> serverErrors, bool saving, Failure? failure, ProfileContact? saved
});


@override $FailureCopyWith<$Res>? get failure;@override $ProfileContactCopyWith<$Res>? get saved;

}
/// @nodoc
class __$ProfileEditStateCopyWithImpl<$Res>
    implements _$ProfileEditStateCopyWith<$Res> {
  __$ProfileEditStateCopyWithImpl(this._self, this._then);

  final _ProfileEditState _self;
  final $Res Function(_ProfileEditState) _then;

/// Create a copy of ProfileEditState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? problems = null,Object? serverErrors = null,Object? saving = null,Object? failure = freezed,Object? saved = freezed,}) {
  return _then(_ProfileEditState(
draft: null == draft ? _self._draft : draft // ignore: cast_nullable_to_non_nullable
as ProfileDraft,problems: null == problems ? _self._problems : problems // ignore: cast_nullable_to_non_nullable
as Map<ProfileField, ProfileProblem>,serverErrors: null == serverErrors ? _self._serverErrors : serverErrors // ignore: cast_nullable_to_non_nullable
as Map<ProfileField, String>,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as ProfileContact?,
  ));
}

/// Create a copy of ProfileEditState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of ProfileEditState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileContactCopyWith<$Res>? get saved {
    if (_self.saved == null) {
    return null;
  }

  return $ProfileContactCopyWith<$Res>(_self.saved!, (value) {
    return _then(_self.copyWith(saved: value));
  });
}
}

// dart format on
