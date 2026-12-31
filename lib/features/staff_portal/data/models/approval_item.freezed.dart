// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'approval_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApprovalItem {

@JsonKey(unknownEnumValue: ApprovalKind.unknown) ApprovalKind get kind;/// The id at the kind's own decide endpoint (a number or a UUID).
 String get id; String get name;/// The student's ID or the employee's code.
 String get code;@JsonKey(name: 'filed_at') String? get filedAt; String get reason;/// A student's id (all but staff leave).
 int? get student;@JsonKey(name: 'start_date') String? get startDate;@JsonKey(name: 'end_date') String? get endDate; int? get days;/// `parent_email`, `student` or `guardian`.
 String? get via;@JsonKey(name: 'covers_assessment') bool get coversAssessment;@JsonKey(name: 'received_before_the_day') bool? get receivedBeforeTheDay;@JsonKey(name: 'document_url') String? get documentUrl; String? get subject; String? get route;@JsonKey(name: 'raised_by') String? get raisedBy; String? get programme; String? get group;@JsonKey(name: 'filed_as') String? get filedAs;@JsonKey(name: 'withdrawal_reason') String? get withdrawalReason;@JsonKey(name: 'withdrawn_on') String? get withdrawnOn; String? get audience;@JsonKey(name: 'leave_type') String? get leaveType;@JsonKey(name: 'half_day') bool get halfDay; int? get application; int? get offer; int? get version; bool get held;@JsonKey(name: 'hold_note') String get holdNote;@JsonKey(name: 'held_at') String? get heldAt; String? get deadline; String get conditions; List<OfferGrant> get scholarships;@JsonKey(name: 'scholarship_percent') String? get scholarshipPercent;@JsonKey(name: 'due_now') String? get dueNow; String? get monthly; List<OfferFeeLine> get fees;/// The instalment plan's template name.
 String? get plan;
/// Create a copy of ApprovalItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApprovalItemCopyWith<ApprovalItem> get copyWith => _$ApprovalItemCopyWithImpl<ApprovalItem>(this as ApprovalItem, _$identity);

  /// Serializes this ApprovalItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApprovalItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApprovalItem&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.filedAt, _this.filedAt) || other.filedAt == _this.filedAt)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.via, _this.via) || other.via == _this.via)&&(identical(other.coversAssessment, _this.coversAssessment) || other.coversAssessment == _this.coversAssessment)&&(identical(other.receivedBeforeTheDay, _this.receivedBeforeTheDay) || other.receivedBeforeTheDay == _this.receivedBeforeTheDay)&&(identical(other.documentUrl, _this.documentUrl) || other.documentUrl == _this.documentUrl)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.route, _this.route) || other.route == _this.route)&&(identical(other.raisedBy, _this.raisedBy) || other.raisedBy == _this.raisedBy)&&(identical(other.programme, _this.programme) || other.programme == _this.programme)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.filedAs, _this.filedAs) || other.filedAs == _this.filedAs)&&(identical(other.withdrawalReason, _this.withdrawalReason) || other.withdrawalReason == _this.withdrawalReason)&&(identical(other.withdrawnOn, _this.withdrawnOn) || other.withdrawnOn == _this.withdrawnOn)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.leaveType, _this.leaveType) || other.leaveType == _this.leaveType)&&(identical(other.halfDay, _this.halfDay) || other.halfDay == _this.halfDay)&&(identical(other.application, _this.application) || other.application == _this.application)&&(identical(other.offer, _this.offer) || other.offer == _this.offer)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.held, _this.held) || other.held == _this.held)&&(identical(other.holdNote, _this.holdNote) || other.holdNote == _this.holdNote)&&(identical(other.heldAt, _this.heldAt) || other.heldAt == _this.heldAt)&&(identical(other.deadline, _this.deadline) || other.deadline == _this.deadline)&&(identical(other.conditions, _this.conditions) || other.conditions == _this.conditions)&&const DeepCollectionEquality().equals(other.scholarships, _this.scholarships)&&(identical(other.scholarshipPercent, _this.scholarshipPercent) || other.scholarshipPercent == _this.scholarshipPercent)&&(identical(other.dueNow, _this.dueNow) || other.dueNow == _this.dueNow)&&(identical(other.monthly, _this.monthly) || other.monthly == _this.monthly)&&const DeepCollectionEquality().equals(other.fees, _this.fees)&&(identical(other.plan, _this.plan) || other.plan == _this.plan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApprovalItem;
  return Object.hashAll([runtimeType,_this.kind,_this.id,_this.name,_this.code,_this.filedAt,_this.reason,_this.student,_this.startDate,_this.endDate,_this.days,_this.via,_this.coversAssessment,_this.receivedBeforeTheDay,_this.documentUrl,_this.subject,_this.route,_this.raisedBy,_this.programme,_this.group,_this.filedAs,_this.withdrawalReason,_this.withdrawnOn,_this.audience,_this.leaveType,_this.halfDay,_this.application,_this.offer,_this.version,_this.held,_this.holdNote,_this.heldAt,_this.deadline,_this.conditions,const DeepCollectionEquality().hash(_this.scholarships),_this.scholarshipPercent,_this.dueNow,_this.monthly,const DeepCollectionEquality().hash(_this.fees),_this.plan]);
}

