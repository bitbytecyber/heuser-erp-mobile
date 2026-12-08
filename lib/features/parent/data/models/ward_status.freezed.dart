// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ward_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardStatus {

 StatusSuspension? get suspension; StatusProbation? get probation;
/// Create a copy of WardStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardStatusCopyWith<WardStatus> get copyWith => _$WardStatusCopyWithImpl<WardStatus>(this as WardStatus, _$identity);

  /// Serializes this WardStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardStatus&&(identical(other.suspension, _this.suspension) || other.suspension == _this.suspension)&&(identical(other.probation, _this.probation) || other.probation == _this.probation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardStatus;
  return Object.hash(runtimeType,_this.suspension,_this.probation);
}

@override
String toString() {
  final _this = this as WardStatus;
  return 'WardStatus(suspension: ${_this.suspension}, probation: ${_this.probation})';
}


}

/// @nodoc
abstract mixin class $WardStatusCopyWith<$Res>  {
  factory $WardStatusCopyWith(WardStatus value, $Res Function(WardStatus) _then) = _$WardStatusCopyWithImpl;
@useResult
$Res call({
 StatusSuspension? suspension, StatusProbation? probation
});


$StatusSuspensionCopyWith<$Res>? get suspension;$StatusProbationCopyWith<$Res>? get probation;

}
/// @nodoc
class _$WardStatusCopyWithImpl<$Res>
    implements $WardStatusCopyWith<$Res> {
  _$WardStatusCopyWithImpl(this._self, this._then);

  final WardStatus _self;
  final $Res Function(WardStatus) _then;

/// Create a copy of WardStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? suspension = freezed,Object? probation = freezed,}) {
  return _then(WardStatus(
suspension: freezed == suspension ? _self.suspension : suspension // ignore: cast_nullable_to_non_nullable
as StatusSuspension?,probation: freezed == probation ? _self.probation : probation // ignore: cast_nullable_to_non_nullable
as StatusProbation?,
  ));
}
/// Create a copy of WardStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatusSuspensionCopyWith<$Res>? get suspension {
    if (_self.suspension == null) {
    return null;
  }

  return $StatusSuspensionCopyWith<$Res>(_self.suspension!, (value) {
    return _then(_self.copyWith(suspension: value));
  });
}/// Create a copy of WardStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatusProbationCopyWith<$Res>? get probation {
    if (_self.probation == null) {
    return null;
  }

  return $StatusProbationCopyWith<$Res>(_self.probation!, (value) {
    return _then(_self.copyWith(probation: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardStatus].
extension WardStatusPatterns on WardStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardStatus value)  $default,){
final _that = this;
switch (_that) {
case _WardStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardStatus value)?  $default,){
final _that = this;
switch (_that) {
case _WardStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatusSuspension? suspension,  StatusProbation? probation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardStatus() when $default != null:
return $default(_that.suspension,_that.probation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatusSuspension? suspension,  StatusProbation? probation)  $default,) {final _that = this;
switch (_that) {
case _WardStatus():
return $default(_that.suspension,_that.probation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatusSuspension? suspension,  StatusProbation? probation)?  $default,) {final _that = this;
switch (_that) {
case _WardStatus() when $default != null:
return $default(_that.suspension,_that.probation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardStatus extends WardStatus {
  const _WardStatus({this.suspension, this.probation}): super._();
  factory _WardStatus.fromJson(Map<String, dynamic> json) => _$WardStatusFromJson(json);

@override final  StatusSuspension? suspension;
@override final  StatusProbation? probation;

/// Create a copy of WardStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardStatusCopyWith<_WardStatus> get copyWith => __$WardStatusCopyWithImpl<_WardStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardStatus&&(identical(other.suspension, suspension) || other.suspension == suspension)&&(identical(other.probation, probation) || other.probation == probation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,suspension,probation);
}

@override
String toString() {
    return 'WardStatus(suspension: $suspension, probation: $probation)';
}


}

/// @nodoc
abstract mixin class _$WardStatusCopyWith<$Res> implements $WardStatusCopyWith<$Res> {
  factory _$WardStatusCopyWith(_WardStatus value, $Res Function(_WardStatus) _then) = __$WardStatusCopyWithImpl;
@override @useResult
$Res call({
 StatusSuspension? suspension, StatusProbation? probation
});


@override $StatusSuspensionCopyWith<$Res>? get suspension;@override $StatusProbationCopyWith<$Res>? get probation;

}
/// @nodoc
class __$WardStatusCopyWithImpl<$Res>
    implements _$WardStatusCopyWith<$Res> {
  __$WardStatusCopyWithImpl(this._self, this._then);

  final _WardStatus _self;
  final $Res Function(_WardStatus) _then;

/// Create a copy of WardStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? suspension = freezed,Object? probation = freezed,}) {
  return _then(_WardStatus(
suspension: freezed == suspension ? _self.suspension : suspension // ignore: cast_nullable_to_non_nullable
as StatusSuspension?,probation: freezed == probation ? _self.probation : probation // ignore: cast_nullable_to_non_nullable
as StatusProbation?,
  ));
}

/// Create a copy of WardStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatusSuspensionCopyWith<$Res>? get suspension {
    if (_self.suspension == null) {
    return null;
  }

  return $StatusSuspensionCopyWith<$Res>(_self.suspension!, (value) {
    return _then(_self.copyWith(suspension: value));
  });
}/// Create a copy of WardStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatusProbationCopyWith<$Res>? get probation {
    if (_self.probation == null) {
    return null;
  }

  return $StatusProbationCopyWith<$Res>(_self.probation!, (value) {
    return _then(_self.copyWith(probation: value));
  });
}
}


/// @nodoc
mixin _$StatusSuspension {

 int get id;/// The ground ("Suspended: attendance in Computer Science fell …").
 String get outcome; String get rule;@JsonKey(name: 'starts_on') String? get startsOn;/// How it ends ("It is lifted only by the Dean's written decision.").
@JsonKey(name: 'lift_condition') String get liftCondition;/// What it means for the day.
 String get means;
/// Create a copy of StatusSuspension
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusSuspensionCopyWith<StatusSuspension> get copyWith => _$StatusSuspensionCopyWithImpl<StatusSuspension>(this as StatusSuspension, _$identity);

  /// Serializes this StatusSuspension to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatusSuspension;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusSuspension&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.liftCondition, _this.liftCondition) || other.liftCondition == _this.liftCondition)&&(identical(other.means, _this.means) || other.means == _this.means));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatusSuspension;
  return Object.hash(runtimeType,_this.id,_this.outcome,_this.rule,_this.startsOn,_this.liftCondition,_this.means);
}

@override
String toString() {
  final _this = this as StatusSuspension;
  return 'StatusSuspension(id: ${_this.id}, outcome: ${_this.outcome}, rule: ${_this.rule}, startsOn: ${_this.startsOn}, liftCondition: ${_this.liftCondition}, means: ${_this.means})';
}


}

/// @nodoc
abstract mixin class $StatusSuspensionCopyWith<$Res>  {
  factory $StatusSuspensionCopyWith(StatusSuspension value, $Res Function(StatusSuspension) _then) = _$StatusSuspensionCopyWithImpl;
@useResult
$Res call({
 int id, String outcome, String rule,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'lift_condition') String liftCondition, String means
});




}
/// @nodoc
class _$StatusSuspensionCopyWithImpl<$Res>
    implements $StatusSuspensionCopyWith<$Res> {
  _$StatusSuspensionCopyWithImpl(this._self, this._then);

  final StatusSuspension _self;
  final $Res Function(StatusSuspension) _then;

/// Create a copy of StatusSuspension
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? outcome = null,Object? rule = null,Object? startsOn = freezed,Object? liftCondition = null,Object? means = null,}) {
  return _then(StatusSuspension(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,liftCondition: null == liftCondition ? _self.liftCondition : liftCondition // ignore: cast_nullable_to_non_nullable
as String,means: null == means ? _self.means : means // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StatusSuspension].
extension StatusSuspensionPatterns on StatusSuspension {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatusSuspension value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatusSuspension() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatusSuspension value)  $default,){
final _that = this;
switch (_that) {
case _StatusSuspension():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatusSuspension value)?  $default,){
final _that = this;
switch (_that) {
case _StatusSuspension() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String outcome,  String rule, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'lift_condition')  String liftCondition,  String means)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatusSuspension() when $default != null:
return $default(_that.id,_that.outcome,_that.rule,_that.startsOn,_that.liftCondition,_that.means);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String outcome,  String rule, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'lift_condition')  String liftCondition,  String means)  $default,) {final _that = this;
switch (_that) {
case _StatusSuspension():
return $default(_that.id,_that.outcome,_that.rule,_that.startsOn,_that.liftCondition,_that.means);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String outcome,  String rule, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'lift_condition')  String liftCondition,  String means)?  $default,) {final _that = this;
switch (_that) {
case _StatusSuspension() when $default != null:
return $default(_that.id,_that.outcome,_that.rule,_that.startsOn,_that.liftCondition,_that.means);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatusSuspension implements StatusSuspension {
  const _StatusSuspension({required this.id, this.outcome = '', this.rule = '', @JsonKey(name: 'starts_on') this.startsOn, @JsonKey(name: 'lift_condition') this.liftCondition = '', this.means = ''});
  factory _StatusSuspension.fromJson(Map<String, dynamic> json) => _$StatusSuspensionFromJson(json);

@override final  int id;
/// The ground ("Suspended: attendance in Computer Science fell …").
@override@JsonKey() final  String outcome;
@override@JsonKey() final  String rule;
@override@JsonKey(name: 'starts_on') final  String? startsOn;
/// How it ends ("It is lifted only by the Dean's written decision.").
@override@JsonKey(name: 'lift_condition') final  String liftCondition;
/// What it means for the day.
@override@JsonKey() final  String means;

/// Create a copy of StatusSuspension
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusSuspensionCopyWith<_StatusSuspension> get copyWith => __$StatusSuspensionCopyWithImpl<_StatusSuspension>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatusSuspensionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusSuspension&&(identical(other.id, id) || other.id == id)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.liftCondition, liftCondition) || other.liftCondition == liftCondition)&&(identical(other.means, means) || other.means == means));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,outcome,rule,startsOn,liftCondition,means);
}

