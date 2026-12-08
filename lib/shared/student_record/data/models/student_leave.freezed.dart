// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_leave.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentLeave {

 List<LeaveRow> get leave; List<AbsenceRow> get absences;/// Parent portal only: `full` or `read_only`.
 String? get access;
/// Create a copy of StudentLeave
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentLeaveCopyWith<StudentLeave> get copyWith => _$StudentLeaveCopyWithImpl<StudentLeave>(this as StudentLeave, _$identity);

  /// Serializes this StudentLeave to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentLeave;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentLeave&&const DeepCollectionEquality().equals(other.leave, _this.leave)&&const DeepCollectionEquality().equals(other.absences, _this.absences)&&(identical(other.access, _this.access) || other.access == _this.access));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentLeave;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.leave),const DeepCollectionEquality().hash(_this.absences),_this.access);
}

@override
String toString() {
  final _this = this as StudentLeave;
  return 'StudentLeave(leave: ${_this.leave}, absences: ${_this.absences}, access: ${_this.access})';
}


}

/// @nodoc
abstract mixin class $StudentLeaveCopyWith<$Res>  {
  factory $StudentLeaveCopyWith(StudentLeave value, $Res Function(StudentLeave) _then) = _$StudentLeaveCopyWithImpl;
@useResult
$Res call({
 List<LeaveRow> leave, List<AbsenceRow> absences, String? access
});




}
/// @nodoc
class _$StudentLeaveCopyWithImpl<$Res>
    implements $StudentLeaveCopyWith<$Res> {
  _$StudentLeaveCopyWithImpl(this._self, this._then);

  final StudentLeave _self;
  final $Res Function(StudentLeave) _then;

/// Create a copy of StudentLeave
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leave = null,Object? absences = null,Object? access = freezed,}) {
  return _then(StudentLeave(
leave: null == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as List<LeaveRow>,absences: null == absences ? _self.absences : absences // ignore: cast_nullable_to_non_nullable
as List<AbsenceRow>,access: freezed == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentLeave].
extension StudentLeavePatterns on StudentLeave {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentLeave value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentLeave() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentLeave value)  $default,){
final _that = this;
switch (_that) {
case _StudentLeave():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentLeave value)?  $default,){
final _that = this;
switch (_that) {
case _StudentLeave() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LeaveRow> leave,  List<AbsenceRow> absences,  String? access)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentLeave() when $default != null:
return $default(_that.leave,_that.absences,_that.access);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LeaveRow> leave,  List<AbsenceRow> absences,  String? access)  $default,) {final _that = this;
switch (_that) {
case _StudentLeave():
return $default(_that.leave,_that.absences,_that.access);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LeaveRow> leave,  List<AbsenceRow> absences,  String? access)?  $default,) {final _that = this;
switch (_that) {
case _StudentLeave() when $default != null:
return $default(_that.leave,_that.absences,_that.access);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentLeave implements StudentLeave {
  const _StudentLeave({ List<LeaveRow> leave = const <LeaveRow>[],  List<AbsenceRow> absences = const <AbsenceRow>[], this.access}): _leave = leave,_absences = absences;
  factory _StudentLeave.fromJson(Map<String, dynamic> json) => _$StudentLeaveFromJson(json);

 final  List<LeaveRow> _leave;
@override@JsonKey() List<LeaveRow> get leave {
  if (_leave is EqualUnmodifiableListView) return _leave;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_leave);
}

 final  List<AbsenceRow> _absences;
@override@JsonKey() List<AbsenceRow> get absences {
  if (_absences is EqualUnmodifiableListView) return _absences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_absences);
}

/// Parent portal only: `full` or `read_only`.
@override final  String? access;

/// Create a copy of StudentLeave
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentLeaveCopyWith<_StudentLeave> get copyWith => __$StudentLeaveCopyWithImpl<_StudentLeave>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentLeaveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentLeave&&const DeepCollectionEquality().equals(other.leave, _leave)&&const DeepCollectionEquality().equals(other.absences, _absences)&&(identical(other.access, access) || other.access == access));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_leave),const DeepCollectionEquality().hash(_absences),access);
}

@override
String toString() {
    return 'StudentLeave(leave: $leave, absences: $absences, access: $access)';
}


}