@override
String toString() {
  final _this = this as ApprovalItem;
  return 'ApprovalItem(kind: ${_this.kind}, id: ${_this.id}, name: ${_this.name}, code: ${_this.code}, filedAt: ${_this.filedAt}, reason: ${_this.reason}, student: ${_this.student}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, days: ${_this.days}, via: ${_this.via}, coversAssessment: ${_this.coversAssessment}, receivedBeforeTheDay: ${_this.receivedBeforeTheDay}, documentUrl: ${_this.documentUrl}, subject: ${_this.subject}, route: ${_this.route}, raisedBy: ${_this.raisedBy}, programme: ${_this.programme}, group: ${_this.group}, filedAs: ${_this.filedAs}, withdrawalReason: ${_this.withdrawalReason}, withdrawnOn: ${_this.withdrawnOn}, audience: ${_this.audience}, leaveType: ${_this.leaveType}, halfDay: ${_this.halfDay}, application: ${_this.application}, offer: ${_this.offer}, version: ${_this.version}, held: ${_this.held}, holdNote: ${_this.holdNote}, heldAt: ${_this.heldAt}, deadline: ${_this.deadline}, conditions: ${_this.conditions}, scholarships: ${_this.scholarships}, scholarshipPercent: ${_this.scholarshipPercent}, dueNow: ${_this.dueNow}, monthly: ${_this.monthly}, fees: ${_this.fees}, plan: ${_this.plan})';
}


}

