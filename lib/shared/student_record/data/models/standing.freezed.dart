// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'standing.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Standing {

 int get requirement; AttendanceFigures get overall; List<int> get thresholds; List<AttendanceFigures> get subjects;/// Every active threshold rule, highest first, in the college's own SOP
/// wording. Absent from older payloads.
 List<LadderStep>? get ladder;
/// Create a copy of Standing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StandingCopyWith<Standing> get copyWith => _$StandingCopyWithImpl<Standing>(this as Standing, _$identity);

  /// Serializes this Standing to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Standing;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Standing&&(identical(other.requirement, _this.requirement) || other.requirement == _this.requirement)&&(identical(other.overall, _this.overall) || other.overall == _this.overall)&&const DeepCollectionEquality().equals(other.thresholds, _this.thresholds)&&const DeepCollectionEquality().equals(other.subjects, _this.subjects)&&const DeepCollectionEquality().equals(other.ladder, _this.ladder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Standing;
  return Object.hash(runtimeType,_this.requirement,_this.overall,const DeepCollectionEquality().hash(_this.thresholds),const DeepCollectionEquality().hash(_this.subjects),const DeepCollectionEquality().hash(_this.ladder));
}

@override
String toString() {
  final _this = this as Standing;
  return 'Standing(requirement: ${_this.requirement}, overall: ${_this.overall}, thresholds: ${_this.thresholds}, subjects: ${_this.subjects}, ladder: ${_this.ladder})';
}


}

/// @nodoc
abstract mixin class $StandingCopyWith<$Res>  {
  factory $StandingCopyWith(Standing value, $Res Function(Standing) _then) = _$StandingCopyWithImpl;
@useResult
$Res call({
 int requirement, AttendanceFigures overall, List<int> thresholds, List<AttendanceFigures> subjects, List<LadderStep>? ladder
});


$AttendanceFiguresCopyWith<$Res> get overall;

}
/// @nodoc
class _$StandingCopyWithImpl<$Res>
    implements $StandingCopyWith<$Res> {
  _$StandingCopyWithImpl(this._self, this._then);

  final Standing _self;
  final $Res Function(Standing) _then;

/// Create a copy of Standing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requirement = null,Object? overall = null,Object? thresholds = null,Object? subjects = null,Object? ladder = freezed,}) {
  return _then(Standing(
requirement: null == requirement ? _self.requirement : requirement // ignore: cast_nullable_to_non_nullable
as int,overall: null == overall ? _self.overall : overall // ignore: cast_nullable_to_non_nullable
as AttendanceFigures,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as List<int>,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<AttendanceFigures>,ladder: freezed == ladder ? _self.ladder : ladder // ignore: cast_nullable_to_non_nullable
as List<LadderStep>?,
  ));
}
/// Create a copy of Standing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceFiguresCopyWith<$Res> get overall {
  
  return $AttendanceFiguresCopyWith<$Res>(_self.overall, (value) {
    return _then(_self.copyWith(overall: value));
  });
}
}


