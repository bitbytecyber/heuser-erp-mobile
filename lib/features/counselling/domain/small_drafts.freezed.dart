// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'small_drafts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommitmentDraft {

 String get what; DateTime? get dueOn; String get consequence;
/// Create a copy of CommitmentDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommitmentDraftCopyWith<CommitmentDraft> get copyWith => _$CommitmentDraftCopyWithImpl<CommitmentDraft>(this as CommitmentDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommitmentDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommitmentDraft&&(identical(other.what, _this.what) || other.what == _this.what)&&(identical(other.dueOn, _this.dueOn) || other.dueOn == _this.dueOn)&&(identical(other.consequence, _this.consequence) || other.consequence == _this.consequence));
}


@override
int get hashCode {
  final _this = this as CommitmentDraft;
  return Object.hash(runtimeType,_this.what,_this.dueOn,_this.consequence);
}

@override
String toString() {
  final _this = this as CommitmentDraft;
  return 'CommitmentDraft(what: ${_this.what}, dueOn: ${_this.dueOn}, consequence: ${_this.consequence})';
}


}

/// @nodoc
abstract mixin class $CommitmentDraftCopyWith<$Res>  {
  factory $CommitmentDraftCopyWith(CommitmentDraft value, $Res Function(CommitmentDraft) _then) = _$CommitmentDraftCopyWithImpl;
@useResult
$Res call({
 String what, DateTime? dueOn, String consequence
});




}
/// @nodoc
class _$CommitmentDraftCopyWithImpl<$Res>
    implements $CommitmentDraftCopyWith<$Res> {
  _$CommitmentDraftCopyWithImpl(this._self, this._then);

  final CommitmentDraft _self;
  final $Res Function(CommitmentDraft) _then;

/// Create a copy of CommitmentDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? what = null,Object? dueOn = freezed,Object? consequence = null,}) {
  return _then(CommitmentDraft(
what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,dueOn: freezed == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as DateTime?,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CommitmentDraft].
extension CommitmentDraftPatterns on CommitmentDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommitmentDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommitmentDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommitmentDraft value)  $default,){
final _that = this;
switch (_that) {
case _CommitmentDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommitmentDraft value)?  $default,){
final _that = this;
switch (_that) {
case _CommitmentDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String what,  DateTime? dueOn,  String consequence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommitmentDraft() when $default != null:
return $default(_that.what,_that.dueOn,_that.consequence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String what,  DateTime? dueOn,  String consequence)  $default,) {final _that = this;
switch (_that) {
case _CommitmentDraft():
return $default(_that.what,_that.dueOn,_that.consequence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String what,  DateTime? dueOn,  String consequence)?  $default,) {final _that = this;
switch (_that) {
case _CommitmentDraft() when $default != null:
return $default(_that.what,_that.dueOn,_that.consequence);case _:
  return null;

}
}

}

/// @nodoc


class _CommitmentDraft extends CommitmentDraft {
  const _CommitmentDraft({this.what = '', this.dueOn, this.consequence = ''}): super._();
  

@override@JsonKey() final  String what;
@override final  DateTime? dueOn;
@override@JsonKey() final  String consequence;

/// Create a copy of CommitmentDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommitmentDraftCopyWith<_CommitmentDraft> get copyWith => __$CommitmentDraftCopyWithImpl<_CommitmentDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommitmentDraft&&(identical(other.what, what) || other.what == what)&&(identical(other.dueOn, dueOn) || other.dueOn == dueOn)&&(identical(other.consequence, consequence) || other.consequence == consequence));
}


@override
int get hashCode {
    return Object.hash(runtimeType,what,dueOn,consequence);
}

@override
String toString() {
    return 'CommitmentDraft(what: $what, dueOn: $dueOn, consequence: $consequence)';
}


}

