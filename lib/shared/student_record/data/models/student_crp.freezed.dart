// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_crp.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentCrp {

 List<CrpOffer> get open; List<CrpPlace> get mine;
/// Create a copy of StudentCrp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentCrpCopyWith<StudentCrp> get copyWith => _$StudentCrpCopyWithImpl<StudentCrp>(this as StudentCrp, _$identity);

  /// Serializes this StudentCrp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentCrp;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentCrp&&const DeepCollectionEquality().equals(other.open, _this.open)&&const DeepCollectionEquality().equals(other.mine, _this.mine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentCrp;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.open),const DeepCollectionEquality().hash(_this.mine));
}

@override
String toString() {
  final _this = this as StudentCrp;
  return 'StudentCrp(open: ${_this.open}, mine: ${_this.mine})';
}


}

/// @nodoc
abstract mixin class $StudentCrpCopyWith<$Res>  {
  factory $StudentCrpCopyWith(StudentCrp value, $Res Function(StudentCrp) _then) = _$StudentCrpCopyWithImpl;
@useResult
$Res call({
 List<CrpOffer> open, List<CrpPlace> mine
});




}
/// @nodoc
class _$StudentCrpCopyWithImpl<$Res>
    implements $StudentCrpCopyWith<$Res> {
  _$StudentCrpCopyWithImpl(this._self, this._then);

  final StudentCrp _self;
  final $Res Function(StudentCrp) _then;

/// Create a copy of StudentCrp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? open = null,Object? mine = null,}) {
  return _then(StudentCrp(
open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as List<CrpOffer>,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as List<CrpPlace>,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentCrp].
extension StudentCrpPatterns on StudentCrp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentCrp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentCrp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentCrp value)  $default,){
final _that = this;
switch (_that) {
case _StudentCrp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentCrp value)?  $default,){
final _that = this;
switch (_that) {
case _StudentCrp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CrpOffer> open,  List<CrpPlace> mine)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentCrp() when $default != null:
return $default(_that.open,_that.mine);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CrpOffer> open,  List<CrpPlace> mine)  $default,) {final _that = this;
switch (_that) {
case _StudentCrp():
return $default(_that.open,_that.mine);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CrpOffer> open,  List<CrpPlace> mine)?  $default,) {final _that = this;
switch (_that) {
case _StudentCrp() when $default != null:
return $default(_that.open,_that.mine);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentCrp implements StudentCrp {
  const _StudentCrp({ List<CrpOffer> open = const <CrpOffer>[],  List<CrpPlace> mine = const <CrpPlace>[]}): _open = open,_mine = mine;
  factory _StudentCrp.fromJson(Map<String, dynamic> json) => _$StudentCrpFromJson(json);

 final  List<CrpOffer> _open;
@override@JsonKey() List<CrpOffer> get open {
  if (_open is EqualUnmodifiableListView) return _open;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_open);
}

 final  List<CrpPlace> _mine;
@override@JsonKey() List<CrpPlace> get mine {
  if (_mine is EqualUnmodifiableListView) return _mine;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mine);
}


/// Create a copy of StudentCrp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentCrpCopyWith<_StudentCrp> get copyWith => __$StudentCrpCopyWithImpl<_StudentCrp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentCrpToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentCrp&&const DeepCollectionEquality().equals(other.open, _open)&&const DeepCollectionEquality().equals(other.mine, _mine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_open),const DeepCollectionEquality().hash(_mine));
}

@override
String toString() {
    return 'StudentCrp(open: $open, mine: $mine)';
}


}

/// @nodoc
abstract mixin class _$StudentCrpCopyWith<$Res> implements $StudentCrpCopyWith<$Res> {
  factory _$StudentCrpCopyWith(_StudentCrp value, $Res Function(_StudentCrp) _then) = __$StudentCrpCopyWithImpl;
@override @useResult
$Res call({
 List<CrpOffer> open, List<CrpPlace> mine
});




}
/// @nodoc
class __$StudentCrpCopyWithImpl<$Res>
    implements _$StudentCrpCopyWith<$Res> {
  __$StudentCrpCopyWithImpl(this._self, this._then);

  final _StudentCrp _self;
  final $Res Function(_StudentCrp) _then;

/// Create a copy of StudentCrp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? open = null,Object? mine = null,}) {
  return _then(_StudentCrp(
open: null == open ? _self._open : open // ignore: cast_nullable_to_non_nullable
as List<CrpOffer>,mine: null == mine ? _self._mine : mine // ignore: cast_nullable_to_non_nullable
as List<CrpPlace>,
  ));
}


}