/// @nodoc
abstract mixin class _$StudentLeaveCopyWith<$Res> implements $StudentLeaveCopyWith<$Res> {
  factory _$StudentLeaveCopyWith(_StudentLeave value, $Res Function(_StudentLeave) _then) = __$StudentLeaveCopyWithImpl;
@override @useResult
$Res call({
 List<LeaveRow> leave, List<AbsenceRow> absences, String? access
});




}
/// @nodoc
class __$StudentLeaveCopyWithImpl<$Res>
    implements _$StudentLeaveCopyWith<$Res> {
  __$StudentLeaveCopyWithImpl(this._self, this._then);

  final _StudentLeave _self;
  final $Res Function(_StudentLeave) _then;

/// Create a copy of StudentLeave
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leave = null,Object? absences = null,Object? access = freezed,}) {
  return _then(_StudentLeave(
leave: null == leave ? _self._leave : leave // ignore: cast_nullable_to_non_nullable
as List<LeaveRow>,absences: null == absences ? _self._absences : absences // ignore: cast_nullable_to_non_nullable
as List<AbsenceRow>,access: freezed == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LeaveRow {

 int get id;@JsonKey(name: 'start_date') String get startDate;@JsonKey(name: 'end_date') String get endDate; int get days; String get reason;@JsonKey(unknownEnumValue: LeaveStatus.unknown) LeaveStatus get status;@JsonKey(name: 'received_at') String? get receivedAt;/// `parent_email`, `student` or `guardian`.
 String get via;/// Parent portal only: who asked, in words ("A parent").
@JsonKey(name: 'asked_by') String get askedBy;/// Granted on documents after an absence.
@JsonKey(name: 'after_absence') bool get afterAbsence;@JsonKey(name: 'has_document') bool get hasDocument;/// Falls on an assessment: only the Head of Academics decides it.
@JsonKey(name: 'covers_assessment') bool get coversAssessment;@JsonKey(name: 'can_withdraw') bool get canWithdraw;
/// Create a copy of LeaveRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveRowCopyWith<LeaveRow> get copyWith => _$LeaveRowCopyWithImpl<LeaveRow>(this as LeaveRow, _$identity);

  /// Serializes this LeaveRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaveRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt)&&(identical(other.via, _this.via) || other.via == _this.via)&&(identical(other.askedBy, _this.askedBy) || other.askedBy == _this.askedBy)&&(identical(other.afterAbsence, _this.afterAbsence) || other.afterAbsence == _this.afterAbsence)&&(identical(other.hasDocument, _this.hasDocument) || other.hasDocument == _this.hasDocument)&&(identical(other.coversAssessment, _this.coversAssessment) || other.coversAssessment == _this.coversAssessment)&&(identical(other.canWithdraw, _this.canWithdraw) || other.canWithdraw == _this.canWithdraw));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaveRow;
  return Object.hash(runtimeType,_this.id,_this.startDate,_this.endDate,_this.days,_this.reason,_this.status,_this.receivedAt,_this.via,_this.askedBy,_this.afterAbsence,_this.hasDocument,_this.coversAssessment,_this.canWithdraw);
}

@override
String toString() {
  final _this = this as LeaveRow;
  return 'LeaveRow(id: ${_this.id}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, days: ${_this.days}, reason: ${_this.reason}, status: ${_this.status}, receivedAt: ${_this.receivedAt}, via: ${_this.via}, askedBy: ${_this.askedBy}, afterAbsence: ${_this.afterAbsence}, hasDocument: ${_this.hasDocument}, coversAssessment: ${_this.coversAssessment}, canWithdraw: ${_this.canWithdraw})';
}


}

/// @nodoc
abstract mixin class $LeaveRowCopyWith<$Res>  {
  factory $LeaveRowCopyWith(LeaveRow value, $Res Function(LeaveRow) _then) = _$LeaveRowCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String endDate, int days, String reason,@JsonKey(unknownEnumValue: LeaveStatus.unknown) LeaveStatus status,@JsonKey(name: 'received_at') String? receivedAt, String via,@JsonKey(name: 'asked_by') String askedBy,@JsonKey(name: 'after_absence') bool afterAbsence,@JsonKey(name: 'has_document') bool hasDocument,@JsonKey(name: 'covers_assessment') bool coversAssessment,@JsonKey(name: 'can_withdraw') bool canWithdraw
});




}
/// @nodoc
class _$LeaveRowCopyWithImpl<$Res>
    implements $LeaveRowCopyWith<$Res> {
  _$LeaveRowCopyWithImpl(this._self, this._then);

  final LeaveRow _self;
  final $Res Function(LeaveRow) _then;

/// Create a copy of LeaveRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startDate = null,Object? endDate = null,Object? days = null,Object? reason = null,Object? status = null,Object? receivedAt = freezed,Object? via = null,Object? askedBy = null,Object? afterAbsence = null,Object? hasDocument = null,Object? coversAssessment = null,Object? canWithdraw = null,}) {
  return _then(LeaveRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaveStatus,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as String?,via: null == via ? _self.via : via // ignore: cast_nullable_to_non_nullable
as String,askedBy: null == askedBy ? _self.askedBy : askedBy // ignore: cast_nullable_to_non_nullable
as String,afterAbsence: null == afterAbsence ? _self.afterAbsence : afterAbsence // ignore: cast_nullable_to_non_nullable
as bool,hasDocument: null == hasDocument ? _self.hasDocument : hasDocument // ignore: cast_nullable_to_non_nullable
as bool,coversAssessment: null == coversAssessment ? _self.coversAssessment : coversAssessment // ignore: cast_nullable_to_non_nullable
as bool,canWithdraw: null == canWithdraw ? _self.canWithdraw : canWithdraw // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveRow].
extension LeaveRowPatterns on LeaveRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveRow value)  $default,){
final _that = this;
switch (_that) {
case _LeaveRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveRow value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate,  int days,  String reason, @JsonKey(unknownEnumValue: LeaveStatus.unknown)  LeaveStatus status, @JsonKey(name: 'received_at')  String? receivedAt,  String via, @JsonKey(name: 'asked_by')  String askedBy, @JsonKey(name: 'after_absence')  bool afterAbsence, @JsonKey(name: 'has_document')  bool hasDocument, @JsonKey(name: 'covers_assessment')  bool coversAssessment, @JsonKey(name: 'can_withdraw')  bool canWithdraw)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveRow() when $default != null:
return $default(_that.id,_that.startDate,_that.endDate,_that.days,_that.reason,_that.status,_that.receivedAt,_that.via,_that.askedBy,_that.afterAbsence,_that.hasDocument,_that.coversAssessment,_that.canWithdraw);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate,  int days,  String reason, @JsonKey(unknownEnumValue: LeaveStatus.unknown)  LeaveStatus status, @JsonKey(name: 'received_at')  String? receivedAt,  String via, @JsonKey(name: 'asked_by')  String askedBy, @JsonKey(name: 'after_absence')  bool afterAbsence, @JsonKey(name: 'has_document')  bool hasDocument, @JsonKey(name: 'covers_assessment')  bool coversAssessment, @JsonKey(name: 'can_withdraw')  bool canWithdraw)  $default,) {final _that = this;
switch (_that) {
case _LeaveRow():
return $default(_that.id,_that.startDate,_that.endDate,_that.days,_that.reason,_that.status,_that.receivedAt,_that.via,_that.askedBy,_that.afterAbsence,_that.hasDocument,_that.coversAssessment,_that.canWithdraw);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate,  int days,  String reason, @JsonKey(unknownEnumValue: LeaveStatus.unknown)  LeaveStatus status, @JsonKey(name: 'received_at')  String? receivedAt,  String via, @JsonKey(name: 'asked_by')  String askedBy, @JsonKey(name: 'after_absence')  bool afterAbsence, @JsonKey(name: 'has_document')  bool hasDocument, @JsonKey(name: 'covers_assessment')  bool coversAssessment, @JsonKey(name: 'can_withdraw')  bool canWithdraw)?  $default,) {final _that = this;
switch (_that) {
case _LeaveRow() when $default != null:
return $default(_that.id,_that.startDate,_that.endDate,_that.days,_that.reason,_that.status,_that.receivedAt,_that.via,_that.askedBy,_that.afterAbsence,_that.hasDocument,_that.coversAssessment,_that.canWithdraw);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveRow implements LeaveRow {
  const _LeaveRow({required this.id, @JsonKey(name: 'start_date') required this.startDate, @JsonKey(name: 'end_date') required this.endDate, this.days = 1, this.reason = '', @JsonKey(unknownEnumValue: LeaveStatus.unknown) this.status = LeaveStatus.pending, @JsonKey(name: 'received_at') this.receivedAt, this.via = '', @JsonKey(name: 'asked_by') this.askedBy = '', @JsonKey(name: 'after_absence') this.afterAbsence = false, @JsonKey(name: 'has_document') this.hasDocument = false, @JsonKey(name: 'covers_assessment') this.coversAssessment = false, @JsonKey(name: 'can_withdraw') this.canWithdraw = false});
  factory _LeaveRow.fromJson(Map<String, dynamic> json) => _$LeaveRowFromJson(json);

@override final  int id;
@override@JsonKey(name: 'start_date') final  String startDate;
@override@JsonKey(name: 'end_date') final  String endDate;
@override@JsonKey() final  int days;
@override@JsonKey() final  String reason;
@override@JsonKey(unknownEnumValue: LeaveStatus.unknown) final  LeaveStatus status;
@override@JsonKey(name: 'received_at') final  String? receivedAt;
/// `parent_email`, `student` or `guardian`.
@override@JsonKey() final  String via;
/// Parent portal only: who asked, in words ("A parent").
@override@JsonKey(name: 'asked_by') final  String askedBy;
/// Granted on documents after an absence.
@override@JsonKey(name: 'after_absence') final  bool afterAbsence;
@override@JsonKey(name: 'has_document') final  bool hasDocument;
/// Falls on an assessment: only the Head of Academics decides it.
@override@JsonKey(name: 'covers_assessment') final  bool coversAssessment;
@override@JsonKey(name: 'can_withdraw') final  bool canWithdraw;

/// Create a copy of LeaveRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveRowCopyWith<_LeaveRow> get copyWith => __$LeaveRowCopyWithImpl<_LeaveRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveRow&&(identical(other.id, id) || other.id == id)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.days, days) || other.days == days)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.status, status) || other.status == status)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.via, via) || other.via == via)&&(identical(other.askedBy, askedBy) || other.askedBy == askedBy)&&(identical(other.afterAbsence, afterAbsence) || other.afterAbsence == afterAbsence)&&(identical(other.hasDocument, hasDocument) || other.hasDocument == hasDocument)&&(identical(other.coversAssessment, coversAssessment) || other.coversAssessment == coversAssessment)&&(identical(other.canWithdraw, canWithdraw) || other.canWithdraw == canWithdraw));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,startDate,endDate,days,reason,status,receivedAt,via,askedBy,afterAbsence,hasDocument,coversAssessment,canWithdraw);
}

@override
String toString() {
    return 'LeaveRow(id: $id, startDate: $startDate, endDate: $endDate, days: $days, reason: $reason, status: $status, receivedAt: $receivedAt, via: $via, askedBy: $askedBy, afterAbsence: $afterAbsence, hasDocument: $hasDocument, coversAssessment: $coversAssessment, canWithdraw: $canWithdraw)';
}


}

/// @nodoc
abstract mixin class _$LeaveRowCopyWith<$Res> implements $LeaveRowCopyWith<$Res> {
  factory _$LeaveRowCopyWith(_LeaveRow value, $Res Function(_LeaveRow) _then) = __$LeaveRowCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String endDate, int days, String reason,@JsonKey(unknownEnumValue: LeaveStatus.unknown) LeaveStatus status,@JsonKey(name: 'received_at') String? receivedAt, String via,@JsonKey(name: 'asked_by') String askedBy,@JsonKey(name: 'after_absence') bool afterAbsence,@JsonKey(name: 'has_document') bool hasDocument,@JsonKey(name: 'covers_assessment') bool coversAssessment,@JsonKey(name: 'can_withdraw') bool canWithdraw
});




}
/// @nodoc
class __$LeaveRowCopyWithImpl<$Res>
    implements _$LeaveRowCopyWith<$Res> {
  __$LeaveRowCopyWithImpl(this._self, this._then);

  final _LeaveRow _self;
  final $Res Function(_LeaveRow) _then;

/// Create a copy of LeaveRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startDate = null,Object? endDate = null,Object? days = null,Object? reason = null,Object? status = null,Object? receivedAt = freezed,Object? via = null,Object? askedBy = null,Object? afterAbsence = null,Object? hasDocument = null,Object? coversAssessment = null,Object? canWithdraw = null,}) {
  return _then(_LeaveRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaveStatus,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as String?,via: null == via ? _self.via : via // ignore: cast_nullable_to_non_nullable
as String,askedBy: null == askedBy ? _self.askedBy : askedBy // ignore: cast_nullable_to_non_nullable
as String,afterAbsence: null == afterAbsence ? _self.afterAbsence : afterAbsence // ignore: cast_nullable_to_non_nullable
as bool,hasDocument: null == hasDocument ? _self.hasDocument : hasDocument // ignore: cast_nullable_to_non_nullable
as bool,coversAssessment: null == coversAssessment ? _self.coversAssessment : coversAssessment // ignore: cast_nullable_to_non_nullable
as bool,canWithdraw: null == canWithdraw ? _self.canWithdraw : canWithdraw // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AbsenceRow {

 String get date;/// The case's id (parent portal; documents are sent against it).
 int? get id;/// `open`, `no_contact` or `closed`.
 String get status;@JsonKey(name: 'documents_received_on') String? get documentsReceivedOn;/// "Treated as leave", "Uninformed absence stands" or empty.
 String get decision;/// Parent portal: whether it still counts (Section 7.5) and which one
/// it is in the year's running count.
 bool? get counts;@JsonKey(name: 'running_count') int? get runningCount;/// Parent portal: the documents sent so far, the last day they may be
/// sent (2 working days), and whether this Guardian may send them now.
 List<AbsenceDocument> get documents;@JsonKey(name: 'documents_due_by') String? get documentsDueBy;@JsonKey(name: 'can_send_documents') bool get canSendDocuments;
/// Create a copy of AbsenceRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsenceRowCopyWith<AbsenceRow> get copyWith => _$AbsenceRowCopyWithImpl<AbsenceRow>(this as AbsenceRow, _$identity);

  /// Serializes this AbsenceRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsenceRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsenceRow&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.documentsReceivedOn, _this.documentsReceivedOn) || other.documentsReceivedOn == _this.documentsReceivedOn)&&(identical(other.decision, _this.decision) || other.decision == _this.decision)&&(identical(other.counts, _this.counts) || other.counts == _this.counts)&&(identical(other.runningCount, _this.runningCount) || other.runningCount == _this.runningCount)&&const DeepCollectionEquality().equals(other.documents, _this.documents)&&(identical(other.documentsDueBy, _this.documentsDueBy) || other.documentsDueBy == _this.documentsDueBy)&&(identical(other.canSendDocuments, _this.canSendDocuments) || other.canSendDocuments == _this.canSendDocuments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsenceRow;
  return Object.hash(runtimeType,_this.date,_this.id,_this.status,_this.documentsReceivedOn,_this.decision,_this.counts,_this.runningCount,const DeepCollectionEquality().hash(_this.documents),_this.documentsDueBy,_this.canSendDocuments);
}

@override
String toString() {
  final _this = this as AbsenceRow;
  return 'AbsenceRow(date: ${_this.date}, id: ${_this.id}, status: ${_this.status}, documentsReceivedOn: ${_this.documentsReceivedOn}, decision: ${_this.decision}, counts: ${_this.counts}, runningCount: ${_this.runningCount}, documents: ${_this.documents}, documentsDueBy: ${_this.documentsDueBy}, canSendDocuments: ${_this.canSendDocuments})';
}


}

