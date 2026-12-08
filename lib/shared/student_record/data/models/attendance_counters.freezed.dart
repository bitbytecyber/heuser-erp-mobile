// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_counters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceCounters {

 List<SubjectCounters> get subjects;@JsonKey(name: 'lates_total') int get latesTotal;@JsonKey(name: 'late_step') ConductStep? get lateStep;@JsonKey(name: 'hla_step') ConductStep? get hlaStep;@JsonKey(name: 'absence_step') ConductStep? get absenceStep;
/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceCountersCopyWith<AttendanceCounters> get copyWith => _$AttendanceCountersCopyWithImpl<AttendanceCounters>(this as AttendanceCounters, _$identity);

  /// Serializes this AttendanceCounters to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttendanceCounters;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceCounters&&const DeepCollectionEquality().equals(other.subjects, _this.subjects)&&(identical(other.latesTotal, _this.latesTotal) || other.latesTotal == _this.latesTotal)&&(identical(other.lateStep, _this.lateStep) || other.lateStep == _this.lateStep)&&(identical(other.hlaStep, _this.hlaStep) || other.hlaStep == _this.hlaStep)&&(identical(other.absenceStep, _this.absenceStep) || other.absenceStep == _this.absenceStep));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceCounters;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.subjects),_this.latesTotal,_this.lateStep,_this.hlaStep,_this.absenceStep);
}

@override
String toString() {
  final _this = this as AttendanceCounters;
  return 'AttendanceCounters(subjects: ${_this.subjects}, latesTotal: ${_this.latesTotal}, lateStep: ${_this.lateStep}, hlaStep: ${_this.hlaStep}, absenceStep: ${_this.absenceStep})';
}


}

/// @nodoc
abstract mixin class $AttendanceCountersCopyWith<$Res>  {
  factory $AttendanceCountersCopyWith(AttendanceCounters value, $Res Function(AttendanceCounters) _then) = _$AttendanceCountersCopyWithImpl;
@useResult
$Res call({
 List<SubjectCounters> subjects,@JsonKey(name: 'lates_total') int latesTotal,@JsonKey(name: 'late_step') ConductStep? lateStep,@JsonKey(name: 'hla_step') ConductStep? hlaStep,@JsonKey(name: 'absence_step') ConductStep? absenceStep
});


$ConductStepCopyWith<$Res>? get lateStep;$ConductStepCopyWith<$Res>? get hlaStep;$ConductStepCopyWith<$Res>? get absenceStep;

}
/// @nodoc
class _$AttendanceCountersCopyWithImpl<$Res>
    implements $AttendanceCountersCopyWith<$Res> {
  _$AttendanceCountersCopyWithImpl(this._self, this._then);

  final AttendanceCounters _self;
  final $Res Function(AttendanceCounters) _then;

/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subjects = null,Object? latesTotal = null,Object? lateStep = freezed,Object? hlaStep = freezed,Object? absenceStep = freezed,}) {
  return _then(AttendanceCounters(
subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<SubjectCounters>,latesTotal: null == latesTotal ? _self.latesTotal : latesTotal // ignore: cast_nullable_to_non_nullable
as int,lateStep: freezed == lateStep ? _self.lateStep : lateStep // ignore: cast_nullable_to_non_nullable
as ConductStep?,hlaStep: freezed == hlaStep ? _self.hlaStep : hlaStep // ignore: cast_nullable_to_non_nullable
as ConductStep?,absenceStep: freezed == absenceStep ? _self.absenceStep : absenceStep // ignore: cast_nullable_to_non_nullable
as ConductStep?,
  ));
}
/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConductStepCopyWith<$Res>? get lateStep {
    if (_self.lateStep == null) {
    return null;
  }

  return $ConductStepCopyWith<$Res>(_self.lateStep!, (value) {
    return _then(_self.copyWith(lateStep: value));
  });
}/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConductStepCopyWith<$Res>? get hlaStep {
    if (_self.hlaStep == null) {
    return null;
  }

  return $ConductStepCopyWith<$Res>(_self.hlaStep!, (value) {
    return _then(_self.copyWith(hlaStep: value));
  });
}/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConductStepCopyWith<$Res>? get absenceStep {
    if (_self.absenceStep == null) {
    return null;
  }

  return $ConductStepCopyWith<$Res>(_self.absenceStep!, (value) {
    return _then(_self.copyWith(absenceStep: value));
  });
}
}


