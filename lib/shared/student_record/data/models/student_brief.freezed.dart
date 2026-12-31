// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_brief.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GuardianBrief {

 String get name; String get relation; List<String> get contacts; bool get primary;
/// Create a copy of GuardianBrief
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuardianBriefCopyWith<GuardianBrief> get copyWith => _$GuardianBriefCopyWithImpl<GuardianBrief>(this as GuardianBrief, _$identity);

  /// Serializes this GuardianBrief to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GuardianBrief;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuardianBrief&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.relation, _this.relation) || other.relation == _this.relation)&&const DeepCollectionEquality().equals(other.contacts, _this.contacts)&&(identical(other.primary, _this.primary) || other.primary == _this.primary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GuardianBrief;
  return Object.hash(runtimeType,_this.name,_this.relation,const DeepCollectionEquality().hash(_this.contacts),_this.primary);
}

@override
String toString() {
  final _this = this as GuardianBrief;
  return 'GuardianBrief(name: ${_this.name}, relation: ${_this.relation}, contacts: ${_this.contacts}, primary: ${_this.primary})';
}


}

/// @nodoc
abstract mixin class $GuardianBriefCopyWith<$Res>  {
  factory $GuardianBriefCopyWith(GuardianBrief value, $Res Function(GuardianBrief) _then) = _$GuardianBriefCopyWithImpl;
@useResult
$Res call({
 String name, String relation, List<String> contacts, bool primary
});




}
/// @nodoc
class _$GuardianBriefCopyWithImpl<$Res>
    implements $GuardianBriefCopyWith<$Res> {
  _$GuardianBriefCopyWithImpl(this._self, this._then);

  final GuardianBrief _self;
  final $Res Function(GuardianBrief) _then;

/// Create a copy of GuardianBrief
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? relation = null,Object? contacts = null,Object? primary = null,}) {
  return _then(GuardianBrief(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,relation: null == relation ? _self.relation : relation // ignore: cast_nullable_to_non_nullable
as String,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<String>,primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GuardianBrief].
extension GuardianBriefPatterns on GuardianBrief {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuardianBrief value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuardianBrief() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuardianBrief value)  $default,){
final _that = this;
switch (_that) {
case _GuardianBrief():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuardianBrief value)?  $default,){
final _that = this;
switch (_that) {
case _GuardianBrief() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String relation,  List<String> contacts,  bool primary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuardianBrief() when $default != null:
return $default(_that.name,_that.relation,_that.contacts,_that.primary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String relation,  List<String> contacts,  bool primary)  $default,) {final _that = this;
switch (_that) {
case _GuardianBrief():
return $default(_that.name,_that.relation,_that.contacts,_that.primary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String relation,  List<String> contacts,  bool primary)?  $default,) {final _that = this;
switch (_that) {
case _GuardianBrief() when $default != null:
return $default(_that.name,_that.relation,_that.contacts,_that.primary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GuardianBrief implements GuardianBrief {
  const _GuardianBrief({this.name = '', this.relation = '',  List<String> contacts = const <String>[], this.primary = false}): _contacts = contacts;
  factory _GuardianBrief.fromJson(Map<String, dynamic> json) => _$GuardianBriefFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey() final  String relation;
 final  List<String> _contacts;
@override@JsonKey() List<String> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}

@override@JsonKey() final  bool primary;

/// Create a copy of GuardianBrief
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuardianBriefCopyWith<_GuardianBrief> get copyWith => __$GuardianBriefCopyWithImpl<_GuardianBrief>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuardianBriefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuardianBrief&&(identical(other.name, name) || other.name == name)&&(identical(other.relation, relation) || other.relation == relation)&&const DeepCollectionEquality().equals(other.contacts, _contacts)&&(identical(other.primary, primary) || other.primary == primary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,relation,const DeepCollectionEquality().hash(_contacts),primary);
}

@override
String toString() {
    return 'GuardianBrief(name: $name, relation: $relation, contacts: $contacts, primary: $primary)';
}


}

/// @nodoc
abstract mixin class _$GuardianBriefCopyWith<$Res> implements $GuardianBriefCopyWith<$Res> {
  factory _$GuardianBriefCopyWith(_GuardianBrief value, $Res Function(_GuardianBrief) _then) = __$GuardianBriefCopyWithImpl;
@override @useResult
$Res call({
 String name, String relation, List<String> contacts, bool primary
});




}
/// @nodoc
class __$GuardianBriefCopyWithImpl<$Res>
    implements _$GuardianBriefCopyWith<$Res> {
  __$GuardianBriefCopyWithImpl(this._self, this._then);

  final _GuardianBrief _self;
  final $Res Function(_GuardianBrief) _then;

/// Create a copy of GuardianBrief
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? relation = null,Object? contacts = null,Object? primary = null,}) {
  return _then(_GuardianBrief(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,relation: null == relation ? _self.relation : relation // ignore: cast_nullable_to_non_nullable
as String,contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<String>,primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$DisciplineBrief {

 int get count; int get open;
/// Create a copy of DisciplineBrief
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineBriefCopyWith<DisciplineBrief> get copyWith => _$DisciplineBriefCopyWithImpl<DisciplineBrief>(this as DisciplineBrief, _$identity);

  /// Serializes this DisciplineBrief to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DisciplineBrief;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineBrief&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.open, _this.open) || other.open == _this.open));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DisciplineBrief;
  return Object.hash(runtimeType,_this.count,_this.open);
}

@override
String toString() {
  final _this = this as DisciplineBrief;
  return 'DisciplineBrief(count: ${_this.count}, open: ${_this.open})';
}


}

/// @nodoc
abstract mixin class $DisciplineBriefCopyWith<$Res>  {
  factory $DisciplineBriefCopyWith(DisciplineBrief value, $Res Function(DisciplineBrief) _then) = _$DisciplineBriefCopyWithImpl;
@useResult
$Res call({
 int count, int open
});




}
/// @nodoc
class _$DisciplineBriefCopyWithImpl<$Res>
    implements $DisciplineBriefCopyWith<$Res> {
  _$DisciplineBriefCopyWithImpl(this._self, this._then);

  final DisciplineBrief _self;
  final $Res Function(DisciplineBrief) _then;

/// Create a copy of DisciplineBrief
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? open = null,}) {
  return _then(DisciplineBrief(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DisciplineBrief].
extension DisciplineBriefPatterns on DisciplineBrief {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisciplineBrief value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisciplineBrief() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisciplineBrief value)  $default,){
final _that = this;
switch (_that) {
case _DisciplineBrief():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisciplineBrief value)?  $default,){
final _that = this;
switch (_that) {
case _DisciplineBrief() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  int open)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisciplineBrief() when $default != null:
return $default(_that.count,_that.open);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  int open)  $default,) {final _that = this;
switch (_that) {
case _DisciplineBrief():
return $default(_that.count,_that.open);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  int open)?  $default,) {final _that = this;
switch (_that) {
case _DisciplineBrief() when $default != null:
return $default(_that.count,_that.open);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DisciplineBrief implements DisciplineBrief {
  const _DisciplineBrief({this.count = 0, this.open = 0});
  factory _DisciplineBrief.fromJson(Map<String, dynamic> json) => _$DisciplineBriefFromJson(json);

@override@JsonKey() final  int count;
@override@JsonKey() final  int open;

/// Create a copy of DisciplineBrief
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisciplineBriefCopyWith<_DisciplineBrief> get copyWith => __$DisciplineBriefCopyWithImpl<_DisciplineBrief>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisciplineBriefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisciplineBrief&&(identical(other.count, count) || other.count == count)&&(identical(other.open, open) || other.open == open));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,open);
}

@override
String toString() {
    return 'DisciplineBrief(count: $count, open: $open)';
}


}

/// @nodoc
abstract mixin class _$DisciplineBriefCopyWith<$Res> implements $DisciplineBriefCopyWith<$Res> {
  factory _$DisciplineBriefCopyWith(_DisciplineBrief value, $Res Function(_DisciplineBrief) _then) = __$DisciplineBriefCopyWithImpl;
@override @useResult
$Res call({
 int count, int open
});




}
/// @nodoc
class __$DisciplineBriefCopyWithImpl<$Res>
    implements _$DisciplineBriefCopyWith<$Res> {
  __$DisciplineBriefCopyWithImpl(this._self, this._then);

  final _DisciplineBrief _self;
  final $Res Function(_DisciplineBrief) _then;

/// Create a copy of DisciplineBrief
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? open = null,}) {
  return _then(_DisciplineBrief(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FeesBrief {

 String get currency; num get billed; num get paid; num get outstanding;
/// Create a copy of FeesBrief
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeesBriefCopyWith<FeesBrief> get copyWith => _$FeesBriefCopyWithImpl<FeesBrief>(this as FeesBrief, _$identity);

  /// Serializes this FeesBrief to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeesBrief;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeesBrief&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.billed, _this.billed) || other.billed == _this.billed)&&(identical(other.paid, _this.paid) || other.paid == _this.paid)&&(identical(other.outstanding, _this.outstanding) || other.outstanding == _this.outstanding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeesBrief;
  return Object.hash(runtimeType,_this.currency,_this.billed,_this.paid,_this.outstanding);
}

@override
String toString() {
  final _this = this as FeesBrief;
  return 'FeesBrief(currency: ${_this.currency}, billed: ${_this.billed}, paid: ${_this.paid}, outstanding: ${_this.outstanding})';
}


}

/// @nodoc
abstract mixin class $FeesBriefCopyWith<$Res>  {
  factory $FeesBriefCopyWith(FeesBrief value, $Res Function(FeesBrief) _then) = _$FeesBriefCopyWithImpl;
@useResult
$Res call({
 String currency, num billed, num paid, num outstanding
});




}
/// @nodoc
class _$FeesBriefCopyWithImpl<$Res>
    implements $FeesBriefCopyWith<$Res> {
  _$FeesBriefCopyWithImpl(this._self, this._then);

  final FeesBrief _self;
  final $Res Function(FeesBrief) _then;

/// Create a copy of FeesBrief
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currency = null,Object? billed = null,Object? paid = null,Object? outstanding = null,}) {
  return _then(FeesBrief(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billed: null == billed ? _self.billed : billed // ignore: cast_nullable_to_non_nullable
as num,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as num,outstanding: null == outstanding ? _self.outstanding : outstanding // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [FeesBrief].
extension FeesBriefPatterns on FeesBrief {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeesBrief value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeesBrief() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeesBrief value)  $default,){
final _that = this;
switch (_that) {
case _FeesBrief():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeesBrief value)?  $default,){
final _that = this;
switch (_that) {
case _FeesBrief() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currency,  num billed,  num paid,  num outstanding)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeesBrief() when $default != null:
return $default(_that.currency,_that.billed,_that.paid,_that.outstanding);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currency,  num billed,  num paid,  num outstanding)  $default,) {final _that = this;
switch (_that) {
case _FeesBrief():
return $default(_that.currency,_that.billed,_that.paid,_that.outstanding);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currency,  num billed,  num paid,  num outstanding)?  $default,) {final _that = this;
switch (_that) {
case _FeesBrief() when $default != null:
return $default(_that.currency,_that.billed,_that.paid,_that.outstanding);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeesBrief implements FeesBrief {
  const _FeesBrief({this.currency = 'PKR', this.billed = 0, this.paid = 0, this.outstanding = 0});
  factory _FeesBrief.fromJson(Map<String, dynamic> json) => _$FeesBriefFromJson(json);

@override@JsonKey() final  String currency;
@override@JsonKey() final  num billed;
@override@JsonKey() final  num paid;
@override@JsonKey() final  num outstanding;

/// Create a copy of FeesBrief
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeesBriefCopyWith<_FeesBrief> get copyWith => __$FeesBriefCopyWithImpl<_FeesBrief>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeesBriefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeesBrief&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billed, billed) || other.billed == billed)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.outstanding, outstanding) || other.outstanding == outstanding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currency,billed,paid,outstanding);
}

@override
String toString() {
    return 'FeesBrief(currency: $currency, billed: $billed, paid: $paid, outstanding: $outstanding)';
}


}

/// @nodoc
abstract mixin class _$FeesBriefCopyWith<$Res> implements $FeesBriefCopyWith<$Res> {
  factory _$FeesBriefCopyWith(_FeesBrief value, $Res Function(_FeesBrief) _then) = __$FeesBriefCopyWithImpl;
@override @useResult
$Res call({
 String currency, num billed, num paid, num outstanding
});




}
/// @nodoc
class __$FeesBriefCopyWithImpl<$Res>
    implements _$FeesBriefCopyWith<$Res> {
  __$FeesBriefCopyWithImpl(this._self, this._then);

  final _FeesBrief _self;
  final $Res Function(_FeesBrief) _then;

/// Create a copy of FeesBrief
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currency = null,Object? billed = null,Object? paid = null,Object? outstanding = null,}) {
  return _then(_FeesBrief(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billed: null == billed ? _self.billed : billed // ignore: cast_nullable_to_non_nullable
as num,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as num,outstanding: null == outstanding ? _self.outstanding : outstanding // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$StudentBrief {

 int get id;@JsonKey(name: 'std_id') String get stdId;@JsonKey(name: 'full_name') String get fullName; String? get avatar; String get status; String get gender;@JsonKey(name: 'campus_name') String get campusName; List<GuardianBrief> get guardians; List<String> get alerts; AttendanceStanding? get attendance;/// The student's own phone numbers and emails.
 List<String> get contacts;/// Discipline records (the 360's `discipline` section; `null` when it
/// was not asked for or the viewer may not see it).
 DisciplineBrief? get discipline;/// The fee account (the 360's `fees` section, likewise).
 FeesBrief? get fees;/// Portal frozen by their counsellor; only sent to those who may read
/// counselling (`counselling/marks/`).
 bool get frozen;/// A Counselling flag in force, likewise.
 bool get flagged;
/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentBriefCopyWith<StudentBrief> get copyWith => _$StudentBriefCopyWithImpl<StudentBrief>(this as StudentBrief, _$identity);

  /// Serializes this StudentBrief to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentBrief;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentBrief&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.campusName, _this.campusName) || other.campusName == _this.campusName)&&const DeepCollectionEquality().equals(other.guardians, _this.guardians)&&const DeepCollectionEquality().equals(other.alerts, _this.alerts)&&(identical(other.attendance, _this.attendance) || other.attendance == _this.attendance)&&const DeepCollectionEquality().equals(other.contacts, _this.contacts)&&(identical(other.discipline, _this.discipline) || other.discipline == _this.discipline)&&(identical(other.fees, _this.fees) || other.fees == _this.fees)&&(identical(other.frozen, _this.frozen) || other.frozen == _this.frozen)&&(identical(other.flagged, _this.flagged) || other.flagged == _this.flagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentBrief;
  return Object.hash(runtimeType,_this.id,_this.stdId,_this.fullName,_this.avatar,_this.status,_this.gender,_this.campusName,const DeepCollectionEquality().hash(_this.guardians),const DeepCollectionEquality().hash(_this.alerts),_this.attendance,const DeepCollectionEquality().hash(_this.contacts),_this.discipline,_this.fees,_this.frozen,_this.flagged);
}

@override
String toString() {
  final _this = this as StudentBrief;
  return 'StudentBrief(id: ${_this.id}, stdId: ${_this.stdId}, fullName: ${_this.fullName}, avatar: ${_this.avatar}, status: ${_this.status}, gender: ${_this.gender}, campusName: ${_this.campusName}, guardians: ${_this.guardians}, alerts: ${_this.alerts}, attendance: ${_this.attendance}, contacts: ${_this.contacts}, discipline: ${_this.discipline}, fees: ${_this.fees}, frozen: ${_this.frozen}, flagged: ${_this.flagged})';
}


}

/// @nodoc
abstract mixin class $StudentBriefCopyWith<$Res>  {
  factory $StudentBriefCopyWith(StudentBrief value, $Res Function(StudentBrief) _then) = _$StudentBriefCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'full_name') String fullName, String? avatar, String status, String gender,@JsonKey(name: 'campus_name') String campusName, List<GuardianBrief> guardians, List<String> alerts, AttendanceStanding? attendance, List<String> contacts, DisciplineBrief? discipline, FeesBrief? fees, bool frozen, bool flagged
});