/// @nodoc
abstract mixin class $AbsenceRowCopyWith<$Res>  {
  factory $AbsenceRowCopyWith(AbsenceRow value, $Res Function(AbsenceRow) _then) = _$AbsenceRowCopyWithImpl;
@useResult
$Res call({
 String date, int? id, String status,@JsonKey(name: 'documents_received_on') String? documentsReceivedOn, String decision, bool? counts,@JsonKey(name: 'running_count') int? runningCount, List<AbsenceDocument> documents,@JsonKey(name: 'documents_due_by') String? documentsDueBy,@JsonKey(name: 'can_send_documents') bool canSendDocuments
});




}
/// @nodoc
class _$AbsenceRowCopyWithImpl<$Res>
    implements $AbsenceRowCopyWith<$Res> {
  _$AbsenceRowCopyWithImpl(this._self, this._then);

  final AbsenceRow _self;
  final $Res Function(AbsenceRow) _then;

/// Create a copy of AbsenceRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? id = freezed,Object? status = null,Object? documentsReceivedOn = freezed,Object? decision = null,Object? counts = freezed,Object? runningCount = freezed,Object? documents = null,Object? documentsDueBy = freezed,Object? canSendDocuments = null,}) {
  return _then(AbsenceRow(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,documentsReceivedOn: freezed == documentsReceivedOn ? _self.documentsReceivedOn : documentsReceivedOn // ignore: cast_nullable_to_non_nullable
as String?,decision: null == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String,counts: freezed == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as bool?,runningCount: freezed == runningCount ? _self.runningCount : runningCount // ignore: cast_nullable_to_non_nullable
as int?,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<AbsenceDocument>,documentsDueBy: freezed == documentsDueBy ? _self.documentsDueBy : documentsDueBy // ignore: cast_nullable_to_non_nullable
as String?,canSendDocuments: null == canSendDocuments ? _self.canSendDocuments : canSendDocuments // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsenceRow].
extension AbsenceRowPatterns on AbsenceRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsenceRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsenceRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsenceRow value)  $default,){
final _that = this;
switch (_that) {
case _AbsenceRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsenceRow value)?  $default,){
final _that = this;
switch (_that) {
case _AbsenceRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  int? id,  String status, @JsonKey(name: 'documents_received_on')  String? documentsReceivedOn,  String decision,  bool? counts, @JsonKey(name: 'running_count')  int? runningCount,  List<AbsenceDocument> documents, @JsonKey(name: 'documents_due_by')  String? documentsDueBy, @JsonKey(name: 'can_send_documents')  bool canSendDocuments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsenceRow() when $default != null:
return $default(_that.date,_that.id,_that.status,_that.documentsReceivedOn,_that.decision,_that.counts,_that.runningCount,_that.documents,_that.documentsDueBy,_that.canSendDocuments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  int? id,  String status, @JsonKey(name: 'documents_received_on')  String? documentsReceivedOn,  String decision,  bool? counts, @JsonKey(name: 'running_count')  int? runningCount,  List<AbsenceDocument> documents, @JsonKey(name: 'documents_due_by')  String? documentsDueBy, @JsonKey(name: 'can_send_documents')  bool canSendDocuments)  $default,) {final _that = this;
switch (_that) {
case _AbsenceRow():
return $default(_that.date,_that.id,_that.status,_that.documentsReceivedOn,_that.decision,_that.counts,_that.runningCount,_that.documents,_that.documentsDueBy,_that.canSendDocuments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  int? id,  String status, @JsonKey(name: 'documents_received_on')  String? documentsReceivedOn,  String decision,  bool? counts, @JsonKey(name: 'running_count')  int? runningCount,  List<AbsenceDocument> documents, @JsonKey(name: 'documents_due_by')  String? documentsDueBy, @JsonKey(name: 'can_send_documents')  bool canSendDocuments)?  $default,) {final _that = this;
switch (_that) {
case _AbsenceRow() when $default != null:
return $default(_that.date,_that.id,_that.status,_that.documentsReceivedOn,_that.decision,_that.counts,_that.runningCount,_that.documents,_that.documentsDueBy,_that.canSendDocuments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsenceRow implements AbsenceRow {
  const _AbsenceRow({required this.date, this.id, this.status = '', @JsonKey(name: 'documents_received_on') this.documentsReceivedOn, this.decision = '', this.counts, @JsonKey(name: 'running_count') this.runningCount,  List<AbsenceDocument> documents = const <AbsenceDocument>[], @JsonKey(name: 'documents_due_by') this.documentsDueBy, @JsonKey(name: 'can_send_documents') this.canSendDocuments = false}): _documents = documents;
  factory _AbsenceRow.fromJson(Map<String, dynamic> json) => _$AbsenceRowFromJson(json);

@override final  String date;
/// The case's id (parent portal; documents are sent against it).
@override final  int? id;
/// `open`, `no_contact` or `closed`.
@override@JsonKey() final  String status;
@override@JsonKey(name: 'documents_received_on') final  String? documentsReceivedOn;
/// "Treated as leave", "Uninformed absence stands" or empty.
@override@JsonKey() final  String decision;
/// Parent portal: whether it still counts (Section 7.5) and which one
/// it is in the year's running count.
@override final  bool? counts;
@override@JsonKey(name: 'running_count') final  int? runningCount;
/// Parent portal: the documents sent so far, the last day they may be
/// sent (2 working days), and whether this Guardian may send them now.
 final  List<AbsenceDocument> _documents;
/// Parent portal: the documents sent so far, the last day they may be
/// sent (2 working days), and whether this Guardian may send them now.
@override@JsonKey() List<AbsenceDocument> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

@override@JsonKey(name: 'documents_due_by') final  String? documentsDueBy;
@override@JsonKey(name: 'can_send_documents') final  bool canSendDocuments;

/// Create a copy of AbsenceRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsenceRowCopyWith<_AbsenceRow> get copyWith => __$AbsenceRowCopyWithImpl<_AbsenceRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsenceRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsenceRow&&(identical(other.date, date) || other.date == date)&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.documentsReceivedOn, documentsReceivedOn) || other.documentsReceivedOn == documentsReceivedOn)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.counts, counts) || other.counts == counts)&&(identical(other.runningCount, runningCount) || other.runningCount == runningCount)&&const DeepCollectionEquality().equals(other.documents, _documents)&&(identical(other.documentsDueBy, documentsDueBy) || other.documentsDueBy == documentsDueBy)&&(identical(other.canSendDocuments, canSendDocuments) || other.canSendDocuments == canSendDocuments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,id,status,documentsReceivedOn,decision,counts,runningCount,const DeepCollectionEquality().hash(_documents),documentsDueBy,canSendDocuments);
}

@override
String toString() {
    return 'AbsenceRow(date: $date, id: $id, status: $status, documentsReceivedOn: $documentsReceivedOn, decision: $decision, counts: $counts, runningCount: $runningCount, documents: $documents, documentsDueBy: $documentsDueBy, canSendDocuments: $canSendDocuments)';
}


}

/// @nodoc
abstract mixin class _$AbsenceRowCopyWith<$Res> implements $AbsenceRowCopyWith<$Res> {
  factory _$AbsenceRowCopyWith(_AbsenceRow value, $Res Function(_AbsenceRow) _then) = __$AbsenceRowCopyWithImpl;
@override @useResult
$Res call({
 String date, int? id, String status,@JsonKey(name: 'documents_received_on') String? documentsReceivedOn, String decision, bool? counts,@JsonKey(name: 'running_count') int? runningCount, List<AbsenceDocument> documents,@JsonKey(name: 'documents_due_by') String? documentsDueBy,@JsonKey(name: 'can_send_documents') bool canSendDocuments
});




}
/// @nodoc
class __$AbsenceRowCopyWithImpl<$Res>
    implements _$AbsenceRowCopyWith<$Res> {
  __$AbsenceRowCopyWithImpl(this._self, this._then);

  final _AbsenceRow _self;
  final $Res Function(_AbsenceRow) _then;

/// Create a copy of AbsenceRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? id = freezed,Object? status = null,Object? documentsReceivedOn = freezed,Object? decision = null,Object? counts = freezed,Object? runningCount = freezed,Object? documents = null,Object? documentsDueBy = freezed,Object? canSendDocuments = null,}) {
  return _then(_AbsenceRow(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,documentsReceivedOn: freezed == documentsReceivedOn ? _self.documentsReceivedOn : documentsReceivedOn // ignore: cast_nullable_to_non_nullable
as String?,decision: null == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String,counts: freezed == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as bool?,runningCount: freezed == runningCount ? _self.runningCount : runningCount // ignore: cast_nullable_to_non_nullable
as int?,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<AbsenceDocument>,documentsDueBy: freezed == documentsDueBy ? _self.documentsDueBy : documentsDueBy // ignore: cast_nullable_to_non_nullable
as String?,canSendDocuments: null == canSendDocuments ? _self.canSendDocuments : canSendDocuments // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AbsenceDocument {

 String get name;@JsonKey(name: 'uploaded_at') String? get uploadedAt;
/// Create a copy of AbsenceDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsenceDocumentCopyWith<AbsenceDocument> get copyWith => _$AbsenceDocumentCopyWithImpl<AbsenceDocument>(this as AbsenceDocument, _$identity);

  /// Serializes this AbsenceDocument to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsenceDocument;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsenceDocument&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.uploadedAt, _this.uploadedAt) || other.uploadedAt == _this.uploadedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsenceDocument;
  return Object.hash(runtimeType,_this.name,_this.uploadedAt);
}

@override
String toString() {
  final _this = this as AbsenceDocument;
  return 'AbsenceDocument(name: ${_this.name}, uploadedAt: ${_this.uploadedAt})';
}


}

/// @nodoc
abstract mixin class $AbsenceDocumentCopyWith<$Res>  {
  factory $AbsenceDocumentCopyWith(AbsenceDocument value, $Res Function(AbsenceDocument) _then) = _$AbsenceDocumentCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'uploaded_at') String? uploadedAt
});




}
/// @nodoc
class _$AbsenceDocumentCopyWithImpl<$Res>
    implements $AbsenceDocumentCopyWith<$Res> {
  _$AbsenceDocumentCopyWithImpl(this._self, this._then);

  final AbsenceDocument _self;
  final $Res Function(AbsenceDocument) _then;

/// Create a copy of AbsenceDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? uploadedAt = freezed,}) {
  return _then(AbsenceDocument(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,uploadedAt: freezed == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsenceDocument].
extension AbsenceDocumentPatterns on AbsenceDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsenceDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsenceDocument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsenceDocument value)  $default,){
final _that = this;
switch (_that) {
case _AbsenceDocument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsenceDocument value)?  $default,){
final _that = this;
switch (_that) {
case _AbsenceDocument() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'uploaded_at')  String? uploadedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsenceDocument() when $default != null:
return $default(_that.name,_that.uploadedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'uploaded_at')  String? uploadedAt)  $default,) {final _that = this;
switch (_that) {
case _AbsenceDocument():
return $default(_that.name,_that.uploadedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'uploaded_at')  String? uploadedAt)?  $default,) {final _that = this;
switch (_that) {
case _AbsenceDocument() when $default != null:
return $default(_that.name,_that.uploadedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsenceDocument implements AbsenceDocument {
  const _AbsenceDocument({this.name = '', @JsonKey(name: 'uploaded_at') this.uploadedAt});
  factory _AbsenceDocument.fromJson(Map<String, dynamic> json) => _$AbsenceDocumentFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey(name: 'uploaded_at') final  String? uploadedAt;

/// Create a copy of AbsenceDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsenceDocumentCopyWith<_AbsenceDocument> get copyWith => __$AbsenceDocumentCopyWithImpl<_AbsenceDocument>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsenceDocumentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsenceDocument&&(identical(other.name, name) || other.name == name)&&(identical(other.uploadedAt, uploadedAt) || other.uploadedAt == uploadedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,uploadedAt);
}

@override
String toString() {
    return 'AbsenceDocument(name: $name, uploadedAt: $uploadedAt)';
}


}

/// @nodoc
abstract mixin class _$AbsenceDocumentCopyWith<$Res> implements $AbsenceDocumentCopyWith<$Res> {
  factory _$AbsenceDocumentCopyWith(_AbsenceDocument value, $Res Function(_AbsenceDocument) _then) = __$AbsenceDocumentCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'uploaded_at') String? uploadedAt
});




}
/// @nodoc
class __$AbsenceDocumentCopyWithImpl<$Res>
    implements _$AbsenceDocumentCopyWith<$Res> {
  __$AbsenceDocumentCopyWithImpl(this._self, this._then);

  final _AbsenceDocument _self;
  final $Res Function(_AbsenceDocument) _then;

/// Create a copy of AbsenceDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? uploadedAt = freezed,}) {
  return _then(_AbsenceDocument(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,uploadedAt: freezed == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