/// Adds pattern-matching-related methods to [AttendanceCounters].
extension AttendanceCountersPatterns on AttendanceCounters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceCounters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceCounters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceCounters value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceCounters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceCounters value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceCounters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SubjectCounters> subjects, @JsonKey(name: 'lates_total')  int latesTotal, @JsonKey(name: 'late_step')  ConductStep? lateStep, @JsonKey(name: 'hla_step')  ConductStep? hlaStep, @JsonKey(name: 'absence_step')  ConductStep? absenceStep)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceCounters() when $default != null:
return $default(_that.subjects,_that.latesTotal,_that.lateStep,_that.hlaStep,_that.absenceStep);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SubjectCounters> subjects, @JsonKey(name: 'lates_total')  int latesTotal, @JsonKey(name: 'late_step')  ConductStep? lateStep, @JsonKey(name: 'hla_step')  ConductStep? hlaStep, @JsonKey(name: 'absence_step')  ConductStep? absenceStep)  $default,) {final _that = this;
switch (_that) {
case _AttendanceCounters():
return $default(_that.subjects,_that.latesTotal,_that.lateStep,_that.hlaStep,_that.absenceStep);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SubjectCounters> subjects, @JsonKey(name: 'lates_total')  int latesTotal, @JsonKey(name: 'late_step')  ConductStep? lateStep, @JsonKey(name: 'hla_step')  ConductStep? hlaStep, @JsonKey(name: 'absence_step')  ConductStep? absenceStep)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceCounters() when $default != null:
return $default(_that.subjects,_that.latesTotal,_that.lateStep,_that.hlaStep,_that.absenceStep);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceCounters implements AttendanceCounters {
  const _AttendanceCounters({ List<SubjectCounters> subjects = const <SubjectCounters>[], @JsonKey(name: 'lates_total') this.latesTotal = 0, @JsonKey(name: 'late_step') this.lateStep, @JsonKey(name: 'hla_step') this.hlaStep, @JsonKey(name: 'absence_step') this.absenceStep}): _subjects = subjects;
  factory _AttendanceCounters.fromJson(Map<String, dynamic> json) => _$AttendanceCountersFromJson(json);

 final  List<SubjectCounters> _subjects;
@override@JsonKey() List<SubjectCounters> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

@override@JsonKey(name: 'lates_total') final  int latesTotal;
@override@JsonKey(name: 'late_step') final  ConductStep? lateStep;
@override@JsonKey(name: 'hla_step') final  ConductStep? hlaStep;
@override@JsonKey(name: 'absence_step') final  ConductStep? absenceStep;

/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceCountersCopyWith<_AttendanceCounters> get copyWith => __$AttendanceCountersCopyWithImpl<_AttendanceCounters>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceCountersToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceCounters&&const DeepCollectionEquality().equals(other.subjects, _subjects)&&(identical(other.latesTotal, latesTotal) || other.latesTotal == latesTotal)&&(identical(other.lateStep, lateStep) || other.lateStep == lateStep)&&(identical(other.hlaStep, hlaStep) || other.hlaStep == hlaStep)&&(identical(other.absenceStep, absenceStep) || other.absenceStep == absenceStep));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_subjects),latesTotal,lateStep,hlaStep,absenceStep);
}

@override
String toString() {
    return 'AttendanceCounters(subjects: $subjects, latesTotal: $latesTotal, lateStep: $lateStep, hlaStep: $hlaStep, absenceStep: $absenceStep)';
}


}

/// @nodoc
abstract mixin class _$AttendanceCountersCopyWith<$Res> implements $AttendanceCountersCopyWith<$Res> {
  factory _$AttendanceCountersCopyWith(_AttendanceCounters value, $Res Function(_AttendanceCounters) _then) = __$AttendanceCountersCopyWithImpl;
@override @useResult
$Res call({
 List<SubjectCounters> subjects,@JsonKey(name: 'lates_total') int latesTotal,@JsonKey(name: 'late_step') ConductStep? lateStep,@JsonKey(name: 'hla_step') ConductStep? hlaStep,@JsonKey(name: 'absence_step') ConductStep? absenceStep
});


@override $ConductStepCopyWith<$Res>? get lateStep;@override $ConductStepCopyWith<$Res>? get hlaStep;@override $ConductStepCopyWith<$Res>? get absenceStep;

}
/// @nodoc
class __$AttendanceCountersCopyWithImpl<$Res>
    implements _$AttendanceCountersCopyWith<$Res> {
  __$AttendanceCountersCopyWithImpl(this._self, this._then);

  final _AttendanceCounters _self;
  final $Res Function(_AttendanceCounters) _then;

/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subjects = null,Object? latesTotal = null,Object? lateStep = freezed,Object? hlaStep = freezed,Object? absenceStep = freezed,}) {
  return _then(_AttendanceCounters(
subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<SubjectCounters>,latesTotal: null == latesTotal ? _self.latesTotal : latesTotal // ignore: cast_nullable_to_non_nullable
as int,lateStep: freezed == lateStep ? _self.lateStep : lateStep // ignore: cast_nullable_to_non_nullable
as ConductStep?,hlaStep: freezed == hlaStep ? _self.hlaStep : hlaStep // ignore: cast_nullable_to_non_nullable
as ConductStep?,absenceStep: freezed == absenceStep ? _self.absenceStep : absenceStep // ignore: cast_nullable_to_non_nullable
as ConductStep?,
  ));
}

