// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChangeAppeal {

@JsonKey(name: 'filed_at') String? get filedAt; String get outcome;@JsonKey(name: 'outcome_label') String get outcomeLabel;
/// Create a copy of ChangeAppeal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeAppealCopyWith<ChangeAppeal> get copyWith => _$ChangeAppealCopyWithImpl<ChangeAppeal>(this as ChangeAppeal, _$identity);

  /// Serializes this ChangeAppeal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangeAppeal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeAppeal&&(identical(other.filedAt, _this.filedAt) || other.filedAt == _this.filedAt)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.outcomeLabel, _this.outcomeLabel) || other.outcomeLabel == _this.outcomeLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangeAppeal;
  return Object.hash(runtimeType,_this.filedAt,_this.outcome,_this.outcomeLabel);
}

@override
String toString() {
  final _this = this as ChangeAppeal;
  return 'ChangeAppeal(filedAt: ${_this.filedAt}, outcome: ${_this.outcome}, outcomeLabel: ${_this.outcomeLabel})';
}


}

/// @nodoc
abstract mixin class $ChangeAppealCopyWith<$Res>  {
  factory $ChangeAppealCopyWith(ChangeAppeal value, $Res Function(ChangeAppeal) _then) = _$ChangeAppealCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'filed_at') String? filedAt, String outcome,@JsonKey(name: 'outcome_label') String outcomeLabel
});




}
/// @nodoc
class _$ChangeAppealCopyWithImpl<$Res>
    implements $ChangeAppealCopyWith<$Res> {
  _$ChangeAppealCopyWithImpl(this._self, this._then);

  final ChangeAppeal _self;
  final $Res Function(ChangeAppeal) _then;

/// Create a copy of ChangeAppeal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filedAt = freezed,Object? outcome = null,Object? outcomeLabel = null,}) {
  return _then(ChangeAppeal(
filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,outcomeLabel: null == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeAppeal].
extension ChangeAppealPatterns on ChangeAppeal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeAppeal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeAppeal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeAppeal value)  $default,){
final _that = this;
switch (_that) {
case _ChangeAppeal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeAppeal value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeAppeal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'filed_at')  String? filedAt,  String outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeAppeal() when $default != null:
return $default(_that.filedAt,_that.outcome,_that.outcomeLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'filed_at')  String? filedAt,  String outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel)  $default,) {final _that = this;
switch (_that) {
case _ChangeAppeal():
return $default(_that.filedAt,_that.outcome,_that.outcomeLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'filed_at')  String? filedAt,  String outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel)?  $default,) {final _that = this;
switch (_that) {
case _ChangeAppeal() when $default != null:
return $default(_that.filedAt,_that.outcome,_that.outcomeLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangeAppeal implements ChangeAppeal {
  const _ChangeAppeal({@JsonKey(name: 'filed_at') this.filedAt, this.outcome = '', @JsonKey(name: 'outcome_label') this.outcomeLabel = ''});
  factory _ChangeAppeal.fromJson(Map<String, dynamic> json) => _$ChangeAppealFromJson(json);

@override@JsonKey(name: 'filed_at') final  String? filedAt;
@override@JsonKey() final  String outcome;
@override@JsonKey(name: 'outcome_label') final  String outcomeLabel;

/// Create a copy of ChangeAppeal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeAppealCopyWith<_ChangeAppeal> get copyWith => __$ChangeAppealCopyWithImpl<_ChangeAppeal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangeAppealToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeAppeal&&(identical(other.filedAt, filedAt) || other.filedAt == filedAt)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.outcomeLabel, outcomeLabel) || other.outcomeLabel == outcomeLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,filedAt,outcome,outcomeLabel);
}

@override
String toString() {
    return 'ChangeAppeal(filedAt: $filedAt, outcome: $outcome, outcomeLabel: $outcomeLabel)';
}


}

/// @nodoc
abstract mixin class _$ChangeAppealCopyWith<$Res> implements $ChangeAppealCopyWith<$Res> {
  factory _$ChangeAppealCopyWith(_ChangeAppeal value, $Res Function(_ChangeAppeal) _then) = __$ChangeAppealCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'filed_at') String? filedAt, String outcome,@JsonKey(name: 'outcome_label') String outcomeLabel
});




}
/// @nodoc
class __$ChangeAppealCopyWithImpl<$Res>
    implements _$ChangeAppealCopyWith<$Res> {
  __$ChangeAppealCopyWithImpl(this._self, this._then);

  final _ChangeAppeal _self;
  final $Res Function(_ChangeAppeal) _then;

/// Create a copy of ChangeAppeal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filedAt = freezed,Object? outcome = null,Object? outcomeLabel = null,}) {
  return _then(_ChangeAppeal(
filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,outcomeLabel: null == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ChangeRequest {

 int get id; int get student;@JsonKey(name: 'student_name') String get studentName;@JsonKey(name: 'std_id') String get stdId; String get category;@JsonKey(name: 'category_label') String get categoryLabel; String get what; String get reason;@JsonKey(name: 'raised_by') String get raisedBy;@JsonKey(name: 'submitted_at') String? get submittedAt; bool get late; String get stage;@JsonKey(name: 'stage_label') String get stageLabel; String get outcome;@JsonKey(name: 'outcome_label') String get outcomeLabel; String get rule;@JsonKey(name: 'effective_on') String? get effectiveOn;@JsonKey(name: 'issued_at') String? get issuedAt;@JsonKey(name: 'placed_group') String? get placedGroup;@JsonKey(name: 'from_group') String? get fromGroup;@JsonKey(name: 'to_group') String? get toGroup; String? get subject;@JsonKey(name: 'withdrawn_at') String? get withdrawnAt;@JsonKey(name: 'gate1_due') String? get gate1Due; ChangeAppeal? get appeal;
/// Create a copy of ChangeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeRequestCopyWith<ChangeRequest> get copyWith => _$ChangeRequestCopyWithImpl<ChangeRequest>(this as ChangeRequest, _$identity);

  /// Serializes this ChangeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangeRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.categoryLabel, _this.categoryLabel) || other.categoryLabel == _this.categoryLabel)&&(identical(other.what, _this.what) || other.what == _this.what)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.raisedBy, _this.raisedBy) || other.raisedBy == _this.raisedBy)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.late, _this.late) || other.late == _this.late)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.stageLabel, _this.stageLabel) || other.stageLabel == _this.stageLabel)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.outcomeLabel, _this.outcomeLabel) || other.outcomeLabel == _this.outcomeLabel)&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.effectiveOn, _this.effectiveOn) || other.effectiveOn == _this.effectiveOn)&&(identical(other.issuedAt, _this.issuedAt) || other.issuedAt == _this.issuedAt)&&(identical(other.placedGroup, _this.placedGroup) || other.placedGroup == _this.placedGroup)&&(identical(other.fromGroup, _this.fromGroup) || other.fromGroup == _this.fromGroup)&&(identical(other.toGroup, _this.toGroup) || other.toGroup == _this.toGroup)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.withdrawnAt, _this.withdrawnAt) || other.withdrawnAt == _this.withdrawnAt)&&(identical(other.gate1Due, _this.gate1Due) || other.gate1Due == _this.gate1Due)&&(identical(other.appeal, _this.appeal) || other.appeal == _this.appeal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangeRequest;
  return Object.hashAll([runtimeType,_this.id,_this.student,_this.studentName,_this.stdId,_this.category,_this.categoryLabel,_this.what,_this.reason,_this.raisedBy,_this.submittedAt,_this.late,_this.stage,_this.stageLabel,_this.outcome,_this.outcomeLabel,_this.rule,_this.effectiveOn,_this.issuedAt,_this.placedGroup,_this.fromGroup,_this.toGroup,_this.subject,_this.withdrawnAt,_this.gate1Due,_this.appeal]);
}

@override
String toString() {
  final _this = this as ChangeRequest;
  return 'ChangeRequest(id: ${_this.id}, student: ${_this.student}, studentName: ${_this.studentName}, stdId: ${_this.stdId}, category: ${_this.category}, categoryLabel: ${_this.categoryLabel}, what: ${_this.what}, reason: ${_this.reason}, raisedBy: ${_this.raisedBy}, submittedAt: ${_this.submittedAt}, late: ${_this.late}, stage: ${_this.stage}, stageLabel: ${_this.stageLabel}, outcome: ${_this.outcome}, outcomeLabel: ${_this.outcomeLabel}, rule: ${_this.rule}, effectiveOn: ${_this.effectiveOn}, issuedAt: ${_this.issuedAt}, placedGroup: ${_this.placedGroup}, fromGroup: ${_this.fromGroup}, toGroup: ${_this.toGroup}, subject: ${_this.subject}, withdrawnAt: ${_this.withdrawnAt}, gate1Due: ${_this.gate1Due}, appeal: ${_this.appeal})';
}


}

/// @nodoc
abstract mixin class $ChangeRequestCopyWith<$Res>  {
  factory $ChangeRequestCopyWith(ChangeRequest value, $Res Function(ChangeRequest) _then) = _$ChangeRequestCopyWithImpl;
@useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String category,@JsonKey(name: 'category_label') String categoryLabel, String what, String reason,@JsonKey(name: 'raised_by') String raisedBy,@JsonKey(name: 'submitted_at') String? submittedAt, bool late, String stage,@JsonKey(name: 'stage_label') String stageLabel, String outcome,@JsonKey(name: 'outcome_label') String outcomeLabel, String rule,@JsonKey(name: 'effective_on') String? effectiveOn,@JsonKey(name: 'issued_at') String? issuedAt,@JsonKey(name: 'placed_group') String? placedGroup,@JsonKey(name: 'from_group') String? fromGroup,@JsonKey(name: 'to_group') String? toGroup, String? subject,@JsonKey(name: 'withdrawn_at') String? withdrawnAt,@JsonKey(name: 'gate1_due') String? gate1Due, ChangeAppeal? appeal
});


$ChangeAppealCopyWith<$Res>? get appeal;

}
/// @nodoc
class _$ChangeRequestCopyWithImpl<$Res>
    implements $ChangeRequestCopyWith<$Res> {
  _$ChangeRequestCopyWithImpl(this._self, this._then);

  final ChangeRequest _self;
  final $Res Function(ChangeRequest) _then;

/// Create a copy of ChangeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? category = null,Object? categoryLabel = null,Object? what = null,Object? reason = null,Object? raisedBy = null,Object? submittedAt = freezed,Object? late = null,Object? stage = null,Object? stageLabel = null,Object? outcome = null,Object? outcomeLabel = null,Object? rule = null,Object? effectiveOn = freezed,Object? issuedAt = freezed,Object? placedGroup = freezed,Object? fromGroup = freezed,Object? toGroup = freezed,Object? subject = freezed,Object? withdrawnAt = freezed,Object? gate1Due = freezed,Object? appeal = freezed,}) {
  return _then(ChangeRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryLabel: null == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,raisedBy: null == raisedBy ? _self.raisedBy : raisedBy // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as bool,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String,stageLabel: null == stageLabel ? _self.stageLabel : stageLabel // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,outcomeLabel: null == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,effectiveOn: freezed == effectiveOn ? _self.effectiveOn : effectiveOn // ignore: cast_nullable_to_non_nullable
as String?,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as String?,placedGroup: freezed == placedGroup ? _self.placedGroup : placedGroup // ignore: cast_nullable_to_non_nullable
as String?,fromGroup: freezed == fromGroup ? _self.fromGroup : fromGroup // ignore: cast_nullable_to_non_nullable
as String?,toGroup: freezed == toGroup ? _self.toGroup : toGroup // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,withdrawnAt: freezed == withdrawnAt ? _self.withdrawnAt : withdrawnAt // ignore: cast_nullable_to_non_nullable
as String?,gate1Due: freezed == gate1Due ? _self.gate1Due : gate1Due // ignore: cast_nullable_to_non_nullable
as String?,appeal: freezed == appeal ? _self.appeal : appeal // ignore: cast_nullable_to_non_nullable
as ChangeAppeal?,
  ));
}
/// Create a copy of ChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeAppealCopyWith<$Res>? get appeal {
    if (_self.appeal == null) {
    return null;
  }

  return $ChangeAppealCopyWith<$Res>(_self.appeal!, (value) {
    return _then(_self.copyWith(appeal: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChangeRequest].
extension ChangeRequestPatterns on ChangeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeRequest value)  $default,){
final _that = this;
switch (_that) {
case _ChangeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String category, @JsonKey(name: 'category_label')  String categoryLabel,  String what,  String reason, @JsonKey(name: 'raised_by')  String raisedBy, @JsonKey(name: 'submitted_at')  String? submittedAt,  bool late,  String stage, @JsonKey(name: 'stage_label')  String stageLabel,  String outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel,  String rule, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'issued_at')  String? issuedAt, @JsonKey(name: 'placed_group')  String? placedGroup, @JsonKey(name: 'from_group')  String? fromGroup, @JsonKey(name: 'to_group')  String? toGroup,  String? subject, @JsonKey(name: 'withdrawn_at')  String? withdrawnAt, @JsonKey(name: 'gate1_due')  String? gate1Due,  ChangeAppeal? appeal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeRequest() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.category,_that.categoryLabel,_that.what,_that.reason,_that.raisedBy,_that.submittedAt,_that.late,_that.stage,_that.stageLabel,_that.outcome,_that.outcomeLabel,_that.rule,_that.effectiveOn,_that.issuedAt,_that.placedGroup,_that.fromGroup,_that.toGroup,_that.subject,_that.withdrawnAt,_that.gate1Due,_that.appeal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String category, @JsonKey(name: 'category_label')  String categoryLabel,  String what,  String reason, @JsonKey(name: 'raised_by')  String raisedBy, @JsonKey(name: 'submitted_at')  String? submittedAt,  bool late,  String stage, @JsonKey(name: 'stage_label')  String stageLabel,  String outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel,  String rule, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'issued_at')  String? issuedAt, @JsonKey(name: 'placed_group')  String? placedGroup, @JsonKey(name: 'from_group')  String? fromGroup, @JsonKey(name: 'to_group')  String? toGroup,  String? subject, @JsonKey(name: 'withdrawn_at')  String? withdrawnAt, @JsonKey(name: 'gate1_due')  String? gate1Due,  ChangeAppeal? appeal)  $default,) {final _that = this;
switch (_that) {
case _ChangeRequest():
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.category,_that.categoryLabel,_that.what,_that.reason,_that.raisedBy,_that.submittedAt,_that.late,_that.stage,_that.stageLabel,_that.outcome,_that.outcomeLabel,_that.rule,_that.effectiveOn,_that.issuedAt,_that.placedGroup,_that.fromGroup,_that.toGroup,_that.subject,_that.withdrawnAt,_that.gate1Due,_that.appeal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String category, @JsonKey(name: 'category_label')  String categoryLabel,  String what,  String reason, @JsonKey(name: 'raised_by')  String raisedBy, @JsonKey(name: 'submitted_at')  String? submittedAt,  bool late,  String stage, @JsonKey(name: 'stage_label')  String stageLabel,  String outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel,  String rule, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'issued_at')  String? issuedAt, @JsonKey(name: 'placed_group')  String? placedGroup, @JsonKey(name: 'from_group')  String? fromGroup, @JsonKey(name: 'to_group')  String? toGroup,  String? subject, @JsonKey(name: 'withdrawn_at')  String? withdrawnAt, @JsonKey(name: 'gate1_due')  String? gate1Due,  ChangeAppeal? appeal)?  $default,) {final _that = this;
switch (_that) {
case _ChangeRequest() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.category,_that.categoryLabel,_that.what,_that.reason,_that.raisedBy,_that.submittedAt,_that.late,_that.stage,_that.stageLabel,_that.outcome,_that.outcomeLabel,_that.rule,_that.effectiveOn,_that.issuedAt,_that.placedGroup,_that.fromGroup,_that.toGroup,_that.subject,_that.withdrawnAt,_that.gate1Due,_that.appeal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangeRequest implements ChangeRequest {
  const _ChangeRequest({required this.id, required this.student, @JsonKey(name: 'student_name') this.studentName = '', @JsonKey(name: 'std_id') this.stdId = '', this.category = '', @JsonKey(name: 'category_label') this.categoryLabel = '', this.what = '', this.reason = '', @JsonKey(name: 'raised_by') this.raisedBy = '', @JsonKey(name: 'submitted_at') this.submittedAt, this.late = false, this.stage = '', @JsonKey(name: 'stage_label') this.stageLabel = '', this.outcome = '', @JsonKey(name: 'outcome_label') this.outcomeLabel = '', this.rule = '', @JsonKey(name: 'effective_on') this.effectiveOn, @JsonKey(name: 'issued_at') this.issuedAt, @JsonKey(name: 'placed_group') this.placedGroup, @JsonKey(name: 'from_group') this.fromGroup, @JsonKey(name: 'to_group') this.toGroup, this.subject, @JsonKey(name: 'withdrawn_at') this.withdrawnAt, @JsonKey(name: 'gate1_due') this.gate1Due, this.appeal});
  factory _ChangeRequest.fromJson(Map<String, dynamic> json) => _$ChangeRequestFromJson(json);

@override final  int id;
@override final  int student;
@override@JsonKey(name: 'student_name') final  String studentName;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey() final  String category;
@override@JsonKey(name: 'category_label') final  String categoryLabel;
@override@JsonKey() final  String what;
@override@JsonKey() final  String reason;
@override@JsonKey(name: 'raised_by') final  String raisedBy;
@override@JsonKey(name: 'submitted_at') final  String? submittedAt;
@override@JsonKey() final  bool late;
@override@JsonKey() final  String stage;
@override@JsonKey(name: 'stage_label') final  String stageLabel;
@override@JsonKey() final  String outcome;
@override@JsonKey(name: 'outcome_label') final  String outcomeLabel;
@override@JsonKey() final  String rule;
@override@JsonKey(name: 'effective_on') final  String? effectiveOn;
@override@JsonKey(name: 'issued_at') final  String? issuedAt;
@override@JsonKey(name: 'placed_group') final  String? placedGroup;
@override@JsonKey(name: 'from_group') final  String? fromGroup;
@override@JsonKey(name: 'to_group') final  String? toGroup;
@override final  String? subject;
@override@JsonKey(name: 'withdrawn_at') final  String? withdrawnAt;
@override@JsonKey(name: 'gate1_due') final  String? gate1Due;
@override final  ChangeAppeal? appeal;

/// Create a copy of ChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeRequestCopyWith<_ChangeRequest> get copyWith => __$ChangeRequestCopyWithImpl<_ChangeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.student, student) || other.student == student)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryLabel, categoryLabel) || other.categoryLabel == categoryLabel)&&(identical(other.what, what) || other.what == what)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.raisedBy, raisedBy) || other.raisedBy == raisedBy)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.late, late) || other.late == late)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.stageLabel, stageLabel) || other.stageLabel == stageLabel)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.outcomeLabel, outcomeLabel) || other.outcomeLabel == outcomeLabel)&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.effectiveOn, effectiveOn) || other.effectiveOn == effectiveOn)&&(identical(other.issuedAt, issuedAt) || other.issuedAt == issuedAt)&&(identical(other.placedGroup, placedGroup) || other.placedGroup == placedGroup)&&(identical(other.fromGroup, fromGroup) || other.fromGroup == fromGroup)&&(identical(other.toGroup, toGroup) || other.toGroup == toGroup)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.withdrawnAt, withdrawnAt) || other.withdrawnAt == withdrawnAt)&&(identical(other.gate1Due, gate1Due) || other.gate1Due == gate1Due)&&(identical(other.appeal, appeal) || other.appeal == appeal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,student,studentName,stdId,category,categoryLabel,what,reason,raisedBy,submittedAt,late,stage,stageLabel,outcome,outcomeLabel,rule,effectiveOn,issuedAt,placedGroup,fromGroup,toGroup,subject,withdrawnAt,gate1Due,appeal]);
}

@override
String toString() {
    return 'ChangeRequest(id: $id, student: $student, studentName: $studentName, stdId: $stdId, category: $category, categoryLabel: $categoryLabel, what: $what, reason: $reason, raisedBy: $raisedBy, submittedAt: $submittedAt, late: $late, stage: $stage, stageLabel: $stageLabel, outcome: $outcome, outcomeLabel: $outcomeLabel, rule: $rule, effectiveOn: $effectiveOn, issuedAt: $issuedAt, placedGroup: $placedGroup, fromGroup: $fromGroup, toGroup: $toGroup, subject: $subject, withdrawnAt: $withdrawnAt, gate1Due: $gate1Due, appeal: $appeal)';
}


}

/// @nodoc
abstract mixin class _$ChangeRequestCopyWith<$Res> implements $ChangeRequestCopyWith<$Res> {
  factory _$ChangeRequestCopyWith(_ChangeRequest value, $Res Function(_ChangeRequest) _then) = __$ChangeRequestCopyWithImpl;
@override @useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String category,@JsonKey(name: 'category_label') String categoryLabel, String what, String reason,@JsonKey(name: 'raised_by') String raisedBy,@JsonKey(name: 'submitted_at') String? submittedAt, bool late, String stage,@JsonKey(name: 'stage_label') String stageLabel, String outcome,@JsonKey(name: 'outcome_label') String outcomeLabel, String rule,@JsonKey(name: 'effective_on') String? effectiveOn,@JsonKey(name: 'issued_at') String? issuedAt,@JsonKey(name: 'placed_group') String? placedGroup,@JsonKey(name: 'from_group') String? fromGroup,@JsonKey(name: 'to_group') String? toGroup, String? subject,@JsonKey(name: 'withdrawn_at') String? withdrawnAt,@JsonKey(name: 'gate1_due') String? gate1Due, ChangeAppeal? appeal
});