/// @nodoc
mixin _$NamedRef {

 int get id; String get name;
/// Create a copy of NamedRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedRefCopyWith<NamedRef> get copyWith => _$NamedRefCopyWithImpl<NamedRef>(this as NamedRef, _$identity);

  /// Serializes this NamedRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NamedRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamedRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NamedRef;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as NamedRef;
  return 'NamedRef(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $NamedRefCopyWith<$Res>  {
  factory $NamedRefCopyWith(NamedRef value, $Res Function(NamedRef) _then) = _$NamedRefCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$NamedRefCopyWithImpl<$Res>
    implements $NamedRefCopyWith<$Res> {
  _$NamedRefCopyWithImpl(this._self, this._then);

  final NamedRef _self;
  final $Res Function(NamedRef) _then;

/// Create a copy of NamedRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(NamedRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NamedRef].
extension NamedRefPatterns on NamedRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NamedRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NamedRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NamedRef value)  $default,){
final _that = this;
switch (_that) {
case _NamedRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NamedRef value)?  $default,){
final _that = this;
switch (_that) {
case _NamedRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NamedRef() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _NamedRef():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _NamedRef() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NamedRef implements NamedRef {
  const _NamedRef({required this.id, this.name = ''});
  factory _NamedRef.fromJson(Map<String, dynamic> json) => _$NamedRefFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;

/// Create a copy of NamedRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamedRefCopyWith<_NamedRef> get copyWith => __$NamedRefCopyWithImpl<_NamedRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NamedRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NamedRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'NamedRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$NamedRefCopyWith<$Res> implements $NamedRefCopyWith<$Res> {
  factory _$NamedRefCopyWith(_NamedRef value, $Res Function(_NamedRef) _then) = __$NamedRefCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$NamedRefCopyWithImpl<$Res>
    implements _$NamedRefCopyWith<$Res> {
  __$NamedRefCopyWithImpl(this._self, this._then);

  final _NamedRef _self;
  final $Res Function(_NamedRef) _then;

/// Create a copy of NamedRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_NamedRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CrpOffer {

 int get id; String get name; String get description;@JsonKey(name: 'start_date') String? get startDate;@JsonKey(name: 'signup_closes_on') String? get signupClosesOn; String get fee;@JsonKey(name: 'refund_leave_pct') int get refundLeavePct;@JsonKey(name: 'suited_courses') List<NamedRef> get suitedCourses; List<CrpGroupRow> get groups;@JsonKey(name: 'suits_you') bool get suitsYou;@JsonKey(name: 'open_now') bool get openNow;
/// Create a copy of CrpOffer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpOfferCopyWith<CrpOffer> get copyWith => _$CrpOfferCopyWithImpl<CrpOffer>(this as CrpOffer, _$identity);

  /// Serializes this CrpOffer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrpOffer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpOffer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.signupClosesOn, _this.signupClosesOn) || other.signupClosesOn == _this.signupClosesOn)&&(identical(other.fee, _this.fee) || other.fee == _this.fee)&&(identical(other.refundLeavePct, _this.refundLeavePct) || other.refundLeavePct == _this.refundLeavePct)&&const DeepCollectionEquality().equals(other.suitedCourses, _this.suitedCourses)&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&(identical(other.suitsYou, _this.suitsYou) || other.suitsYou == _this.suitsYou)&&(identical(other.openNow, _this.openNow) || other.openNow == _this.openNow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrpOffer;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.startDate,_this.signupClosesOn,_this.fee,_this.refundLeavePct,const DeepCollectionEquality().hash(_this.suitedCourses),const DeepCollectionEquality().hash(_this.groups),_this.suitsYou,_this.openNow);
}

@override
String toString() {
  final _this = this as CrpOffer;
  return 'CrpOffer(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, startDate: ${_this.startDate}, signupClosesOn: ${_this.signupClosesOn}, fee: ${_this.fee}, refundLeavePct: ${_this.refundLeavePct}, suitedCourses: ${_this.suitedCourses}, groups: ${_this.groups}, suitsYou: ${_this.suitsYou}, openNow: ${_this.openNow})';
}


}

/// @nodoc
abstract mixin class $CrpOfferCopyWith<$Res>  {
  factory $CrpOfferCopyWith(CrpOffer value, $Res Function(CrpOffer) _then) = _$CrpOfferCopyWithImpl;
@useResult
$Res call({
 int id, String name, String description,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'signup_closes_on') String? signupClosesOn, String fee,@JsonKey(name: 'refund_leave_pct') int refundLeavePct,@JsonKey(name: 'suited_courses') List<NamedRef> suitedCourses, List<CrpGroupRow> groups,@JsonKey(name: 'suits_you') bool suitsYou,@JsonKey(name: 'open_now') bool openNow
});




}
/// @nodoc
class _$CrpOfferCopyWithImpl<$Res>
    implements $CrpOfferCopyWith<$Res> {
  _$CrpOfferCopyWithImpl(this._self, this._then);

  final CrpOffer _self;
  final $Res Function(CrpOffer) _then;

/// Create a copy of CrpOffer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? startDate = freezed,Object? signupClosesOn = freezed,Object? fee = null,Object? refundLeavePct = null,Object? suitedCourses = null,Object? groups = null,Object? suitsYou = null,Object? openNow = null,}) {
  return _then(CrpOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,signupClosesOn: freezed == signupClosesOn ? _self.signupClosesOn : signupClosesOn // ignore: cast_nullable_to_non_nullable
as String?,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as String,refundLeavePct: null == refundLeavePct ? _self.refundLeavePct : refundLeavePct // ignore: cast_nullable_to_non_nullable
as int,suitedCourses: null == suitedCourses ? _self.suitedCourses : suitedCourses // ignore: cast_nullable_to_non_nullable
as List<NamedRef>,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<CrpGroupRow>,suitsYou: null == suitsYou ? _self.suitsYou : suitsYou // ignore: cast_nullable_to_non_nullable
as bool,openNow: null == openNow ? _self.openNow : openNow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CrpOffer].
extension CrpOfferPatterns on CrpOffer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrpOffer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrpOffer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrpOffer value)  $default,){
final _that = this;
switch (_that) {
case _CrpOffer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrpOffer value)?  $default,){
final _that = this;
switch (_that) {
case _CrpOffer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String description, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'signup_closes_on')  String? signupClosesOn,  String fee, @JsonKey(name: 'refund_leave_pct')  int refundLeavePct, @JsonKey(name: 'suited_courses')  List<NamedRef> suitedCourses,  List<CrpGroupRow> groups, @JsonKey(name: 'suits_you')  bool suitsYou, @JsonKey(name: 'open_now')  bool openNow)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrpOffer() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.startDate,_that.signupClosesOn,_that.fee,_that.refundLeavePct,_that.suitedCourses,_that.groups,_that.suitsYou,_that.openNow);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String description, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'signup_closes_on')  String? signupClosesOn,  String fee, @JsonKey(name: 'refund_leave_pct')  int refundLeavePct, @JsonKey(name: 'suited_courses')  List<NamedRef> suitedCourses,  List<CrpGroupRow> groups, @JsonKey(name: 'suits_you')  bool suitsYou, @JsonKey(name: 'open_now')  bool openNow)  $default,) {final _that = this;
switch (_that) {
case _CrpOffer():
return $default(_that.id,_that.name,_that.description,_that.startDate,_that.signupClosesOn,_that.fee,_that.refundLeavePct,_that.suitedCourses,_that.groups,_that.suitsYou,_that.openNow);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String description, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'signup_closes_on')  String? signupClosesOn,  String fee, @JsonKey(name: 'refund_leave_pct')  int refundLeavePct, @JsonKey(name: 'suited_courses')  List<NamedRef> suitedCourses,  List<CrpGroupRow> groups, @JsonKey(name: 'suits_you')  bool suitsYou, @JsonKey(name: 'open_now')  bool openNow)?  $default,) {final _that = this;
switch (_that) {
case _CrpOffer() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.startDate,_that.signupClosesOn,_that.fee,_that.refundLeavePct,_that.suitedCourses,_that.groups,_that.suitsYou,_that.openNow);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrpOffer implements CrpOffer {
  const _CrpOffer({required this.id, this.name = '', this.description = '', @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'signup_closes_on') this.signupClosesOn, this.fee = '0.00', @JsonKey(name: 'refund_leave_pct') this.refundLeavePct = 100, @JsonKey(name: 'suited_courses')  List<NamedRef> suitedCourses = const <NamedRef>[],  List<CrpGroupRow> groups = const <CrpGroupRow>[], @JsonKey(name: 'suits_you') this.suitsYou = false, @JsonKey(name: 'open_now') this.openNow = false}): _suitedCourses = suitedCourses,_groups = groups;
  factory _CrpOffer.fromJson(Map<String, dynamic> json) => _$CrpOfferFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'start_date') final  String? startDate;
@override@JsonKey(name: 'signup_closes_on') final  String? signupClosesOn;
@override@JsonKey() final  String fee;
@override@JsonKey(name: 'refund_leave_pct') final  int refundLeavePct;
 final  List<NamedRef> _suitedCourses;
@override@JsonKey(name: 'suited_courses') List<NamedRef> get suitedCourses {
  if (_suitedCourses is EqualUnmodifiableListView) return _suitedCourses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suitedCourses);
}

 final  List<CrpGroupRow> _groups;
@override@JsonKey() List<CrpGroupRow> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

@override@JsonKey(name: 'suits_you') final  bool suitsYou;
@override@JsonKey(name: 'open_now') final  bool openNow;

/// Create a copy of CrpOffer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrpOfferCopyWith<_CrpOffer> get copyWith => __$CrpOfferCopyWithImpl<_CrpOffer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrpOfferToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrpOffer&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.signupClosesOn, signupClosesOn) || other.signupClosesOn == signupClosesOn)&&(identical(other.fee, fee) || other.fee == fee)&&(identical(other.refundLeavePct, refundLeavePct) || other.refundLeavePct == refundLeavePct)&&const DeepCollectionEquality().equals(other.suitedCourses, _suitedCourses)&&const DeepCollectionEquality().equals(other.groups, _groups)&&(identical(other.suitsYou, suitsYou) || other.suitsYou == suitsYou)&&(identical(other.openNow, openNow) || other.openNow == openNow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,startDate,signupClosesOn,fee,refundLeavePct,const DeepCollectionEquality().hash(_suitedCourses),const DeepCollectionEquality().hash(_groups),suitsYou,openNow);
}

@override
String toString() {
    return 'CrpOffer(id: $id, name: $name, description: $description, startDate: $startDate, signupClosesOn: $signupClosesOn, fee: $fee, refundLeavePct: $refundLeavePct, suitedCourses: $suitedCourses, groups: $groups, suitsYou: $suitsYou, openNow: $openNow)';
}


}

