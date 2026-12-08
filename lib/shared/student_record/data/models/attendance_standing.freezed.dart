// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_standing.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceStanding {

 int get requirement; AttendanceFigures get overall; List<int> get thresholds;/// Classes a subject needs before its % counts (§8.2).
@JsonKey(name: 'activation_classes') int get activationClasses; List<AttendanceFigures> get subjects; List<SuspensionRecord> get suspensions; List<ProbationRecord> get probations;
/// Create a copy of AttendanceStanding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceStandingCopyWith<AttendanceStanding> get copyWith => _$AttendanceStandingCopyWithImpl<AttendanceStanding>(this as AttendanceStanding, _$identity);

  /// Serializes this AttendanceStanding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttendanceStanding;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceStanding&&(identical(other.requirement, _this.requirement) || other.requirement == _this.requirement)&&(identical(other.overall, _this.overall) || other.overall == _this.overall)&&const DeepCollectionEquality().equals(other.thresholds, _this.thresholds)&&(identical(other.activationClasses, _this.activationClasses) || other.activationClasses == _this.activationClasses)&&const DeepCollectionEquality().equals(other.subjects, _this.subjects)&&const DeepCollectionEquality().equals(other.suspensions, _this.suspensions)&&const DeepCollectionEquality().equals(other.probations, _this.probations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceStanding;
  return Object.hash(runtimeType,_this.requirement,_this.overall,const DeepCollectionEquality().hash(_this.thresholds),_this.activationClasses,const DeepCollectionEquality().hash(_this.subjects),const DeepCollectionEquality().hash(_this.suspensions),const DeepCollectionEquality().hash(_this.probations));
}

@override
String toString() {
  final _this = this as AttendanceStanding;
  return 'AttendanceStanding(requirement: ${_this.requirement}, overall: ${_this.overall}, thresholds: ${_this.thresholds}, activationClasses: ${_this.activationClasses}, subjects: ${_this.subjects}, suspensions: ${_this.suspensions}, probations: ${_this.probations})';
}


}

/// @nodoc
abstract mixin class $AttendanceStandingCopyWith<$Res>  {
  factory $AttendanceStandingCopyWith(AttendanceStanding value, $Res Function(AttendanceStanding) _then) = _$AttendanceStandingCopyWithImpl;
@useResult
$Res call({
 int requirement, AttendanceFigures overall, List<int> thresholds,@JsonKey(name: 'activation_classes') int activationClasses, List<AttendanceFigures> subjects, List<SuspensionRecord> suspensions, List<ProbationRecord> probations
});


$AttendanceFiguresCopyWith<$Res> get overall;

}
/// @nodoc
class _$AttendanceStandingCopyWithImpl<$Res>
    implements $AttendanceStandingCopyWith<$Res> {
  _$AttendanceStandingCopyWithImpl(this._self, this._then);

  final AttendanceStanding _self;
  final $Res Function(AttendanceStanding) _then;

/// Create a copy of AttendanceStanding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requirement = null,Object? overall = null,Object? thresholds = null,Object? activationClasses = null,Object? subjects = null,Object? suspensions = null,Object? probations = null,}) {
  return _then(AttendanceStanding(
requirement: null == requirement ? _self.requirement : requirement // ignore: cast_nullable_to_non_nullable
as int,overall: null == overall ? _self.overall : overall // ignore: cast_nullable_to_non_nullable
as AttendanceFigures,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as List<int>,activationClasses: null == activationClasses ? _self.activationClasses : activationClasses // ignore: cast_nullable_to_non_nullable
as int,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<AttendanceFigures>,suspensions: null == suspensions ? _self.suspensions : suspensions // ignore: cast_nullable_to_non_nullable
as List<SuspensionRecord>,probations: null == probations ? _self.probations : probations // ignore: cast_nullable_to_non_nullable
as List<ProbationRecord>,
  ));
}
/// Create a copy of AttendanceStanding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceFiguresCopyWith<$Res> get overall {
  
  return $AttendanceFiguresCopyWith<$Res>(_self.overall, (value) {
    return _then(_self.copyWith(overall: value));
  });
}
}


