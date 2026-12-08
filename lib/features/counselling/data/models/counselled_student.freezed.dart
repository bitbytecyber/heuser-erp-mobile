// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'counselled_student.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ThresholdFlag {

 int get level; String? get course; double get percent;
/// Create a copy of ThresholdFlag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThresholdFlagCopyWith<ThresholdFlag> get copyWith => _$ThresholdFlagCopyWithImpl<ThresholdFlag>(this as ThresholdFlag, _$identity);

  /// Serializes this ThresholdFlag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ThresholdFlag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThresholdFlag&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.percent, _this.percent) || other.percent == _this.percent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ThresholdFlag;
  return Object.hash(runtimeType,_this.level,_this.course,_this.percent);
}

@override
String toString() {
  final _this = this as ThresholdFlag;
  return 'ThresholdFlag(level: ${_this.level}, course: ${_this.course}, percent: ${_this.percent})';
}


}

/// @nodoc
abstract mixin class $ThresholdFlagCopyWith<$Res>  {
  factory $ThresholdFlagCopyWith(ThresholdFlag value, $Res Function(ThresholdFlag) _then) = _$ThresholdFlagCopyWithImpl;
@useResult
$Res call({
 int level, String? course, double percent
});




}
/// @nodoc
class _$ThresholdFlagCopyWithImpl<$Res>
    implements $ThresholdFlagCopyWith<$Res> {
  _$ThresholdFlagCopyWithImpl(this._self, this._then);

  final ThresholdFlag _self;
  final $Res Function(ThresholdFlag) _then;

/// Create a copy of ThresholdFlag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? course = freezed,Object? percent = null,}) {
  return _then(ThresholdFlag(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as String?,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ThresholdFlag].
extension ThresholdFlagPatterns on ThresholdFlag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ThresholdFlag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ThresholdFlag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ThresholdFlag value)  $default,){
final _that = this;
switch (_that) {
case _ThresholdFlag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ThresholdFlag value)?  $default,){
final _that = this;
switch (_that) {
case _ThresholdFlag() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int level,  String? course,  double percent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ThresholdFlag() when $default != null:
return $default(_that.level,_that.course,_that.percent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int level,  String? course,  double percent)  $default,) {final _that = this;
switch (_that) {
case _ThresholdFlag():
return $default(_that.level,_that.course,_that.percent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int level,  String? course,  double percent)?  $default,) {final _that = this;
switch (_that) {
case _ThresholdFlag() when $default != null:
return $default(_that.level,_that.course,_that.percent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ThresholdFlag implements ThresholdFlag {
  const _ThresholdFlag({this.level = 0, this.course, this.percent = 0});
  factory _ThresholdFlag.fromJson(Map<String, dynamic> json) => _$ThresholdFlagFromJson(json);

@override@JsonKey() final  int level;
@override final  String? course;
@override@JsonKey() final  double percent;

/// Create a copy of ThresholdFlag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ThresholdFlagCopyWith<_ThresholdFlag> get copyWith => __$ThresholdFlagCopyWithImpl<_ThresholdFlag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ThresholdFlagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThresholdFlag&&(identical(other.level, level) || other.level == level)&&(identical(other.course, course) || other.course == course)&&(identical(other.percent, percent) || other.percent == percent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,level,course,percent);
}

@override
String toString() {
    return 'ThresholdFlag(level: $level, course: $course, percent: $percent)';
}


}

/// @nodoc
abstract mixin class _$ThresholdFlagCopyWith<$Res> implements $ThresholdFlagCopyWith<$Res> {
  factory _$ThresholdFlagCopyWith(_ThresholdFlag value, $Res Function(_ThresholdFlag) _then) = __$ThresholdFlagCopyWithImpl;
@override @useResult
$Res call({
 int level, String? course, double percent
});




}
/// @nodoc
class __$ThresholdFlagCopyWithImpl<$Res>
    implements _$ThresholdFlagCopyWith<$Res> {
  __$ThresholdFlagCopyWithImpl(this._self, this._then);

  final _ThresholdFlag _self;
  final $Res Function(_ThresholdFlag) _then;

/// Create a copy of ThresholdFlag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? course = freezed,Object? percent = null,}) {
  return _then(_ThresholdFlag(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as String?,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$CounsellingFlag {

 int get id; String get note; String? get since;
/// Create a copy of CounsellingFlag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounsellingFlagCopyWith<CounsellingFlag> get copyWith => _$CounsellingFlagCopyWithImpl<CounsellingFlag>(this as CounsellingFlag, _$identity);

  /// Serializes this CounsellingFlag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CounsellingFlag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingFlag&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.since, _this.since) || other.since == _this.since));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CounsellingFlag;
  return Object.hash(runtimeType,_this.id,_this.note,_this.since);
}

@override
String toString() {
  final _this = this as CounsellingFlag;
  return 'CounsellingFlag(id: ${_this.id}, note: ${_this.note}, since: ${_this.since})';
}


}

/// @nodoc
abstract mixin class $CounsellingFlagCopyWith<$Res>  {
  factory $CounsellingFlagCopyWith(CounsellingFlag value, $Res Function(CounsellingFlag) _then) = _$CounsellingFlagCopyWithImpl;
@useResult
$Res call({
 int id, String note, String? since
});




}
/// @nodoc
class _$CounsellingFlagCopyWithImpl<$Res>
    implements $CounsellingFlagCopyWith<$Res> {
  _$CounsellingFlagCopyWithImpl(this._self, this._then);

  final CounsellingFlag _self;
  final $Res Function(CounsellingFlag) _then;

/// Create a copy of CounsellingFlag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? note = null,Object? since = freezed,}) {
  return _then(CounsellingFlag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CounsellingFlag].
extension CounsellingFlagPatterns on CounsellingFlag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CounsellingFlag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CounsellingFlag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CounsellingFlag value)  $default,){
final _that = this;
switch (_that) {
case _CounsellingFlag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CounsellingFlag value)?  $default,){
final _that = this;
switch (_that) {
case _CounsellingFlag() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String note,  String? since)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CounsellingFlag() when $default != null:
return $default(_that.id,_that.note,_that.since);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String note,  String? since)  $default,) {final _that = this;
switch (_that) {
case _CounsellingFlag():
return $default(_that.id,_that.note,_that.since);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String note,  String? since)?  $default,) {final _that = this;
switch (_that) {
case _CounsellingFlag() when $default != null:
return $default(_that.id,_that.note,_that.since);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CounsellingFlag implements CounsellingFlag {
  const _CounsellingFlag({this.id = 0, this.note = '', this.since});
  factory _CounsellingFlag.fromJson(Map<String, dynamic> json) => _$CounsellingFlagFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  String note;
@override final  String? since;

/// Create a copy of CounsellingFlag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CounsellingFlagCopyWith<_CounsellingFlag> get copyWith => __$CounsellingFlagCopyWithImpl<_CounsellingFlag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CounsellingFlagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CounsellingFlag&&(identical(other.id, id) || other.id == id)&&(identical(other.note, note) || other.note == note)&&(identical(other.since, since) || other.since == since));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,note,since);
}

@override
String toString() {
    return 'CounsellingFlag(id: $id, note: $note, since: $since)';
}


}

/// @nodoc
abstract mixin class _$CounsellingFlagCopyWith<$Res> implements $CounsellingFlagCopyWith<$Res> {
  factory _$CounsellingFlagCopyWith(_CounsellingFlag value, $Res Function(_CounsellingFlag) _then) = __$CounsellingFlagCopyWithImpl;
@override @useResult
$Res call({
 int id, String note, String? since
});




}
/// @nodoc
class __$CounsellingFlagCopyWithImpl<$Res>
    implements _$CounsellingFlagCopyWith<$Res> {
  __$CounsellingFlagCopyWithImpl(this._self, this._then);

  final _CounsellingFlag _self;
  final $Res Function(_CounsellingFlag) _then;

/// Create a copy of CounsellingFlag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? note = null,Object? since = freezed,}) {
  return _then(_CounsellingFlag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FreezeMark {

 int get id; String get reason; String? get since;@JsonKey(name: 'review_on') String? get reviewOn;
/// Create a copy of FreezeMark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FreezeMarkCopyWith<FreezeMark> get copyWith => _$FreezeMarkCopyWithImpl<FreezeMark>(this as FreezeMark, _$identity);

  /// Serializes this FreezeMark to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FreezeMark;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreezeMark&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.since, _this.since) || other.since == _this.since)&&(identical(other.reviewOn, _this.reviewOn) || other.reviewOn == _this.reviewOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FreezeMark;
  return Object.hash(runtimeType,_this.id,_this.reason,_this.since,_this.reviewOn);
}

@override
String toString() {
  final _this = this as FreezeMark;
  return 'FreezeMark(id: ${_this.id}, reason: ${_this.reason}, since: ${_this.since}, reviewOn: ${_this.reviewOn})';
}


}

/// @nodoc
abstract mixin class $FreezeMarkCopyWith<$Res>  {
  factory $FreezeMarkCopyWith(FreezeMark value, $Res Function(FreezeMark) _then) = _$FreezeMarkCopyWithImpl;
@useResult
$Res call({
 int id, String reason, String? since,@JsonKey(name: 'review_on') String? reviewOn
});




}
/// @nodoc
class _$FreezeMarkCopyWithImpl<$Res>
    implements $FreezeMarkCopyWith<$Res> {
  _$FreezeMarkCopyWithImpl(this._self, this._then);

  final FreezeMark _self;
  final $Res Function(FreezeMark) _then;

/// Create a copy of FreezeMark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reason = null,Object? since = freezed,Object? reviewOn = freezed,}) {
  return _then(FreezeMark(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,reviewOn: freezed == reviewOn ? _self.reviewOn : reviewOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FreezeMark].
extension FreezeMarkPatterns on FreezeMark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FreezeMark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FreezeMark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FreezeMark value)  $default,){
final _that = this;
switch (_that) {
case _FreezeMark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FreezeMark value)?  $default,){
final _that = this;
switch (_that) {
case _FreezeMark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String reason,  String? since, @JsonKey(name: 'review_on')  String? reviewOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FreezeMark() when $default != null:
return $default(_that.id,_that.reason,_that.since,_that.reviewOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String reason,  String? since, @JsonKey(name: 'review_on')  String? reviewOn)  $default,) {final _that = this;
switch (_that) {
case _FreezeMark():
return $default(_that.id,_that.reason,_that.since,_that.reviewOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String reason,  String? since, @JsonKey(name: 'review_on')  String? reviewOn)?  $default,) {final _that = this;
switch (_that) {
case _FreezeMark() when $default != null:
return $default(_that.id,_that.reason,_that.since,_that.reviewOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FreezeMark implements FreezeMark {
  const _FreezeMark({required this.id, this.reason = '', this.since, @JsonKey(name: 'review_on') this.reviewOn});
  factory _FreezeMark.fromJson(Map<String, dynamic> json) => _$FreezeMarkFromJson(json);

@override final  int id;
@override@JsonKey() final  String reason;
@override final  String? since;
@override@JsonKey(name: 'review_on') final  String? reviewOn;

/// Create a copy of FreezeMark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FreezeMarkCopyWith<_FreezeMark> get copyWith => __$FreezeMarkCopyWithImpl<_FreezeMark>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FreezeMarkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FreezeMark&&(identical(other.id, id) || other.id == id)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.since, since) || other.since == since)&&(identical(other.reviewOn, reviewOn) || other.reviewOn == reviewOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,reason,since,reviewOn);
}

@override
String toString() {
    return 'FreezeMark(id: $id, reason: $reason, since: $since, reviewOn: $reviewOn)';
}


}

/// @nodoc
abstract mixin class _$FreezeMarkCopyWith<$Res> implements $FreezeMarkCopyWith<$Res> {
  factory _$FreezeMarkCopyWith(_FreezeMark value, $Res Function(_FreezeMark) _then) = __$FreezeMarkCopyWithImpl;
@override @useResult
$Res call({
 int id, String reason, String? since,@JsonKey(name: 'review_on') String? reviewOn
});




}
/// @nodoc
class __$FreezeMarkCopyWithImpl<$Res>
    implements _$FreezeMarkCopyWith<$Res> {
  __$FreezeMarkCopyWithImpl(this._self, this._then);

  final _FreezeMark _self;
  final $Res Function(_FreezeMark) _then;

/// Create a copy of FreezeMark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reason = null,Object? since = freezed,Object? reviewOn = freezed,}) {
  return _then(_FreezeMark(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,reviewOn: freezed == reviewOn ? _self.reviewOn : reviewOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RecommendationMark {

 int get id; String get wants; String? get since;
/// Create a copy of RecommendationMark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendationMarkCopyWith<RecommendationMark> get copyWith => _$RecommendationMarkCopyWithImpl<RecommendationMark>(this as RecommendationMark, _$identity);

  /// Serializes this RecommendationMark to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecommendationMark;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecommendationMark&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.wants, _this.wants) || other.wants == _this.wants)&&(identical(other.since, _this.since) || other.since == _this.since));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecommendationMark;
  return Object.hash(runtimeType,_this.id,_this.wants,_this.since);
}

@override
String toString() {
  final _this = this as RecommendationMark;
  return 'RecommendationMark(id: ${_this.id}, wants: ${_this.wants}, since: ${_this.since})';
}


}

/// @nodoc
abstract mixin class $RecommendationMarkCopyWith<$Res>  {
  factory $RecommendationMarkCopyWith(RecommendationMark value, $Res Function(RecommendationMark) _then) = _$RecommendationMarkCopyWithImpl;
@useResult
$Res call({
 int id, String wants, String? since
});




}
/// @nodoc
class _$RecommendationMarkCopyWithImpl<$Res>
    implements $RecommendationMarkCopyWith<$Res> {
  _$RecommendationMarkCopyWithImpl(this._self, this._then);

  final RecommendationMark _self;
  final $Res Function(RecommendationMark) _then;

/// Create a copy of RecommendationMark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? wants = null,Object? since = freezed,}) {
  return _then(RecommendationMark(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,wants: null == wants ? _self.wants : wants // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecommendationMark].
extension RecommendationMarkPatterns on RecommendationMark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecommendationMark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecommendationMark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecommendationMark value)  $default,){
final _that = this;
switch (_that) {
case _RecommendationMark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecommendationMark value)?  $default,){
final _that = this;
switch (_that) {
case _RecommendationMark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String wants,  String? since)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecommendationMark() when $default != null:
return $default(_that.id,_that.wants,_that.since);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String wants,  String? since)  $default,) {final _that = this;
switch (_that) {
case _RecommendationMark():
return $default(_that.id,_that.wants,_that.since);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String wants,  String? since)?  $default,) {final _that = this;
switch (_that) {
case _RecommendationMark() when $default != null:
return $default(_that.id,_that.wants,_that.since);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecommendationMark implements RecommendationMark {
  const _RecommendationMark({required this.id, this.wants = '', this.since});
  factory _RecommendationMark.fromJson(Map<String, dynamic> json) => _$RecommendationMarkFromJson(json);

@override final  int id;
@override@JsonKey() final  String wants;
@override final  String? since;

/// Create a copy of RecommendationMark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendationMarkCopyWith<_RecommendationMark> get copyWith => __$RecommendationMarkCopyWithImpl<_RecommendationMark>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecommendationMarkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecommendationMark&&(identical(other.id, id) || other.id == id)&&(identical(other.wants, wants) || other.wants == wants)&&(identical(other.since, since) || other.since == since));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,wants,since);
}

@override
String toString() {
    return 'RecommendationMark(id: $id, wants: $wants, since: $since)';
}


}

/// @nodoc
abstract mixin class _$RecommendationMarkCopyWith<$Res> implements $RecommendationMarkCopyWith<$Res> {
  factory _$RecommendationMarkCopyWith(_RecommendationMark value, $Res Function(_RecommendationMark) _then) = __$RecommendationMarkCopyWithImpl;
@override @useResult
$Res call({
 int id, String wants, String? since
});




}
/// @nodoc
class __$RecommendationMarkCopyWithImpl<$Res>
    implements _$RecommendationMarkCopyWith<$Res> {
  __$RecommendationMarkCopyWithImpl(this._self, this._then);

  final _RecommendationMark _self;
  final $Res Function(_RecommendationMark) _then;

/// Create a copy of RecommendationMark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? wants = null,Object? since = freezed,}) {
  return _then(_RecommendationMark(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,wants: null == wants ? _self.wants : wants // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CounselledStudent {

 int get student; String get name;@JsonKey(name: 'std_id') String get stdId; String get counsellor; double? get attendance; int get attended; int get delivered;@JsonKey(name: 'threshold_flags') List<ThresholdFlag> get thresholdFlags;@JsonKey(name: 'counselling_flag') CounsellingFlag? get counsellingFlag; FreezeMark? get freeze; RecommendationMark? get recommendation;
/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounselledStudentCopyWith<CounselledStudent> get copyWith => _$CounselledStudentCopyWithImpl<CounselledStudent>(this as CounselledStudent, _$identity);

  /// Serializes this CounselledStudent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CounselledStudent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CounselledStudent&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.counsellor, _this.counsellor) || other.counsellor == _this.counsellor)&&(identical(other.attendance, _this.attendance) || other.attendance == _this.attendance)&&(identical(other.attended, _this.attended) || other.attended == _this.attended)&&(identical(other.delivered, _this.delivered) || other.delivered == _this.delivered)&&const DeepCollectionEquality().equals(other.thresholdFlags, _this.thresholdFlags)&&(identical(other.counsellingFlag, _this.counsellingFlag) || other.counsellingFlag == _this.counsellingFlag)&&(identical(other.freeze, _this.freeze) || other.freeze == _this.freeze)&&(identical(other.recommendation, _this.recommendation) || other.recommendation == _this.recommendation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CounselledStudent;
  return Object.hash(runtimeType,_this.student,_this.name,_this.stdId,_this.counsellor,_this.attendance,_this.attended,_this.delivered,const DeepCollectionEquality().hash(_this.thresholdFlags),_this.counsellingFlag,_this.freeze,_this.recommendation);
}

@override
String toString() {
  final _this = this as CounselledStudent;
  return 'CounselledStudent(student: ${_this.student}, name: ${_this.name}, stdId: ${_this.stdId}, counsellor: ${_this.counsellor}, attendance: ${_this.attendance}, attended: ${_this.attended}, delivered: ${_this.delivered}, thresholdFlags: ${_this.thresholdFlags}, counsellingFlag: ${_this.counsellingFlag}, freeze: ${_this.freeze}, recommendation: ${_this.recommendation})';
}


}

/// @nodoc
abstract mixin class $CounselledStudentCopyWith<$Res>  {
  factory $CounselledStudentCopyWith(CounselledStudent value, $Res Function(CounselledStudent) _then) = _$CounselledStudentCopyWithImpl;
@useResult
$Res call({
 int student, String name,@JsonKey(name: 'std_id') String stdId, String counsellor, double? attendance, int attended, int delivered,@JsonKey(name: 'threshold_flags') List<ThresholdFlag> thresholdFlags,@JsonKey(name: 'counselling_flag') CounsellingFlag? counsellingFlag, FreezeMark? freeze, RecommendationMark? recommendation
});


$CounsellingFlagCopyWith<$Res>? get counsellingFlag;$FreezeMarkCopyWith<$Res>? get freeze;$RecommendationMarkCopyWith<$Res>? get recommendation;

}
/// @nodoc
class _$CounselledStudentCopyWithImpl<$Res>
    implements $CounselledStudentCopyWith<$Res> {
  _$CounselledStudentCopyWithImpl(this._self, this._then);

  final CounselledStudent _self;
  final $Res Function(CounselledStudent) _then;

/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? name = null,Object? stdId = null,Object? counsellor = null,Object? attendance = freezed,Object? attended = null,Object? delivered = null,Object? thresholdFlags = null,Object? counsellingFlag = freezed,Object? freeze = freezed,Object? recommendation = freezed,}) {
  return _then(CounselledStudent(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,counsellor: null == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as double?,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as int,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,thresholdFlags: null == thresholdFlags ? _self.thresholdFlags : thresholdFlags // ignore: cast_nullable_to_non_nullable
as List<ThresholdFlag>,counsellingFlag: freezed == counsellingFlag ? _self.counsellingFlag : counsellingFlag // ignore: cast_nullable_to_non_nullable
as CounsellingFlag?,freeze: freezed == freeze ? _self.freeze : freeze // ignore: cast_nullable_to_non_nullable
as FreezeMark?,recommendation: freezed == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as RecommendationMark?,
  ));
}
/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CounsellingFlagCopyWith<$Res>? get counsellingFlag {
    if (_self.counsellingFlag == null) {
    return null;
  }

  return $CounsellingFlagCopyWith<$Res>(_self.counsellingFlag!, (value) {
    return _then(_self.copyWith(counsellingFlag: value));
  });
}/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FreezeMarkCopyWith<$Res>? get freeze {
    if (_self.freeze == null) {
    return null;
  }

  return $FreezeMarkCopyWith<$Res>(_self.freeze!, (value) {
    return _then(_self.copyWith(freeze: value));
  });
}/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecommendationMarkCopyWith<$Res>? get recommendation {
    if (_self.recommendation == null) {
    return null;
  }

  return $RecommendationMarkCopyWith<$Res>(_self.recommendation!, (value) {
    return _then(_self.copyWith(recommendation: value));
  });
}
}


/// Adds pattern-matching-related methods to [CounselledStudent].
extension CounselledStudentPatterns on CounselledStudent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CounselledStudent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CounselledStudent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CounselledStudent value)  $default,){
final _that = this;
switch (_that) {
case _CounselledStudent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CounselledStudent value)?  $default,){
final _that = this;
switch (_that) {
case _CounselledStudent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int student,  String name, @JsonKey(name: 'std_id')  String stdId,  String counsellor,  double? attendance,  int attended,  int delivered, @JsonKey(name: 'threshold_flags')  List<ThresholdFlag> thresholdFlags, @JsonKey(name: 'counselling_flag')  CounsellingFlag? counsellingFlag,  FreezeMark? freeze,  RecommendationMark? recommendation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CounselledStudent() when $default != null:
return $default(_that.student,_that.name,_that.stdId,_that.counsellor,_that.attendance,_that.attended,_that.delivered,_that.thresholdFlags,_that.counsellingFlag,_that.freeze,_that.recommendation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int student,  String name, @JsonKey(name: 'std_id')  String stdId,  String counsellor,  double? attendance,  int attended,  int delivered, @JsonKey(name: 'threshold_flags')  List<ThresholdFlag> thresholdFlags, @JsonKey(name: 'counselling_flag')  CounsellingFlag? counsellingFlag,  FreezeMark? freeze,  RecommendationMark? recommendation)  $default,) {final _that = this;
switch (_that) {
case _CounselledStudent():
return $default(_that.student,_that.name,_that.stdId,_that.counsellor,_that.attendance,_that.attended,_that.delivered,_that.thresholdFlags,_that.counsellingFlag,_that.freeze,_that.recommendation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int student,  String name, @JsonKey(name: 'std_id')  String stdId,  String counsellor,  double? attendance,  int attended,  int delivered, @JsonKey(name: 'threshold_flags')  List<ThresholdFlag> thresholdFlags, @JsonKey(name: 'counselling_flag')  CounsellingFlag? counsellingFlag,  FreezeMark? freeze,  RecommendationMark? recommendation)?  $default,) {final _that = this;
switch (_that) {
case _CounselledStudent() when $default != null:
return $default(_that.student,_that.name,_that.stdId,_that.counsellor,_that.attendance,_that.attended,_that.delivered,_that.thresholdFlags,_that.counsellingFlag,_that.freeze,_that.recommendation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CounselledStudent extends CounselledStudent {
  const _CounselledStudent({required this.student, this.name = '', @JsonKey(name: 'std_id') this.stdId = '', this.counsellor = '', this.attendance, this.attended = 0, this.delivered = 0, @JsonKey(name: 'threshold_flags')  List<ThresholdFlag> thresholdFlags = const <ThresholdFlag>[], @JsonKey(name: 'counselling_flag') this.counsellingFlag, this.freeze, this.recommendation}): _thresholdFlags = thresholdFlags,super._();
  factory _CounselledStudent.fromJson(Map<String, dynamic> json) => _$CounselledStudentFromJson(json);

@override final  int student;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey() final  String counsellor;
@override final  double? attendance;
@override@JsonKey() final  int attended;
@override@JsonKey() final  int delivered;
 final  List<ThresholdFlag> _thresholdFlags;
@override@JsonKey(name: 'threshold_flags') List<ThresholdFlag> get thresholdFlags {
  if (_thresholdFlags is EqualUnmodifiableListView) return _thresholdFlags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_thresholdFlags);
}

@override@JsonKey(name: 'counselling_flag') final  CounsellingFlag? counsellingFlag;
@override final  FreezeMark? freeze;
@override final  RecommendationMark? recommendation;

/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CounselledStudentCopyWith<_CounselledStudent> get copyWith => __$CounselledStudentCopyWithImpl<_CounselledStudent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CounselledStudentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CounselledStudent&&(identical(other.student, student) || other.student == student)&&(identical(other.name, name) || other.name == name)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.counsellor, counsellor) || other.counsellor == counsellor)&&(identical(other.attendance, attendance) || other.attendance == attendance)&&(identical(other.attended, attended) || other.attended == attended)&&(identical(other.delivered, delivered) || other.delivered == delivered)&&const DeepCollectionEquality().equals(other.thresholdFlags, _thresholdFlags)&&(identical(other.counsellingFlag, counsellingFlag) || other.counsellingFlag == counsellingFlag)&&(identical(other.freeze, freeze) || other.freeze == freeze)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,name,stdId,counsellor,attendance,attended,delivered,const DeepCollectionEquality().hash(_thresholdFlags),counsellingFlag,freeze,recommendation);
}

@override
String toString() {
    return 'CounselledStudent(student: $student, name: $name, stdId: $stdId, counsellor: $counsellor, attendance: $attendance, attended: $attended, delivered: $delivered, thresholdFlags: $thresholdFlags, counsellingFlag: $counsellingFlag, freeze: $freeze, recommendation: $recommendation)';
}


}

/// @nodoc
abstract mixin class _$CounselledStudentCopyWith<$Res> implements $CounselledStudentCopyWith<$Res> {
  factory _$CounselledStudentCopyWith(_CounselledStudent value, $Res Function(_CounselledStudent) _then) = __$CounselledStudentCopyWithImpl;
@override @useResult
$Res call({
 int student, String name,@JsonKey(name: 'std_id') String stdId, String counsellor, double? attendance, int attended, int delivered,@JsonKey(name: 'threshold_flags') List<ThresholdFlag> thresholdFlags,@JsonKey(name: 'counselling_flag') CounsellingFlag? counsellingFlag, FreezeMark? freeze, RecommendationMark? recommendation
});


@override $CounsellingFlagCopyWith<$Res>? get counsellingFlag;@override $FreezeMarkCopyWith<$Res>? get freeze;@override $RecommendationMarkCopyWith<$Res>? get recommendation;

}
/// @nodoc
class __$CounselledStudentCopyWithImpl<$Res>
    implements _$CounselledStudentCopyWith<$Res> {
  __$CounselledStudentCopyWithImpl(this._self, this._then);

  final _CounselledStudent _self;
  final $Res Function(_CounselledStudent) _then;

/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? name = null,Object? stdId = null,Object? counsellor = null,Object? attendance = freezed,Object? attended = null,Object? delivered = null,Object? thresholdFlags = null,Object? counsellingFlag = freezed,Object? freeze = freezed,Object? recommendation = freezed,}) {
  return _then(_CounselledStudent(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,counsellor: null == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as double?,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as int,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,thresholdFlags: null == thresholdFlags ? _self._thresholdFlags : thresholdFlags // ignore: cast_nullable_to_non_nullable
as List<ThresholdFlag>,counsellingFlag: freezed == counsellingFlag ? _self.counsellingFlag : counsellingFlag // ignore: cast_nullable_to_non_nullable
as CounsellingFlag?,freeze: freezed == freeze ? _self.freeze : freeze // ignore: cast_nullable_to_non_nullable
as FreezeMark?,recommendation: freezed == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as RecommendationMark?,
  ));
}

/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CounsellingFlagCopyWith<$Res>? get counsellingFlag {
    if (_self.counsellingFlag == null) {
    return null;
  }

  return $CounsellingFlagCopyWith<$Res>(_self.counsellingFlag!, (value) {
    return _then(_self.copyWith(counsellingFlag: value));
  });
}/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FreezeMarkCopyWith<$Res>? get freeze {
    if (_self.freeze == null) {
    return null;
  }

  return $FreezeMarkCopyWith<$Res>(_self.freeze!, (value) {
    return _then(_self.copyWith(freeze: value));
  });
}/// Create a copy of CounselledStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecommendationMarkCopyWith<$Res>? get recommendation {
    if (_self.recommendation == null) {
    return null;
  }

  return $RecommendationMarkCopyWith<$Res>(_self.recommendation!, (value) {
    return _then(_self.copyWith(recommendation: value));
  });
}
}


/// @nodoc
mixin _$MyStudents {

 bool get head;@JsonKey(name: 'can_flag') bool get canFlag; List<CounselledStudent> get students;
/// Create a copy of MyStudents
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyStudentsCopyWith<MyStudents> get copyWith => _$MyStudentsCopyWithImpl<MyStudents>(this as MyStudents, _$identity);

  /// Serializes this MyStudents to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyStudents;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyStudents&&(identical(other.head, _this.head) || other.head == _this.head)&&(identical(other.canFlag, _this.canFlag) || other.canFlag == _this.canFlag)&&const DeepCollectionEquality().equals(other.students, _this.students));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyStudents;
  return Object.hash(runtimeType,_this.head,_this.canFlag,const DeepCollectionEquality().hash(_this.students));
}

@override
String toString() {
  final _this = this as MyStudents;
  return 'MyStudents(head: ${_this.head}, canFlag: ${_this.canFlag}, students: ${_this.students})';
}


}

/// @nodoc
abstract mixin class $MyStudentsCopyWith<$Res>  {
  factory $MyStudentsCopyWith(MyStudents value, $Res Function(MyStudents) _then) = _$MyStudentsCopyWithImpl;
@useResult
$Res call({
 bool head,@JsonKey(name: 'can_flag') bool canFlag, List<CounselledStudent> students
});




}
/// @nodoc
class _$MyStudentsCopyWithImpl<$Res>
    implements $MyStudentsCopyWith<$Res> {
  _$MyStudentsCopyWithImpl(this._self, this._then);

  final MyStudents _self;
  final $Res Function(MyStudents) _then;

/// Create a copy of MyStudents
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? head = null,Object? canFlag = null,Object? students = null,}) {
  return _then(MyStudents(
head: null == head ? _self.head : head // ignore: cast_nullable_to_non_nullable
as bool,canFlag: null == canFlag ? _self.canFlag : canFlag // ignore: cast_nullable_to_non_nullable
as bool,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as List<CounselledStudent>,
  ));
}

}


/// Adds pattern-matching-related methods to [MyStudents].
extension MyStudentsPatterns on MyStudents {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyStudents value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyStudents() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyStudents value)  $default,){
final _that = this;
switch (_that) {
case _MyStudents():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyStudents value)?  $default,){
final _that = this;
switch (_that) {
case _MyStudents() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool head, @JsonKey(name: 'can_flag')  bool canFlag,  List<CounselledStudent> students)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyStudents() when $default != null:
return $default(_that.head,_that.canFlag,_that.students);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool head, @JsonKey(name: 'can_flag')  bool canFlag,  List<CounselledStudent> students)  $default,) {final _that = this;
switch (_that) {
case _MyStudents():
return $default(_that.head,_that.canFlag,_that.students);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool head, @JsonKey(name: 'can_flag')  bool canFlag,  List<CounselledStudent> students)?  $default,) {final _that = this;
switch (_that) {
case _MyStudents() when $default != null:
return $default(_that.head,_that.canFlag,_that.students);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyStudents implements MyStudents {
  const _MyStudents({this.head = false, @JsonKey(name: 'can_flag') this.canFlag = false,  List<CounselledStudent> students = const <CounselledStudent>[]}): _students = students;
  factory _MyStudents.fromJson(Map<String, dynamic> json) => _$MyStudentsFromJson(json);

@override@JsonKey() final  bool head;
@override@JsonKey(name: 'can_flag') final  bool canFlag;
 final  List<CounselledStudent> _students;
@override@JsonKey() List<CounselledStudent> get students {
  if (_students is EqualUnmodifiableListView) return _students;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_students);
}


/// Create a copy of MyStudents
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyStudentsCopyWith<_MyStudents> get copyWith => __$MyStudentsCopyWithImpl<_MyStudents>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyStudentsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyStudents&&(identical(other.head, head) || other.head == head)&&(identical(other.canFlag, canFlag) || other.canFlag == canFlag)&&const DeepCollectionEquality().equals(other.students, _students));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,head,canFlag,const DeepCollectionEquality().hash(_students));
}

@override
String toString() {
    return 'MyStudents(head: $head, canFlag: $canFlag, students: $students)';
}


}

/// @nodoc
abstract mixin class _$MyStudentsCopyWith<$Res> implements $MyStudentsCopyWith<$Res> {
  factory _$MyStudentsCopyWith(_MyStudents value, $Res Function(_MyStudents) _then) = __$MyStudentsCopyWithImpl;
@override @useResult
$Res call({
 bool head,@JsonKey(name: 'can_flag') bool canFlag, List<CounselledStudent> students
});




}
/// @nodoc
class __$MyStudentsCopyWithImpl<$Res>
    implements _$MyStudentsCopyWith<$Res> {
  __$MyStudentsCopyWithImpl(this._self, this._then);

  final _MyStudents _self;
  final $Res Function(_MyStudents) _then;

/// Create a copy of MyStudents
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? head = null,Object? canFlag = null,Object? students = null,}) {
  return _then(_MyStudents(
head: null == head ? _self.head : head // ignore: cast_nullable_to_non_nullable
as bool,canFlag: null == canFlag ? _self.canFlag : canFlag // ignore: cast_nullable_to_non_nullable
as bool,students: null == students ? _self._students : students // ignore: cast_nullable_to_non_nullable
as List<CounselledStudent>,
  ));
}


}

// dart format on