/// @nodoc
abstract mixin class _$CrpOfferCopyWith<$Res> implements $CrpOfferCopyWith<$Res> {
  factory _$CrpOfferCopyWith(_CrpOffer value, $Res Function(_CrpOffer) _then) = __$CrpOfferCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String description,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'signup_closes_on') String? signupClosesOn, String fee,@JsonKey(name: 'refund_leave_pct') int refundLeavePct,@JsonKey(name: 'suited_courses') List<NamedRef> suitedCourses, List<CrpGroupRow> groups,@JsonKey(name: 'suits_you') bool suitsYou,@JsonKey(name: 'open_now') bool openNow
});




}
/// @nodoc
class __$CrpOfferCopyWithImpl<$Res>
    implements _$CrpOfferCopyWith<$Res> {
  __$CrpOfferCopyWithImpl(this._self, this._then);

  final _CrpOffer _self;
  final $Res Function(_CrpOffer) _then;

/// Create a copy of CrpOffer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? startDate = freezed,Object? signupClosesOn = freezed,Object? fee = null,Object? refundLeavePct = null,Object? suitedCourses = null,Object? groups = null,Object? suitsYou = null,Object? openNow = null,}) {
  return _then(_CrpOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,signupClosesOn: freezed == signupClosesOn ? _self.signupClosesOn : signupClosesOn // ignore: cast_nullable_to_non_nullable
as String?,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as String,refundLeavePct: null == refundLeavePct ? _self.refundLeavePct : refundLeavePct // ignore: cast_nullable_to_non_nullable
as int,suitedCourses: null == suitedCourses ? _self._suitedCourses : suitedCourses // ignore: cast_nullable_to_non_nullable
as List<NamedRef>,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<CrpGroupRow>,suitsYou: null == suitsYou ? _self.suitsYou : suitsYou // ignore: cast_nullable_to_non_nullable
as bool,openNow: null == openNow ? _self.openNow : openNow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CrpGroupRow {

 int get id; int get number; String get name;@JsonKey(name: 'seat_cap') int get seatCap;@JsonKey(name: 'seats_left') int get seatsLeft;@JsonKey(name: 'class_count') int get classCount; int get held; String? get next; List<CrpSlot> get slots;
/// Create a copy of CrpGroupRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpGroupRowCopyWith<CrpGroupRow> get copyWith => _$CrpGroupRowCopyWithImpl<CrpGroupRow>(this as CrpGroupRow, _$identity);

  /// Serializes this CrpGroupRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrpGroupRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpGroupRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.seatCap, _this.seatCap) || other.seatCap == _this.seatCap)&&(identical(other.seatsLeft, _this.seatsLeft) || other.seatsLeft == _this.seatsLeft)&&(identical(other.classCount, _this.classCount) || other.classCount == _this.classCount)&&(identical(other.held, _this.held) || other.held == _this.held)&&(identical(other.next, _this.next) || other.next == _this.next)&&const DeepCollectionEquality().equals(other.slots, _this.slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrpGroupRow;
  return Object.hash(runtimeType,_this.id,_this.number,_this.name,_this.seatCap,_this.seatsLeft,_this.classCount,_this.held,_this.next,const DeepCollectionEquality().hash(_this.slots));
}

@override
String toString() {
  final _this = this as CrpGroupRow;
  return 'CrpGroupRow(id: ${_this.id}, number: ${_this.number}, name: ${_this.name}, seatCap: ${_this.seatCap}, seatsLeft: ${_this.seatsLeft}, classCount: ${_this.classCount}, held: ${_this.held}, next: ${_this.next}, slots: ${_this.slots})';
}


}

/// @nodoc
abstract mixin class $CrpGroupRowCopyWith<$Res>  {
  factory $CrpGroupRowCopyWith(CrpGroupRow value, $Res Function(CrpGroupRow) _then) = _$CrpGroupRowCopyWithImpl;
@useResult
$Res call({
 int id, int number, String name,@JsonKey(name: 'seat_cap') int seatCap,@JsonKey(name: 'seats_left') int seatsLeft,@JsonKey(name: 'class_count') int classCount, int held, String? next, List<CrpSlot> slots
});




}
/// @nodoc
class _$CrpGroupRowCopyWithImpl<$Res>
    implements $CrpGroupRowCopyWith<$Res> {
  _$CrpGroupRowCopyWithImpl(this._self, this._then);

  final CrpGroupRow _self;
  final $Res Function(CrpGroupRow) _then;

/// Create a copy of CrpGroupRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = null,Object? name = null,Object? seatCap = null,Object? seatsLeft = null,Object? classCount = null,Object? held = null,Object? next = freezed,Object? slots = null,}) {
  return _then(CrpGroupRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,seatCap: null == seatCap ? _self.seatCap : seatCap // ignore: cast_nullable_to_non_nullable
as int,seatsLeft: null == seatsLeft ? _self.seatsLeft : seatsLeft // ignore: cast_nullable_to_non_nullable
as int,classCount: null == classCount ? _self.classCount : classCount // ignore: cast_nullable_to_non_nullable
as int,held: null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as int,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<CrpSlot>,
  ));
}

}


/// Adds pattern-matching-related methods to [CrpGroupRow].
extension CrpGroupRowPatterns on CrpGroupRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrpGroupRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrpGroupRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrpGroupRow value)  $default,){
final _that = this;
switch (_that) {
case _CrpGroupRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrpGroupRow value)?  $default,){
final _that = this;
switch (_that) {
case _CrpGroupRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int number,  String name, @JsonKey(name: 'seat_cap')  int seatCap, @JsonKey(name: 'seats_left')  int seatsLeft, @JsonKey(name: 'class_count')  int classCount,  int held,  String? next,  List<CrpSlot> slots)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrpGroupRow() when $default != null:
return $default(_that.id,_that.number,_that.name,_that.seatCap,_that.seatsLeft,_that.classCount,_that.held,_that.next,_that.slots);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int number,  String name, @JsonKey(name: 'seat_cap')  int seatCap, @JsonKey(name: 'seats_left')  int seatsLeft, @JsonKey(name: 'class_count')  int classCount,  int held,  String? next,  List<CrpSlot> slots)  $default,) {final _that = this;
switch (_that) {
case _CrpGroupRow():
return $default(_that.id,_that.number,_that.name,_that.seatCap,_that.seatsLeft,_that.classCount,_that.held,_that.next,_that.slots);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int number,  String name, @JsonKey(name: 'seat_cap')  int seatCap, @JsonKey(name: 'seats_left')  int seatsLeft, @JsonKey(name: 'class_count')  int classCount,  int held,  String? next,  List<CrpSlot> slots)?  $default,) {final _that = this;
switch (_that) {
case _CrpGroupRow() when $default != null:
return $default(_that.id,_that.number,_that.name,_that.seatCap,_that.seatsLeft,_that.classCount,_that.held,_that.next,_that.slots);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrpGroupRow implements CrpGroupRow {
  const _CrpGroupRow({required this.id, this.number = 1, this.name = '', @JsonKey(name: 'seat_cap') this.seatCap = 0, @JsonKey(name: 'seats_left') this.seatsLeft = 0, @JsonKey(name: 'class_count') this.classCount = 0, this.held = 0, this.next,  List<CrpSlot> slots = const <CrpSlot>[]}): _slots = slots;
  factory _CrpGroupRow.fromJson(Map<String, dynamic> json) => _$CrpGroupRowFromJson(json);

@override final  int id;
@override@JsonKey() final  int number;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'seat_cap') final  int seatCap;
@override@JsonKey(name: 'seats_left') final  int seatsLeft;
@override@JsonKey(name: 'class_count') final  int classCount;
@override@JsonKey() final  int held;
@override final  String? next;
 final  List<CrpSlot> _slots;
@override@JsonKey() List<CrpSlot> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}


/// Create a copy of CrpGroupRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrpGroupRowCopyWith<_CrpGroupRow> get copyWith => __$CrpGroupRowCopyWithImpl<_CrpGroupRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrpGroupRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrpGroupRow&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.name, name) || other.name == name)&&(identical(other.seatCap, seatCap) || other.seatCap == seatCap)&&(identical(other.seatsLeft, seatsLeft) || other.seatsLeft == seatsLeft)&&(identical(other.classCount, classCount) || other.classCount == classCount)&&(identical(other.held, held) || other.held == held)&&(identical(other.next, next) || other.next == next)&&const DeepCollectionEquality().equals(other.slots, _slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,number,name,seatCap,seatsLeft,classCount,held,next,const DeepCollectionEquality().hash(_slots));
}

@override
String toString() {
    return 'CrpGroupRow(id: $id, number: $number, name: $name, seatCap: $seatCap, seatsLeft: $seatsLeft, classCount: $classCount, held: $held, next: $next, slots: $slots)';
}


}

/// @nodoc
abstract mixin class _$CrpGroupRowCopyWith<$Res> implements $CrpGroupRowCopyWith<$Res> {
  factory _$CrpGroupRowCopyWith(_CrpGroupRow value, $Res Function(_CrpGroupRow) _then) = __$CrpGroupRowCopyWithImpl;
@override @useResult
$Res call({
 int id, int number, String name,@JsonKey(name: 'seat_cap') int seatCap,@JsonKey(name: 'seats_left') int seatsLeft,@JsonKey(name: 'class_count') int classCount, int held, String? next, List<CrpSlot> slots
});




}
/// @nodoc
class __$CrpGroupRowCopyWithImpl<$Res>
    implements _$CrpGroupRowCopyWith<$Res> {
  __$CrpGroupRowCopyWithImpl(this._self, this._then);

  final _CrpGroupRow _self;
  final $Res Function(_CrpGroupRow) _then;

/// Create a copy of CrpGroupRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? name = null,Object? seatCap = null,Object? seatsLeft = null,Object? classCount = null,Object? held = null,Object? next = freezed,Object? slots = null,}) {
  return _then(_CrpGroupRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,seatCap: null == seatCap ? _self.seatCap : seatCap // ignore: cast_nullable_to_non_nullable
as int,seatsLeft: null == seatsLeft ? _self.seatsLeft : seatsLeft // ignore: cast_nullable_to_non_nullable
as int,classCount: null == classCount ? _self.classCount : classCount // ignore: cast_nullable_to_non_nullable
as int,held: null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as int,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<CrpSlot>,
  ));
}


}