/// Adds pattern-matching-related methods to [Standing].
extension StandingPatterns on Standing {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Standing value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Standing() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Standing value)  $default,){
final _that = this;
switch (_that) {
case _Standing():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Standing value)?  $default,){
final _that = this;
switch (_that) {
case _Standing() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int requirement,  AttendanceFigures overall,  List<int> thresholds,  List<AttendanceFigures> subjects,  List<LadderStep>? ladder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Standing() when $default != null:
return $default(_that.requirement,_that.overall,_that.thresholds,_that.subjects,_that.ladder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int requirement,  AttendanceFigures overall,  List<int> thresholds,  List<AttendanceFigures> subjects,  List<LadderStep>? ladder)  $default,) {final _that = this;
switch (_that) {
case _Standing():
return $default(_that.requirement,_that.overall,_that.thresholds,_that.subjects,_that.ladder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int requirement,  AttendanceFigures overall,  List<int> thresholds,  List<AttendanceFigures> subjects,  List<LadderStep>? ladder)?  $default,) {final _that = this;
switch (_that) {
case _Standing() when $default != null:
return $default(_that.requirement,_that.overall,_that.thresholds,_that.subjects,_that.ladder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Standing implements Standing {
  const _Standing({required this.requirement, required this.overall,  List<int> thresholds = const <int>[],  List<AttendanceFigures> subjects = const <AttendanceFigures>[],  List<LadderStep>? ladder}): _thresholds = thresholds,_subjects = subjects,_ladder = ladder;
  factory _Standing.fromJson(Map<String, dynamic> json) => _$StandingFromJson(json);

@override final  int requirement;
@override final  AttendanceFigures overall;
 final  List<int> _thresholds;
@override@JsonKey() List<int> get thresholds {
  if (_thresholds is EqualUnmodifiableListView) return _thresholds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_thresholds);
}

 final  List<AttendanceFigures> _subjects;
@override@JsonKey() List<AttendanceFigures> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

/// Every active threshold rule, highest first, in the college's own SOP
/// wording. Absent from older payloads.
 final  List<LadderStep>? _ladder;
/// Every active threshold rule, highest first, in the college's own SOP
/// wording. Absent from older payloads.
@override List<LadderStep>? get ladder {
  final value = _ladder;
  if (value == null) return null;
  if (_ladder is EqualUnmodifiableListView) return _ladder;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Standing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StandingCopyWith<_Standing> get copyWith => __$StandingCopyWithImpl<_Standing>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StandingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Standing&&(identical(other.requirement, requirement) || other.requirement == requirement)&&(identical(other.overall, overall) || other.overall == overall)&&const DeepCollectionEquality().equals(other.thresholds, _thresholds)&&const DeepCollectionEquality().equals(other.subjects, _subjects)&&const DeepCollectionEquality().equals(other.ladder, _ladder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,requirement,overall,const DeepCollectionEquality().hash(_thresholds),const DeepCollectionEquality().hash(_subjects),const DeepCollectionEquality().hash(_ladder));
}

@override
String toString() {
    return 'Standing(requirement: $requirement, overall: $overall, thresholds: $thresholds, subjects: $subjects, ladder: $ladder)';
}


}

/// @nodoc
abstract mixin class _$StandingCopyWith<$Res> implements $StandingCopyWith<$Res> {
  factory _$StandingCopyWith(_Standing value, $Res Function(_Standing) _then) = __$StandingCopyWithImpl;
@override @useResult
$Res call({
 int requirement, AttendanceFigures overall, List<int> thresholds, List<AttendanceFigures> subjects, List<LadderStep>? ladder
});


@override $AttendanceFiguresCopyWith<$Res> get overall;

}
/// @nodoc
class __$StandingCopyWithImpl<$Res>
    implements _$StandingCopyWith<$Res> {
  __$StandingCopyWithImpl(this._self, this._then);

  final _Standing _self;
  final $Res Function(_Standing) _then;

/// Create a copy of Standing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requirement = null,Object? overall = null,Object? thresholds = null,Object? subjects = null,Object? ladder = freezed,}) {
  return _then(_Standing(
requirement: null == requirement ? _self.requirement : requirement // ignore: cast_nullable_to_non_nullable
as int,overall: null == overall ? _self.overall : overall // ignore: cast_nullable_to_non_nullable
as AttendanceFigures,thresholds: null == thresholds ? _self._thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as List<int>,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<AttendanceFigures>,ladder: freezed == ladder ? _self._ladder : ladder // ignore: cast_nullable_to_non_nullable
as List<LadderStep>?,
  ));
}

/// Create a copy of Standing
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
mixin _$LadderStep {

 int get level; String get action;
/// Create a copy of LadderStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LadderStepCopyWith<LadderStep> get copyWith => _$LadderStepCopyWithImpl<LadderStep>(this as LadderStep, _$identity);

  /// Serializes this LadderStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LadderStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LadderStep&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.action, _this.action) || other.action == _this.action));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LadderStep;
  return Object.hash(runtimeType,_this.level,_this.action);
}

@override
String toString() {
  final _this = this as LadderStep;
  return 'LadderStep(level: ${_this.level}, action: ${_this.action})';
}


}

/// @nodoc
abstract mixin class $LadderStepCopyWith<$Res>  {
  factory $LadderStepCopyWith(LadderStep value, $Res Function(LadderStep) _then) = _$LadderStepCopyWithImpl;
@useResult
$Res call({
 int level, String action
});




}
/// @nodoc
class _$LadderStepCopyWithImpl<$Res>
    implements $LadderStepCopyWith<$Res> {
  _$LadderStepCopyWithImpl(this._self, this._then);

  final LadderStep _self;
  final $Res Function(LadderStep) _then;

/// Create a copy of LadderStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? action = null,}) {
  return _then(LadderStep(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LadderStep].
extension LadderStepPatterns on LadderStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LadderStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LadderStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LadderStep value)  $default,){
final _that = this;
switch (_that) {
case _LadderStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LadderStep value)?  $default,){
final _that = this;
switch (_that) {
case _LadderStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int level,  String action)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LadderStep() when $default != null:
return $default(_that.level,_that.action);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int level,  String action)  $default,) {final _that = this;
switch (_that) {
case _LadderStep():
return $default(_that.level,_that.action);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int level,  String action)?  $default,) {final _that = this;
switch (_that) {
case _LadderStep() when $default != null:
return $default(_that.level,_that.action);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LadderStep implements LadderStep {
  const _LadderStep({required this.level, this.action = ''});
  factory _LadderStep.fromJson(Map<String, dynamic> json) => _$LadderStepFromJson(json);

@override final  int level;
@override@JsonKey() final  String action;

/// Create a copy of LadderStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LadderStepCopyWith<_LadderStep> get copyWith => __$LadderStepCopyWithImpl<_LadderStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LadderStepToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LadderStep&&(identical(other.level, level) || other.level == level)&&(identical(other.action, action) || other.action == action));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,level,action);
}

@override
String toString() {
    return 'LadderStep(level: $level, action: $action)';
}


}

/// @nodoc
abstract mixin class _$LadderStepCopyWith<$Res> implements $LadderStepCopyWith<$Res> {
  factory _$LadderStepCopyWith(_LadderStep value, $Res Function(_LadderStep) _then) = __$LadderStepCopyWithImpl;
@override @useResult
$Res call({
 int level, String action
});




}
/// @nodoc
class __$LadderStepCopyWithImpl<$Res>
    implements _$LadderStepCopyWith<$Res> {
  __$LadderStepCopyWithImpl(this._self, this._then);

  final _LadderStep _self;
  final $Res Function(_LadderStep) _then;

/// Create a copy of LadderStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? action = null,}) {
  return _then(_LadderStep(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AttendanceFigures {

 int? get course; String get name;/// `null` until the subject has had enough classes to count.
 double? get percent;/// Classes still to be held before [percent] counts (0 = active).
@JsonKey(name: 'activates_in') int? get activatesIn; int get delivered; int get attended; int get excluded; int? get remaining;@JsonKey(name: 'below_requirement') bool get belowRequirement;/// The highest threshold the % is at or above (the next one to fall
/// below), or `null`.
@JsonKey(name: 'next_threshold') int? get nextThreshold;/// Classes that can still be missed in a row before falling below
/// [nextThreshold].
@JsonKey(name: 'can_miss') int? get canMiss;/// Open threshold flags; opaque rows (only their count is shown).
@JsonKey(name: 'open_flags') List<Object?> get openFlags;/// The best % still reachable this year (§8.3). Only the full
/// `attendance/standing/` payload carries it.
@JsonKey(name: 'best_possible') double? get bestPossible;/// Support classes: a count of their own, never part of the %.
@JsonKey(name: 'support_attended') int get supportAttended;@JsonKey(name: 'support_delivered') int get supportDelivered;/// Peer Learning classes, counted apart likewise.
@JsonKey(name: 'peer_attended') int get peerAttended;@JsonKey(name: 'peer_delivered') int get peerDelivered;
/// Create a copy of AttendanceFigures
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceFiguresCopyWith<AttendanceFigures> get copyWith => _$AttendanceFiguresCopyWithImpl<AttendanceFigures>(this as AttendanceFigures, _$identity);

  /// Serializes this AttendanceFigures to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttendanceFigures;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceFigures&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.activatesIn, _this.activatesIn) || other.activatesIn == _this.activatesIn)&&(identical(other.delivered, _this.delivered) || other.delivered == _this.delivered)&&(identical(other.attended, _this.attended) || other.attended == _this.attended)&&(identical(other.excluded, _this.excluded) || other.excluded == _this.excluded)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining)&&(identical(other.belowRequirement, _this.belowRequirement) || other.belowRequirement == _this.belowRequirement)&&(identical(other.nextThreshold, _this.nextThreshold) || other.nextThreshold == _this.nextThreshold)&&(identical(other.canMiss, _this.canMiss) || other.canMiss == _this.canMiss)&&const DeepCollectionEquality().equals(other.openFlags, _this.openFlags)&&(identical(other.bestPossible, _this.bestPossible) || other.bestPossible == _this.bestPossible)&&(identical(other.supportAttended, _this.supportAttended) || other.supportAttended == _this.supportAttended)&&(identical(other.supportDelivered, _this.supportDelivered) || other.supportDelivered == _this.supportDelivered)&&(identical(other.peerAttended, _this.peerAttended) || other.peerAttended == _this.peerAttended)&&(identical(other.peerDelivered, _this.peerDelivered) || other.peerDelivered == _this.peerDelivered));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceFigures;
  return Object.hash(runtimeType,_this.course,_this.name,_this.percent,_this.activatesIn,_this.delivered,_this.attended,_this.excluded,_this.remaining,_this.belowRequirement,_this.nextThreshold,_this.canMiss,const DeepCollectionEquality().hash(_this.openFlags),_this.bestPossible,_this.supportAttended,_this.supportDelivered,_this.peerAttended,_this.peerDelivered);
}

@override
String toString() {
  final _this = this as AttendanceFigures;
  return 'AttendanceFigures(course: ${_this.course}, name: ${_this.name}, percent: ${_this.percent}, activatesIn: ${_this.activatesIn}, delivered: ${_this.delivered}, attended: ${_this.attended}, excluded: ${_this.excluded}, remaining: ${_this.remaining}, belowRequirement: ${_this.belowRequirement}, nextThreshold: ${_this.nextThreshold}, canMiss: ${_this.canMiss}, openFlags: ${_this.openFlags}, bestPossible: ${_this.bestPossible}, supportAttended: ${_this.supportAttended}, supportDelivered: ${_this.supportDelivered}, peerAttended: ${_this.peerAttended}, peerDelivered: ${_this.peerDelivered})';
}


}

/// @nodoc
abstract mixin class $AttendanceFiguresCopyWith<$Res>  {
  factory $AttendanceFiguresCopyWith(AttendanceFigures value, $Res Function(AttendanceFigures) _then) = _$AttendanceFiguresCopyWithImpl;
@useResult
$Res call({
 int? course, String name, double? percent,@JsonKey(name: 'activates_in') int? activatesIn, int delivered, int attended, int excluded, int? remaining,@JsonKey(name: 'below_requirement') bool belowRequirement,@JsonKey(name: 'next_threshold') int? nextThreshold,@JsonKey(name: 'can_miss') int? canMiss,@JsonKey(name: 'open_flags') List<Object?> openFlags,@JsonKey(name: 'best_possible') double? bestPossible,@JsonKey(name: 'support_attended') int supportAttended,@JsonKey(name: 'support_delivered') int supportDelivered,@JsonKey(name: 'peer_attended') int peerAttended,@JsonKey(name: 'peer_delivered') int peerDelivered
});




}
/// @nodoc
class _$AttendanceFiguresCopyWithImpl<$Res>
    implements $AttendanceFiguresCopyWith<$Res> {
  _$AttendanceFiguresCopyWithImpl(this._self, this._then);

  final AttendanceFigures _self;
  final $Res Function(AttendanceFigures) _then;

/// Create a copy of AttendanceFigures
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = freezed,Object? name = null,Object? percent = freezed,Object? activatesIn = freezed,Object? delivered = null,Object? attended = null,Object? excluded = null,Object? remaining = freezed,Object? belowRequirement = null,Object? nextThreshold = freezed,Object? canMiss = freezed,Object? openFlags = null,Object? bestPossible = freezed,Object? supportAttended = null,Object? supportDelivered = null,Object? peerAttended = null,Object? peerDelivered = null,}) {
  return _then(AttendanceFigures(
course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,activatesIn: freezed == activatesIn ? _self.activatesIn : activatesIn // ignore: cast_nullable_to_non_nullable
as int?,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as int,excluded: null == excluded ? _self.excluded : excluded // ignore: cast_nullable_to_non_nullable
as int,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int?,belowRequirement: null == belowRequirement ? _self.belowRequirement : belowRequirement // ignore: cast_nullable_to_non_nullable
as bool,nextThreshold: freezed == nextThreshold ? _self.nextThreshold : nextThreshold // ignore: cast_nullable_to_non_nullable
as int?,canMiss: freezed == canMiss ? _self.canMiss : canMiss // ignore: cast_nullable_to_non_nullable
as int?,openFlags: null == openFlags ? _self.openFlags : openFlags // ignore: cast_nullable_to_non_nullable
as List<Object?>,bestPossible: freezed == bestPossible ? _self.bestPossible : bestPossible // ignore: cast_nullable_to_non_nullable
as double?,supportAttended: null == supportAttended ? _self.supportAttended : supportAttended // ignore: cast_nullable_to_non_nullable
as int,supportDelivered: null == supportDelivered ? _self.supportDelivered : supportDelivered // ignore: cast_nullable_to_non_nullable
as int,peerAttended: null == peerAttended ? _self.peerAttended : peerAttended // ignore: cast_nullable_to_non_nullable
as int,peerDelivered: null == peerDelivered ? _self.peerDelivered : peerDelivered // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceFigures].
extension AttendanceFiguresPatterns on AttendanceFigures {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceFigures value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceFigures() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceFigures value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceFigures():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceFigures value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceFigures() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? course,  String name,  double? percent, @JsonKey(name: 'activates_in')  int? activatesIn,  int delivered,  int attended,  int excluded,  int? remaining, @JsonKey(name: 'below_requirement')  bool belowRequirement, @JsonKey(name: 'next_threshold')  int? nextThreshold, @JsonKey(name: 'can_miss')  int? canMiss, @JsonKey(name: 'open_flags')  List<Object?> openFlags, @JsonKey(name: 'best_possible')  double? bestPossible, @JsonKey(name: 'support_attended')  int supportAttended, @JsonKey(name: 'support_delivered')  int supportDelivered, @JsonKey(name: 'peer_attended')  int peerAttended, @JsonKey(name: 'peer_delivered')  int peerDelivered)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceFigures() when $default != null:
return $default(_that.course,_that.name,_that.percent,_that.activatesIn,_that.delivered,_that.attended,_that.excluded,_that.remaining,_that.belowRequirement,_that.nextThreshold,_that.canMiss,_that.openFlags,_that.bestPossible,_that.supportAttended,_that.supportDelivered,_that.peerAttended,_that.peerDelivered);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? course,  String name,  double? percent, @JsonKey(name: 'activates_in')  int? activatesIn,  int delivered,  int attended,  int excluded,  int? remaining, @JsonKey(name: 'below_requirement')  bool belowRequirement, @JsonKey(name: 'next_threshold')  int? nextThreshold, @JsonKey(name: 'can_miss')  int? canMiss, @JsonKey(name: 'open_flags')  List<Object?> openFlags, @JsonKey(name: 'best_possible')  double? bestPossible, @JsonKey(name: 'support_attended')  int supportAttended, @JsonKey(name: 'support_delivered')  int supportDelivered, @JsonKey(name: 'peer_attended')  int peerAttended, @JsonKey(name: 'peer_delivered')  int peerDelivered)  $default,) {final _that = this;
switch (_that) {
case _AttendanceFigures():
return $default(_that.course,_that.name,_that.percent,_that.activatesIn,_that.delivered,_that.attended,_that.excluded,_that.remaining,_that.belowRequirement,_that.nextThreshold,_that.canMiss,_that.openFlags,_that.bestPossible,_that.supportAttended,_that.supportDelivered,_that.peerAttended,_that.peerDelivered);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? course,  String name,  double? percent, @JsonKey(name: 'activates_in')  int? activatesIn,  int delivered,  int attended,  int excluded,  int? remaining, @JsonKey(name: 'below_requirement')  bool belowRequirement, @JsonKey(name: 'next_threshold')  int? nextThreshold, @JsonKey(name: 'can_miss')  int? canMiss, @JsonKey(name: 'open_flags')  List<Object?> openFlags, @JsonKey(name: 'best_possible')  double? bestPossible, @JsonKey(name: 'support_attended')  int supportAttended, @JsonKey(name: 'support_delivered')  int supportDelivered, @JsonKey(name: 'peer_attended')  int peerAttended, @JsonKey(name: 'peer_delivered')  int peerDelivered)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceFigures() when $default != null:
return $default(_that.course,_that.name,_that.percent,_that.activatesIn,_that.delivered,_that.attended,_that.excluded,_that.remaining,_that.belowRequirement,_that.nextThreshold,_that.canMiss,_that.openFlags,_that.bestPossible,_that.supportAttended,_that.supportDelivered,_that.peerAttended,_that.peerDelivered);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceFigures extends AttendanceFigures {
  const _AttendanceFigures({this.course, this.name = '', this.percent, @JsonKey(name: 'activates_in') this.activatesIn, this.delivered = 0, this.attended = 0, this.excluded = 0, this.remaining, @JsonKey(name: 'below_requirement') this.belowRequirement = false, @JsonKey(name: 'next_threshold') this.nextThreshold, @JsonKey(name: 'can_miss') this.canMiss, @JsonKey(name: 'open_flags')  List<Object?> openFlags = const <Object?>[], @JsonKey(name: 'best_possible') this.bestPossible, @JsonKey(name: 'support_attended') this.supportAttended = 0, @JsonKey(name: 'support_delivered') this.supportDelivered = 0, @JsonKey(name: 'peer_attended') this.peerAttended = 0, @JsonKey(name: 'peer_delivered') this.peerDelivered = 0}): _openFlags = openFlags,super._();
  factory _AttendanceFigures.fromJson(Map<String, dynamic> json) => _$AttendanceFiguresFromJson(json);

@override final  int? course;
@override@JsonKey() final  String name;
/// `null` until the subject has had enough classes to count.
@override final  double? percent;
/// Classes still to be held before [percent] counts (0 = active).
@override@JsonKey(name: 'activates_in') final  int? activatesIn;
@override@JsonKey() final  int delivered;
@override@JsonKey() final  int attended;
@override@JsonKey() final  int excluded;
@override final  int? remaining;
@override@JsonKey(name: 'below_requirement') final  bool belowRequirement;
/// The highest threshold the % is at or above (the next one to fall
/// below), or `null`.
@override@JsonKey(name: 'next_threshold') final  int? nextThreshold;
/// Classes that can still be missed in a row before falling below
/// [nextThreshold].
@override@JsonKey(name: 'can_miss') final  int? canMiss;
/// Open threshold flags; opaque rows (only their count is shown).
 final  List<Object?> _openFlags;
/// Open threshold flags; opaque rows (only their count is shown).
@override@JsonKey(name: 'open_flags') List<Object?> get openFlags {
  if (_openFlags is EqualUnmodifiableListView) return _openFlags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_openFlags);
}

/// The best % still reachable this year (§8.3). Only the full
/// `attendance/standing/` payload carries it.
@override@JsonKey(name: 'best_possible') final  double? bestPossible;
/// Support classes: a count of their own, never part of the %.
@override@JsonKey(name: 'support_attended') final  int supportAttended;
@override@JsonKey(name: 'support_delivered') final  int supportDelivered;
/// Peer Learning classes, counted apart likewise.
@override@JsonKey(name: 'peer_attended') final  int peerAttended;
@override@JsonKey(name: 'peer_delivered') final  int peerDelivered;

/// Create a copy of AttendanceFigures
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceFiguresCopyWith<_AttendanceFigures> get copyWith => __$AttendanceFiguresCopyWithImpl<_AttendanceFigures>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceFiguresToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceFigures&&(identical(other.course, course) || other.course == course)&&(identical(other.name, name) || other.name == name)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.activatesIn, activatesIn) || other.activatesIn == activatesIn)&&(identical(other.delivered, delivered) || other.delivered == delivered)&&(identical(other.attended, attended) || other.attended == attended)&&(identical(other.excluded, excluded) || other.excluded == excluded)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.belowRequirement, belowRequirement) || other.belowRequirement == belowRequirement)&&(identical(other.nextThreshold, nextThreshold) || other.nextThreshold == nextThreshold)&&(identical(other.canMiss, canMiss) || other.canMiss == canMiss)&&const DeepCollectionEquality().equals(other.openFlags, _openFlags)&&(identical(other.bestPossible, bestPossible) || other.bestPossible == bestPossible)&&(identical(other.supportAttended, supportAttended) || other.supportAttended == supportAttended)&&(identical(other.supportDelivered, supportDelivered) || other.supportDelivered == supportDelivered)&&(identical(other.peerAttended, peerAttended) || other.peerAttended == peerAttended)&&(identical(other.peerDelivered, peerDelivered) || other.peerDelivered == peerDelivered));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,course,name,percent,activatesIn,delivered,attended,excluded,remaining,belowRequirement,nextThreshold,canMiss,const DeepCollectionEquality().hash(_openFlags),bestPossible,supportAttended,supportDelivered,peerAttended,peerDelivered);
}

