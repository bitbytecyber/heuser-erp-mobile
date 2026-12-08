// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reauth.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReauthAnswer {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReauthAnswer);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReauthAnswer()';
}


}

/// @nodoc
class $ReauthAnswerCopyWith<$Res>  {
$ReauthAnswerCopyWith(ReauthAnswer _, $Res Function(ReauthAnswer) __);
}


/// Adds pattern-matching-related methods to [ReauthAnswer].
extension ReauthAnswerPatterns on ReauthAnswer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReauthWithPassword value)?  password,TResult Function( ReauthWithCode value)?  code,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReauthWithPassword() when password != null:
return password(_that);case ReauthWithCode() when code != null:
return code(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReauthWithPassword value)  password,required TResult Function( ReauthWithCode value)  code,}){
final _that = this;
switch (_that) {
case ReauthWithPassword():
return password(_that);case ReauthWithCode():
return code(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReauthWithPassword value)?  password,TResult? Function( ReauthWithCode value)?  code,}){
final _that = this;
switch (_that) {
case ReauthWithPassword() when password != null:
return password(_that);case ReauthWithCode() when code != null:
return code(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String password)?  password,TResult Function( String code)?  code,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReauthWithPassword() when password != null:
return password(_that.password);case ReauthWithCode() when code != null:
return code(_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String password)  password,required TResult Function( String code)  code,}) {final _that = this;
switch (_that) {
case ReauthWithPassword():
return password(_that.password);case ReauthWithCode():
return code(_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String password)?  password,TResult? Function( String code)?  code,}) {final _that = this;
switch (_that) {
case ReauthWithPassword() when password != null:
return password(_that.password);case ReauthWithCode() when code != null:
return code(_that.code);case _:
  return null;

}
}

}

/// @nodoc


class ReauthWithPassword implements ReauthAnswer {
  const ReauthWithPassword(this.password);
  

 final  String password;

/// Create a copy of ReauthAnswer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReauthWithPasswordCopyWith<ReauthWithPassword> get copyWith => _$ReauthWithPasswordCopyWithImpl<ReauthWithPassword>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReauthWithPassword&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode {
    return Object.hash(runtimeType,password);
}

@override
String toString() {
    return 'ReauthAnswer.password(password: $password)';
}


}

/// @nodoc
abstract mixin class $ReauthWithPasswordCopyWith<$Res> implements $ReauthAnswerCopyWith<$Res> {
  factory $ReauthWithPasswordCopyWith(ReauthWithPassword value, $Res Function(ReauthWithPassword) _then) = _$ReauthWithPasswordCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class _$ReauthWithPasswordCopyWithImpl<$Res>
    implements $ReauthWithPasswordCopyWith<$Res> {
  _$ReauthWithPasswordCopyWithImpl(this._self, this._then);

  final ReauthWithPassword _self;
  final $Res Function(ReauthWithPassword) _then;

/// Create a copy of ReauthAnswer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(ReauthWithPassword(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ReauthWithCode implements ReauthAnswer {
  const ReauthWithCode(this.code);
  

 final  String code;

/// Create a copy of ReauthAnswer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReauthWithCodeCopyWith<ReauthWithCode> get copyWith => _$ReauthWithCodeCopyWithImpl<ReauthWithCode>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReauthWithCode&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'ReauthAnswer.code(code: $code)';
}


}

/// @nodoc
abstract mixin class $ReauthWithCodeCopyWith<$Res> implements $ReauthAnswerCopyWith<$Res> {
  factory $ReauthWithCodeCopyWith(ReauthWithCode value, $Res Function(ReauthWithCode) _then) = _$ReauthWithCodeCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class _$ReauthWithCodeCopyWithImpl<$Res>
    implements $ReauthWithCodeCopyWith<$Res> {
  _$ReauthWithCodeCopyWithImpl(this._self, this._then);

  final ReauthWithCode _self;
  final $Res Function(ReauthWithCode) _then;

/// Create a copy of ReauthAnswer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(ReauthWithCode(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ReauthPrompt {

 List<String> get flows; Failure? get error; int get seq;
/// Create a copy of ReauthPrompt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReauthPromptCopyWith<ReauthPrompt> get copyWith => _$ReauthPromptCopyWithImpl<ReauthPrompt>(this as ReauthPrompt, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReauthPrompt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReauthPrompt&&const DeepCollectionEquality().equals(other.flows, _this.flows)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.seq, _this.seq) || other.seq == _this.seq));
}


@override
int get hashCode {
  final _this = this as ReauthPrompt;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.flows),_this.error,_this.seq);
}