/// @nodoc
mixin _$CrpSlot {

/// 0 = Monday.
 int get weekday;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt;@JsonKey(name: 'room_name') String? get roomName;
/// Create a copy of CrpSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpSlotCopyWith<CrpSlot> get copyWith => _$CrpSlotCopyWithImpl<CrpSlot>(this as CrpSlot, _$identity);

  /// Serializes this CrpSlot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrpSlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpSlot&&(identical(other.weekday, _this.weekday) || other.weekday == _this.weekday)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.roomName, _this.roomName) || other.roomName == _this.roomName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrpSlot;
  return Object.hash(runtimeType,_this.weekday,_this.startsAt,_this.endsAt,_this.roomName);
}

@override
String toString() {
  final _this = this as CrpSlot;
  return 'CrpSlot(weekday: ${_this.weekday}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, roomName: ${_this.roomName})';
}


}

/// @nodoc
abstract mixin class $CrpSlotCopyWith<$Res>  {
  factory $CrpSlotCopyWith(CrpSlot value, $Res Function(CrpSlot) _then) = _$CrpSlotCopyWithImpl;
@useResult
$Res call({
 int weekday,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt,@JsonKey(name: 'room_name') String? roomName
});




}
/// @nodoc
class _$CrpSlotCopyWithImpl<$Res>
    implements $CrpSlotCopyWith<$Res> {
  _$CrpSlotCopyWithImpl(this._self, this._then);

  final CrpSlot _self;
  final $Res Function(CrpSlot) _then;

/// Create a copy of CrpSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weekday = null,Object? startsAt = null,Object? endsAt = null,Object? roomName = freezed,}) {
  return _then(CrpSlot(
weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,roomName: freezed == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrpSlot].
extension CrpSlotPatterns on CrpSlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrpSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrpSlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrpSlot value)  $default,){
final _that = this;
switch (_that) {
case _CrpSlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrpSlot value)?  $default,){
final _that = this;
switch (_that) {
case _CrpSlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int weekday, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt, @JsonKey(name: 'room_name')  String? roomName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrpSlot() when $default != null:
return $default(_that.weekday,_that.startsAt,_that.endsAt,_that.roomName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int weekday, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt, @JsonKey(name: 'room_name')  String? roomName)  $default,) {final _that = this;
switch (_that) {
case _CrpSlot():
return $default(_that.weekday,_that.startsAt,_that.endsAt,_that.roomName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int weekday, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt, @JsonKey(name: 'room_name')  String? roomName)?  $default,) {final _that = this;
switch (_that) {
case _CrpSlot() when $default != null:
return $default(_that.weekday,_that.startsAt,_that.endsAt,_that.roomName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrpSlot implements CrpSlot {
  const _CrpSlot({this.weekday = 0, @JsonKey(name: 'starts_at') this.startsAt = '', @JsonKey(name: 'ends_at') this.endsAt = '', @JsonKey(name: 'room_name') this.roomName});
  factory _CrpSlot.fromJson(Map<String, dynamic> json) => _$CrpSlotFromJson(json);

/// 0 = Monday.
@override@JsonKey() final  int weekday;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
@override@JsonKey(name: 'room_name') final  String? roomName;

/// Create a copy of CrpSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrpSlotCopyWith<_CrpSlot> get copyWith => __$CrpSlotCopyWithImpl<_CrpSlot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrpSlotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrpSlot&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.roomName, roomName) || other.roomName == roomName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weekday,startsAt,endsAt,roomName);
}

@override
String toString() {
    return 'CrpSlot(weekday: $weekday, startsAt: $startsAt, endsAt: $endsAt, roomName: $roomName)';
}


}

/// @nodoc
abstract mixin class _$CrpSlotCopyWith<$Res> implements $CrpSlotCopyWith<$Res> {
  factory _$CrpSlotCopyWith(_CrpSlot value, $Res Function(_CrpSlot) _then) = __$CrpSlotCopyWithImpl;
@override @useResult
$Res call({
 int weekday,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt,@JsonKey(name: 'room_name') String? roomName
});




}
/// @nodoc
class __$CrpSlotCopyWithImpl<$Res>
    implements _$CrpSlotCopyWith<$Res> {
  __$CrpSlotCopyWithImpl(this._self, this._then);

  final _CrpSlot _self;
  final $Res Function(_CrpSlot) _then;

/// Create a copy of CrpSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weekday = null,Object? startsAt = null,Object? endsAt = null,Object? roomName = freezed,}) {
  return _then(_CrpSlot(
weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,roomName: freezed == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CrpPlace {

 int get id;@JsonKey(name: 'crp_name') String get crpName;@JsonKey(name: 'group_name') String get groupName;/// `held`, `active`, `left`, `withdrawn`, `completed`, `not_completed`.
 String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'joined_on') String? get joinedOn;@JsonKey(name: 'fee_due') String get feeDue;@JsonKey(name: 'hold_expires_on') String? get holdExpiresOn; String? get invoice; CrpFigure? get figure; CrpWithdrawalRow? get withdrawal;/// The student may still leave: a live place before the group's second
/// class. Only a CRP Head can take them off after that.
@JsonKey(name: 'can_leave') bool get canLeave;
/// Create a copy of CrpPlace
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpPlaceCopyWith<CrpPlace> get copyWith => _$CrpPlaceCopyWithImpl<CrpPlace>(this as CrpPlace, _$identity);

  /// Serializes this CrpPlace to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrpPlace;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpPlace&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.crpName, _this.crpName) || other.crpName == _this.crpName)&&(identical(other.groupName, _this.groupName) || other.groupName == _this.groupName)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.joinedOn, _this.joinedOn) || other.joinedOn == _this.joinedOn)&&(identical(other.feeDue, _this.feeDue) || other.feeDue == _this.feeDue)&&(identical(other.holdExpiresOn, _this.holdExpiresOn) || other.holdExpiresOn == _this.holdExpiresOn)&&(identical(other.invoice, _this.invoice) || other.invoice == _this.invoice)&&(identical(other.figure, _this.figure) || other.figure == _this.figure)&&(identical(other.withdrawal, _this.withdrawal) || other.withdrawal == _this.withdrawal)&&(identical(other.canLeave, _this.canLeave) || other.canLeave == _this.canLeave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrpPlace;
  return Object.hash(runtimeType,_this.id,_this.crpName,_this.groupName,_this.status,_this.statusLabel,_this.joinedOn,_this.feeDue,_this.holdExpiresOn,_this.invoice,_this.figure,_this.withdrawal,_this.canLeave);
}

@override
String toString() {
  final _this = this as CrpPlace;
  return 'CrpPlace(id: ${_this.id}, crpName: ${_this.crpName}, groupName: ${_this.groupName}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, joinedOn: ${_this.joinedOn}, feeDue: ${_this.feeDue}, holdExpiresOn: ${_this.holdExpiresOn}, invoice: ${_this.invoice}, figure: ${_this.figure}, withdrawal: ${_this.withdrawal}, canLeave: ${_this.canLeave})';
}


}

/// @nodoc
abstract mixin class $CrpPlaceCopyWith<$Res>  {
  factory $CrpPlaceCopyWith(CrpPlace value, $Res Function(CrpPlace) _then) = _$CrpPlaceCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'crp_name') String crpName,@JsonKey(name: 'group_name') String groupName, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'joined_on') String? joinedOn,@JsonKey(name: 'fee_due') String feeDue,@JsonKey(name: 'hold_expires_on') String? holdExpiresOn, String? invoice, CrpFigure? figure, CrpWithdrawalRow? withdrawal,@JsonKey(name: 'can_leave') bool canLeave
});


$CrpFigureCopyWith<$Res>? get figure;$CrpWithdrawalRowCopyWith<$Res>? get withdrawal;

}
/// @nodoc
class _$CrpPlaceCopyWithImpl<$Res>
    implements $CrpPlaceCopyWith<$Res> {
  _$CrpPlaceCopyWithImpl(this._self, this._then);

  final CrpPlace _self;
  final $Res Function(CrpPlace) _then;

/// Create a copy of CrpPlace
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? crpName = null,Object? groupName = null,Object? status = null,Object? statusLabel = null,Object? joinedOn = freezed,Object? feeDue = null,Object? holdExpiresOn = freezed,Object? invoice = freezed,Object? figure = freezed,Object? withdrawal = freezed,Object? canLeave = null,}) {
  return _then(CrpPlace(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,crpName: null == crpName ? _self.crpName : crpName // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,joinedOn: freezed == joinedOn ? _self.joinedOn : joinedOn // ignore: cast_nullable_to_non_nullable
as String?,feeDue: null == feeDue ? _self.feeDue : feeDue // ignore: cast_nullable_to_non_nullable
as String,holdExpiresOn: freezed == holdExpiresOn ? _self.holdExpiresOn : holdExpiresOn // ignore: cast_nullable_to_non_nullable
as String?,invoice: freezed == invoice ? _self.invoice : invoice // ignore: cast_nullable_to_non_nullable
as String?,figure: freezed == figure ? _self.figure : figure // ignore: cast_nullable_to_non_nullable
as CrpFigure?,withdrawal: freezed == withdrawal ? _self.withdrawal : withdrawal // ignore: cast_nullable_to_non_nullable
as CrpWithdrawalRow?,canLeave: null == canLeave ? _self.canLeave : canLeave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CrpPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrpFigureCopyWith<$Res>? get figure {
    if (_self.figure == null) {
    return null;
  }

  return $CrpFigureCopyWith<$Res>(_self.figure!, (value) {
    return _then(_self.copyWith(figure: value));
  });
}/// Create a copy of CrpPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrpWithdrawalRowCopyWith<$Res>? get withdrawal {
    if (_self.withdrawal == null) {
    return null;
  }

  return $CrpWithdrawalRowCopyWith<$Res>(_self.withdrawal!, (value) {
    return _then(_self.copyWith(withdrawal: value));
  });
}
}


/// Adds pattern-matching-related methods to [CrpPlace].
extension CrpPlacePatterns on CrpPlace {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrpPlace value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrpPlace() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrpPlace value)  $default,){
final _that = this;
switch (_that) {
case _CrpPlace():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrpPlace value)?  $default,){
final _that = this;
switch (_that) {
case _CrpPlace() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'crp_name')  String crpName, @JsonKey(name: 'group_name')  String groupName,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'joined_on')  String? joinedOn, @JsonKey(name: 'fee_due')  String feeDue, @JsonKey(name: 'hold_expires_on')  String? holdExpiresOn,  String? invoice,  CrpFigure? figure,  CrpWithdrawalRow? withdrawal, @JsonKey(name: 'can_leave')  bool canLeave)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrpPlace() when $default != null:
return $default(_that.id,_that.crpName,_that.groupName,_that.status,_that.statusLabel,_that.joinedOn,_that.feeDue,_that.holdExpiresOn,_that.invoice,_that.figure,_that.withdrawal,_that.canLeave);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'crp_name')  String crpName, @JsonKey(name: 'group_name')  String groupName,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'joined_on')  String? joinedOn, @JsonKey(name: 'fee_due')  String feeDue, @JsonKey(name: 'hold_expires_on')  String? holdExpiresOn,  String? invoice,  CrpFigure? figure,  CrpWithdrawalRow? withdrawal, @JsonKey(name: 'can_leave')  bool canLeave)  $default,) {final _that = this;
switch (_that) {
case _CrpPlace():
return $default(_that.id,_that.crpName,_that.groupName,_that.status,_that.statusLabel,_that.joinedOn,_that.feeDue,_that.holdExpiresOn,_that.invoice,_that.figure,_that.withdrawal,_that.canLeave);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'crp_name')  String crpName, @JsonKey(name: 'group_name')  String groupName,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'joined_on')  String? joinedOn, @JsonKey(name: 'fee_due')  String feeDue, @JsonKey(name: 'hold_expires_on')  String? holdExpiresOn,  String? invoice,  CrpFigure? figure,  CrpWithdrawalRow? withdrawal, @JsonKey(name: 'can_leave')  bool canLeave)?  $default,) {final _that = this;
switch (_that) {
case _CrpPlace() when $default != null:
return $default(_that.id,_that.crpName,_that.groupName,_that.status,_that.statusLabel,_that.joinedOn,_that.feeDue,_that.holdExpiresOn,_that.invoice,_that.figure,_that.withdrawal,_that.canLeave);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrpPlace implements CrpPlace {
  const _CrpPlace({required this.id, @JsonKey(name: 'crp_name') this.crpName = '', @JsonKey(name: 'group_name') this.groupName = '', this.status = '', @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'joined_on') this.joinedOn, @JsonKey(name: 'fee_due') this.feeDue = '0.00', @JsonKey(name: 'hold_expires_on') this.holdExpiresOn, this.invoice, this.figure, this.withdrawal, @JsonKey(name: 'can_leave') this.canLeave = false});
  factory _CrpPlace.fromJson(Map<String, dynamic> json) => _$CrpPlaceFromJson(json);

@override final  int id;
@override@JsonKey(name: 'crp_name') final  String crpName;
@override@JsonKey(name: 'group_name') final  String groupName;
/// `held`, `active`, `left`, `withdrawn`, `completed`, `not_completed`.
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'joined_on') final  String? joinedOn;
@override@JsonKey(name: 'fee_due') final  String feeDue;
@override@JsonKey(name: 'hold_expires_on') final  String? holdExpiresOn;
@override final  String? invoice;
@override final  CrpFigure? figure;
@override final  CrpWithdrawalRow? withdrawal;
/// The student may still leave: a live place before the group's second
/// class. Only a CRP Head can take them off after that.
@override@JsonKey(name: 'can_leave') final  bool canLeave;

/// Create a copy of CrpPlace
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrpPlaceCopyWith<_CrpPlace> get copyWith => __$CrpPlaceCopyWithImpl<_CrpPlace>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrpPlaceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrpPlace&&(identical(other.id, id) || other.id == id)&&(identical(other.crpName, crpName) || other.crpName == crpName)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.joinedOn, joinedOn) || other.joinedOn == joinedOn)&&(identical(other.feeDue, feeDue) || other.feeDue == feeDue)&&(identical(other.holdExpiresOn, holdExpiresOn) || other.holdExpiresOn == holdExpiresOn)&&(identical(other.invoice, invoice) || other.invoice == invoice)&&(identical(other.figure, figure) || other.figure == figure)&&(identical(other.withdrawal, withdrawal) || other.withdrawal == withdrawal)&&(identical(other.canLeave, canLeave) || other.canLeave == canLeave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,crpName,groupName,status,statusLabel,joinedOn,feeDue,holdExpiresOn,invoice,figure,withdrawal,canLeave);
}