@override
String toString() {
    return 'AttendanceFigures(course: $course, name: $name, percent: $percent, activatesIn: $activatesIn, delivered: $delivered, attended: $attended, excluded: $excluded, remaining: $remaining, belowRequirement: $belowRequirement, nextThreshold: $nextThreshold, canMiss: $canMiss, openFlags: $openFlags, bestPossible: $bestPossible, supportAttended: $supportAttended, supportDelivered: $supportDelivered, peerAttended: $peerAttended, peerDelivered: $peerDelivered)';
}


}

/// @nodoc
abstract mixin class _$AttendanceFiguresCopyWith<$Res> implements $AttendanceFiguresCopyWith<$Res> {
  factory _$AttendanceFiguresCopyWith(_AttendanceFigures value, $Res Function(_AttendanceFigures) _then) = __$AttendanceFiguresCopyWithImpl;
@override @useResult
$Res call({
 int? course, String name, double? percent,@JsonKey(name: 'activates_in') int? activatesIn, int delivered, int attended, int excluded, int? remaining,@JsonKey(name: 'below_requirement') bool belowRequirement,@JsonKey(name: 'next_threshold') int? nextThreshold,@JsonKey(name: 'can_miss') int? canMiss,@JsonKey(name: 'open_flags') List<Object?> openFlags,@JsonKey(name: 'best_possible') double? bestPossible,@JsonKey(name: 'support_attended') int supportAttended,@JsonKey(name: 'support_delivered') int supportDelivered,@JsonKey(name: 'peer_attended') int peerAttended,@JsonKey(name: 'peer_delivered') int peerDelivered
});




}
/// @nodoc
class __$AttendanceFiguresCopyWithImpl<$Res>
    implements _$AttendanceFiguresCopyWith<$Res> {
  __$AttendanceFiguresCopyWithImpl(this._self, this._then);

  final _AttendanceFigures _self;
  final $Res Function(_AttendanceFigures) _then;

/// Create a copy of AttendanceFigures
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = freezed,Object? name = null,Object? percent = freezed,Object? activatesIn = freezed,Object? delivered = null,Object? attended = null,Object? excluded = null,Object? remaining = freezed,Object? belowRequirement = null,Object? nextThreshold = freezed,Object? canMiss = freezed,Object? openFlags = null,Object? bestPossible = freezed,Object? supportAttended = null,Object? supportDelivered = null,Object? peerAttended = null,Object? peerDelivered = null,}) {
  return _then(_AttendanceFigures(
course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,activatesIn: freezed == activatesIn ? _self.activatesIn : activatesIn // ignore: cast_nullable_to_non_nullable
as int?,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as int,excluded: null == excluded ? _self.excluded : excluded // ignore: cast_nullable_to_non_nullable
as int,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int?,belowRequirement: null == belowRequirement ? _self.belowRequirement : belowRequirement // ignore: cast_nullable_to_non_nullable
as bool,nextThreshold: freezed == nextThreshold ? _self.nextThreshold : nextThreshold // ignore: cast_nullable_to_non_nullable
as int?,canMiss: freezed == canMiss ? _self.canMiss : canMiss // ignore: cast_nullable_to_non_nullable
as int?,openFlags: null == openFlags ? _self._openFlags : openFlags // ignore: cast_nullable_to_non_nullable
as List<Object?>,bestPossible: freezed == bestPossible ? _self.bestPossible : bestPossible // ignore: cast_nullable_to_non_nullable
as double?,supportAttended: null == supportAttended ? _self.supportAttended : supportAttended // ignore: cast_nullable_to_non_nullable
as int,supportDelivered: null == supportDelivered ? _self.supportDelivered : supportDelivered // ignore: cast_nullable_to_non_nullable
as int,peerAttended: null == peerAttended ? _self.peerAttended : peerAttended // ignore: cast_nullable_to_non_nullable
as int,peerDelivered: null == peerDelivered ? _self.peerDelivered : peerDelivered // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