/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConductStepCopyWith<$Res>? get lateStep {
    if (_self.lateStep == null) {
    return null;
  }

  return $ConductStepCopyWith<$Res>(_self.lateStep!, (value) {
    return _then(_self.copyWith(lateStep: value));
  });
}/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConductStepCopyWith<$Res>? get hlaStep {
    if (_self.hlaStep == null) {
    return null;
  }

  return $ConductStepCopyWith<$Res>(_self.hlaStep!, (value) {
    return _then(_self.copyWith(hlaStep: value));
  });
}/// Create a copy of AttendanceCounters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConductStepCopyWith<$Res>? get absenceStep {
    if (_self.absenceStep == null) {
    return null;
  }

  return $ConductStepCopyWith<$Res>(_self.absenceStep!, (value) {
    return _then(_self.copyWith(absenceStep: value));
  });
}
}


/// @nodoc
mixin _$SubjectCounters {

 int get course; String get name; int get lates; int get bunks;@JsonKey(name: 'bunk_step') ConductStep? get bunkStep;
/// Create a copy of SubjectCounters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectCountersCopyWith<SubjectCounters> get copyWith => _$SubjectCountersCopyWithImpl<SubjectCounters>(this as SubjectCounters, _$identity);

  /// Serializes this SubjectCounters to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubjectCounters;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectCounters&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.lates, _this.lates) || other.lates == _this.lates)&&(identical(other.bunks, _this.bunks) || other.bunks == _this.bunks)&&(identical(other.bunkStep, _this.bunkStep) || other.bunkStep == _this.bunkStep));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubjectCounters;
  return Object.hash(runtimeType,_this.course,_this.name,_this.lates,_this.bunks,_this.bunkStep);
}

@override
String toString() {
  final _this = this as SubjectCounters;
  return 'SubjectCounters(course: ${_this.course}, name: ${_this.name}, lates: ${_this.lates}, bunks: ${_this.bunks}, bunkStep: ${_this.bunkStep})';
}


}