@override
String toString() {
    return 'CrpPlace(id: $id, crpName: $crpName, groupName: $groupName, status: $status, statusLabel: $statusLabel, joinedOn: $joinedOn, feeDue: $feeDue, holdExpiresOn: $holdExpiresOn, invoice: $invoice, figure: $figure, withdrawal: $withdrawal, canLeave: $canLeave)';
}


}

/// @nodoc
abstract mixin class _$CrpPlaceCopyWith<$Res> implements $CrpPlaceCopyWith<$Res> {
  factory _$CrpPlaceCopyWith(_CrpPlace value, $Res Function(_CrpPlace) _then) = __$CrpPlaceCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'crp_name') String crpName,@JsonKey(name: 'group_name') String groupName, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'joined_on') String? joinedOn,@JsonKey(name: 'fee_due') String feeDue,@JsonKey(name: 'hold_expires_on') String? holdExpiresOn, String? invoice, CrpFigure? figure, CrpWithdrawalRow? withdrawal,@JsonKey(name: 'can_leave') bool canLeave
});


@override $CrpFigureCopyWith<$Res>? get figure;@override $CrpWithdrawalRowCopyWith<$Res>? get withdrawal;

}
/// @nodoc
class __$CrpPlaceCopyWithImpl<$Res>
    implements _$CrpPlaceCopyWith<$Res> {
  __$CrpPlaceCopyWithImpl(this._self, this._then);

  final _CrpPlace _self;
  final $Res Function(_CrpPlace) _then;

/// Create a copy of CrpPlace
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? crpName = null,Object? groupName = null,Object? status = null,Object? statusLabel = null,Object? joinedOn = freezed,Object? feeDue = null,Object? holdExpiresOn = freezed,Object? invoice = freezed,Object? figure = freezed,Object? withdrawal = freezed,Object? canLeave = null,}) {
  return _then(_CrpPlace(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,crpName: null == crpName ? _self.crpName : crpName // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,joinedOn: freezed == joinedOn ? _self.joinedOn : joinedOn // ignore: cast_nullable_to_non_nullable
as String?,feeDue: null == feeDue ? _self.feeDue : feeDue // ignore: cast_nullable_to_non_nullable
as String,holdExpiresOn: freezed == holdExpiresOn ? _self.holdExpiresOn : holdExpiresOn // ignore: cast_nullable_to_non_nullable
as String?,invoice: freezed == invoice ? _self.invoice : invoice // ignore: cast_nullable_to_non_nullable
as String?,figure: freezed == figure ? _self.figure : figure // ignore: cast_nullable_to_non_nullable
as CrpFigure?,withdrawal: freezed == withdrawal ? _self.withdrawal : withdrawal // ignore: cast_nullable_to_non_nullable
as CrpWithdrawalRow?,canLeave: null == canLeave ? _self.canLeave : canLeave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CrpPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrpFigureCopyWith<$Res>? get figure {
    if (_self.figure == null) {
    return null;
  }

  return $CrpFigureCopyWith<$Res>(_self.figure!, (value) {
    return _then(_self.copyWith(figure: value));
  });
}/// Create a copy of CrpPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrpWithdrawalRowCopyWith<$Res>? get withdrawal {
    if (_self.withdrawal == null) {
    return null;
  }

  return $CrpWithdrawalRowCopyWith<$Res>(_self.withdrawal!, (value) {
    return _then(_self.copyWith(withdrawal: value));
  });
}
}


/// @nodoc
mixin _$CrpFigure {

 int get delivered; int get attended; double? get percent; bool get active;@JsonKey(name: 'activates_in') int get activatesIn; int get remaining;
/// Create a copy of CrpFigure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpFigureCopyWith<CrpFigure> get copyWith => _$CrpFigureCopyWithImpl<CrpFigure>(this as CrpFigure, _$identity);

  /// Serializes this CrpFigure to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrpFigure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpFigure&&(identical(other.delivered, _this.delivered) || other.delivered == _this.delivered)&&(identical(other.attended, _this.attended) || other.attended == _this.attended)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.activatesIn, _this.activatesIn) || other.activatesIn == _this.activatesIn)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrpFigure;
  return Object.hash(runtimeType,_this.delivered,_this.attended,_this.percent,_this.active,_this.activatesIn,_this.remaining);
}

@override
String toString() {
  final _this = this as CrpFigure;
  return 'CrpFigure(delivered: ${_this.delivered}, attended: ${_this.attended}, percent: ${_this.percent}, active: ${_this.active}, activatesIn: ${_this.activatesIn}, remaining: ${_this.remaining})';
}


}