/// Adds pattern-matching-related methods to [AttendanceStanding].
extension AttendanceStandingPatterns on AttendanceStanding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceStanding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceStanding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceStanding value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceStanding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceStanding value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceStanding() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int requirement,  AttendanceFigures overall,  List<int> thresholds, @JsonKey(name: 'activation_classes')  int activationClasses,  List<AttendanceFigures> subjects,  List<SuspensionRecord> suspensions,  List<ProbationRecord> probations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceStanding() when $default != null:
return $default(_that.requirement,_that.overall,_that.thresholds,_that.activationClasses,_that.subjects,_that.suspensions,_that.probations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int requirement,  AttendanceFigures overall,  List<int> thresholds, @JsonKey(name: 'activation_classes')  int activationClasses,  List<AttendanceFigures> subjects,  List<SuspensionRecord> suspensions,  List<ProbationRecord> probations)  $default,) {final _that = this;
switch (_that) {
case _AttendanceStanding():
return $default(_that.requirement,_that.overall,_that.thresholds,_that.activationClasses,_that.subjects,_that.suspensions,_that.probations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int requirement,  AttendanceFigures overall,  List<int> thresholds, @JsonKey(name: 'activation_classes')  int activationClasses,  List<AttendanceFigures> subjects,  List<SuspensionRecord> suspensions,  List<ProbationRecord> probations)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceStanding() when $default != null:
return $default(_that.requirement,_that.overall,_that.thresholds,_that.activationClasses,_that.subjects,_that.suspensions,_that.probations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceStanding extends AttendanceStanding {
  const _AttendanceStanding({required this.requirement, required this.overall,  List<int> thresholds = const <int>[], @JsonKey(name: 'activation_classes') this.activationClasses = 15,  List<AttendanceFigures> subjects = const <AttendanceFigures>[],  List<SuspensionRecord> suspensions = const <SuspensionRecord>[],  List<ProbationRecord> probations = const <ProbationRecord>[]}): _thresholds = thresholds,_subjects = subjects,_suspensions = suspensions,_probations = probations,super._();
  factory _AttendanceStanding.fromJson(Map<String, dynamic> json) => _$AttendanceStandingFromJson(json);

@override final  int requirement;
@override final  AttendanceFigures overall;
 final  List<int> _thresholds;
@override@JsonKey() List<int> get thresholds {
  if (_thresholds is EqualUnmodifiableListView) return _thresholds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_thresholds);
}

/// Classes a subject needs before its % counts (§8.2).
@override@JsonKey(name: 'activation_classes') final  int activationClasses;
 final  List<AttendanceFigures> _subjects;
@override@JsonKey() List<AttendanceFigures> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

 final  List<SuspensionRecord> _suspensions;
@override@JsonKey() List<SuspensionRecord> get suspensions {
  if (_suspensions is EqualUnmodifiableListView) return _suspensions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suspensions);
}

 final  List<ProbationRecord> _probations;
@override@JsonKey() List<ProbationRecord> get probations {
  if (_probations is EqualUnmodifiableListView) return _probations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_probations);
}


/// Create a copy of AttendanceStanding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceStandingCopyWith<_AttendanceStanding> get copyWith => __$AttendanceStandingCopyWithImpl<_AttendanceStanding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceStandingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceStanding&&(identical(other.requirement, requirement) || other.requirement == requirement)&&(identical(other.overall, overall) || other.overall == overall)&&const DeepCollectionEquality().equals(other.thresholds, _thresholds)&&(identical(other.activationClasses, activationClasses) || other.activationClasses == activationClasses)&&const DeepCollectionEquality().equals(other.subjects, _subjects)&&const DeepCollectionEquality().equals(other.suspensions, _suspensions)&&const DeepCollectionEquality().equals(other.probations, _probations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,requirement,overall,const DeepCollectionEquality().hash(_thresholds),activationClasses,const DeepCollectionEquality().hash(_subjects),const DeepCollectionEquality().hash(_suspensions),const DeepCollectionEquality().hash(_probations));
}

@override
String toString() {
    return 'AttendanceStanding(requirement: $requirement, overall: $overall, thresholds: $thresholds, activationClasses: $activationClasses, subjects: $subjects, suspensions: $suspensions, probations: $probations)';
}


}