@override $ChangeAppealCopyWith<$Res>? get appeal;

}
/// @nodoc
class __$ChangeRequestCopyWithImpl<$Res>
    implements _$ChangeRequestCopyWith<$Res> {
  __$ChangeRequestCopyWithImpl(this._self, this._then);

  final _ChangeRequest _self;
  final $Res Function(_ChangeRequest) _then;

/// Create a copy of ChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? category = null,Object? categoryLabel = null,Object? what = null,Object? reason = null,Object? raisedBy = null,Object? submittedAt = freezed,Object? late = null,Object? stage = null,Object? stageLabel = null,Object? outcome = null,Object? outcomeLabel = null,Object? rule = null,Object? effectiveOn = freezed,Object? issuedAt = freezed,Object? placedGroup = freezed,Object? fromGroup = freezed,Object? toGroup = freezed,Object? subject = freezed,Object? withdrawnAt = freezed,Object? gate1Due = freezed,Object? appeal = freezed,}) {
  return _then(_ChangeRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryLabel: null == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,raisedBy: null == raisedBy ? _self.raisedBy : raisedBy // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as bool,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String,stageLabel: null == stageLabel ? _self.stageLabel : stageLabel // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,outcomeLabel: null == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,effectiveOn: freezed == effectiveOn ? _self.effectiveOn : effectiveOn // ignore: cast_nullable_to_non_nullable
as String?,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as String?,placedGroup: freezed == placedGroup ? _self.placedGroup : placedGroup // ignore: cast_nullable_to_non_nullable
as String?,fromGroup: freezed == fromGroup ? _self.fromGroup : fromGroup // ignore: cast_nullable_to_non_nullable
as String?,toGroup: freezed == toGroup ? _self.toGroup : toGroup // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,withdrawnAt: freezed == withdrawnAt ? _self.withdrawnAt : withdrawnAt // ignore: cast_nullable_to_non_nullable
as String?,gate1Due: freezed == gate1Due ? _self.gate1Due : gate1Due // ignore: cast_nullable_to_non_nullable
as String?,appeal: freezed == appeal ? _self.appeal : appeal // ignore: cast_nullable_to_non_nullable
as ChangeAppeal?,
  ));
}