$AttendanceStandingCopyWith<$Res>? get attendance;$DisciplineBriefCopyWith<$Res>? get discipline;$FeesBriefCopyWith<$Res>? get fees;

}
/// @nodoc
class _$StudentBriefCopyWithImpl<$Res>
    implements $StudentBriefCopyWith<$Res> {
  _$StudentBriefCopyWithImpl(this._self, this._then);

  final StudentBrief _self;
  final $Res Function(StudentBrief) _then;

/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stdId = null,Object? fullName = null,Object? avatar = freezed,Object? status = null,Object? gender = null,Object? campusName = null,Object? guardians = null,Object? alerts = null,Object? attendance = freezed,Object? contacts = null,Object? discipline = freezed,Object? fees = freezed,Object? frozen = null,Object? flagged = null,}) {
  return _then(StudentBrief(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,campusName: null == campusName ? _self.campusName : campusName // ignore: cast_nullable_to_non_nullable
as String,guardians: null == guardians ? _self.guardians : guardians // ignore: cast_nullable_to_non_nullable
as List<GuardianBrief>,alerts: null == alerts ? _self.alerts : alerts // ignore: cast_nullable_to_non_nullable
as List<String>,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as AttendanceStanding?,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<String>,discipline: freezed == discipline ? _self.discipline : discipline // ignore: cast_nullable_to_non_nullable
as DisciplineBrief?,fees: freezed == fees ? _self.fees : fees // ignore: cast_nullable_to_non_nullable
as FeesBrief?,frozen: null == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as bool,flagged: null == flagged ? _self.flagged : flagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceStandingCopyWith<$Res>? get attendance {
    if (_self.attendance == null) {
    return null;
  }

  return $AttendanceStandingCopyWith<$Res>(_self.attendance!, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisciplineBriefCopyWith<$Res>? get discipline {
    if (_self.discipline == null) {
    return null;
  }

  return $DisciplineBriefCopyWith<$Res>(_self.discipline!, (value) {
    return _then(_self.copyWith(discipline: value));
  });
}/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeesBriefCopyWith<$Res>? get fees {
    if (_self.fees == null) {
    return null;
  }

  return $FeesBriefCopyWith<$Res>(_self.fees!, (value) {
    return _then(_self.copyWith(fees: value));
  });
}
}


/// Adds pattern-matching-related methods to [StudentBrief].
extension StudentBriefPatterns on StudentBrief {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentBrief value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentBrief() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentBrief value)  $default,){
final _that = this;
switch (_that) {
case _StudentBrief():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentBrief value)?  $default,){
final _that = this;
switch (_that) {
case _StudentBrief() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName,  String? avatar,  String status,  String gender, @JsonKey(name: 'campus_name')  String campusName,  List<GuardianBrief> guardians,  List<String> alerts,  AttendanceStanding? attendance,  List<String> contacts,  DisciplineBrief? discipline,  FeesBrief? fees,  bool frozen,  bool flagged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentBrief() when $default != null:
return $default(_that.id,_that.stdId,_that.fullName,_that.avatar,_that.status,_that.gender,_that.campusName,_that.guardians,_that.alerts,_that.attendance,_that.contacts,_that.discipline,_that.fees,_that.frozen,_that.flagged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName,  String? avatar,  String status,  String gender, @JsonKey(name: 'campus_name')  String campusName,  List<GuardianBrief> guardians,  List<String> alerts,  AttendanceStanding? attendance,  List<String> contacts,  DisciplineBrief? discipline,  FeesBrief? fees,  bool frozen,  bool flagged)  $default,) {final _that = this;
switch (_that) {
case _StudentBrief():
return $default(_that.id,_that.stdId,_that.fullName,_that.avatar,_that.status,_that.gender,_that.campusName,_that.guardians,_that.alerts,_that.attendance,_that.contacts,_that.discipline,_that.fees,_that.frozen,_that.flagged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName,  String? avatar,  String status,  String gender, @JsonKey(name: 'campus_name')  String campusName,  List<GuardianBrief> guardians,  List<String> alerts,  AttendanceStanding? attendance,  List<String> contacts,  DisciplineBrief? discipline,  FeesBrief? fees,  bool frozen,  bool flagged)?  $default,) {final _that = this;
switch (_that) {
case _StudentBrief() when $default != null:
return $default(_that.id,_that.stdId,_that.fullName,_that.avatar,_that.status,_that.gender,_that.campusName,_that.guardians,_that.alerts,_that.attendance,_that.contacts,_that.discipline,_that.fees,_that.frozen,_that.flagged);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentBrief implements StudentBrief {
  const _StudentBrief({required this.id, @JsonKey(name: 'std_id') this.stdId = '', @JsonKey(name: 'full_name') this.fullName = '', this.avatar, this.status = '', this.gender = '', @JsonKey(name: 'campus_name') this.campusName = '',  List<GuardianBrief> guardians = const <GuardianBrief>[],  List<String> alerts = const <String>[], this.attendance,  List<String> contacts = const <String>[], this.discipline, this.fees, this.frozen = false, this.flagged = false}): _guardians = guardians,_alerts = alerts,_contacts = contacts;
  factory _StudentBrief.fromJson(Map<String, dynamic> json) => _$StudentBriefFromJson(json);

@override final  int id;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey(name: 'full_name') final  String fullName;
@override final  String? avatar;
@override@JsonKey() final  String status;
@override@JsonKey() final  String gender;
@override@JsonKey(name: 'campus_name') final  String campusName;
 final  List<GuardianBrief> _guardians;
@override@JsonKey() List<GuardianBrief> get guardians {
  if (_guardians is EqualUnmodifiableListView) return _guardians;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_guardians);
}

 final  List<String> _alerts;
@override@JsonKey() List<String> get alerts {
  if (_alerts is EqualUnmodifiableListView) return _alerts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alerts);
}

@override final  AttendanceStanding? attendance;
/// The student's own phone numbers and emails.
 final  List<String> _contacts;
/// The student's own phone numbers and emails.
@override@JsonKey() List<String> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}

/// Discipline records (the 360's `discipline` section; `null` when it
/// was not asked for or the viewer may not see it).
@override final  DisciplineBrief? discipline;
/// The fee account (the 360's `fees` section, likewise).
@override final  FeesBrief? fees;
/// Portal frozen by their counsellor; only sent to those who may read
/// counselling (`counselling/marks/`).
@override@JsonKey() final  bool frozen;
/// A Counselling flag in force, likewise.
@override@JsonKey() final  bool flagged;

/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentBriefCopyWith<_StudentBrief> get copyWith => __$StudentBriefCopyWithImpl<_StudentBrief>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentBriefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentBrief&&(identical(other.id, id) || other.id == id)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.status, status) || other.status == status)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.campusName, campusName) || other.campusName == campusName)&&const DeepCollectionEquality().equals(other.guardians, _guardians)&&const DeepCollectionEquality().equals(other.alerts, _alerts)&&(identical(other.attendance, attendance) || other.attendance == attendance)&&const DeepCollectionEquality().equals(other.contacts, _contacts)&&(identical(other.discipline, discipline) || other.discipline == discipline)&&(identical(other.fees, fees) || other.fees == fees)&&(identical(other.frozen, frozen) || other.frozen == frozen)&&(identical(other.flagged, flagged) || other.flagged == flagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,stdId,fullName,avatar,status,gender,campusName,const DeepCollectionEquality().hash(_guardians),const DeepCollectionEquality().hash(_alerts),attendance,const DeepCollectionEquality().hash(_contacts),discipline,fees,frozen,flagged);
}