/// @nodoc
abstract mixin class _$AttendanceStandingCopyWith<$Res> implements $AttendanceStandingCopyWith<$Res> {
  factory _$AttendanceStandingCopyWith(_AttendanceStanding value, $Res Function(_AttendanceStanding) _then) = __$AttendanceStandingCopyWithImpl;
@override @useResult
$Res call({
 int requirement, AttendanceFigures overall, List<int> thresholds,@JsonKey(name: 'activation_classes') int activationClasses, List<AttendanceFigures> subjects, List<SuspensionRecord> suspensions, List<ProbationRecord> probations
});


@override $AttendanceFiguresCopyWith<$Res> get overall;

}
/// @nodoc
class __$AttendanceStandingCopyWithImpl<$Res>
    implements _$AttendanceStandingCopyWith<$Res> {
  __$AttendanceStandingCopyWithImpl(this._self, this._then);

  final _AttendanceStanding _self;
  final $Res Function(_AttendanceStanding) _then;

/// Create a copy of AttendanceStanding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requirement = null,Object? overall = null,Object? thresholds = null,Object? activationClasses = null,Object? subjects = null,Object? suspensions = null,Object? probations = null,}) {
  return _then(_AttendanceStanding(
requirement: null == requirement ? _self.requirement : requirement // ignore: cast_nullable_to_non_nullable
as int,overall: null == overall ? _self.overall : overall // ignore: cast_nullable_to_non_nullable
as AttendanceFigures,thresholds: null == thresholds ? _self._thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as List<int>,activationClasses: null == activationClasses ? _self.activationClasses : activationClasses // ignore: cast_nullable_to_non_nullable
as int,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<AttendanceFigures>,suspensions: null == suspensions ? _self._suspensions : suspensions // ignore: cast_nullable_to_non_nullable
as List<SuspensionRecord>,probations: null == probations ? _self._probations : probations // ignore: cast_nullable_to_non_nullable
as List<ProbationRecord>,
  ));
}

/// Create a copy of AttendanceStanding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceFiguresCopyWith<$Res> get overall {
  
  return $AttendanceFiguresCopyWith<$Res>(_self.overall, (value) {
    return _then(_self.copyWith(overall: value));
  });
}
}


/// @nodoc
mixin _$SuspensionRecord {

 String get ground; String? get subject;@JsonKey(name: 'starts_on') String? get startsOn;@JsonKey(name: 'lifted_on') String? get liftedOn;@JsonKey(name: 'in_force') bool get inForce;/// Who lifts it ("Head of Academics", "Dean only").
@JsonKey(name: 'lifted_by') String get liftedBy;
/// Create a copy of SuspensionRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuspensionRecordCopyWith<SuspensionRecord> get copyWith => _$SuspensionRecordCopyWithImpl<SuspensionRecord>(this as SuspensionRecord, _$identity);

  /// Serializes this SuspensionRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SuspensionRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuspensionRecord&&(identical(other.ground, _this.ground) || other.ground == _this.ground)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.liftedOn, _this.liftedOn) || other.liftedOn == _this.liftedOn)&&(identical(other.inForce, _this.inForce) || other.inForce == _this.inForce)&&(identical(other.liftedBy, _this.liftedBy) || other.liftedBy == _this.liftedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SuspensionRecord;
  return Object.hash(runtimeType,_this.ground,_this.subject,_this.startsOn,_this.liftedOn,_this.inForce,_this.liftedBy);
}

@override
String toString() {
  final _this = this as SuspensionRecord;
  return 'SuspensionRecord(ground: ${_this.ground}, subject: ${_this.subject}, startsOn: ${_this.startsOn}, liftedOn: ${_this.liftedOn}, inForce: ${_this.inForce}, liftedBy: ${_this.liftedBy})';
}


}