/// @nodoc
abstract mixin class $ApprovalItemCopyWith<$Res>  {
  factory $ApprovalItemCopyWith(ApprovalItem value, $Res Function(ApprovalItem) _then) = _$ApprovalItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: ApprovalKind.unknown) ApprovalKind kind, String id, String name, String code,@JsonKey(name: 'filed_at') String? filedAt, String reason, int? student,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'end_date') String? endDate, int? days, String? via,@JsonKey(name: 'covers_assessment') bool coversAssessment,@JsonKey(name: 'received_before_the_day') bool? receivedBeforeTheDay,@JsonKey(name: 'document_url') String? documentUrl, String? subject, String? route,@JsonKey(name: 'raised_by') String? raisedBy, String? programme, String? group,@JsonKey(name: 'filed_as') String? filedAs,@JsonKey(name: 'withdrawal_reason') String? withdrawalReason,@JsonKey(name: 'withdrawn_on') String? withdrawnOn, String? audience,@JsonKey(name: 'leave_type') String? leaveType,@JsonKey(name: 'half_day') bool halfDay, int? application, int? offer, int? version, bool held,@JsonKey(name: 'hold_note') String holdNote,@JsonKey(name: 'held_at') String? heldAt, String? deadline, String conditions, List<OfferGrant> scholarships,@JsonKey(name: 'scholarship_percent') String? scholarshipPercent,@JsonKey(name: 'due_now') String? dueNow, String? monthly, List<OfferFeeLine> fees, String? plan
});




}
/// @nodoc
class _$ApprovalItemCopyWithImpl<$Res>
    implements $ApprovalItemCopyWith<$Res> {
  _$ApprovalItemCopyWithImpl(this._self, this._then);

  final ApprovalItem _self;
  final $Res Function(ApprovalItem) _then;

/// Create a copy of ApprovalItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? id = null,Object? name = null,Object? code = null,Object? filedAt = freezed,Object? reason = null,Object? student = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? days = freezed,Object? via = freezed,Object? coversAssessment = null,Object? receivedBeforeTheDay = freezed,Object? documentUrl = freezed,Object? subject = freezed,Object? route = freezed,Object? raisedBy = freezed,Object? programme = freezed,Object? group = freezed,Object? filedAs = freezed,Object? withdrawalReason = freezed,Object? withdrawnOn = freezed,Object? audience = freezed,Object? leaveType = freezed,Object? halfDay = null,Object? application = freezed,Object? offer = freezed,Object? version = freezed,Object? held = null,Object? holdNote = null,Object? heldAt = freezed,Object? deadline = freezed,Object? conditions = null,Object? scholarships = null,Object? scholarshipPercent = freezed,Object? dueNow = freezed,Object? monthly = freezed,Object? fees = null,Object? plan = freezed,}) {
  return _then(ApprovalItem(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ApprovalKind,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,via: freezed == via ? _self.via : via // ignore: cast_nullable_to_non_nullable
as String?,coversAssessment: null == coversAssessment ? _self.coversAssessment : coversAssessment // ignore: cast_nullable_to_non_nullable
as bool,receivedBeforeTheDay: freezed == receivedBeforeTheDay ? _self.receivedBeforeTheDay : receivedBeforeTheDay // ignore: cast_nullable_to_non_nullable
as bool?,documentUrl: freezed == documentUrl ? _self.documentUrl : documentUrl // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,raisedBy: freezed == raisedBy ? _self.raisedBy : raisedBy // ignore: cast_nullable_to_non_nullable
as String?,programme: freezed == programme ? _self.programme : programme // ignore: cast_nullable_to_non_nullable
as String?,group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String?,filedAs: freezed == filedAs ? _self.filedAs : filedAs // ignore: cast_nullable_to_non_nullable
as String?,withdrawalReason: freezed == withdrawalReason ? _self.withdrawalReason : withdrawalReason // ignore: cast_nullable_to_non_nullable
as String?,withdrawnOn: freezed == withdrawnOn ? _self.withdrawnOn : withdrawnOn // ignore: cast_nullable_to_non_nullable
as String?,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,leaveType: freezed == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String?,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,application: freezed == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as int?,offer: freezed == offer ? _self.offer : offer // ignore: cast_nullable_to_non_nullable
as int?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,held: null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as bool,holdNote: null == holdNote ? _self.holdNote : holdNote // ignore: cast_nullable_to_non_nullable
as String,heldAt: freezed == heldAt ? _self.heldAt : heldAt // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as String?,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as String,scholarships: null == scholarships ? _self.scholarships : scholarships // ignore: cast_nullable_to_non_nullable
as List<OfferGrant>,scholarshipPercent: freezed == scholarshipPercent ? _self.scholarshipPercent : scholarshipPercent // ignore: cast_nullable_to_non_nullable
as String?,dueNow: freezed == dueNow ? _self.dueNow : dueNow // ignore: cast_nullable_to_non_nullable
as String?,monthly: freezed == monthly ? _self.monthly : monthly // ignore: cast_nullable_to_non_nullable
as String?,fees: null == fees ? _self.fees : fees // ignore: cast_nullable_to_non_nullable
as List<OfferFeeLine>,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApprovalItem].
extension ApprovalItemPatterns on ApprovalItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApprovalItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApprovalItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApprovalItem value)  $default,){
final _that = this;
switch (_that) {
case _ApprovalItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApprovalItem value)?  $default,){
final _that = this;
switch (_that) {
case _ApprovalItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: ApprovalKind.unknown)  ApprovalKind kind,  String id,  String name,  String code, @JsonKey(name: 'filed_at')  String? filedAt,  String reason,  int? student, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate,  int? days,  String? via, @JsonKey(name: 'covers_assessment')  bool coversAssessment, @JsonKey(name: 'received_before_the_day')  bool? receivedBeforeTheDay, @JsonKey(name: 'document_url')  String? documentUrl,  String? subject,  String? route, @JsonKey(name: 'raised_by')  String? raisedBy,  String? programme,  String? group, @JsonKey(name: 'filed_as')  String? filedAs, @JsonKey(name: 'withdrawal_reason')  String? withdrawalReason, @JsonKey(name: 'withdrawn_on')  String? withdrawnOn,  String? audience, @JsonKey(name: 'leave_type')  String? leaveType, @JsonKey(name: 'half_day')  bool halfDay,  int? application,  int? offer,  int? version,  bool held, @JsonKey(name: 'hold_note')  String holdNote, @JsonKey(name: 'held_at')  String? heldAt,  String? deadline,  String conditions,  List<OfferGrant> scholarships, @JsonKey(name: 'scholarship_percent')  String? scholarshipPercent, @JsonKey(name: 'due_now')  String? dueNow,  String? monthly,  List<OfferFeeLine> fees,  String? plan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApprovalItem() when $default != null:
return $default(_that.kind,_that.id,_that.name,_that.code,_that.filedAt,_that.reason,_that.student,_that.startDate,_that.endDate,_that.days,_that.via,_that.coversAssessment,_that.receivedBeforeTheDay,_that.documentUrl,_that.subject,_that.route,_that.raisedBy,_that.programme,_that.group,_that.filedAs,_that.withdrawalReason,_that.withdrawnOn,_that.audience,_that.leaveType,_that.halfDay,_that.application,_that.offer,_that.version,_that.held,_that.holdNote,_that.heldAt,_that.deadline,_that.conditions,_that.scholarships,_that.scholarshipPercent,_that.dueNow,_that.monthly,_that.fees,_that.plan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: ApprovalKind.unknown)  ApprovalKind kind,  String id,  String name,  String code, @JsonKey(name: 'filed_at')  String? filedAt,  String reason,  int? student, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate,  int? days,  String? via, @JsonKey(name: 'covers_assessment')  bool coversAssessment, @JsonKey(name: 'received_before_the_day')  bool? receivedBeforeTheDay, @JsonKey(name: 'document_url')  String? documentUrl,  String? subject,  String? route, @JsonKey(name: 'raised_by')  String? raisedBy,  String? programme,  String? group, @JsonKey(name: 'filed_as')  String? filedAs, @JsonKey(name: 'withdrawal_reason')  String? withdrawalReason, @JsonKey(name: 'withdrawn_on')  String? withdrawnOn,  String? audience, @JsonKey(name: 'leave_type')  String? leaveType, @JsonKey(name: 'half_day')  bool halfDay,  int? application,  int? offer,  int? version,  bool held, @JsonKey(name: 'hold_note')  String holdNote, @JsonKey(name: 'held_at')  String? heldAt,  String? deadline,  String conditions,  List<OfferGrant> scholarships, @JsonKey(name: 'scholarship_percent')  String? scholarshipPercent, @JsonKey(name: 'due_now')  String? dueNow,  String? monthly,  List<OfferFeeLine> fees,  String? plan)  $default,) {final _that = this;
switch (_that) {
case _ApprovalItem():
return $default(_that.kind,_that.id,_that.name,_that.code,_that.filedAt,_that.reason,_that.student,_that.startDate,_that.endDate,_that.days,_that.via,_that.coversAssessment,_that.receivedBeforeTheDay,_that.documentUrl,_that.subject,_that.route,_that.raisedBy,_that.programme,_that.group,_that.filedAs,_that.withdrawalReason,_that.withdrawnOn,_that.audience,_that.leaveType,_that.halfDay,_that.application,_that.offer,_that.version,_that.held,_that.holdNote,_that.heldAt,_that.deadline,_that.conditions,_that.scholarships,_that.scholarshipPercent,_that.dueNow,_that.monthly,_that.fees,_that.plan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: ApprovalKind.unknown)  ApprovalKind kind,  String id,  String name,  String code, @JsonKey(name: 'filed_at')  String? filedAt,  String reason,  int? student, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate,  int? days,  String? via, @JsonKey(name: 'covers_assessment')  bool coversAssessment, @JsonKey(name: 'received_before_the_day')  bool? receivedBeforeTheDay, @JsonKey(name: 'document_url')  String? documentUrl,  String? subject,  String? route, @JsonKey(name: 'raised_by')  String? raisedBy,  String? programme,  String? group, @JsonKey(name: 'filed_as')  String? filedAs, @JsonKey(name: 'withdrawal_reason')  String? withdrawalReason, @JsonKey(name: 'withdrawn_on')  String? withdrawnOn,  String? audience, @JsonKey(name: 'leave_type')  String? leaveType, @JsonKey(name: 'half_day')  bool halfDay,  int? application,  int? offer,  int? version,  bool held, @JsonKey(name: 'hold_note')  String holdNote, @JsonKey(name: 'held_at')  String? heldAt,  String? deadline,  String conditions,  List<OfferGrant> scholarships, @JsonKey(name: 'scholarship_percent')  String? scholarshipPercent, @JsonKey(name: 'due_now')  String? dueNow,  String? monthly,  List<OfferFeeLine> fees,  String? plan)?  $default,) {final _that = this;
switch (_that) {
case _ApprovalItem() when $default != null:
return $default(_that.kind,_that.id,_that.name,_that.code,_that.filedAt,_that.reason,_that.student,_that.startDate,_that.endDate,_that.days,_that.via,_that.coversAssessment,_that.receivedBeforeTheDay,_that.documentUrl,_that.subject,_that.route,_that.raisedBy,_that.programme,_that.group,_that.filedAs,_that.withdrawalReason,_that.withdrawnOn,_that.audience,_that.leaveType,_that.halfDay,_that.application,_that.offer,_that.version,_that.held,_that.holdNote,_that.heldAt,_that.deadline,_that.conditions,_that.scholarships,_that.scholarshipPercent,_that.dueNow,_that.monthly,_that.fees,_that.plan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApprovalItem implements ApprovalItem {
  const _ApprovalItem({@JsonKey(unknownEnumValue: ApprovalKind.unknown) required this.kind, required this.id, this.name = '', this.code = '', @JsonKey(name: 'filed_at') this.filedAt, this.reason = '', this.student, @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'end_date') this.endDate, this.days, this.via, @JsonKey(name: 'covers_assessment') this.coversAssessment = false, @JsonKey(name: 'received_before_the_day') this.receivedBeforeTheDay, @JsonKey(name: 'document_url') this.documentUrl, this.subject, this.route, @JsonKey(name: 'raised_by') this.raisedBy, this.programme, this.group, @JsonKey(name: 'filed_as') this.filedAs, @JsonKey(name: 'withdrawal_reason') this.withdrawalReason, @JsonKey(name: 'withdrawn_on') this.withdrawnOn, this.audience, @JsonKey(name: 'leave_type') this.leaveType, @JsonKey(name: 'half_day') this.halfDay = false, this.application, this.offer, this.version, this.held = false, @JsonKey(name: 'hold_note') this.holdNote = '', @JsonKey(name: 'held_at') this.heldAt, this.deadline, this.conditions = '',  List<OfferGrant> scholarships = const <OfferGrant>[], @JsonKey(name: 'scholarship_percent') this.scholarshipPercent, @JsonKey(name: 'due_now') this.dueNow, this.monthly,  List<OfferFeeLine> fees = const <OfferFeeLine>[], this.plan}): _scholarships = scholarships,_fees = fees;
  factory _ApprovalItem.fromJson(Map<String, dynamic> json) => _$ApprovalItemFromJson(json);

@override@JsonKey(unknownEnumValue: ApprovalKind.unknown) final  ApprovalKind kind;
/// The id at the kind's own decide endpoint (a number or a UUID).
@override final  String id;
@override@JsonKey() final  String name;
/// The student's ID or the employee's code.
@override@JsonKey() final  String code;
@override@JsonKey(name: 'filed_at') final  String? filedAt;
@override@JsonKey() final  String reason;
/// A student's id (all but staff leave).
@override final  int? student;
@override@JsonKey(name: 'start_date') final  String? startDate;
@override@JsonKey(name: 'end_date') final  String? endDate;
@override final  int? days;
/// `parent_email`, `student` or `guardian`.
@override final  String? via;
@override@JsonKey(name: 'covers_assessment') final  bool coversAssessment;
@override@JsonKey(name: 'received_before_the_day') final  bool? receivedBeforeTheDay;
@override@JsonKey(name: 'document_url') final  String? documentUrl;
@override final  String? subject;
@override final  String? route;
@override@JsonKey(name: 'raised_by') final  String? raisedBy;
@override final  String? programme;
@override final  String? group;
@override@JsonKey(name: 'filed_as') final  String? filedAs;
@override@JsonKey(name: 'withdrawal_reason') final  String? withdrawalReason;
@override@JsonKey(name: 'withdrawn_on') final  String? withdrawnOn;
@override final  String? audience;
@override@JsonKey(name: 'leave_type') final  String? leaveType;
@override@JsonKey(name: 'half_day') final  bool halfDay;
@override final  int? application;
@override final  int? offer;
@override final  int? version;
@override@JsonKey() final  bool held;
@override@JsonKey(name: 'hold_note') final  String holdNote;
@override@JsonKey(name: 'held_at') final  String? heldAt;
@override final  String? deadline;
@override@JsonKey() final  String conditions;
 final  List<OfferGrant> _scholarships;
@override@JsonKey() List<OfferGrant> get scholarships {
  if (_scholarships is EqualUnmodifiableListView) return _scholarships;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scholarships);
}

@override@JsonKey(name: 'scholarship_percent') final  String? scholarshipPercent;
@override@JsonKey(name: 'due_now') final  String? dueNow;
@override final  String? monthly;
 final  List<OfferFeeLine> _fees;
@override@JsonKey() List<OfferFeeLine> get fees {
  if (_fees is EqualUnmodifiableListView) return _fees;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fees);
}

/// The instalment plan's template name.
@override final  String? plan;

/// Create a copy of ApprovalItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApprovalItemCopyWith<_ApprovalItem> get copyWith => __$ApprovalItemCopyWithImpl<_ApprovalItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApprovalItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApprovalItem&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.code, code) || other.code == code)&&(identical(other.filedAt, filedAt) || other.filedAt == filedAt)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.student, student) || other.student == student)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.days, days) || other.days == days)&&(identical(other.via, via) || other.via == via)&&(identical(other.coversAssessment, coversAssessment) || other.coversAssessment == coversAssessment)&&(identical(other.receivedBeforeTheDay, receivedBeforeTheDay) || other.receivedBeforeTheDay == receivedBeforeTheDay)&&(identical(other.documentUrl, documentUrl) || other.documentUrl == documentUrl)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.route, route) || other.route == route)&&(identical(other.raisedBy, raisedBy) || other.raisedBy == raisedBy)&&(identical(other.programme, programme) || other.programme == programme)&&(identical(other.group, group) || other.group == group)&&(identical(other.filedAs, filedAs) || other.filedAs == filedAs)&&(identical(other.withdrawalReason, withdrawalReason) || other.withdrawalReason == withdrawalReason)&&(identical(other.withdrawnOn, withdrawnOn) || other.withdrawnOn == withdrawnOn)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.leaveType, leaveType) || other.leaveType == leaveType)&&(identical(other.halfDay, halfDay) || other.halfDay == halfDay)&&(identical(other.application, application) || other.application == application)&&(identical(other.offer, offer) || other.offer == offer)&&(identical(other.version, version) || other.version == version)&&(identical(other.held, held) || other.held == held)&&(identical(other.holdNote, holdNote) || other.holdNote == holdNote)&&(identical(other.heldAt, heldAt) || other.heldAt == heldAt)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.conditions, conditions) || other.conditions == conditions)&&const DeepCollectionEquality().equals(other.scholarships, _scholarships)&&(identical(other.scholarshipPercent, scholarshipPercent) || other.scholarshipPercent == scholarshipPercent)&&(identical(other.dueNow, dueNow) || other.dueNow == dueNow)&&(identical(other.monthly, monthly) || other.monthly == monthly)&&const DeepCollectionEquality().equals(other.fees, _fees)&&(identical(other.plan, plan) || other.plan == plan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,kind,id,name,code,filedAt,reason,student,startDate,endDate,days,via,coversAssessment,receivedBeforeTheDay,documentUrl,subject,route,raisedBy,programme,group,filedAs,withdrawalReason,withdrawnOn,audience,leaveType,halfDay,application,offer,version,held,holdNote,heldAt,deadline,conditions,const DeepCollectionEquality().hash(_scholarships),scholarshipPercent,dueNow,monthly,const DeepCollectionEquality().hash(_fees),plan]);
}