@override
String toString() {
    return 'StudentBrief(id: $id, stdId: $stdId, fullName: $fullName, avatar: $avatar, status: $status, gender: $gender, campusName: $campusName, guardians: $guardians, alerts: $alerts, attendance: $attendance, contacts: $contacts, discipline: $discipline, fees: $fees, frozen: $frozen, flagged: $flagged)';
}


}

/// @nodoc
abstract mixin class _$StudentBriefCopyWith<$Res> implements $StudentBriefCopyWith<$Res> {
  factory _$StudentBriefCopyWith(_StudentBrief value, $Res Function(_StudentBrief) _then) = __$StudentBriefCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'full_name') String fullName, String? avatar, String status, String gender,@JsonKey(name: 'campus_name') String campusName, List<GuardianBrief> guardians, List<String> alerts, AttendanceStanding? attendance, List<String> contacts, DisciplineBrief? discipline, FeesBrief? fees, bool frozen, bool flagged
});


@override $AttendanceStandingCopyWith<$Res>? get attendance;@override $DisciplineBriefCopyWith<$Res>? get discipline;@override $FeesBriefCopyWith<$Res>? get fees;

}
/// @nodoc
class __$StudentBriefCopyWithImpl<$Res>
    implements _$StudentBriefCopyWith<$Res> {
  __$StudentBriefCopyWithImpl(this._self, this._then);

  final _StudentBrief _self;
  final $Res Function(_StudentBrief) _then;

/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stdId = null,Object? fullName = null,Object? avatar = freezed,Object? status = null,Object? gender = null,Object? campusName = null,Object? guardians = null,Object? alerts = null,Object? attendance = freezed,Object? contacts = null,Object? discipline = freezed,Object? fees = freezed,Object? frozen = null,Object? flagged = null,}) {
  return _then(_StudentBrief(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,campusName: null == campusName ? _self.campusName : campusName // ignore: cast_nullable_to_non_nullable
as String,guardians: null == guardians ? _self._guardians : guardians // ignore: cast_nullable_to_non_nullable
as List<GuardianBrief>,alerts: null == alerts ? _self._alerts : alerts // ignore: cast_nullable_to_non_nullable
as List<String>,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as AttendanceStanding?,contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<String>,discipline: freezed == discipline ? _self.discipline : discipline // ignore: cast_nullable_to_non_nullable
as DisciplineBrief?,fees: freezed == fees ? _self.fees : fees // ignore: cast_nullable_to_non_nullable
as FeesBrief?,frozen: null == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as bool,flagged: null == flagged ? _self.flagged : flagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceStandingCopyWith<$Res>? get attendance {
    if (_self.attendance == null) {
    return null;
  }

  return $AttendanceStandingCopyWith<$Res>(_self.attendance!, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisciplineBriefCopyWith<$Res>? get discipline {
    if (_self.discipline == null) {
    return null;
  }

  return $DisciplineBriefCopyWith<$Res>(_self.discipline!, (value) {
    return _then(_self.copyWith(discipline: value));
  });
}/// Create a copy of StudentBrief
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeesBriefCopyWith<$Res>? get fees {
    if (_self.fees == null) {
    return null;
  }

  return $FeesBriefCopyWith<$Res>(_self.fees!, (value) {
    return _then(_self.copyWith(fees: value));
  });
}
}

// dart format on