/// @nodoc
abstract mixin class $CrpFigureCopyWith<$Res>  {
  factory $CrpFigureCopyWith(CrpFigure value, $Res Function(CrpFigure) _then) = _$CrpFigureCopyWithImpl;
@useResult
$Res call({
 int delivered, int attended, double? percent, bool active,@JsonKey(name: 'activates_in') int activatesIn, int remaining
});




}
/// @nodoc
class _$CrpFigureCopyWithImpl<$Res>
    implements $CrpFigureCopyWith<$Res> {
  _$CrpFigureCopyWithImpl(this._self, this._then);

  final CrpFigure _self;
  final $Res Function(CrpFigure) _then;

/// Create a copy of CrpFigure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? delivered = null,Object? attended = null,Object? percent = freezed,Object? active = null,Object? activatesIn = null,Object? remaining = null,}) {
  return _then(CrpFigure(
delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as int,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,activatesIn: null == activatesIn ? _self.activatesIn : activatesIn // ignore: cast_nullable_to_non_nullable
as int,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CrpFigure].
extension CrpFigurePatterns on CrpFigure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrpFigure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrpFigure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrpFigure value)  $default,){
final _that = this;
switch (_that) {
case _CrpFigure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrpFigure value)?  $default,){
final _that = this;
switch (_that) {
case _CrpFigure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int delivered,  int attended,  double? percent,  bool active, @JsonKey(name: 'activates_in')  int activatesIn,  int remaining)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrpFigure() when $default != null:
return $default(_that.delivered,_that.attended,_that.percent,_that.active,_that.activatesIn,_that.remaining);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int delivered,  int attended,  double? percent,  bool active, @JsonKey(name: 'activates_in')  int activatesIn,  int remaining)  $default,) {final _that = this;
switch (_that) {
case _CrpFigure():
return $default(_that.delivered,_that.attended,_that.percent,_that.active,_that.activatesIn,_that.remaining);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int delivered,  int attended,  double? percent,  bool active, @JsonKey(name: 'activates_in')  int activatesIn,  int remaining)?  $default,) {final _that = this;
switch (_that) {
case _CrpFigure() when $default != null:
return $default(_that.delivered,_that.attended,_that.percent,_that.active,_that.activatesIn,_that.remaining);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrpFigure implements CrpFigure {
  const _CrpFigure({this.delivered = 0, this.attended = 0, this.percent, this.active = false, @JsonKey(name: 'activates_in') this.activatesIn = 0, this.remaining = 0});
  factory _CrpFigure.fromJson(Map<String, dynamic> json) => _$CrpFigureFromJson(json);

@override@JsonKey() final  int delivered;
@override@JsonKey() final  int attended;
@override final  double? percent;
@override@JsonKey() final  bool active;
@override@JsonKey(name: 'activates_in') final  int activatesIn;
@override@JsonKey() final  int remaining;

/// Create a copy of CrpFigure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrpFigureCopyWith<_CrpFigure> get copyWith => __$CrpFigureCopyWithImpl<_CrpFigure>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrpFigureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrpFigure&&(identical(other.delivered, delivered) || other.delivered == delivered)&&(identical(other.attended, attended) || other.attended == attended)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.active, active) || other.active == active)&&(identical(other.activatesIn, activatesIn) || other.activatesIn == activatesIn)&&(identical(other.remaining, remaining) || other.remaining == remaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,delivered,attended,percent,active,activatesIn,remaining);
}

@override
String toString() {
    return 'CrpFigure(delivered: $delivered, attended: $attended, percent: $percent, active: $active, activatesIn: $activatesIn, remaining: $remaining)';
}


}

/// @nodoc
abstract mixin class _$CrpFigureCopyWith<$Res> implements $CrpFigureCopyWith<$Res> {
  factory _$CrpFigureCopyWith(_CrpFigure value, $Res Function(_CrpFigure) _then) = __$CrpFigureCopyWithImpl;
@override @useResult
$Res call({
 int delivered, int attended, double? percent, bool active,@JsonKey(name: 'activates_in') int activatesIn, int remaining
});




}
/// @nodoc
class __$CrpFigureCopyWithImpl<$Res>
    implements _$CrpFigureCopyWith<$Res> {
  __$CrpFigureCopyWithImpl(this._self, this._then);

  final _CrpFigure _self;
  final $Res Function(_CrpFigure) _then;

/// Create a copy of CrpFigure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? delivered = null,Object? attended = null,Object? percent = freezed,Object? active = null,Object? activatesIn = null,Object? remaining = null,}) {
  return _then(_CrpFigure(
delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as int,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,activatesIn: null == activatesIn ? _self.activatesIn : activatesIn // ignore: cast_nullable_to_non_nullable
as int,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CrpWithdrawalRow {

 int get id; String get reason;@JsonKey(name: 'decided_on') String? get decidedOn;@JsonKey(name: 'appeal_by') String? get appealBy;@JsonKey(name: 'reinstated_on') String? get reinstatedOn; CrpAppealRow? get appeal;
/// Create a copy of CrpWithdrawalRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpWithdrawalRowCopyWith<CrpWithdrawalRow> get copyWith => _$CrpWithdrawalRowCopyWithImpl<CrpWithdrawalRow>(this as CrpWithdrawalRow, _$identity);

  /// Serializes this CrpWithdrawalRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrpWithdrawalRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpWithdrawalRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.decidedOn, _this.decidedOn) || other.decidedOn == _this.decidedOn)&&(identical(other.appealBy, _this.appealBy) || other.appealBy == _this.appealBy)&&(identical(other.reinstatedOn, _this.reinstatedOn) || other.reinstatedOn == _this.reinstatedOn)&&(identical(other.appeal, _this.appeal) || other.appeal == _this.appeal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrpWithdrawalRow;
  return Object.hash(runtimeType,_this.id,_this.reason,_this.decidedOn,_this.appealBy,_this.reinstatedOn,_this.appeal);
}

@override
String toString() {
  final _this = this as CrpWithdrawalRow;
  return 'CrpWithdrawalRow(id: ${_this.id}, reason: ${_this.reason}, decidedOn: ${_this.decidedOn}, appealBy: ${_this.appealBy}, reinstatedOn: ${_this.reinstatedOn}, appeal: ${_this.appeal})';
}


}

/// @nodoc
abstract mixin class $CrpWithdrawalRowCopyWith<$Res>  {
  factory $CrpWithdrawalRowCopyWith(CrpWithdrawalRow value, $Res Function(CrpWithdrawalRow) _then) = _$CrpWithdrawalRowCopyWithImpl;
@useResult
$Res call({
 int id, String reason,@JsonKey(name: 'decided_on') String? decidedOn,@JsonKey(name: 'appeal_by') String? appealBy,@JsonKey(name: 'reinstated_on') String? reinstatedOn, CrpAppealRow? appeal
});


$CrpAppealRowCopyWith<$Res>? get appeal;

}
/// @nodoc
class _$CrpWithdrawalRowCopyWithImpl<$Res>
    implements $CrpWithdrawalRowCopyWith<$Res> {
  _$CrpWithdrawalRowCopyWithImpl(this._self, this._then);

  final CrpWithdrawalRow _self;
  final $Res Function(CrpWithdrawalRow) _then;

/// Create a copy of CrpWithdrawalRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reason = null,Object? decidedOn = freezed,Object? appealBy = freezed,Object? reinstatedOn = freezed,Object? appeal = freezed,}) {
  return _then(CrpWithdrawalRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,decidedOn: freezed == decidedOn ? _self.decidedOn : decidedOn // ignore: cast_nullable_to_non_nullable
as String?,appealBy: freezed == appealBy ? _self.appealBy : appealBy // ignore: cast_nullable_to_non_nullable
as String?,reinstatedOn: freezed == reinstatedOn ? _self.reinstatedOn : reinstatedOn // ignore: cast_nullable_to_non_nullable
as String?,appeal: freezed == appeal ? _self.appeal : appeal // ignore: cast_nullable_to_non_nullable
as CrpAppealRow?,
  ));
}
/// Create a copy of CrpWithdrawalRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrpAppealRowCopyWith<$Res>? get appeal {
    if (_self.appeal == null) {
    return null;
  }

  return $CrpAppealRowCopyWith<$Res>(_self.appeal!, (value) {
    return _then(_self.copyWith(appeal: value));
  });
}
}