@override
String toString() {
    return 'ApprovalItem(kind: $kind, id: $id, name: $name, code: $code, filedAt: $filedAt, reason: $reason, student: $student, startDate: $startDate, endDate: $endDate, days: $days, via: $via, coversAssessment: $coversAssessment, receivedBeforeTheDay: $receivedBeforeTheDay, documentUrl: $documentUrl, subject: $subject, route: $route, raisedBy: $raisedBy, programme: $programme, group: $group, filedAs: $filedAs, withdrawalReason: $withdrawalReason, withdrawnOn: $withdrawnOn, audience: $audience, leaveType: $leaveType, halfDay: $halfDay, application: $application, offer: $offer, version: $version, held: $held, holdNote: $holdNote, heldAt: $heldAt, deadline: $deadline, conditions: $conditions, scholarships: $scholarships, scholarshipPercent: $scholarshipPercent, dueNow: $dueNow, monthly: $monthly, fees: $fees, plan: $plan)';
}


}

/// @nodoc
abstract mixin class _$ApprovalItemCopyWith<$Res> implements $ApprovalItemCopyWith<$Res> {
  factory _$ApprovalItemCopyWith(_ApprovalItem value, $Res Function(_ApprovalItem) _then) = __$ApprovalItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: ApprovalKind.unknown) ApprovalKind kind, String id, String name, String code,@JsonKey(name: 'filed_at') String? filedAt, String reason, int? student,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'end_date') String? endDate, int? days, String? via,@JsonKey(name: 'covers_assessment') bool coversAssessment,@JsonKey(name: 'received_before_the_day') bool? receivedBeforeTheDay,@JsonKey(name: 'document_url') String? documentUrl, String? subject, String? route,@JsonKey(name: 'raised_by') String? raisedBy, String? programme, String? group,@JsonKey(name: 'filed_as') String? filedAs,@JsonKey(name: 'withdrawal_reason') String? withdrawalReason,@JsonKey(name: 'withdrawn_on') String? withdrawnOn, String? audience,@JsonKey(name: 'leave_type') String? leaveType,@JsonKey(name: 'half_day') bool halfDay, int? application, int? offer, int? version, bool held,@JsonKey(name: 'hold_note') String holdNote,@JsonKey(name: 'held_at') String? heldAt, String? deadline, String conditions, List<OfferGrant> scholarships,@JsonKey(name: 'scholarship_percent') String? scholarshipPercent,@JsonKey(name: 'due_now') String? dueNow, String? monthly, List<OfferFeeLine> fees, String? plan
});




}
/// @nodoc
class __$ApprovalItemCopyWithImpl<$Res>
    implements _$ApprovalItemCopyWith<$Res> {
  __$ApprovalItemCopyWithImpl(this._self, this._then);

  final _ApprovalItem _self;
  final $Res Function(_ApprovalItem) _then;

/// Create a copy of ApprovalItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? id = null,Object? name = null,Object? code = null,Object? filedAt = freezed,Object? reason = null,Object? student = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? days = freezed,Object? via = freezed,Object? coversAssessment = null,Object? receivedBeforeTheDay = freezed,Object? documentUrl = freezed,Object? subject = freezed,Object? route = freezed,Object? raisedBy = freezed,Object? programme = freezed,Object? group = freezed,Object? filedAs = freezed,Object? withdrawalReason = freezed,Object? withdrawnOn = freezed,Object? audience = freezed,Object? leaveType = freezed,Object? halfDay = null,Object? application = freezed,Object? offer = freezed,Object? version = freezed,Object? held = null,Object? holdNote = null,Object? heldAt = freezed,Object? deadline = freezed,Object? conditions = null,Object? scholarships = null,Object? scholarshipPercent = freezed,Object? dueNow = freezed,Object? monthly = freezed,Object? fees = null,Object? plan = freezed,}) {
  return _then(_ApprovalItem(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ApprovalKind,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,student: freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,via: freezed == via ? _self.via : via // ignore: cast_nullable_to_non_nullable
as String?,coversAssessment: null == coversAssessment ? _self.coversAssessment : coversAssessment // ignore: cast_nullable_to_non_nullable
as bool,receivedBeforeTheDay: freezed == receivedBeforeTheDay ? _self.receivedBeforeTheDay : receivedBeforeTheDay // ignore: cast_nullable_to_non_nullable
as bool?,documentUrl: freezed == documentUrl ? _self.documentUrl : documentUrl // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,raisedBy: freezed == raisedBy ? _self.raisedBy : raisedBy // ignore: cast_nullable_to_non_nullable
as String?,programme: freezed == programme ? _self.programme : programme // ignore: cast_nullable_to_non_nullable
as String?,group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String?,filedAs: freezed == filedAs ? _self.filedAs : filedAs // ignore: cast_nullable_to_non_nullable
as String?,withdrawalReason: freezed == withdrawalReason ? _self.withdrawalReason : withdrawalReason // ignore: cast_nullable_to_non_nullable
as String?,withdrawnOn: freezed == withdrawnOn ? _self.withdrawnOn : withdrawnOn // ignore: cast_nullable_to_non_nullable
as String?,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,leaveType: freezed == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String?,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,application: freezed == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as int?,offer: freezed == offer ? _self.offer : offer // ignore: cast_nullable_to_non_nullable
as int?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,held: null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as bool,holdNote: null == holdNote ? _self.holdNote : holdNote // ignore: cast_nullable_to_non_nullable
as String,heldAt: freezed == heldAt ? _self.heldAt : heldAt // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as String?,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as String,scholarships: null == scholarships ? _self._scholarships : scholarships // ignore: cast_nullable_to_non_nullable
as List<OfferGrant>,scholarshipPercent: freezed == scholarshipPercent ? _self.scholarshipPercent : scholarshipPercent // ignore: cast_nullable_to_non_nullable
as String?,dueNow: freezed == dueNow ? _self.dueNow : dueNow // ignore: cast_nullable_to_non_nullable
as String?,monthly: freezed == monthly ? _self.monthly : monthly // ignore: cast_nullable_to_non_nullable
as String?,fees: null == fees ? _self._fees : fees // ignore: cast_nullable_to_non_nullable
as List<OfferFeeLine>,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ApprovalsInbox {

 CampusRef get campus; List<String> get kinds; List<ApprovalItem> get items;
/// Create a copy of ApprovalsInbox
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApprovalsInboxCopyWith<ApprovalsInbox> get copyWith => _$ApprovalsInboxCopyWithImpl<ApprovalsInbox>(this as ApprovalsInbox, _$identity);

  /// Serializes this ApprovalsInbox to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApprovalsInbox;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApprovalsInbox&&(identical(other.campus, _this.campus) || other.campus == _this.campus)&&const DeepCollectionEquality().equals(other.kinds, _this.kinds)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApprovalsInbox;
  return Object.hash(runtimeType,_this.campus,const DeepCollectionEquality().hash(_this.kinds),const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ApprovalsInbox;
  return 'ApprovalsInbox(campus: ${_this.campus}, kinds: ${_this.kinds}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ApprovalsInboxCopyWith<$Res>  {
  factory $ApprovalsInboxCopyWith(ApprovalsInbox value, $Res Function(ApprovalsInbox) _then) = _$ApprovalsInboxCopyWithImpl;
@useResult
$Res call({
 CampusRef campus, List<String> kinds, List<ApprovalItem> items
});


$CampusRefCopyWith<$Res> get campus;

}
/// @nodoc
class _$ApprovalsInboxCopyWithImpl<$Res>
    implements $ApprovalsInboxCopyWith<$Res> {
  _$ApprovalsInboxCopyWithImpl(this._self, this._then);

  final ApprovalsInbox _self;
  final $Res Function(ApprovalsInbox) _then;

/// Create a copy of ApprovalsInbox
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? campus = null,Object? kinds = null,Object? items = null,}) {
  return _then(ApprovalsInbox(
campus: null == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as CampusRef,kinds: null == kinds ? _self.kinds : kinds // ignore: cast_nullable_to_non_nullable
as List<String>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ApprovalItem>,
  ));
}
/// Create a copy of ApprovalsInbox
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CampusRefCopyWith<$Res> get campus {
  
  return $CampusRefCopyWith<$Res>(_self.campus, (value) {
    return _then(_self.copyWith(campus: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApprovalsInbox].
extension ApprovalsInboxPatterns on ApprovalsInbox {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApprovalsInbox value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApprovalsInbox() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApprovalsInbox value)  $default,){
final _that = this;
switch (_that) {
case _ApprovalsInbox():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApprovalsInbox value)?  $default,){
final _that = this;
switch (_that) {
case _ApprovalsInbox() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CampusRef campus,  List<String> kinds,  List<ApprovalItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApprovalsInbox() when $default != null:
return $default(_that.campus,_that.kinds,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CampusRef campus,  List<String> kinds,  List<ApprovalItem> items)  $default,) {final _that = this;
switch (_that) {
case _ApprovalsInbox():
return $default(_that.campus,_that.kinds,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CampusRef campus,  List<String> kinds,  List<ApprovalItem> items)?  $default,) {final _that = this;
switch (_that) {
case _ApprovalsInbox() when $default != null:
return $default(_that.campus,_that.kinds,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApprovalsInbox implements ApprovalsInbox {
  const _ApprovalsInbox({required this.campus,  List<String> kinds = const <String>[],  List<ApprovalItem> items = const <ApprovalItem>[]}): _kinds = kinds,_items = items;
  factory _ApprovalsInbox.fromJson(Map<String, dynamic> json) => _$ApprovalsInboxFromJson(json);

@override final  CampusRef campus;
 final  List<String> _kinds;
@override@JsonKey() List<String> get kinds {
  if (_kinds is EqualUnmodifiableListView) return _kinds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_kinds);
}

 final  List<ApprovalItem> _items;
@override@JsonKey() List<ApprovalItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ApprovalsInbox
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApprovalsInboxCopyWith<_ApprovalsInbox> get copyWith => __$ApprovalsInboxCopyWithImpl<_ApprovalsInbox>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApprovalsInboxToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApprovalsInbox&&(identical(other.campus, campus) || other.campus == campus)&&const DeepCollectionEquality().equals(other.kinds, _kinds)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,campus,const DeepCollectionEquality().hash(_kinds),const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ApprovalsInbox(campus: $campus, kinds: $kinds, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ApprovalsInboxCopyWith<$Res> implements $ApprovalsInboxCopyWith<$Res> {
  factory _$ApprovalsInboxCopyWith(_ApprovalsInbox value, $Res Function(_ApprovalsInbox) _then) = __$ApprovalsInboxCopyWithImpl;
@override @useResult
$Res call({
 CampusRef campus, List<String> kinds, List<ApprovalItem> items
});


@override $CampusRefCopyWith<$Res> get campus;

}
/// @nodoc
class __$ApprovalsInboxCopyWithImpl<$Res>
    implements _$ApprovalsInboxCopyWith<$Res> {
  __$ApprovalsInboxCopyWithImpl(this._self, this._then);

  final _ApprovalsInbox _self;
  final $Res Function(_ApprovalsInbox) _then;

/// Create a copy of ApprovalsInbox
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? campus = null,Object? kinds = null,Object? items = null,}) {
  return _then(_ApprovalsInbox(
campus: null == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as CampusRef,kinds: null == kinds ? _self._kinds : kinds // ignore: cast_nullable_to_non_nullable
as List<String>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ApprovalItem>,
  ));
}

/// Create a copy of ApprovalsInbox
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CampusRefCopyWith<$Res> get campus {
  
  return $CampusRefCopyWith<$Res>(_self.campus, (value) {
    return _then(_self.copyWith(campus: value));
  });
}
}


/// @nodoc
mixin _$TutorFacts {

 String? get band; double? get average; double? get attendance; List<String> get blocks;
/// Create a copy of TutorFacts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TutorFactsCopyWith<TutorFacts> get copyWith => _$TutorFactsCopyWithImpl<TutorFacts>(this as TutorFacts, _$identity);

  /// Serializes this TutorFacts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TutorFacts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TutorFacts&&(identical(other.band, _this.band) || other.band == _this.band)&&(identical(other.average, _this.average) || other.average == _this.average)&&(identical(other.attendance, _this.attendance) || other.attendance == _this.attendance)&&const DeepCollectionEquality().equals(other.blocks, _this.blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TutorFacts;
  return Object.hash(runtimeType,_this.band,_this.average,_this.attendance,const DeepCollectionEquality().hash(_this.blocks));
}

@override
String toString() {
  final _this = this as TutorFacts;
  return 'TutorFacts(band: ${_this.band}, average: ${_this.average}, attendance: ${_this.attendance}, blocks: ${_this.blocks})';
}


}

/// @nodoc
abstract mixin class $TutorFactsCopyWith<$Res>  {
  factory $TutorFactsCopyWith(TutorFacts value, $Res Function(TutorFacts) _then) = _$TutorFactsCopyWithImpl;
@useResult
$Res call({
 String? band, double? average, double? attendance, List<String> blocks
});




}
/// @nodoc
class _$TutorFactsCopyWithImpl<$Res>
    implements $TutorFactsCopyWith<$Res> {
  _$TutorFactsCopyWithImpl(this._self, this._then);

  final TutorFacts _self;
  final $Res Function(TutorFacts) _then;

/// Create a copy of TutorFacts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? band = freezed,Object? average = freezed,Object? attendance = freezed,Object? blocks = null,}) {
  return _then(TutorFacts(
band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as String?,average: freezed == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as double?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as double?,blocks: null == blocks ? _self.blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [TutorFacts].
extension TutorFactsPatterns on TutorFacts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TutorFacts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TutorFacts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TutorFacts value)  $default,){
final _that = this;
switch (_that) {
case _TutorFacts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TutorFacts value)?  $default,){
final _that = this;
switch (_that) {
case _TutorFacts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? band,  double? average,  double? attendance,  List<String> blocks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TutorFacts() when $default != null:
return $default(_that.band,_that.average,_that.attendance,_that.blocks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? band,  double? average,  double? attendance,  List<String> blocks)  $default,) {final _that = this;
switch (_that) {
case _TutorFacts():
return $default(_that.band,_that.average,_that.attendance,_that.blocks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? band,  double? average,  double? attendance,  List<String> blocks)?  $default,) {final _that = this;
switch (_that) {
case _TutorFacts() when $default != null:
return $default(_that.band,_that.average,_that.attendance,_that.blocks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TutorFacts implements TutorFacts {
  const _TutorFacts({this.band, this.average, this.attendance,  List<String> blocks = const <String>[]}): _blocks = blocks;
  factory _TutorFacts.fromJson(Map<String, dynamic> json) => _$TutorFactsFromJson(json);

@override final  String? band;
@override final  double? average;
@override final  double? attendance;
 final  List<String> _blocks;
@override@JsonKey() List<String> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}


/// Create a copy of TutorFacts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TutorFactsCopyWith<_TutorFacts> get copyWith => __$TutorFactsCopyWithImpl<_TutorFacts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TutorFactsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TutorFacts&&(identical(other.band, band) || other.band == band)&&(identical(other.average, average) || other.average == average)&&(identical(other.attendance, attendance) || other.attendance == attendance)&&const DeepCollectionEquality().equals(other.blocks, _blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,band,average,attendance,const DeepCollectionEquality().hash(_blocks));
}

@override
String toString() {
    return 'TutorFacts(band: $band, average: $average, attendance: $attendance, blocks: $blocks)';
}


}

/// @nodoc
abstract mixin class _$TutorFactsCopyWith<$Res> implements $TutorFactsCopyWith<$Res> {
  factory _$TutorFactsCopyWith(_TutorFacts value, $Res Function(_TutorFacts) _then) = __$TutorFactsCopyWithImpl;
@override @useResult
$Res call({
 String? band, double? average, double? attendance, List<String> blocks
});




}
/// @nodoc
class __$TutorFactsCopyWithImpl<$Res>
    implements _$TutorFactsCopyWith<$Res> {
  __$TutorFactsCopyWithImpl(this._self, this._then);

  final _TutorFacts _self;
  final $Res Function(_TutorFacts) _then;

/// Create a copy of TutorFacts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? band = freezed,Object? average = freezed,Object? attendance = freezed,Object? blocks = null,}) {
  return _then(_TutorFacts(
band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as String?,average: freezed == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as double?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as double?,blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$FoundStudent {

 int get id;@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'std_id') String get stdId; String? get avatar;@JsonKey(name: 'database_status_display') String get status;/// Portal frozen by their counsellor; only sent to those who may read
/// counselling (`counselling/marks/`).
 bool get frozen;/// A Counselling flag in force, likewise.
 bool get flagged;
/// Create a copy of FoundStudent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoundStudentCopyWith<FoundStudent> get copyWith => _$FoundStudentCopyWithImpl<FoundStudent>(this as FoundStudent, _$identity);

  /// Serializes this FoundStudent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoundStudent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoundStudent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.frozen, _this.frozen) || other.frozen == _this.frozen)&&(identical(other.flagged, _this.flagged) || other.flagged == _this.flagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoundStudent;
  return Object.hash(runtimeType,_this.id,_this.fullName,_this.stdId,_this.avatar,_this.status,_this.frozen,_this.flagged);
}

@override
String toString() {
  final _this = this as FoundStudent;
  return 'FoundStudent(id: ${_this.id}, fullName: ${_this.fullName}, stdId: ${_this.stdId}, avatar: ${_this.avatar}, status: ${_this.status}, frozen: ${_this.frozen}, flagged: ${_this.flagged})';
}


}

/// @nodoc
abstract mixin class $FoundStudentCopyWith<$Res>  {
  factory $FoundStudentCopyWith(FoundStudent value, $Res Function(FoundStudent) _then) = _$FoundStudentCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'std_id') String stdId, String? avatar,@JsonKey(name: 'database_status_display') String status, bool frozen, bool flagged
});




}
/// @nodoc
class _$FoundStudentCopyWithImpl<$Res>
    implements $FoundStudentCopyWith<$Res> {
  _$FoundStudentCopyWithImpl(this._self, this._then);

  final FoundStudent _self;
  final $Res Function(FoundStudent) _then;

/// Create a copy of FoundStudent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? stdId = null,Object? avatar = freezed,Object? status = null,Object? frozen = null,Object? flagged = null,}) {
  return _then(FoundStudent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,frozen: null == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as bool,flagged: null == flagged ? _self.flagged : flagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FoundStudent].
extension FoundStudentPatterns on FoundStudent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoundStudent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoundStudent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoundStudent value)  $default,){
final _that = this;
switch (_that) {
case _FoundStudent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoundStudent value)?  $default,){
final _that = this;
switch (_that) {
case _FoundStudent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'std_id')  String stdId,  String? avatar, @JsonKey(name: 'database_status_display')  String status,  bool frozen,  bool flagged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoundStudent() when $default != null:
return $default(_that.id,_that.fullName,_that.stdId,_that.avatar,_that.status,_that.frozen,_that.flagged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'std_id')  String stdId,  String? avatar, @JsonKey(name: 'database_status_display')  String status,  bool frozen,  bool flagged)  $default,) {final _that = this;
switch (_that) {
case _FoundStudent():
return $default(_that.id,_that.fullName,_that.stdId,_that.avatar,_that.status,_that.frozen,_that.flagged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'std_id')  String stdId,  String? avatar, @JsonKey(name: 'database_status_display')  String status,  bool frozen,  bool flagged)?  $default,) {final _that = this;
switch (_that) {
case _FoundStudent() when $default != null:
return $default(_that.id,_that.fullName,_that.stdId,_that.avatar,_that.status,_that.frozen,_that.flagged);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoundStudent implements FoundStudent {
  const _FoundStudent({required this.id, @JsonKey(name: 'full_name') this.fullName = '', @JsonKey(name: 'std_id') this.stdId = '', this.avatar, @JsonKey(name: 'database_status_display') this.status = '', this.frozen = false, this.flagged = false});
  factory _FoundStudent.fromJson(Map<String, dynamic> json) => _$FoundStudentFromJson(json);

@override final  int id;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'std_id') final  String stdId;
@override final  String? avatar;
@override@JsonKey(name: 'database_status_display') final  String status;
/// Portal frozen by their counsellor; only sent to those who may read
/// counselling (`counselling/marks/`).
@override@JsonKey() final  bool frozen;
/// A Counselling flag in force, likewise.
@override@JsonKey() final  bool flagged;

/// Create a copy of FoundStudent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoundStudentCopyWith<_FoundStudent> get copyWith => __$FoundStudentCopyWithImpl<_FoundStudent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoundStudentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoundStudent&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.status, status) || other.status == status)&&(identical(other.frozen, frozen) || other.frozen == frozen)&&(identical(other.flagged, flagged) || other.flagged == flagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName,stdId,avatar,status,frozen,flagged);
}

@override
String toString() {
    return 'FoundStudent(id: $id, fullName: $fullName, stdId: $stdId, avatar: $avatar, status: $status, frozen: $frozen, flagged: $flagged)';
}


}

/// @nodoc
abstract mixin class _$FoundStudentCopyWith<$Res> implements $FoundStudentCopyWith<$Res> {
  factory _$FoundStudentCopyWith(_FoundStudent value, $Res Function(_FoundStudent) _then) = __$FoundStudentCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'std_id') String stdId, String? avatar,@JsonKey(name: 'database_status_display') String status, bool frozen, bool flagged
});




}
/// @nodoc
class __$FoundStudentCopyWithImpl<$Res>
    implements _$FoundStudentCopyWith<$Res> {
  __$FoundStudentCopyWithImpl(this._self, this._then);

  final _FoundStudent _self;
  final $Res Function(_FoundStudent) _then;

/// Create a copy of FoundStudent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? stdId = null,Object? avatar = freezed,Object? status = null,Object? frozen = null,Object? flagged = null,}) {
  return _then(_FoundStudent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,frozen: null == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as bool,flagged: null == flagged ? _self.flagged : flagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