/// @nodoc
abstract mixin class $SubjectCountersCopyWith<$Res>  {
  factory $SubjectCountersCopyWith(SubjectCounters value, $Res Function(SubjectCounters) _then) = _$SubjectCountersCopyWithImpl;
@useResult
$Res call({
 int course, String name, int lates, int bunks,@JsonKey(name: 'bunk_step') ConductStep? bunkStep
});


$ConductStepCopyWith<$Res>? get bunkStep;

}
/// @nodoc
class _$SubjectCountersCopyWithImpl<$Res>
    implements $SubjectCountersCopyWith<$Res> {
  _$SubjectCountersCopyWithImpl(this._self, this._then);

  final SubjectCounters _self;
  final $Res Function(SubjectCounters) _then;

/// Create a copy of SubjectCounters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,Object? name = null,Object? lates = null,Object? bunks = null,Object? bunkStep = freezed,}) {
  return _then(SubjectCounters(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lates: null == lates ? _self.lates : lates // ignore: cast_nullable_to_non_nullable
as int,bunks: null == bunks ? _self.bunks : bunks // ignore: cast_nullable_to_non_nullable
as int,bunkStep: freezed == bunkStep ? _self.bunkStep : bunkStep // ignore: cast_nullable_to_non_nullable
as ConductStep?,
  ));
}
/// Create a copy of SubjectCounters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConductStepCopyWith<$Res>? get bunkStep {
    if (_self.bunkStep == null) {
    return null;
  }

  return $ConductStepCopyWith<$Res>(_self.bunkStep!, (value) {
    return _then(_self.copyWith(bunkStep: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubjectCounters].
extension SubjectCountersPatterns on SubjectCounters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectCounters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectCounters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectCounters value)  $default,){
final _that = this;
switch (_that) {
case _SubjectCounters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectCounters value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectCounters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int course,  String name,  int lates,  int bunks, @JsonKey(name: 'bunk_step')  ConductStep? bunkStep)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectCounters() when $default != null:
return $default(_that.course,_that.name,_that.lates,_that.bunks,_that.bunkStep);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int course,  String name,  int lates,  int bunks, @JsonKey(name: 'bunk_step')  ConductStep? bunkStep)  $default,) {final _that = this;
switch (_that) {
case _SubjectCounters():
return $default(_that.course,_that.name,_that.lates,_that.bunks,_that.bunkStep);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int course,  String name,  int lates,  int bunks, @JsonKey(name: 'bunk_step')  ConductStep? bunkStep)?  $default,) {final _that = this;
switch (_that) {
case _SubjectCounters() when $default != null:
return $default(_that.course,_that.name,_that.lates,_that.bunks,_that.bunkStep);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubjectCounters implements SubjectCounters {
  const _SubjectCounters({required this.course, this.name = '', this.lates = 0, this.bunks = 0, @JsonKey(name: 'bunk_step') this.bunkStep});
  factory _SubjectCounters.fromJson(Map<String, dynamic> json) => _$SubjectCountersFromJson(json);

@override final  int course;
@override@JsonKey() final  String name;
@override@JsonKey() final  int lates;
@override@JsonKey() final  int bunks;
@override@JsonKey(name: 'bunk_step') final  ConductStep? bunkStep;

/// Create a copy of SubjectCounters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectCountersCopyWith<_SubjectCounters> get copyWith => __$SubjectCountersCopyWithImpl<_SubjectCounters>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubjectCountersToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectCounters&&(identical(other.course, course) || other.course == course)&&(identical(other.name, name) || other.name == name)&&(identical(other.lates, lates) || other.lates == lates)&&(identical(other.bunks, bunks) || other.bunks == bunks)&&(identical(other.bunkStep, bunkStep) || other.bunkStep == bunkStep));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,course,name,lates,bunks,bunkStep);
}

@override
String toString() {
    return 'SubjectCounters(course: $course, name: $name, lates: $lates, bunks: $bunks, bunkStep: $bunkStep)';
}


}

/// @nodoc
abstract mixin class _$SubjectCountersCopyWith<$Res> implements $SubjectCountersCopyWith<$Res> {
  factory _$SubjectCountersCopyWith(_SubjectCounters value, $Res Function(_SubjectCounters) _then) = __$SubjectCountersCopyWithImpl;
@override @useResult
$Res call({
 int course, String name, int lates, int bunks,@JsonKey(name: 'bunk_step') ConductStep? bunkStep
});


@override $ConductStepCopyWith<$Res>? get bunkStep;

}
/// @nodoc
class __$SubjectCountersCopyWithImpl<$Res>
    implements _$SubjectCountersCopyWith<$Res> {
  __$SubjectCountersCopyWithImpl(this._self, this._then);

  final _SubjectCounters _self;
  final $Res Function(_SubjectCounters) _then;

/// Create a copy of SubjectCounters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? name = null,Object? lates = null,Object? bunks = null,Object? bunkStep = freezed,}) {
  return _then(_SubjectCounters(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lates: null == lates ? _self.lates : lates // ignore: cast_nullable_to_non_nullable
as int,bunks: null == bunks ? _self.bunks : bunks // ignore: cast_nullable_to_non_nullable
as int,bunkStep: freezed == bunkStep ? _self.bunkStep : bunkStep // ignore: cast_nullable_to_non_nullable
as ConductStep?,
  ));
}

/// Create a copy of SubjectCounters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConductStepCopyWith<$Res>? get bunkStep {
    if (_self.bunkStep == null) {
    return null;
  }

  return $ConductStepCopyWith<$Res>(_self.bunkStep!, (value) {
    return _then(_self.copyWith(bunkStep: value));
  });
}
}