/// Adds pattern-matching-related methods to [CrpWithdrawalRow].
extension CrpWithdrawalRowPatterns on CrpWithdrawalRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrpWithdrawalRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrpWithdrawalRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrpWithdrawalRow value)  $default,){
final _that = this;
switch (_that) {
case _CrpWithdrawalRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrpWithdrawalRow value)?  $default,){
final _that = this;
switch (_that) {
case _CrpWithdrawalRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String reason, @JsonKey(name: 'decided_on')  String? decidedOn, @JsonKey(name: 'appeal_by')  String? appealBy, @JsonKey(name: 'reinstated_on')  String? reinstatedOn,  CrpAppealRow? appeal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrpWithdrawalRow() when $default != null:
return $default(_that.id,_that.reason,_that.decidedOn,_that.appealBy,_that.reinstatedOn,_that.appeal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String reason, @JsonKey(name: 'decided_on')  String? decidedOn, @JsonKey(name: 'appeal_by')  String? appealBy, @JsonKey(name: 'reinstated_on')  String? reinstatedOn,  CrpAppealRow? appeal)  $default,) {final _that = this;
switch (_that) {
case _CrpWithdrawalRow():
return $default(_that.id,_that.reason,_that.decidedOn,_that.appealBy,_that.reinstatedOn,_that.appeal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String reason, @JsonKey(name: 'decided_on')  String? decidedOn, @JsonKey(name: 'appeal_by')  String? appealBy, @JsonKey(name: 'reinstated_on')  String? reinstatedOn,  CrpAppealRow? appeal)?  $default,) {final _that = this;
switch (_that) {
case _CrpWithdrawalRow() when $default != null:
return $default(_that.id,_that.reason,_that.decidedOn,_that.appealBy,_that.reinstatedOn,_that.appeal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrpWithdrawalRow implements CrpWithdrawalRow {
  const _CrpWithdrawalRow({required this.id, this.reason = '', @JsonKey(name: 'decided_on') this.decidedOn, @JsonKey(name: 'appeal_by') this.appealBy, @JsonKey(name: 'reinstated_on') this.reinstatedOn, this.appeal});
  factory _CrpWithdrawalRow.fromJson(Map<String, dynamic> json) => _$CrpWithdrawalRowFromJson(json);

@override final  int id;
@override@JsonKey() final  String reason;
@override@JsonKey(name: 'decided_on') final  String? decidedOn;
@override@JsonKey(name: 'appeal_by') final  String? appealBy;
@override@JsonKey(name: 'reinstated_on') final  String? reinstatedOn;
@override final  CrpAppealRow? appeal;

/// Create a copy of CrpWithdrawalRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrpWithdrawalRowCopyWith<_CrpWithdrawalRow> get copyWith => __$CrpWithdrawalRowCopyWithImpl<_CrpWithdrawalRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrpWithdrawalRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrpWithdrawalRow&&(identical(other.id, id) || other.id == id)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.decidedOn, decidedOn) || other.decidedOn == decidedOn)&&(identical(other.appealBy, appealBy) || other.appealBy == appealBy)&&(identical(other.reinstatedOn, reinstatedOn) || other.reinstatedOn == reinstatedOn)&&(identical(other.appeal, appeal) || other.appeal == appeal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,reason,decidedOn,appealBy,reinstatedOn,appeal);
}

@override
String toString() {
    return 'CrpWithdrawalRow(id: $id, reason: $reason, decidedOn: $decidedOn, appealBy: $appealBy, reinstatedOn: $reinstatedOn, appeal: $appeal)';
}


}

/// @nodoc
abstract mixin class _$CrpWithdrawalRowCopyWith<$Res> implements $CrpWithdrawalRowCopyWith<$Res> {
  factory _$CrpWithdrawalRowCopyWith(_CrpWithdrawalRow value, $Res Function(_CrpWithdrawalRow) _then) = __$CrpWithdrawalRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String reason,@JsonKey(name: 'decided_on') String? decidedOn,@JsonKey(name: 'appeal_by') String? appealBy,@JsonKey(name: 'reinstated_on') String? reinstatedOn, CrpAppealRow? appeal
});


@override $CrpAppealRowCopyWith<$Res>? get appeal;

}
/// @nodoc
class __$CrpWithdrawalRowCopyWithImpl<$Res>
    implements _$CrpWithdrawalRowCopyWith<$Res> {
  __$CrpWithdrawalRowCopyWithImpl(this._self, this._then);

  final _CrpWithdrawalRow _self;
  final $Res Function(_CrpWithdrawalRow) _then;

/// Create a copy of CrpWithdrawalRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reason = null,Object? decidedOn = freezed,Object? appealBy = freezed,Object? reinstatedOn = freezed,Object? appeal = freezed,}) {
  return _then(_CrpWithdrawalRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,decidedOn: freezed == decidedOn ? _self.decidedOn : decidedOn // ignore: cast_nullable_to_non_nullable
as String?,appealBy: freezed == appealBy ? _self.appealBy : appealBy // ignore: cast_nullable_to_non_nullable
as String?,reinstatedOn: freezed == reinstatedOn ? _self.reinstatedOn : reinstatedOn // ignore: cast_nullable_to_non_nullable
as String?,appeal: freezed == appeal ? _self.appeal : appeal // ignore: cast_nullable_to_non_nullable
as CrpAppealRow?,
  ));
}

/// Create a copy of CrpWithdrawalRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrpAppealRowCopyWith<$Res>? get appeal {
    if (_self.appeal == null) {
    return null;
  }

  return $CrpAppealRowCopyWith<$Res>(_self.appeal!, (value) {
    return _then(_self.copyWith(appeal: value));
  });
}
}