/// @nodoc
abstract mixin class _$CommitmentDraftCopyWith<$Res> implements $CommitmentDraftCopyWith<$Res> {
  factory _$CommitmentDraftCopyWith(_CommitmentDraft value, $Res Function(_CommitmentDraft) _then) = __$CommitmentDraftCopyWithImpl;
@override @useResult
$Res call({
 String what, DateTime? dueOn, String consequence
});




}
/// @nodoc
class __$CommitmentDraftCopyWithImpl<$Res>
    implements _$CommitmentDraftCopyWith<$Res> {
  __$CommitmentDraftCopyWithImpl(this._self, this._then);

  final _CommitmentDraft _self;
  final $Res Function(_CommitmentDraft) _then;

/// Create a copy of CommitmentDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? what = null,Object? dueOn = freezed,Object? consequence = null,}) {
  return _then(_CommitmentDraft(
what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,dueOn: freezed == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as DateTime?,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$FreezeDraft {

 String get reason; DateTime? get reviewOn;
/// Create a copy of FreezeDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FreezeDraftCopyWith<FreezeDraft> get copyWith => _$FreezeDraftCopyWithImpl<FreezeDraft>(this as FreezeDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FreezeDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreezeDraft&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.reviewOn, _this.reviewOn) || other.reviewOn == _this.reviewOn));
}


@override
int get hashCode {
  final _this = this as FreezeDraft;
  return Object.hash(runtimeType,_this.reason,_this.reviewOn);
}

@override
String toString() {
  final _this = this as FreezeDraft;
  return 'FreezeDraft(reason: ${_this.reason}, reviewOn: ${_this.reviewOn})';
}


}

/// @nodoc
abstract mixin class $FreezeDraftCopyWith<$Res>  {
  factory $FreezeDraftCopyWith(FreezeDraft value, $Res Function(FreezeDraft) _then) = _$FreezeDraftCopyWithImpl;
@useResult
$Res call({
 String reason, DateTime? reviewOn
});




}
/// @nodoc
class _$FreezeDraftCopyWithImpl<$Res>
    implements $FreezeDraftCopyWith<$Res> {
  _$FreezeDraftCopyWithImpl(this._self, this._then);

  final FreezeDraft _self;
  final $Res Function(FreezeDraft) _then;

/// Create a copy of FreezeDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = null,Object? reviewOn = freezed,}) {
  return _then(FreezeDraft(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,reviewOn: freezed == reviewOn ? _self.reviewOn : reviewOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [FreezeDraft].
extension FreezeDraftPatterns on FreezeDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FreezeDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FreezeDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FreezeDraft value)  $default,){
final _that = this;
switch (_that) {
case _FreezeDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FreezeDraft value)?  $default,){
final _that = this;
switch (_that) {
case _FreezeDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reason,  DateTime? reviewOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FreezeDraft() when $default != null:
return $default(_that.reason,_that.reviewOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reason,  DateTime? reviewOn)  $default,) {final _that = this;
switch (_that) {
case _FreezeDraft():
return $default(_that.reason,_that.reviewOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reason,  DateTime? reviewOn)?  $default,) {final _that = this;
switch (_that) {
case _FreezeDraft() when $default != null:
return $default(_that.reason,_that.reviewOn);case _:
  return null;

}
}

}

/// @nodoc


class _FreezeDraft extends FreezeDraft {
  const _FreezeDraft({this.reason = '', this.reviewOn}): super._();
  

@override@JsonKey() final  String reason;
@override final  DateTime? reviewOn;

/// Create a copy of FreezeDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FreezeDraftCopyWith<_FreezeDraft> get copyWith => __$FreezeDraftCopyWithImpl<_FreezeDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FreezeDraft&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reviewOn, reviewOn) || other.reviewOn == reviewOn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason,reviewOn);
}

@override
String toString() {
    return 'FreezeDraft(reason: $reason, reviewOn: $reviewOn)';
}


}

/// @nodoc
abstract mixin class _$FreezeDraftCopyWith<$Res> implements $FreezeDraftCopyWith<$Res> {
  factory _$FreezeDraftCopyWith(_FreezeDraft value, $Res Function(_FreezeDraft) _then) = __$FreezeDraftCopyWithImpl;
@override @useResult
$Res call({
 String reason, DateTime? reviewOn
});




}
/// @nodoc
class __$FreezeDraftCopyWithImpl<$Res>
    implements _$FreezeDraftCopyWith<$Res> {
  __$FreezeDraftCopyWithImpl(this._self, this._then);

  final _FreezeDraft _self;
  final $Res Function(_FreezeDraft) _then;

/// Create a copy of FreezeDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? reviewOn = freezed,}) {
  return _then(_FreezeDraft(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,reviewOn: freezed == reviewOn ? _self.reviewOn : reviewOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$RecommendDraft {

 String get wants; String get reason;
/// Create a copy of RecommendDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendDraftCopyWith<RecommendDraft> get copyWith => _$RecommendDraftCopyWithImpl<RecommendDraft>(this as RecommendDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecommendDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecommendDraft&&(identical(other.wants, _this.wants) || other.wants == _this.wants)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as RecommendDraft;
  return Object.hash(runtimeType,_this.wants,_this.reason);
}

@override
String toString() {
  final _this = this as RecommendDraft;
  return 'RecommendDraft(wants: ${_this.wants}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $RecommendDraftCopyWith<$Res>  {
  factory $RecommendDraftCopyWith(RecommendDraft value, $Res Function(RecommendDraft) _then) = _$RecommendDraftCopyWithImpl;
@useResult
$Res call({
 String wants, String reason
});




}
/// @nodoc
class _$RecommendDraftCopyWithImpl<$Res>
    implements $RecommendDraftCopyWith<$Res> {
  _$RecommendDraftCopyWithImpl(this._self, this._then);

  final RecommendDraft _self;
  final $Res Function(RecommendDraft) _then;

/// Create a copy of RecommendDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wants = null,Object? reason = null,}) {
  return _then(RecommendDraft(
wants: null == wants ? _self.wants : wants // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecommendDraft].
extension RecommendDraftPatterns on RecommendDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecommendDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecommendDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecommendDraft value)  $default,){
final _that = this;
switch (_that) {
case _RecommendDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecommendDraft value)?  $default,){
final _that = this;
switch (_that) {
case _RecommendDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String wants,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecommendDraft() when $default != null:
return $default(_that.wants,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String wants,  String reason)  $default,) {final _that = this;
switch (_that) {
case _RecommendDraft():
return $default(_that.wants,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String wants,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _RecommendDraft() when $default != null:
return $default(_that.wants,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _RecommendDraft extends RecommendDraft {
  const _RecommendDraft({this.wants = 'probation', this.reason = ''}): super._();
  

@override@JsonKey() final  String wants;
@override@JsonKey() final  String reason;

/// Create a copy of RecommendDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendDraftCopyWith<_RecommendDraft> get copyWith => __$RecommendDraftCopyWithImpl<_RecommendDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecommendDraft&&(identical(other.wants, wants) || other.wants == wants)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,wants,reason);
}

@override
String toString() {
    return 'RecommendDraft(wants: $wants, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$RecommendDraftCopyWith<$Res> implements $RecommendDraftCopyWith<$Res> {
  factory _$RecommendDraftCopyWith(_RecommendDraft value, $Res Function(_RecommendDraft) _then) = __$RecommendDraftCopyWithImpl;
@override @useResult
$Res call({
 String wants, String reason
});




}
/// @nodoc
class __$RecommendDraftCopyWithImpl<$Res>
    implements _$RecommendDraftCopyWith<$Res> {
  __$RecommendDraftCopyWithImpl(this._self, this._then);

  final _RecommendDraft _self;
  final $Res Function(_RecommendDraft) _then;

/// Create a copy of RecommendDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wants = null,Object? reason = null,}) {
  return _then(_RecommendDraft(
wants: null == wants ? _self.wants : wants // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