@override
String toString() {
  final _this = this as ReauthPrompt;
  return 'ReauthPrompt(flows: ${_this.flows}, error: ${_this.error}, seq: ${_this.seq})';
}


}

/// @nodoc
abstract mixin class $ReauthPromptCopyWith<$Res>  {
  factory $ReauthPromptCopyWith(ReauthPrompt value, $Res Function(ReauthPrompt) _then) = _$ReauthPromptCopyWithImpl;
@useResult
$Res call({
 List<String> flows, Failure? error, int seq
});


$FailureCopyWith<$Res>? get error;

}
/// @nodoc
class _$ReauthPromptCopyWithImpl<$Res>
    implements $ReauthPromptCopyWith<$Res> {
  _$ReauthPromptCopyWithImpl(this._self, this._then);

  final ReauthPrompt _self;
  final $Res Function(ReauthPrompt) _then;

/// Create a copy of ReauthPrompt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flows = null,Object? error = freezed,Object? seq = null,}) {
  return _then(ReauthPrompt(
flows: null == flows ? _self.flows : flows // ignore: cast_nullable_to_non_nullable
as List<String>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as Failure?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ReauthPrompt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReauthPrompt].
extension ReauthPromptPatterns on ReauthPrompt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReauthPrompt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReauthPrompt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReauthPrompt value)  $default,){
final _that = this;
switch (_that) {
case _ReauthPrompt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReauthPrompt value)?  $default,){
final _that = this;
switch (_that) {
case _ReauthPrompt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> flows,  Failure? error,  int seq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReauthPrompt() when $default != null:
return $default(_that.flows,_that.error,_that.seq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> flows,  Failure? error,  int seq)  $default,) {final _that = this;
switch (_that) {
case _ReauthPrompt():
return $default(_that.flows,_that.error,_that.seq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> flows,  Failure? error,  int seq)?  $default,) {final _that = this;
switch (_that) {
case _ReauthPrompt() when $default != null:
return $default(_that.flows,_that.error,_that.seq);case _:
  return null;

}
}

}

/// @nodoc


class _ReauthPrompt extends ReauthPrompt {
  const _ReauthPrompt({ List<String> flows = const <String>[], this.error, this.seq = 0}): _flows = flows,super._();
  

 final  List<String> _flows;
@override@JsonKey() List<String> get flows {
  if (_flows is EqualUnmodifiableListView) return _flows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flows);
}

@override final  Failure? error;
@override@JsonKey() final  int seq;

/// Create a copy of ReauthPrompt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReauthPromptCopyWith<_ReauthPrompt> get copyWith => __$ReauthPromptCopyWithImpl<_ReauthPrompt>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReauthPrompt&&const DeepCollectionEquality().equals(other.flows, _flows)&&(identical(other.error, error) || other.error == error)&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_flows),error,seq);
}

@override
String toString() {
    return 'ReauthPrompt(flows: $flows, error: $error, seq: $seq)';
}


}

/// @nodoc
abstract mixin class _$ReauthPromptCopyWith<$Res> implements $ReauthPromptCopyWith<$Res> {
  factory _$ReauthPromptCopyWith(_ReauthPrompt value, $Res Function(_ReauthPrompt) _then) = __$ReauthPromptCopyWithImpl;
@override @useResult
$Res call({
 List<String> flows, Failure? error, int seq
});


@override $FailureCopyWith<$Res>? get error;

}
/// @nodoc
class __$ReauthPromptCopyWithImpl<$Res>
    implements _$ReauthPromptCopyWith<$Res> {
  __$ReauthPromptCopyWithImpl(this._self, this._then);

  final _ReauthPrompt _self;
  final $Res Function(_ReauthPrompt) _then;

/// Create a copy of ReauthPrompt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flows = null,Object? error = freezed,Object? seq = null,}) {
  return _then(_ReauthPrompt(
flows: null == flows ? _self._flows : flows // ignore: cast_nullable_to_non_nullable
as List<String>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as Failure?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ReauthPrompt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

// dart format on