@override
String toString() {
    return 'StatusSuspension(id: $id, outcome: $outcome, rule: $rule, startsOn: $startsOn, liftCondition: $liftCondition, means: $means)';
}


}

/// @nodoc
abstract mixin class _$StatusSuspensionCopyWith<$Res> implements $StatusSuspensionCopyWith<$Res> {
  factory _$StatusSuspensionCopyWith(_StatusSuspension value, $Res Function(_StatusSuspension) _then) = __$StatusSuspensionCopyWithImpl;
@override @useResult
$Res call({
 int id, String outcome, String rule,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'lift_condition') String liftCondition, String means
});




}
/// @nodoc
class __$StatusSuspensionCopyWithImpl<$Res>
    implements _$StatusSuspensionCopyWith<$Res> {
  __$StatusSuspensionCopyWithImpl(this._self, this._then);

  final _StatusSuspension _self;
  final $Res Function(_StatusSuspension) _then;

/// Create a copy of StatusSuspension
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? outcome = null,Object? rule = null,Object? startsOn = freezed,Object? liftCondition = null,Object? means = null,}) {
  return _then(_StatusSuspension(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,liftCondition: null == liftCondition ? _self.liftCondition : liftCondition // ignore: cast_nullable_to_non_nullable
as String,means: null == means ? _self.means : means // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StatusProbation {

 int get id; String get outcome; String get rule;@JsonKey(name: 'starts_on') String? get startsOn;@JsonKey(name: 'ends_on') String? get endsOn; bool get referred; List<StatusCondition> get conditions;/// What lifts it.
@JsonKey(name: 'exit_conditions') String get exitConditions;
/// Create a copy of StatusProbation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusProbationCopyWith<StatusProbation> get copyWith => _$StatusProbationCopyWithImpl<StatusProbation>(this as StatusProbation, _$identity);

  /// Serializes this StatusProbation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatusProbation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusProbation&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.endsOn, _this.endsOn) || other.endsOn == _this.endsOn)&&(identical(other.referred, _this.referred) || other.referred == _this.referred)&&const DeepCollectionEquality().equals(other.conditions, _this.conditions)&&(identical(other.exitConditions, _this.exitConditions) || other.exitConditions == _this.exitConditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatusProbation;
  return Object.hash(runtimeType,_this.id,_this.outcome,_this.rule,_this.startsOn,_this.endsOn,_this.referred,const DeepCollectionEquality().hash(_this.conditions),_this.exitConditions);
}

@override
String toString() {
  final _this = this as StatusProbation;
  return 'StatusProbation(id: ${_this.id}, outcome: ${_this.outcome}, rule: ${_this.rule}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn}, referred: ${_this.referred}, conditions: ${_this.conditions}, exitConditions: ${_this.exitConditions})';
}


}

/// @nodoc
abstract mixin class $StatusProbationCopyWith<$Res>  {
  factory $StatusProbationCopyWith(StatusProbation value, $Res Function(StatusProbation) _then) = _$StatusProbationCopyWithImpl;
@useResult
$Res call({
 int id, String outcome, String rule,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'ends_on') String? endsOn, bool referred, List<StatusCondition> conditions,@JsonKey(name: 'exit_conditions') String exitConditions
});




}
/// @nodoc
class _$StatusProbationCopyWithImpl<$Res>
    implements $StatusProbationCopyWith<$Res> {
  _$StatusProbationCopyWithImpl(this._self, this._then);

  final StatusProbation _self;
  final $Res Function(StatusProbation) _then;

/// Create a copy of StatusProbation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? outcome = null,Object? rule = null,Object? startsOn = freezed,Object? endsOn = freezed,Object? referred = null,Object? conditions = null,Object? exitConditions = null,}) {
  return _then(StatusProbation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as String?,referred: null == referred ? _self.referred : referred // ignore: cast_nullable_to_non_nullable
as bool,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<StatusCondition>,exitConditions: null == exitConditions ? _self.exitConditions : exitConditions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StatusProbation].
extension StatusProbationPatterns on StatusProbation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatusProbation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatusProbation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatusProbation value)  $default,){
final _that = this;
switch (_that) {
case _StatusProbation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatusProbation value)?  $default,){
final _that = this;
switch (_that) {
case _StatusProbation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String outcome,  String rule, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'ends_on')  String? endsOn,  bool referred,  List<StatusCondition> conditions, @JsonKey(name: 'exit_conditions')  String exitConditions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatusProbation() when $default != null:
return $default(_that.id,_that.outcome,_that.rule,_that.startsOn,_that.endsOn,_that.referred,_that.conditions,_that.exitConditions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String outcome,  String rule, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'ends_on')  String? endsOn,  bool referred,  List<StatusCondition> conditions, @JsonKey(name: 'exit_conditions')  String exitConditions)  $default,) {final _that = this;
switch (_that) {
case _StatusProbation():
return $default(_that.id,_that.outcome,_that.rule,_that.startsOn,_that.endsOn,_that.referred,_that.conditions,_that.exitConditions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String outcome,  String rule, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'ends_on')  String? endsOn,  bool referred,  List<StatusCondition> conditions, @JsonKey(name: 'exit_conditions')  String exitConditions)?  $default,) {final _that = this;
switch (_that) {
case _StatusProbation() when $default != null:
return $default(_that.id,_that.outcome,_that.rule,_that.startsOn,_that.endsOn,_that.referred,_that.conditions,_that.exitConditions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatusProbation implements StatusProbation {
  const _StatusProbation({required this.id, this.outcome = '', this.rule = '', @JsonKey(name: 'starts_on') this.startsOn, @JsonKey(name: 'ends_on') this.endsOn, this.referred = false,  List<StatusCondition> conditions = const <StatusCondition>[], @JsonKey(name: 'exit_conditions') this.exitConditions = ''}): _conditions = conditions;
  factory _StatusProbation.fromJson(Map<String, dynamic> json) => _$StatusProbationFromJson(json);

@override final  int id;
@override@JsonKey() final  String outcome;
@override@JsonKey() final  String rule;
@override@JsonKey(name: 'starts_on') final  String? startsOn;
@override@JsonKey(name: 'ends_on') final  String? endsOn;
@override@JsonKey() final  bool referred;
 final  List<StatusCondition> _conditions;
@override@JsonKey() List<StatusCondition> get conditions {
  if (_conditions is EqualUnmodifiableListView) return _conditions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conditions);
}

/// What lifts it.
@override@JsonKey(name: 'exit_conditions') final  String exitConditions;

/// Create a copy of StatusProbation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusProbationCopyWith<_StatusProbation> get copyWith => __$StatusProbationCopyWithImpl<_StatusProbation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatusProbationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusProbation&&(identical(other.id, id) || other.id == id)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.referred, referred) || other.referred == referred)&&const DeepCollectionEquality().equals(other.conditions, _conditions)&&(identical(other.exitConditions, exitConditions) || other.exitConditions == exitConditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,outcome,rule,startsOn,endsOn,referred,const DeepCollectionEquality().hash(_conditions),exitConditions);
}

@override
String toString() {
    return 'StatusProbation(id: $id, outcome: $outcome, rule: $rule, startsOn: $startsOn, endsOn: $endsOn, referred: $referred, conditions: $conditions, exitConditions: $exitConditions)';
}


}

/// @nodoc
abstract mixin class _$StatusProbationCopyWith<$Res> implements $StatusProbationCopyWith<$Res> {
  factory _$StatusProbationCopyWith(_StatusProbation value, $Res Function(_StatusProbation) _then) = __$StatusProbationCopyWithImpl;
@override @useResult
$Res call({
 int id, String outcome, String rule,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'ends_on') String? endsOn, bool referred, List<StatusCondition> conditions,@JsonKey(name: 'exit_conditions') String exitConditions
});




}
/// @nodoc
class __$StatusProbationCopyWithImpl<$Res>
    implements _$StatusProbationCopyWith<$Res> {
  __$StatusProbationCopyWithImpl(this._self, this._then);

  final _StatusProbation _self;
  final $Res Function(_StatusProbation) _then;

/// Create a copy of StatusProbation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? outcome = null,Object? rule = null,Object? startsOn = freezed,Object? endsOn = freezed,Object? referred = null,Object? conditions = null,Object? exitConditions = null,}) {
  return _then(_StatusProbation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as String?,referred: null == referred ? _self.referred : referred // ignore: cast_nullable_to_non_nullable
as bool,conditions: null == conditions ? _self._conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<StatusCondition>,exitConditions: null == exitConditions ? _self.exitConditions : exitConditions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StatusCondition {

 String get category; String get text;
/// Create a copy of StatusCondition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusConditionCopyWith<StatusCondition> get copyWith => _$StatusConditionCopyWithImpl<StatusCondition>(this as StatusCondition, _$identity);

  /// Serializes this StatusCondition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatusCondition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusCondition&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatusCondition;
  return Object.hash(runtimeType,_this.category,_this.text);
}

@override
String toString() {
  final _this = this as StatusCondition;
  return 'StatusCondition(category: ${_this.category}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $StatusConditionCopyWith<$Res>  {
  factory $StatusConditionCopyWith(StatusCondition value, $Res Function(StatusCondition) _then) = _$StatusConditionCopyWithImpl;
@useResult
$Res call({
 String category, String text
});




}
/// @nodoc
class _$StatusConditionCopyWithImpl<$Res>
    implements $StatusConditionCopyWith<$Res> {
  _$StatusConditionCopyWithImpl(this._self, this._then);

  final StatusCondition _self;
  final $Res Function(StatusCondition) _then;

/// Create a copy of StatusCondition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? text = null,}) {
  return _then(StatusCondition(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StatusCondition].
extension StatusConditionPatterns on StatusCondition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatusCondition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatusCondition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatusCondition value)  $default,){
final _that = this;
switch (_that) {
case _StatusCondition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatusCondition value)?  $default,){
final _that = this;
switch (_that) {
case _StatusCondition() when $default != null:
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
case _StatusCondition() when $default != null:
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
case _StatusCondition():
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
case _StatusCondition() when $default != null:
return $default(_that.category,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatusCondition implements StatusCondition {
  const _StatusCondition({this.category = '', this.text = ''});
  factory _StatusCondition.fromJson(Map<String, dynamic> json) => _$StatusConditionFromJson(json);

@override@JsonKey() final  String category;
@override@JsonKey() final  String text;

/// Create a copy of StatusCondition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusConditionCopyWith<_StatusCondition> get copyWith => __$StatusConditionCopyWithImpl<_StatusCondition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatusConditionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusCondition&&(identical(other.category, category) || other.category == category)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,category,text);
}

@override
String toString() {
    return 'StatusCondition(category: $category, text: $text)';
}


}

/// @nodoc
abstract mixin class _$StatusConditionCopyWith<$Res> implements $StatusConditionCopyWith<$Res> {
  factory _$StatusConditionCopyWith(_StatusCondition value, $Res Function(_StatusCondition) _then) = __$StatusConditionCopyWithImpl;
@override @useResult
$Res call({
 String category, String text
});




}
/// @nodoc
class __$StatusConditionCopyWithImpl<$Res>
    implements _$StatusConditionCopyWith<$Res> {
  __$StatusConditionCopyWithImpl(this._self, this._then);

  final _StatusCondition _self;
  final $Res Function(_StatusCondition) _then;

/// Create a copy of StatusCondition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? text = null,}) {
  return _then(_StatusCondition(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