/// @nodoc
mixin _$CrpAppealRow {

 int get id;/// `pending`, `upheld`, `dismissed`.
 String get status; String get grounds; String get decision;
/// Create a copy of CrpAppealRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpAppealRowCopyWith<CrpAppealRow> get copyWith => _$CrpAppealRowCopyWithImpl<CrpAppealRow>(this as CrpAppealRow, _$identity);

  /// Serializes this CrpAppealRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrpAppealRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpAppealRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.grounds, _this.grounds) || other.grounds == _this.grounds)&&(identical(other.decision, _this.decision) || other.decision == _this.decision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrpAppealRow;
  return Object.hash(runtimeType,_this.id,_this.status,_this.grounds,_this.decision);
}

@override
String toString() {
  final _this = this as CrpAppealRow;
  return 'CrpAppealRow(id: ${_this.id}, status: ${_this.status}, grounds: ${_this.grounds}, decision: ${_this.decision})';
}


}

/// @nodoc
abstract mixin class $CrpAppealRowCopyWith<$Res>  {
  factory $CrpAppealRowCopyWith(CrpAppealRow value, $Res Function(CrpAppealRow) _then) = _$CrpAppealRowCopyWithImpl;
@useResult
$Res call({
 int id, String status, String grounds, String decision
});




}
/// @nodoc
class _$CrpAppealRowCopyWithImpl<$Res>
    implements $CrpAppealRowCopyWith<$Res> {
  _$CrpAppealRowCopyWithImpl(this._self, this._then);

  final CrpAppealRow _self;
  final $Res Function(CrpAppealRow) _then;

/// Create a copy of CrpAppealRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? grounds = null,Object? decision = null,}) {
  return _then(CrpAppealRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,grounds: null == grounds ? _self.grounds : grounds // ignore: cast_nullable_to_non_nullable
as String,decision: null == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CrpAppealRow].
extension CrpAppealRowPatterns on CrpAppealRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrpAppealRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrpAppealRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrpAppealRow value)  $default,){
final _that = this;
switch (_that) {
case _CrpAppealRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrpAppealRow value)?  $default,){
final _that = this;
switch (_that) {
case _CrpAppealRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String status,  String grounds,  String decision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrpAppealRow() when $default != null:
return $default(_that.id,_that.status,_that.grounds,_that.decision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String status,  String grounds,  String decision)  $default,) {final _that = this;
switch (_that) {
case _CrpAppealRow():
return $default(_that.id,_that.status,_that.grounds,_that.decision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String status,  String grounds,  String decision)?  $default,) {final _that = this;
switch (_that) {
case _CrpAppealRow() when $default != null:
return $default(_that.id,_that.status,_that.grounds,_that.decision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrpAppealRow implements CrpAppealRow {
  const _CrpAppealRow({required this.id, this.status = '', this.grounds = '', this.decision = ''});
  factory _CrpAppealRow.fromJson(Map<String, dynamic> json) => _$CrpAppealRowFromJson(json);

@override final  int id;
/// `pending`, `upheld`, `dismissed`.
@override@JsonKey() final  String status;
@override@JsonKey() final  String grounds;
@override@JsonKey() final  String decision;

/// Create a copy of CrpAppealRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrpAppealRowCopyWith<_CrpAppealRow> get copyWith => __$CrpAppealRowCopyWithImpl<_CrpAppealRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrpAppealRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrpAppealRow&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.grounds, grounds) || other.grounds == grounds)&&(identical(other.decision, decision) || other.decision == decision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,grounds,decision);
}

@override
String toString() {
    return 'CrpAppealRow(id: $id, status: $status, grounds: $grounds, decision: $decision)';
}


}

/// @nodoc
abstract mixin class _$CrpAppealRowCopyWith<$Res> implements $CrpAppealRowCopyWith<$Res> {
  factory _$CrpAppealRowCopyWith(_CrpAppealRow value, $Res Function(_CrpAppealRow) _then) = __$CrpAppealRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String status, String grounds, String decision
});




}
/// @nodoc
class __$CrpAppealRowCopyWithImpl<$Res>
    implements _$CrpAppealRowCopyWith<$Res> {
  __$CrpAppealRowCopyWithImpl(this._self, this._then);

  final _CrpAppealRow _self;
  final $Res Function(_CrpAppealRow) _then;

/// Create a copy of CrpAppealRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? grounds = null,Object? decision = null,}) {
  return _then(_CrpAppealRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,grounds: null == grounds ? _self.grounds : grounds // ignore: cast_nullable_to_non_nullable
as String,decision: null == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CrpCheck {

 bool get allowed; String? get code; String get detail; String? get fee;
/// Create a copy of CrpCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpCheckCopyWith<CrpCheck> get copyWith => _$CrpCheckCopyWithImpl<CrpCheck>(this as CrpCheck, _$identity);

  /// Serializes this CrpCheck to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrpCheck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpCheck&&(identical(other.allowed, _this.allowed) || other.allowed == _this.allowed)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.detail, _this.detail) || other.detail == _this.detail)&&(identical(other.fee, _this.fee) || other.fee == _this.fee));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrpCheck;
  return Object.hash(runtimeType,_this.allowed,_this.code,_this.detail,_this.fee);
}

@override
String toString() {
  final _this = this as CrpCheck;
  return 'CrpCheck(allowed: ${_this.allowed}, code: ${_this.code}, detail: ${_this.detail}, fee: ${_this.fee})';
}


}

/// @nodoc
abstract mixin class $CrpCheckCopyWith<$Res>  {
  factory $CrpCheckCopyWith(CrpCheck value, $Res Function(CrpCheck) _then) = _$CrpCheckCopyWithImpl;
@useResult
$Res call({
 bool allowed, String? code, String detail, String? fee
});




}
/// @nodoc
class _$CrpCheckCopyWithImpl<$Res>
    implements $CrpCheckCopyWith<$Res> {
  _$CrpCheckCopyWithImpl(this._self, this._then);

  final CrpCheck _self;
  final $Res Function(CrpCheck) _then;

/// Create a copy of CrpCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allowed = null,Object? code = freezed,Object? detail = null,Object? fee = freezed,}) {
  return _then(CrpCheck(
allowed: null == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as bool,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,fee: freezed == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrpCheck].
extension CrpCheckPatterns on CrpCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrpCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrpCheck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrpCheck value)  $default,){
final _that = this;
switch (_that) {
case _CrpCheck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrpCheck value)?  $default,){
final _that = this;
switch (_that) {
case _CrpCheck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool allowed,  String? code,  String detail,  String? fee)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrpCheck() when $default != null:
return $default(_that.allowed,_that.code,_that.detail,_that.fee);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool allowed,  String? code,  String detail,  String? fee)  $default,) {final _that = this;
switch (_that) {
case _CrpCheck():
return $default(_that.allowed,_that.code,_that.detail,_that.fee);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool allowed,  String? code,  String detail,  String? fee)?  $default,) {final _that = this;
switch (_that) {
case _CrpCheck() when $default != null:
return $default(_that.allowed,_that.code,_that.detail,_that.fee);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrpCheck implements CrpCheck {
  const _CrpCheck({this.allowed = false, this.code, this.detail = '', this.fee});
  factory _CrpCheck.fromJson(Map<String, dynamic> json) => _$CrpCheckFromJson(json);

@override@JsonKey() final  bool allowed;
@override final  String? code;
@override@JsonKey() final  String detail;
@override final  String? fee;

/// Create a copy of CrpCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrpCheckCopyWith<_CrpCheck> get copyWith => __$CrpCheckCopyWithImpl<_CrpCheck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrpCheckToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrpCheck&&(identical(other.allowed, allowed) || other.allowed == allowed)&&(identical(other.code, code) || other.code == code)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.fee, fee) || other.fee == fee));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,allowed,code,detail,fee);
}

@override
String toString() {
    return 'CrpCheck(allowed: $allowed, code: $code, detail: $detail, fee: $fee)';
}


}

/// @nodoc
abstract mixin class _$CrpCheckCopyWith<$Res> implements $CrpCheckCopyWith<$Res> {
  factory _$CrpCheckCopyWith(_CrpCheck value, $Res Function(_CrpCheck) _then) = __$CrpCheckCopyWithImpl;
@override @useResult
$Res call({
 bool allowed, String? code, String detail, String? fee
});




}
/// @nodoc
class __$CrpCheckCopyWithImpl<$Res>
    implements _$CrpCheckCopyWith<$Res> {
  __$CrpCheckCopyWithImpl(this._self, this._then);

  final _CrpCheck _self;
  final $Res Function(_CrpCheck) _then;

/// Create a copy of CrpCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allowed = null,Object? code = freezed,Object? detail = null,Object? fee = freezed,}) {
  return _then(_CrpCheck(
allowed: null == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as bool,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,fee: freezed == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