/// @nodoc
mixin _$ConductStep {

 int get level; String? get on; String get action;
/// Create a copy of ConductStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConductStepCopyWith<ConductStep> get copyWith => _$ConductStepCopyWithImpl<ConductStep>(this as ConductStep, _$identity);

  /// Serializes this ConductStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConductStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConductStep&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.on, _this.on) || other.on == _this.on)&&(identical(other.action, _this.action) || other.action == _this.action));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConductStep;
  return Object.hash(runtimeType,_this.level,_this.on,_this.action);
}

@override
String toString() {
  final _this = this as ConductStep;
  return 'ConductStep(level: ${_this.level}, on: ${_this.on}, action: ${_this.action})';
}


}

/// @nodoc
abstract mixin class $ConductStepCopyWith<$Res>  {
  factory $ConductStepCopyWith(ConductStep value, $Res Function(ConductStep) _then) = _$ConductStepCopyWithImpl;
@useResult
$Res call({
 int level, String? on, String action
});




}
/// @nodoc
class _$ConductStepCopyWithImpl<$Res>
    implements $ConductStepCopyWith<$Res> {
  _$ConductStepCopyWithImpl(this._self, this._then);

  final ConductStep _self;
  final $Res Function(ConductStep) _then;

/// Create a copy of ConductStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? on = freezed,Object? action = null,}) {
  return _then(ConductStep(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,on: freezed == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConductStep].
extension ConductStepPatterns on ConductStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConductStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConductStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConductStep value)  $default,){
final _that = this;
switch (_that) {
case _ConductStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConductStep value)?  $default,){
final _that = this;
switch (_that) {
case _ConductStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int level,  String? on,  String action)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConductStep() when $default != null:
return $default(_that.level,_that.on,_that.action);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int level,  String? on,  String action)  $default,) {final _that = this;
switch (_that) {
case _ConductStep():
return $default(_that.level,_that.on,_that.action);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int level,  String? on,  String action)?  $default,) {final _that = this;
switch (_that) {
case _ConductStep() when $default != null:
return $default(_that.level,_that.on,_that.action);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConductStep implements ConductStep {
  const _ConductStep({this.level = 0, this.on, this.action = ''});
  factory _ConductStep.fromJson(Map<String, dynamic> json) => _$ConductStepFromJson(json);

@override@JsonKey() final  int level;
@override final  String? on;
@override@JsonKey() final  String action;

/// Create a copy of ConductStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConductStepCopyWith<_ConductStep> get copyWith => __$ConductStepCopyWithImpl<_ConductStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConductStepToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConductStep&&(identical(other.level, level) || other.level == level)&&(identical(other.on, on) || other.on == on)&&(identical(other.action, action) || other.action == action));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,level,on,action);
}

@override
String toString() {
    return 'ConductStep(level: $level, on: $on, action: $action)';
}


}

/// @nodoc
abstract mixin class _$ConductStepCopyWith<$Res> implements $ConductStepCopyWith<$Res> {
  factory _$ConductStepCopyWith(_ConductStep value, $Res Function(_ConductStep) _then) = __$ConductStepCopyWithImpl;
@override @useResult
$Res call({
 int level, String? on, String action
});




}
/// @nodoc
class __$ConductStepCopyWithImpl<$Res>
    implements _$ConductStepCopyWith<$Res> {
  __$ConductStepCopyWithImpl(this._self, this._then);

  final _ConductStep _self;
  final $Res Function(_ConductStep) _then;

/// Create a copy of ConductStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? on = freezed,Object? action = null,}) {
  return _then(_ConductStep(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,on: freezed == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AttendanceOverview {

 AttendanceStanding get standing; AttendanceCounters get counters;
/// Create a copy of AttendanceOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceOverviewCopyWith<AttendanceOverview> get copyWith => _$AttendanceOverviewCopyWithImpl<AttendanceOverview>(this as AttendanceOverview, _$identity);

  /// Serializes this AttendanceOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttendanceOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceOverview&&(identical(other.standing, _this.standing) || other.standing == _this.standing)&&(identical(other.counters, _this.counters) || other.counters == _this.counters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceOverview;
  return Object.hash(runtimeType,_this.standing,_this.counters);
}

@override
String toString() {
  final _this = this as AttendanceOverview;
  return 'AttendanceOverview(standing: ${_this.standing}, counters: ${_this.counters})';
}


}

/// @nodoc
abstract mixin class $AttendanceOverviewCopyWith<$Res>  {
  factory $AttendanceOverviewCopyWith(AttendanceOverview value, $Res Function(AttendanceOverview) _then) = _$AttendanceOverviewCopyWithImpl;
@useResult
$Res call({
 AttendanceStanding standing, AttendanceCounters counters
});


$AttendanceStandingCopyWith<$Res> get standing;$AttendanceCountersCopyWith<$Res> get counters;

}
/// @nodoc
class _$AttendanceOverviewCopyWithImpl<$Res>
    implements $AttendanceOverviewCopyWith<$Res> {
  _$AttendanceOverviewCopyWithImpl(this._self, this._then);

  final AttendanceOverview _self;
  final $Res Function(AttendanceOverview) _then;

/// Create a copy of AttendanceOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? standing = null,Object? counters = null,}) {
  return _then(AttendanceOverview(
standing: null == standing ? _self.standing : standing // ignore: cast_nullable_to_non_nullable
as AttendanceStanding,counters: null == counters ? _self.counters : counters // ignore: cast_nullable_to_non_nullable
as AttendanceCounters,
  ));
}
/// Create a copy of AttendanceOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceStandingCopyWith<$Res> get standing {
  
  return $AttendanceStandingCopyWith<$Res>(_self.standing, (value) {
    return _then(_self.copyWith(standing: value));
  });
}/// Create a copy of AttendanceOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceCountersCopyWith<$Res> get counters {
  
  return $AttendanceCountersCopyWith<$Res>(_self.counters, (value) {
    return _then(_self.copyWith(counters: value));
  });
}
}