/// Create a copy of ChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeAppealCopyWith<$Res>? get appeal {
    if (_self.appeal == null) {
    return null;
  }

  return $ChangeAppealCopyWith<$Res>(_self.appeal!, (value) {
    return _then(_self.copyWith(appeal: value));
  });
}
}


/// @nodoc
mixin _$ChangeList {

 List<ChangeRequest> get requests;
/// Create a copy of ChangeList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeListCopyWith<ChangeList> get copyWith => _$ChangeListCopyWithImpl<ChangeList>(this as ChangeList, _$identity);

  /// Serializes this ChangeList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangeList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeList&&const DeepCollectionEquality().equals(other.requests, _this.requests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangeList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.requests));
}

@override
String toString() {
  final _this = this as ChangeList;
  return 'ChangeList(requests: ${_this.requests})';
}


}

/// @nodoc
abstract mixin class $ChangeListCopyWith<$Res>  {
  factory $ChangeListCopyWith(ChangeList value, $Res Function(ChangeList) _then) = _$ChangeListCopyWithImpl;
@useResult
$Res call({
 List<ChangeRequest> requests
});




}
/// @nodoc
class _$ChangeListCopyWithImpl<$Res>
    implements $ChangeListCopyWith<$Res> {
  _$ChangeListCopyWithImpl(this._self, this._then);

  final ChangeList _self;
  final $Res Function(ChangeList) _then;

/// Create a copy of ChangeList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requests = null,}) {
  return _then(ChangeList(
requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<ChangeRequest>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeList].
extension ChangeListPatterns on ChangeList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeList value)  $default,){
final _that = this;
switch (_that) {
case _ChangeList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeList value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ChangeRequest> requests)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeList() when $default != null:
return $default(_that.requests);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ChangeRequest> requests)  $default,) {final _that = this;
switch (_that) {
case _ChangeList():
return $default(_that.requests);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ChangeRequest> requests)?  $default,) {final _that = this;
switch (_that) {
case _ChangeList() when $default != null:
return $default(_that.requests);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangeList implements ChangeList {
  const _ChangeList({ List<ChangeRequest> requests = const <ChangeRequest>[]}): _requests = requests;
  factory _ChangeList.fromJson(Map<String, dynamic> json) => _$ChangeListFromJson(json);

 final  List<ChangeRequest> _requests;
@override@JsonKey() List<ChangeRequest> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}


/// Create a copy of ChangeList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeListCopyWith<_ChangeList> get copyWith => __$ChangeListCopyWithImpl<_ChangeList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangeListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeList&&const DeepCollectionEquality().equals(other.requests, _requests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_requests));
}

@override
String toString() {
    return 'ChangeList(requests: $requests)';
}


}

