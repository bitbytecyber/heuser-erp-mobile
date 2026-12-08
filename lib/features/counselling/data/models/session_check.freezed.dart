// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_check.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClashClass {

 String get subject; String get period;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt; bool get assessment;
/// Create a copy of ClashClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClashClassCopyWith<ClashClass> get copyWith => _$ClashClassCopyWithImpl<ClashClass>(this as ClashClass, _$identity);

  /// Serializes this ClashClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClashClass;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClashClass&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.assessment, _this.assessment) || other.assessment == _this.assessment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClashClass;
  return Object.hash(runtimeType,_this.subject,_this.period,_this.startsAt,_this.endsAt,_this.assessment);
}

@override
String toString() {
  final _this = this as ClashClass;
  return 'ClashClass(subject: ${_this.subject}, period: ${_this.period}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, assessment: ${_this.assessment})';
}


}

/// @nodoc
abstract mixin class $ClashClassCopyWith<$Res>  {
  factory $ClashClassCopyWith(ClashClass value, $Res Function(ClashClass) _then) = _$ClashClassCopyWithImpl;
@useResult
$Res call({
 String subject, String period,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, bool assessment
});




}
/// @nodoc
class _$ClashClassCopyWithImpl<$Res>
    implements $ClashClassCopyWith<$Res> {
  _$ClashClassCopyWithImpl(this._self, this._then);

  final ClashClass _self;
  final $Res Function(ClashClass) _then;

/// Create a copy of ClashClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subject = null,Object? period = null,Object? startsAt = null,Object? endsAt = null,Object? assessment = null,}) {
  return _then(ClashClass(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,assessment: null == assessment ? _self.assessment : assessment // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ClashClass].
extension ClashClassPatterns on ClashClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClashClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClashClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClashClass value)  $default,){
final _that = this;
switch (_that) {
case _ClashClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClashClass value)?  $default,){
final _that = this;
switch (_that) {
case _ClashClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String subject,  String period, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  bool assessment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClashClass() when $default != null:
return $default(_that.subject,_that.period,_that.startsAt,_that.endsAt,_that.assessment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String subject,  String period, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  bool assessment)  $default,) {final _that = this;
switch (_that) {
case _ClashClass():
return $default(_that.subject,_that.period,_that.startsAt,_that.endsAt,_that.assessment);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String subject,  String period, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  bool assessment)?  $default,) {final _that = this;
switch (_that) {
case _ClashClass() when $default != null:
return $default(_that.subject,_that.period,_that.startsAt,_that.endsAt,_that.assessment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClashClass implements ClashClass {
  const _ClashClass({this.subject = '', this.period = '', @JsonKey(name: 'starts_at') this.startsAt = '', @JsonKey(name: 'ends_at') this.endsAt = '', this.assessment = false});
  factory _ClashClass.fromJson(Map<String, dynamic> json) => _$ClashClassFromJson(json);

@override@JsonKey() final  String subject;
@override@JsonKey() final  String period;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
@override@JsonKey() final  bool assessment;

/// Create a copy of ClashClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClashClassCopyWith<_ClashClass> get copyWith => __$ClashClassCopyWithImpl<_ClashClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClashClassToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClashClass&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.period, period) || other.period == period)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.assessment, assessment) || other.assessment == assessment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subject,period,startsAt,endsAt,assessment);
}

@override
String toString() {
    return 'ClashClass(subject: $subject, period: $period, startsAt: $startsAt, endsAt: $endsAt, assessment: $assessment)';
}


}

/// @nodoc
abstract mixin class _$ClashClassCopyWith<$Res> implements $ClashClassCopyWith<$Res> {
  factory _$ClashClassCopyWith(_ClashClass value, $Res Function(_ClashClass) _then) = __$ClashClassCopyWithImpl;
@override @useResult
$Res call({
 String subject, String period,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, bool assessment
});




}
/// @nodoc
class __$ClashClassCopyWithImpl<$Res>
    implements _$ClashClassCopyWith<$Res> {
  __$ClashClassCopyWithImpl(this._self, this._then);

  final _ClashClass _self;
  final $Res Function(_ClashClass) _then;

/// Create a copy of ClashClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subject = null,Object? period = null,Object? startsAt = null,Object? endsAt = null,Object? assessment = null,}) {
  return _then(_ClashClass(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,assessment: null == assessment ? _self.assessment : assessment // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SessionCheck {

 List<ClashClass> get classes;@JsonKey(name: 'threshold_flags') List<ThresholdFlag> get thresholdFlags;@JsonKey(name: 'counselling_flag') CounsellingFlag? get counsellingFlag;
/// Create a copy of SessionCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCheckCopyWith<SessionCheck> get copyWith => _$SessionCheckCopyWithImpl<SessionCheck>(this as SessionCheck, _$identity);

  /// Serializes this SessionCheck to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionCheck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCheck&&const DeepCollectionEquality().equals(other.classes, _this.classes)&&const DeepCollectionEquality().equals(other.thresholdFlags, _this.thresholdFlags)&&(identical(other.counsellingFlag, _this.counsellingFlag) || other.counsellingFlag == _this.counsellingFlag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionCheck;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.classes),const DeepCollectionEquality().hash(_this.thresholdFlags),_this.counsellingFlag);
}

@override
String toString() {
  final _this = this as SessionCheck;
  return 'SessionCheck(classes: ${_this.classes}, thresholdFlags: ${_this.thresholdFlags}, counsellingFlag: ${_this.counsellingFlag})';
}


}

/// @nodoc
abstract mixin class $SessionCheckCopyWith<$Res>  {
  factory $SessionCheckCopyWith(SessionCheck value, $Res Function(SessionCheck) _then) = _$SessionCheckCopyWithImpl;
@useResult
$Res call({
 List<ClashClass> classes,@JsonKey(name: 'threshold_flags') List<ThresholdFlag> thresholdFlags,@JsonKey(name: 'counselling_flag') CounsellingFlag? counsellingFlag
});


$CounsellingFlagCopyWith<$Res>? get counsellingFlag;

}
/// @nodoc
class _$SessionCheckCopyWithImpl<$Res>
    implements $SessionCheckCopyWith<$Res> {
  _$SessionCheckCopyWithImpl(this._self, this._then);

  final SessionCheck _self;
  final $Res Function(SessionCheck) _then;

/// Create a copy of SessionCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? classes = null,Object? thresholdFlags = null,Object? counsellingFlag = freezed,}) {
  return _then(SessionCheck(
classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<ClashClass>,thresholdFlags: null == thresholdFlags ? _self.thresholdFlags : thresholdFlags // ignore: cast_nullable_to_non_nullable
as List<ThresholdFlag>,counsellingFlag: freezed == counsellingFlag ? _self.counsellingFlag : counsellingFlag // ignore: cast_nullable_to_non_nullable
as CounsellingFlag?,
  ));
}
/// Create a copy of SessionCheck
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
}
}


/// Adds pattern-matching-related methods to [SessionCheck].
extension SessionCheckPatterns on SessionCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionCheck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionCheck value)  $default,){
final _that = this;
switch (_that) {
case _SessionCheck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionCheck value)?  $default,){
final _that = this;
switch (_that) {
case _SessionCheck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ClashClass> classes, @JsonKey(name: 'threshold_flags')  List<ThresholdFlag> thresholdFlags, @JsonKey(name: 'counselling_flag')  CounsellingFlag? counsellingFlag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionCheck() when $default != null:
return $default(_that.classes,_that.thresholdFlags,_that.counsellingFlag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ClashClass> classes, @JsonKey(name: 'threshold_flags')  List<ThresholdFlag> thresholdFlags, @JsonKey(name: 'counselling_flag')  CounsellingFlag? counsellingFlag)  $default,) {final _that = this;
switch (_that) {
case _SessionCheck():
return $default(_that.classes,_that.thresholdFlags,_that.counsellingFlag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ClashClass> classes, @JsonKey(name: 'threshold_flags')  List<ThresholdFlag> thresholdFlags, @JsonKey(name: 'counselling_flag')  CounsellingFlag? counsellingFlag)?  $default,) {final _that = this;
switch (_that) {
case _SessionCheck() when $default != null:
return $default(_that.classes,_that.thresholdFlags,_that.counsellingFlag);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionCheck implements SessionCheck {
  const _SessionCheck({ List<ClashClass> classes = const <ClashClass>[], @JsonKey(name: 'threshold_flags')  List<ThresholdFlag> thresholdFlags = const <ThresholdFlag>[], @JsonKey(name: 'counselling_flag') this.counsellingFlag}): _classes = classes,_thresholdFlags = thresholdFlags;
  factory _SessionCheck.fromJson(Map<String, dynamic> json) => _$SessionCheckFromJson(json);

 final  List<ClashClass> _classes;
@override@JsonKey() List<ClashClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}

 final  List<ThresholdFlag> _thresholdFlags;
@override@JsonKey(name: 'threshold_flags') List<ThresholdFlag> get thresholdFlags {
  if (_thresholdFlags is EqualUnmodifiableListView) return _thresholdFlags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_thresholdFlags);
}

@override@JsonKey(name: 'counselling_flag') final  CounsellingFlag? counsellingFlag;

/// Create a copy of SessionCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCheckCopyWith<_SessionCheck> get copyWith => __$SessionCheckCopyWithImpl<_SessionCheck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionCheckToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionCheck&&const DeepCollectionEquality().equals(other.classes, _classes)&&const DeepCollectionEquality().equals(other.thresholdFlags, _thresholdFlags)&&(identical(other.counsellingFlag, counsellingFlag) || other.counsellingFlag == counsellingFlag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_classes),const DeepCollectionEquality().hash(_thresholdFlags),counsellingFlag);
}

@override
String toString() {
    return 'SessionCheck(classes: $classes, thresholdFlags: $thresholdFlags, counsellingFlag: $counsellingFlag)';
}


}

/// @nodoc
abstract mixin class _$SessionCheckCopyWith<$Res> implements $SessionCheckCopyWith<$Res> {
  factory _$SessionCheckCopyWith(_SessionCheck value, $Res Function(_SessionCheck) _then) = __$SessionCheckCopyWithImpl;
@override @useResult
$Res call({
 List<ClashClass> classes,@JsonKey(name: 'threshold_flags') List<ThresholdFlag> thresholdFlags,@JsonKey(name: 'counselling_flag') CounsellingFlag? counsellingFlag
});


@override $CounsellingFlagCopyWith<$Res>? get counsellingFlag;

}
/// @nodoc
class __$SessionCheckCopyWithImpl<$Res>
    implements _$SessionCheckCopyWith<$Res> {
  __$SessionCheckCopyWithImpl(this._self, this._then);

  final _SessionCheck _self;
  final $Res Function(_SessionCheck) _then;

/// Create a copy of SessionCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? classes = null,Object? thresholdFlags = null,Object? counsellingFlag = freezed,}) {
  return _then(_SessionCheck(
classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<ClashClass>,thresholdFlags: null == thresholdFlags ? _self._thresholdFlags : thresholdFlags // ignore: cast_nullable_to_non_nullable
as List<ThresholdFlag>,counsellingFlag: freezed == counsellingFlag ? _self.counsellingFlag : counsellingFlag // ignore: cast_nullable_to_non_nullable
as CounsellingFlag?,
  ));
}

/// Create a copy of SessionCheck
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
}
}

// dart format on
