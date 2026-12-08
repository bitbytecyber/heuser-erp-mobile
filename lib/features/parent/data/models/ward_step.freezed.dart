// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ward_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardSteps {

 List<WardStep> get steps;
/// Create a copy of WardSteps
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardStepsCopyWith<WardSteps> get copyWith => _$WardStepsCopyWithImpl<WardSteps>(this as WardSteps, _$identity);

  /// Serializes this WardSteps to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardSteps;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardSteps&&const DeepCollectionEquality().equals(other.steps, _this.steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardSteps;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.steps));
}

@override
String toString() {
  final _this = this as WardSteps;
  return 'WardSteps(steps: ${_this.steps})';
}


}

/// @nodoc
abstract mixin class $WardStepsCopyWith<$Res>  {
  factory $WardStepsCopyWith(WardSteps value, $Res Function(WardSteps) _then) = _$WardStepsCopyWithImpl;
@useResult
$Res call({
 List<WardStep> steps
});




}
/// @nodoc
class _$WardStepsCopyWithImpl<$Res>
    implements $WardStepsCopyWith<$Res> {
  _$WardStepsCopyWithImpl(this._self, this._then);

  final WardSteps _self;
  final $Res Function(WardSteps) _then;

/// Create a copy of WardSteps
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? steps = null,}) {
  return _then(WardSteps(
steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<WardStep>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardSteps].
extension WardStepsPatterns on WardSteps {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardSteps value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardSteps() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardSteps value)  $default,){
final _that = this;
switch (_that) {
case _WardSteps():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardSteps value)?  $default,){
final _that = this;
switch (_that) {
case _WardSteps() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardStep> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardSteps() when $default != null:
return $default(_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardStep> steps)  $default,) {final _that = this;
switch (_that) {
case _WardSteps():
return $default(_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardStep> steps)?  $default,) {final _that = this;
switch (_that) {
case _WardSteps() when $default != null:
return $default(_that.steps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardSteps implements WardSteps {
  const _WardSteps({ List<WardStep> steps = const <WardStep>[]}): _steps = steps;
  factory _WardSteps.fromJson(Map<String, dynamic> json) => _$WardStepsFromJson(json);

 final  List<WardStep> _steps;
@override@JsonKey() List<WardStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of WardSteps
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardStepsCopyWith<_WardSteps> get copyWith => __$WardStepsCopyWithImpl<_WardSteps>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardStepsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardSteps&&const DeepCollectionEquality().equals(other.steps, _steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_steps));
}

@override
String toString() {
    return 'WardSteps(steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$WardStepsCopyWith<$Res> implements $WardStepsCopyWith<$Res> {
  factory _$WardStepsCopyWith(_WardSteps value, $Res Function(_WardSteps) _then) = __$WardStepsCopyWithImpl;
@override @useResult
$Res call({
 List<WardStep> steps
});




}
/// @nodoc
class __$WardStepsCopyWithImpl<$Res>
    implements _$WardStepsCopyWith<$Res> {
  __$WardStepsCopyWithImpl(this._self, this._then);

  final _WardSteps _self;
  final $Res Function(_WardSteps) _then;

/// Create a copy of WardSteps
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? steps = null,}) {
  return _then(_WardSteps(
steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<WardStep>,
  ));
}


}


/// @nodoc
mixin _$WardStep {

 String get on;/// `ladder` or `threshold`.
 String get type;/// `late`, `bunk`, `absence`… or `threshold`.
 String get kind;@JsonKey(name: 'kind_label') String get kindLabel; int get level;/// The subject, or `null` for the overall figure.
 String? get subject;/// What the college did, in the SOP's words.
 String get action; String get rule;/// A threshold flag's `open` / `recovering` / `lifted`.
 String? get status;
/// Create a copy of WardStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardStepCopyWith<WardStep> get copyWith => _$WardStepCopyWithImpl<WardStep>(this as WardStep, _$identity);

  /// Serializes this WardStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardStep&&(identical(other.on, _this.on) || other.on == _this.on)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.kindLabel, _this.kindLabel) || other.kindLabel == _this.kindLabel)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardStep;
  return Object.hash(runtimeType,_this.on,_this.type,_this.kind,_this.kindLabel,_this.level,_this.subject,_this.action,_this.rule,_this.status);
}

@override
String toString() {
  final _this = this as WardStep;
  return 'WardStep(on: ${_this.on}, type: ${_this.type}, kind: ${_this.kind}, kindLabel: ${_this.kindLabel}, level: ${_this.level}, subject: ${_this.subject}, action: ${_this.action}, rule: ${_this.rule}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $WardStepCopyWith<$Res>  {
  factory $WardStepCopyWith(WardStep value, $Res Function(WardStep) _then) = _$WardStepCopyWithImpl;
@useResult
$Res call({
 String on, String type, String kind,@JsonKey(name: 'kind_label') String kindLabel, int level, String? subject, String action, String rule, String? status
});




}
/// @nodoc
class _$WardStepCopyWithImpl<$Res>
    implements $WardStepCopyWith<$Res> {
  _$WardStepCopyWithImpl(this._self, this._then);

  final WardStep _self;
  final $Res Function(WardStep) _then;

/// Create a copy of WardStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? on = null,Object? type = null,Object? kind = null,Object? kindLabel = null,Object? level = null,Object? subject = freezed,Object? action = null,Object? rule = null,Object? status = freezed,}) {
  return _then(WardStep(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardStep].
extension WardStepPatterns on WardStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardStep value)  $default,){
final _that = this;
switch (_that) {
case _WardStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardStep value)?  $default,){
final _that = this;
switch (_that) {
case _WardStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String on,  String type,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  int level,  String? subject,  String action,  String rule,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardStep() when $default != null:
return $default(_that.on,_that.type,_that.kind,_that.kindLabel,_that.level,_that.subject,_that.action,_that.rule,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String on,  String type,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  int level,  String? subject,  String action,  String rule,  String? status)  $default,) {final _that = this;
switch (_that) {
case _WardStep():
return $default(_that.on,_that.type,_that.kind,_that.kindLabel,_that.level,_that.subject,_that.action,_that.rule,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String on,  String type,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  int level,  String? subject,  String action,  String rule,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _WardStep() when $default != null:
return $default(_that.on,_that.type,_that.kind,_that.kindLabel,_that.level,_that.subject,_that.action,_that.rule,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardStep implements WardStep {
  const _WardStep({required this.on, this.type = 'ladder', this.kind = '', @JsonKey(name: 'kind_label') this.kindLabel = '', this.level = 0, this.subject, this.action = '', this.rule = '', this.status});
  factory _WardStep.fromJson(Map<String, dynamic> json) => _$WardStepFromJson(json);

@override final  String on;
/// `ladder` or `threshold`.
@override@JsonKey() final  String type;
/// `late`, `bunk`, `absence`… or `threshold`.
@override@JsonKey() final  String kind;
@override@JsonKey(name: 'kind_label') final  String kindLabel;
@override@JsonKey() final  int level;
/// The subject, or `null` for the overall figure.
@override final  String? subject;
/// What the college did, in the SOP's words.
@override@JsonKey() final  String action;
@override@JsonKey() final  String rule;
/// A threshold flag's `open` / `recovering` / `lifted`.
@override final  String? status;

/// Create a copy of WardStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardStepCopyWith<_WardStep> get copyWith => __$WardStepCopyWithImpl<_WardStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardStepToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardStep&&(identical(other.on, on) || other.on == on)&&(identical(other.type, type) || other.type == type)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.kindLabel, kindLabel) || other.kindLabel == kindLabel)&&(identical(other.level, level) || other.level == level)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.action, action) || other.action == action)&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,on,type,kind,kindLabel,level,subject,action,rule,status);
}

@override
String toString() {
    return 'WardStep(on: $on, type: $type, kind: $kind, kindLabel: $kindLabel, level: $level, subject: $subject, action: $action, rule: $rule, status: $status)';
}


}

/// @nodoc
abstract mixin class _$WardStepCopyWith<$Res> implements $WardStepCopyWith<$Res> {
  factory _$WardStepCopyWith(_WardStep value, $Res Function(_WardStep) _then) = __$WardStepCopyWithImpl;
@override @useResult
$Res call({
 String on, String type, String kind,@JsonKey(name: 'kind_label') String kindLabel, int level, String? subject, String action, String rule, String? status
});




}
/// @nodoc
class __$WardStepCopyWithImpl<$Res>
    implements _$WardStepCopyWith<$Res> {
  __$WardStepCopyWithImpl(this._self, this._then);

  final _WardStep _self;
  final $Res Function(_WardStep) _then;

/// Create a copy of WardStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? on = null,Object? type = null,Object? kind = null,Object? kindLabel = null,Object? level = null,Object? subject = freezed,Object? action = null,Object? rule = null,Object? status = freezed,}) {
  return _then(_WardStep(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