/// Adds pattern-matching-related methods to [AttendanceOverview].
extension AttendanceOverviewPatterns on AttendanceOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceOverview value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceOverview value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AttendanceStanding standing,  AttendanceCounters counters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceOverview() when $default != null:
return $default(_that.standing,_that.counters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AttendanceStanding standing,  AttendanceCounters counters)  $default,) {final _that = this;
switch (_that) {
case _AttendanceOverview():
return $default(_that.standing,_that.counters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AttendanceStanding standing,  AttendanceCounters counters)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceOverview() when $default != null:
return $default(_that.standing,_that.counters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceOverview implements AttendanceOverview {
  const _AttendanceOverview({required this.standing, required this.counters});
  factory _AttendanceOverview.fromJson(Map<String, dynamic> json) => _$AttendanceOverviewFromJson(json);

@override final  AttendanceStanding standing;
@override final  AttendanceCounters counters;

/// Create a copy of AttendanceOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceOverviewCopyWith<_AttendanceOverview> get copyWith => __$AttendanceOverviewCopyWithImpl<_AttendanceOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceOverview&&(identical(other.standing, standing) || other.standing == standing)&&(identical(other.counters, counters) || other.counters == counters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,standing,counters);
}

@override
String toString() {
    return 'AttendanceOverview(standing: $standing, counters: $counters)';
}


}

/// @nodoc
abstract mixin class _$AttendanceOverviewCopyWith<$Res> implements $AttendanceOverviewCopyWith<$Res> {
  factory _$AttendanceOverviewCopyWith(_AttendanceOverview value, $Res Function(_AttendanceOverview) _then) = __$AttendanceOverviewCopyWithImpl;
@override @useResult
$Res call({
 AttendanceStanding standing, AttendanceCounters counters
});


@override $AttendanceStandingCopyWith<$Res> get standing;@override $AttendanceCountersCopyWith<$Res> get counters;

}
/// @nodoc
class __$AttendanceOverviewCopyWithImpl<$Res>
    implements _$AttendanceOverviewCopyWith<$Res> {
  __$AttendanceOverviewCopyWithImpl(this._self, this._then);

  final _AttendanceOverview _self;
  final $Res Function(_AttendanceOverview) _then;

/// Create a copy of AttendanceOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? standing = null,Object? counters = null,}) {
  return _then(_AttendanceOverview(
standing: null == standing ? _self.standing : standing // ignore: cast_nullable_to_non_nullable
as AttendanceStanding,counters: null == counters ? _self.counters : counters // ignore: cast_nullable_to_non_nullable
as AttendanceCounters,
  ));
}

/// Create a copy of AttendanceOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceStandingCopyWith<$Res> get standing {
  
  return $AttendanceStandingCopyWith<$Res>(_self.standing, (value) {
    return _then(_self.copyWith(standing: value));
  });
}/// Create a copy of AttendanceOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceCountersCopyWith<$Res> get counters {
  
  return $AttendanceCountersCopyWith<$Res>(_self.counters, (value) {
    return _then(_self.copyWith(counters: value));
  });
}
}

// dart format on