/// @nodoc
abstract mixin class _$ChangeListCopyWith<$Res> implements $ChangeListCopyWith<$Res> {
  factory _$ChangeListCopyWith(_ChangeList value, $Res Function(_ChangeList) _then) = __$ChangeListCopyWithImpl;
@override @useResult
$Res call({
 List<ChangeRequest> requests
});




}
/// @nodoc
class __$ChangeListCopyWithImpl<$Res>
    implements _$ChangeListCopyWith<$Res> {
  __$ChangeListCopyWithImpl(this._self, this._then);

  final _ChangeList _self;
  final $Res Function(_ChangeList) _then;

/// Create a copy of ChangeList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requests = null,}) {
  return _then(_ChangeList(
requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<ChangeRequest>,
  ));
}


}


/// @nodoc
mixin _$ChangeSection {

 int get id; String get name;
/// Create a copy of ChangeSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeSectionCopyWith<ChangeSection> get copyWith => _$ChangeSectionCopyWithImpl<ChangeSection>(this as ChangeSection, _$identity);

  /// Serializes this ChangeSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangeSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeSection&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangeSection;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as ChangeSection;
  return 'ChangeSection(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ChangeSectionCopyWith<$Res>  {
  factory $ChangeSectionCopyWith(ChangeSection value, $Res Function(ChangeSection) _then) = _$ChangeSectionCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$ChangeSectionCopyWithImpl<$Res>
    implements $ChangeSectionCopyWith<$Res> {
  _$ChangeSectionCopyWithImpl(this._self, this._then);

  final ChangeSection _self;
  final $Res Function(ChangeSection) _then;

/// Create a copy of ChangeSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(ChangeSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeSection].
extension ChangeSectionPatterns on ChangeSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeSection value)  $default,){
final _that = this;
switch (_that) {
case _ChangeSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeSection value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeSection() when $default != null:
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
case _ChangeSection() when $default != null:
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
case _ChangeSection():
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
case _ChangeSection() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangeSection implements ChangeSection {
  const _ChangeSection({required this.id, this.name = ''});
  factory _ChangeSection.fromJson(Map<String, dynamic> json) => _$ChangeSectionFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;

/// Create a copy of ChangeSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeSectionCopyWith<_ChangeSection> get copyWith => __$ChangeSectionCopyWithImpl<_ChangeSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangeSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeSection&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'ChangeSection(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ChangeSectionCopyWith<$Res> implements $ChangeSectionCopyWith<$Res> {
  factory _$ChangeSectionCopyWith(_ChangeSection value, $Res Function(_ChangeSection) _then) = __$ChangeSectionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$ChangeSectionCopyWithImpl<$Res>
    implements _$ChangeSectionCopyWith<$Res> {
  __$ChangeSectionCopyWithImpl(this._self, this._then);

  final _ChangeSection _self;
  final $Res Function(_ChangeSection) _then;

/// Create a copy of ChangeSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_ChangeSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$HeldSubject {

 int get course; String get name; String? get section; List<ChangeSection> get sections;
/// Create a copy of HeldSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HeldSubjectCopyWith<HeldSubject> get copyWith => _$HeldSubjectCopyWithImpl<HeldSubject>(this as HeldSubject, _$identity);

  /// Serializes this HeldSubject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HeldSubject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HeldSubject&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.section, _this.section) || other.section == _this.section)&&const DeepCollectionEquality().equals(other.sections, _this.sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HeldSubject;
  return Object.hash(runtimeType,_this.course,_this.name,_this.section,const DeepCollectionEquality().hash(_this.sections));
}

@override
String toString() {
  final _this = this as HeldSubject;
  return 'HeldSubject(course: ${_this.course}, name: ${_this.name}, section: ${_this.section}, sections: ${_this.sections})';
}


}

/// @nodoc
abstract mixin class $HeldSubjectCopyWith<$Res>  {
  factory $HeldSubjectCopyWith(HeldSubject value, $Res Function(HeldSubject) _then) = _$HeldSubjectCopyWithImpl;
@useResult
$Res call({
 int course, String name, String? section, List<ChangeSection> sections
});




}
/// @nodoc
class _$HeldSubjectCopyWithImpl<$Res>
    implements $HeldSubjectCopyWith<$Res> {
  _$HeldSubjectCopyWithImpl(this._self, this._then);

  final HeldSubject _self;
  final $Res Function(HeldSubject) _then;

/// Create a copy of HeldSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,Object? name = null,Object? section = freezed,Object? sections = null,}) {
  return _then(HeldSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<ChangeSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [HeldSubject].
extension HeldSubjectPatterns on HeldSubject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HeldSubject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HeldSubject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HeldSubject value)  $default,){
final _that = this;
switch (_that) {
case _HeldSubject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HeldSubject value)?  $default,){
final _that = this;
switch (_that) {
case _HeldSubject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int course,  String name,  String? section,  List<ChangeSection> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HeldSubject() when $default != null:
return $default(_that.course,_that.name,_that.section,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int course,  String name,  String? section,  List<ChangeSection> sections)  $default,) {final _that = this;
switch (_that) {
case _HeldSubject():
return $default(_that.course,_that.name,_that.section,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int course,  String name,  String? section,  List<ChangeSection> sections)?  $default,) {final _that = this;
switch (_that) {
case _HeldSubject() when $default != null:
return $default(_that.course,_that.name,_that.section,_that.sections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HeldSubject implements HeldSubject {
  const _HeldSubject({required this.course, this.name = '', this.section,  List<ChangeSection> sections = const <ChangeSection>[]}): _sections = sections;
  factory _HeldSubject.fromJson(Map<String, dynamic> json) => _$HeldSubjectFromJson(json);

@override final  int course;
@override@JsonKey() final  String name;
@override final  String? section;
 final  List<ChangeSection> _sections;
@override@JsonKey() List<ChangeSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of HeldSubject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HeldSubjectCopyWith<_HeldSubject> get copyWith => __$HeldSubjectCopyWithImpl<_HeldSubject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HeldSubjectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HeldSubject&&(identical(other.course, course) || other.course == course)&&(identical(other.name, name) || other.name == name)&&(identical(other.section, section) || other.section == section)&&const DeepCollectionEquality().equals(other.sections, _sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,course,name,section,const DeepCollectionEquality().hash(_sections));
}

@override
String toString() {
    return 'HeldSubject(course: $course, name: $name, section: $section, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$HeldSubjectCopyWith<$Res> implements $HeldSubjectCopyWith<$Res> {
  factory _$HeldSubjectCopyWith(_HeldSubject value, $Res Function(_HeldSubject) _then) = __$HeldSubjectCopyWithImpl;
@override @useResult
$Res call({
 int course, String name, String? section, List<ChangeSection> sections
});




}
/// @nodoc
class __$HeldSubjectCopyWithImpl<$Res>
    implements _$HeldSubjectCopyWith<$Res> {
  __$HeldSubjectCopyWithImpl(this._self, this._then);

  final _HeldSubject _self;
  final $Res Function(_HeldSubject) _then;

/// Create a copy of HeldSubject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? name = null,Object? section = freezed,Object? sections = null,}) {
  return _then(_HeldSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<ChangeSection>,
  ));
}


}


/// @nodoc
mixin _$RaiseOptions {

 bool get enrolled; String get program; int get count; List<HeldSubject> get held; String? get phase;@JsonKey(name: 'open_request') int? get openRequest;
/// Create a copy of RaiseOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RaiseOptionsCopyWith<RaiseOptions> get copyWith => _$RaiseOptionsCopyWithImpl<RaiseOptions>(this as RaiseOptions, _$identity);

  /// Serializes this RaiseOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RaiseOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RaiseOptions&&(identical(other.enrolled, _this.enrolled) || other.enrolled == _this.enrolled)&&(identical(other.program, _this.program) || other.program == _this.program)&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.held, _this.held)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.openRequest, _this.openRequest) || other.openRequest == _this.openRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RaiseOptions;
  return Object.hash(runtimeType,_this.enrolled,_this.program,_this.count,const DeepCollectionEquality().hash(_this.held),_this.phase,_this.openRequest);
}

@override
String toString() {
  final _this = this as RaiseOptions;
  return 'RaiseOptions(enrolled: ${_this.enrolled}, program: ${_this.program}, count: ${_this.count}, held: ${_this.held}, phase: ${_this.phase}, openRequest: ${_this.openRequest})';
}


}

/// @nodoc
abstract mixin class $RaiseOptionsCopyWith<$Res>  {
  factory $RaiseOptionsCopyWith(RaiseOptions value, $Res Function(RaiseOptions) _then) = _$RaiseOptionsCopyWithImpl;
@useResult
$Res call({
 bool enrolled, String program, int count, List<HeldSubject> held, String? phase,@JsonKey(name: 'open_request') int? openRequest
});




}
/// @nodoc
class _$RaiseOptionsCopyWithImpl<$Res>
    implements $RaiseOptionsCopyWith<$Res> {
  _$RaiseOptionsCopyWithImpl(this._self, this._then);

  final RaiseOptions _self;
  final $Res Function(RaiseOptions) _then;

/// Create a copy of RaiseOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enrolled = null,Object? program = null,Object? count = null,Object? held = null,Object? phase = freezed,Object? openRequest = freezed,}) {
  return _then(RaiseOptions(
enrolled: null == enrolled ? _self.enrolled : enrolled // ignore: cast_nullable_to_non_nullable
as bool,program: null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,held: null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as List<HeldSubject>,phase: freezed == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String?,openRequest: freezed == openRequest ? _self.openRequest : openRequest // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [RaiseOptions].
extension RaiseOptionsPatterns on RaiseOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RaiseOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RaiseOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RaiseOptions value)  $default,){
final _that = this;
switch (_that) {
case _RaiseOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RaiseOptions value)?  $default,){
final _that = this;
switch (_that) {
case _RaiseOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enrolled,  String program,  int count,  List<HeldSubject> held,  String? phase, @JsonKey(name: 'open_request')  int? openRequest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RaiseOptions() when $default != null:
return $default(_that.enrolled,_that.program,_that.count,_that.held,_that.phase,_that.openRequest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enrolled,  String program,  int count,  List<HeldSubject> held,  String? phase, @JsonKey(name: 'open_request')  int? openRequest)  $default,) {final _that = this;
switch (_that) {
case _RaiseOptions():
return $default(_that.enrolled,_that.program,_that.count,_that.held,_that.phase,_that.openRequest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enrolled,  String program,  int count,  List<HeldSubject> held,  String? phase, @JsonKey(name: 'open_request')  int? openRequest)?  $default,) {final _that = this;
switch (_that) {
case _RaiseOptions() when $default != null:
return $default(_that.enrolled,_that.program,_that.count,_that.held,_that.phase,_that.openRequest);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RaiseOptions implements RaiseOptions {
  const _RaiseOptions({this.enrolled = false, this.program = '', this.count = 0,  List<HeldSubject> held = const <HeldSubject>[], this.phase, @JsonKey(name: 'open_request') this.openRequest}): _held = held;
  factory _RaiseOptions.fromJson(Map<String, dynamic> json) => _$RaiseOptionsFromJson(json);

@override@JsonKey() final  bool enrolled;
@override@JsonKey() final  String program;
@override@JsonKey() final  int count;
 final  List<HeldSubject> _held;
@override@JsonKey() List<HeldSubject> get held {
  if (_held is EqualUnmodifiableListView) return _held;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_held);
}

@override final  String? phase;
@override@JsonKey(name: 'open_request') final  int? openRequest;

/// Create a copy of RaiseOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RaiseOptionsCopyWith<_RaiseOptions> get copyWith => __$RaiseOptionsCopyWithImpl<_RaiseOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RaiseOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RaiseOptions&&(identical(other.enrolled, enrolled) || other.enrolled == enrolled)&&(identical(other.program, program) || other.program == program)&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.held, _held)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.openRequest, openRequest) || other.openRequest == openRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enrolled,program,count,const DeepCollectionEquality().hash(_held),phase,openRequest);
}

@override
String toString() {
    return 'RaiseOptions(enrolled: $enrolled, program: $program, count: $count, held: $held, phase: $phase, openRequest: $openRequest)';
}


}

/// @nodoc
abstract mixin class _$RaiseOptionsCopyWith<$Res> implements $RaiseOptionsCopyWith<$Res> {
  factory _$RaiseOptionsCopyWith(_RaiseOptions value, $Res Function(_RaiseOptions) _then) = __$RaiseOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool enrolled, String program, int count, List<HeldSubject> held, String? phase,@JsonKey(name: 'open_request') int? openRequest
});




}
/// @nodoc
class __$RaiseOptionsCopyWithImpl<$Res>
    implements _$RaiseOptionsCopyWith<$Res> {
  __$RaiseOptionsCopyWithImpl(this._self, this._then);

  final _RaiseOptions _self;
  final $Res Function(_RaiseOptions) _then;

/// Create a copy of RaiseOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enrolled = null,Object? program = null,Object? count = null,Object? held = null,Object? phase = freezed,Object? openRequest = freezed,}) {
  return _then(_RaiseOptions(
enrolled: null == enrolled ? _self.enrolled : enrolled // ignore: cast_nullable_to_non_nullable
as bool,program: null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,held: null == held ? _self._held : held // ignore: cast_nullable_to_non_nullable
as List<HeldSubject>,phase: freezed == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String?,openRequest: freezed == openRequest ? _self.openRequest : openRequest // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