/// @nodoc
abstract mixin class $SuspensionRecordCopyWith<$Res>  {
  factory $SuspensionRecordCopyWith(SuspensionRecord value, $Res Function(SuspensionRecord) _then) = _$SuspensionRecordCopyWithImpl;
@useResult
$Res call({
 String ground, String? subject,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'lifted_on') String? liftedOn,@JsonKey(name: 'in_force') bool inForce,@JsonKey(name: 'lifted_by') String liftedBy
});




}
/// @nodoc
class _$SuspensionRecordCopyWithImpl<$Res>
    implements $SuspensionRecordCopyWith<$Res> {
  _$SuspensionRecordCopyWithImpl(this._self, this._then);

  final SuspensionRecord _self;
  final $Res Function(SuspensionRecord) _then;

/// Create a copy of SuspensionRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ground = null,Object? subject = freezed,Object? startsOn = freezed,Object? liftedOn = freezed,Object? inForce = null,Object? liftedBy = null,}) {
  return _then(SuspensionRecord(
ground: null == ground ? _self.ground : ground // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,liftedOn: freezed == liftedOn ? _self.liftedOn : liftedOn // ignore: cast_nullable_to_non_nullable
as String?,inForce: null == inForce ? _self.inForce : inForce // ignore: cast_nullable_to_non_nullable
as bool,liftedBy: null == liftedBy ? _self.liftedBy : liftedBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SuspensionRecord].
extension SuspensionRecordPatterns on SuspensionRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SuspensionRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuspensionRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SuspensionRecord value)  $default,){
final _that = this;
switch (_that) {
case _SuspensionRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SuspensionRecord value)?  $default,){
final _that = this;
switch (_that) {
case _SuspensionRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ground,  String? subject, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'lifted_on')  String? liftedOn, @JsonKey(name: 'in_force')  bool inForce, @JsonKey(name: 'lifted_by')  String liftedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuspensionRecord() when $default != null:
return $default(_that.ground,_that.subject,_that.startsOn,_that.liftedOn,_that.inForce,_that.liftedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ground,  String? subject, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'lifted_on')  String? liftedOn, @JsonKey(name: 'in_force')  bool inForce, @JsonKey(name: 'lifted_by')  String liftedBy)  $default,) {final _that = this;
switch (_that) {
case _SuspensionRecord():
return $default(_that.ground,_that.subject,_that.startsOn,_that.liftedOn,_that.inForce,_that.liftedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ground,  String? subject, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'lifted_on')  String? liftedOn, @JsonKey(name: 'in_force')  bool inForce, @JsonKey(name: 'lifted_by')  String liftedBy)?  $default,) {final _that = this;
switch (_that) {
case _SuspensionRecord() when $default != null:
return $default(_that.ground,_that.subject,_that.startsOn,_that.liftedOn,_that.inForce,_that.liftedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SuspensionRecord implements SuspensionRecord {
  const _SuspensionRecord({this.ground = '', this.subject, @JsonKey(name: 'starts_on') this.startsOn, @JsonKey(name: 'lifted_on') this.liftedOn, @JsonKey(name: 'in_force') this.inForce = false, @JsonKey(name: 'lifted_by') this.liftedBy = ''});
  factory _SuspensionRecord.fromJson(Map<String, dynamic> json) => _$SuspensionRecordFromJson(json);

@override@JsonKey() final  String ground;
@override final  String? subject;
@override@JsonKey(name: 'starts_on') final  String? startsOn;
@override@JsonKey(name: 'lifted_on') final  String? liftedOn;
@override@JsonKey(name: 'in_force') final  bool inForce;
/// Who lifts it ("Head of Academics", "Dean only").
@override@JsonKey(name: 'lifted_by') final  String liftedBy;

/// Create a copy of SuspensionRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuspensionRecordCopyWith<_SuspensionRecord> get copyWith => __$SuspensionRecordCopyWithImpl<_SuspensionRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SuspensionRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuspensionRecord&&(identical(other.ground, ground) || other.ground == ground)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.liftedOn, liftedOn) || other.liftedOn == liftedOn)&&(identical(other.inForce, inForce) || other.inForce == inForce)&&(identical(other.liftedBy, liftedBy) || other.liftedBy == liftedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ground,subject,startsOn,liftedOn,inForce,liftedBy);
}

@override
String toString() {
    return 'SuspensionRecord(ground: $ground, subject: $subject, startsOn: $startsOn, liftedOn: $liftedOn, inForce: $inForce, liftedBy: $liftedBy)';
}


}

/// @nodoc
abstract mixin class _$SuspensionRecordCopyWith<$Res> implements $SuspensionRecordCopyWith<$Res> {
  factory _$SuspensionRecordCopyWith(_SuspensionRecord value, $Res Function(_SuspensionRecord) _then) = __$SuspensionRecordCopyWithImpl;
@override @useResult
$Res call({
 String ground, String? subject,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'lifted_on') String? liftedOn,@JsonKey(name: 'in_force') bool inForce,@JsonKey(name: 'lifted_by') String liftedBy
});




}
/// @nodoc
class __$SuspensionRecordCopyWithImpl<$Res>
    implements _$SuspensionRecordCopyWith<$Res> {
  __$SuspensionRecordCopyWithImpl(this._self, this._then);

  final _SuspensionRecord _self;
  final $Res Function(_SuspensionRecord) _then;

/// Create a copy of SuspensionRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ground = null,Object? subject = freezed,Object? startsOn = freezed,Object? liftedOn = freezed,Object? inForce = null,Object? liftedBy = null,}) {
  return _then(_SuspensionRecord(
ground: null == ground ? _self.ground : ground // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,liftedOn: freezed == liftedOn ? _self.liftedOn : liftedOn // ignore: cast_nullable_to_non_nullable
as String?,inForce: null == inForce ? _self.inForce : inForce // ignore: cast_nullable_to_non_nullable
as bool,liftedBy: null == liftedBy ? _self.liftedBy : liftedBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ProbationRecord {

 int get id;/// `active`, `release_rec`, `cleared` or `referred`.
 String get status;@JsonKey(name: 'status_label') String get statusLabel; String get ground; String? get subject; int get weeks;@JsonKey(name: 'starts_on') String? get startsOn;@JsonKey(name: 'ends_on') String? get endsOn;@JsonKey(name: 'released_on') String? get releasedOn; List<ProbationCondition> get conditions;@JsonKey(name: 'exit_conditions') String get exitConditions;
/// Create a copy of ProbationRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProbationRecordCopyWith<ProbationRecord> get copyWith => _$ProbationRecordCopyWithImpl<ProbationRecord>(this as ProbationRecord, _$identity);

  /// Serializes this ProbationRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProbationRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProbationRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.ground, _this.ground) || other.ground == _this.ground)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.weeks, _this.weeks) || other.weeks == _this.weeks)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.endsOn, _this.endsOn) || other.endsOn == _this.endsOn)&&(identical(other.releasedOn, _this.releasedOn) || other.releasedOn == _this.releasedOn)&&const DeepCollectionEquality().equals(other.conditions, _this.conditions)&&(identical(other.exitConditions, _this.exitConditions) || other.exitConditions == _this.exitConditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProbationRecord;
  return Object.hash(runtimeType,_this.id,_this.status,_this.statusLabel,_this.ground,_this.subject,_this.weeks,_this.startsOn,_this.endsOn,_this.releasedOn,const DeepCollectionEquality().hash(_this.conditions),_this.exitConditions);
}

@override
String toString() {
  final _this = this as ProbationRecord;
  return 'ProbationRecord(id: ${_this.id}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, ground: ${_this.ground}, subject: ${_this.subject}, weeks: ${_this.weeks}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn}, releasedOn: ${_this.releasedOn}, conditions: ${_this.conditions}, exitConditions: ${_this.exitConditions})';
}


}

/// @nodoc
abstract mixin class $ProbationRecordCopyWith<$Res>  {
  factory $ProbationRecordCopyWith(ProbationRecord value, $Res Function(ProbationRecord) _then) = _$ProbationRecordCopyWithImpl;
@useResult
$Res call({
 int id, String status,@JsonKey(name: 'status_label') String statusLabel, String ground, String? subject, int weeks,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'ends_on') String? endsOn,@JsonKey(name: 'released_on') String? releasedOn, List<ProbationCondition> conditions,@JsonKey(name: 'exit_conditions') String exitConditions
});




}
/// @nodoc
class _$ProbationRecordCopyWithImpl<$Res>
    implements $ProbationRecordCopyWith<$Res> {
  _$ProbationRecordCopyWithImpl(this._self, this._then);

  final ProbationRecord _self;
  final $Res Function(ProbationRecord) _then;

/// Create a copy of ProbationRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? statusLabel = null,Object? ground = null,Object? subject = freezed,Object? weeks = null,Object? startsOn = freezed,Object? endsOn = freezed,Object? releasedOn = freezed,Object? conditions = null,Object? exitConditions = null,}) {
  return _then(ProbationRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,ground: null == ground ? _self.ground : ground // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,weeks: null == weeks ? _self.weeks : weeks // ignore: cast_nullable_to_non_nullable
as int,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as String?,releasedOn: freezed == releasedOn ? _self.releasedOn : releasedOn // ignore: cast_nullable_to_non_nullable
as String?,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<ProbationCondition>,exitConditions: null == exitConditions ? _self.exitConditions : exitConditions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProbationRecord].
extension ProbationRecordPatterns on ProbationRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProbationRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProbationRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProbationRecord value)  $default,){
final _that = this;
switch (_that) {
case _ProbationRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProbationRecord value)?  $default,){
final _that = this;
switch (_that) {
case _ProbationRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String ground,  String? subject,  int weeks, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'ends_on')  String? endsOn, @JsonKey(name: 'released_on')  String? releasedOn,  List<ProbationCondition> conditions, @JsonKey(name: 'exit_conditions')  String exitConditions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProbationRecord() when $default != null:
return $default(_that.id,_that.status,_that.statusLabel,_that.ground,_that.subject,_that.weeks,_that.startsOn,_that.endsOn,_that.releasedOn,_that.conditions,_that.exitConditions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String ground,  String? subject,  int weeks, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'ends_on')  String? endsOn, @JsonKey(name: 'released_on')  String? releasedOn,  List<ProbationCondition> conditions, @JsonKey(name: 'exit_conditions')  String exitConditions)  $default,) {final _that = this;
switch (_that) {
case _ProbationRecord():
return $default(_that.id,_that.status,_that.statusLabel,_that.ground,_that.subject,_that.weeks,_that.startsOn,_that.endsOn,_that.releasedOn,_that.conditions,_that.exitConditions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String ground,  String? subject,  int weeks, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'ends_on')  String? endsOn, @JsonKey(name: 'released_on')  String? releasedOn,  List<ProbationCondition> conditions, @JsonKey(name: 'exit_conditions')  String exitConditions)?  $default,) {final _that = this;
switch (_that) {
case _ProbationRecord() when $default != null:
return $default(_that.id,_that.status,_that.statusLabel,_that.ground,_that.subject,_that.weeks,_that.startsOn,_that.endsOn,_that.releasedOn,_that.conditions,_that.exitConditions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProbationRecord implements ProbationRecord {
  const _ProbationRecord({required this.id, this.status = '', @JsonKey(name: 'status_label') this.statusLabel = '', this.ground = '', this.subject, this.weeks = 0, @JsonKey(name: 'starts_on') this.startsOn, @JsonKey(name: 'ends_on') this.endsOn, @JsonKey(name: 'released_on') this.releasedOn,  List<ProbationCondition> conditions = const <ProbationCondition>[], @JsonKey(name: 'exit_conditions') this.exitConditions = ''}): _conditions = conditions;
  factory _ProbationRecord.fromJson(Map<String, dynamic> json) => _$ProbationRecordFromJson(json);

@override final  int id;
/// `active`, `release_rec`, `cleared` or `referred`.
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey() final  String ground;
@override final  String? subject;
@override@JsonKey() final  int weeks;
@override@JsonKey(name: 'starts_on') final  String? startsOn;
@override@JsonKey(name: 'ends_on') final  String? endsOn;
@override@JsonKey(name: 'released_on') final  String? releasedOn;
 final  List<ProbationCondition> _conditions;
@override@JsonKey() List<ProbationCondition> get conditions {
  if (_conditions is EqualUnmodifiableListView) return _conditions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conditions);
}

@override@JsonKey(name: 'exit_conditions') final  String exitConditions;

/// Create a copy of ProbationRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProbationRecordCopyWith<_ProbationRecord> get copyWith => __$ProbationRecordCopyWithImpl<_ProbationRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProbationRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProbationRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.ground, ground) || other.ground == ground)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.weeks, weeks) || other.weeks == weeks)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.releasedOn, releasedOn) || other.releasedOn == releasedOn)&&const DeepCollectionEquality().equals(other.conditions, _conditions)&&(identical(other.exitConditions, exitConditions) || other.exitConditions == exitConditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,statusLabel,ground,subject,weeks,startsOn,endsOn,releasedOn,const DeepCollectionEquality().hash(_conditions),exitConditions);
}

@override
String toString() {
    return 'ProbationRecord(id: $id, status: $status, statusLabel: $statusLabel, ground: $ground, subject: $subject, weeks: $weeks, startsOn: $startsOn, endsOn: $endsOn, releasedOn: $releasedOn, conditions: $conditions, exitConditions: $exitConditions)';
}


}

/// @nodoc
abstract mixin class _$ProbationRecordCopyWith<$Res> implements $ProbationRecordCopyWith<$Res> {
  factory _$ProbationRecordCopyWith(_ProbationRecord value, $Res Function(_ProbationRecord) _then) = __$ProbationRecordCopyWithImpl;
@override @useResult
$Res call({
 int id, String status,@JsonKey(name: 'status_label') String statusLabel, String ground, String? subject, int weeks,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'ends_on') String? endsOn,@JsonKey(name: 'released_on') String? releasedOn, List<ProbationCondition> conditions,@JsonKey(name: 'exit_conditions') String exitConditions
});




}
/// @nodoc
class __$ProbationRecordCopyWithImpl<$Res>
    implements _$ProbationRecordCopyWith<$Res> {
  __$ProbationRecordCopyWithImpl(this._self, this._then);

  final _ProbationRecord _self;
  final $Res Function(_ProbationRecord) _then;

/// Create a copy of ProbationRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? statusLabel = null,Object? ground = null,Object? subject = freezed,Object? weeks = null,Object? startsOn = freezed,Object? endsOn = freezed,Object? releasedOn = freezed,Object? conditions = null,Object? exitConditions = null,}) {
  return _then(_ProbationRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,ground: null == ground ? _self.ground : ground // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,weeks: null == weeks ? _self.weeks : weeks // ignore: cast_nullable_to_non_nullable
as int,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as String?,releasedOn: freezed == releasedOn ? _self.releasedOn : releasedOn // ignore: cast_nullable_to_non_nullable
as String?,conditions: null == conditions ? _self._conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<ProbationCondition>,exitConditions: null == exitConditions ? _self.exitConditions : exitConditions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ProbationCondition {

 String get category; String get text;
/// Create a copy of ProbationCondition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProbationConditionCopyWith<ProbationCondition> get copyWith => _$ProbationConditionCopyWithImpl<ProbationCondition>(this as ProbationCondition, _$identity);

  /// Serializes this ProbationCondition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProbationCondition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProbationCondition&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProbationCondition;
  return Object.hash(runtimeType,_this.category,_this.text);
}

@override
String toString() {
  final _this = this as ProbationCondition;
  return 'ProbationCondition(category: ${_this.category}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $ProbationConditionCopyWith<$Res>  {
  factory $ProbationConditionCopyWith(ProbationCondition value, $Res Function(ProbationCondition) _then) = _$ProbationConditionCopyWithImpl;
@useResult
$Res call({
 String category, String text
});




}
/// @nodoc
class _$ProbationConditionCopyWithImpl<$Res>
    implements $ProbationConditionCopyWith<$Res> {
  _$ProbationConditionCopyWithImpl(this._self, this._then);

  final ProbationCondition _self;
  final $Res Function(ProbationCondition) _then;

/// Create a copy of ProbationCondition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? text = null,}) {
  return _then(ProbationCondition(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProbationCondition].
extension ProbationConditionPatterns on ProbationCondition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProbationCondition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProbationCondition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProbationCondition value)  $default,){
final _that = this;
switch (_that) {
case _ProbationCondition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProbationCondition value)?  $default,){
final _that = this;
switch (_that) {
case _ProbationCondition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProbationCondition() when $default != null:
return $default(_that.category,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  String text)  $default,) {final _that = this;
switch (_that) {
case _ProbationCondition():
return $default(_that.category,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  String text)?  $default,) {final _that = this;
switch (_that) {
case _ProbationCondition() when $default != null:
return $default(_that.category,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProbationCondition implements ProbationCondition {
  const _ProbationCondition({this.category = '', this.text = ''});
  factory _ProbationCondition.fromJson(Map<String, dynamic> json) => _$ProbationConditionFromJson(json);

@override@JsonKey() final  String category;
@override@JsonKey() final  String text;

/// Create a copy of ProbationCondition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProbationConditionCopyWith<_ProbationCondition> get copyWith => __$ProbationConditionCopyWithImpl<_ProbationCondition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProbationConditionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProbationCondition&&(identical(other.category, category) || other.category == category)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,category,text);
}

@override
String toString() {
    return 'ProbationCondition(category: $category, text: $text)';
}


}

/// @nodoc
abstract mixin class _$ProbationConditionCopyWith<$Res> implements $ProbationConditionCopyWith<$Res> {
  factory _$ProbationConditionCopyWith(_ProbationCondition value, $Res Function(_ProbationCondition) _then) = __$ProbationConditionCopyWithImpl;
@override @useResult
$Res call({
 String category, String text
});




}
/// @nodoc
class __$ProbationConditionCopyWithImpl<$Res>
    implements _$ProbationConditionCopyWith<$Res> {
  __$ProbationConditionCopyWithImpl(this._self, this._then);

  final _ProbationCondition _self;
  final $Res Function(_ProbationCondition) _then;

/// Create a copy of ProbationCondition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? text = null,}) {
  return _then(_ProbationCondition(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
