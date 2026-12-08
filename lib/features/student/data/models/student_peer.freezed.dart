// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_peer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentPeer {

 List<TutorApprovalRow> get approvals;@JsonKey(name: 'can_apply') List<NamedRef> get canApply;/// Why the student can't tutor now ("On probation", …).
 List<String> get blocks;@JsonKey(name: 'to_join') List<PeerClassRow> get toJoin; List<PeerClassRow> get teaching; List<PeriodOption> get periods; List<RoomOption> get rooms;@JsonKey(name: 'last_day') String? get lastDay;
/// Create a copy of StudentPeer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentPeerCopyWith<StudentPeer> get copyWith => _$StudentPeerCopyWithImpl<StudentPeer>(this as StudentPeer, _$identity);

  /// Serializes this StudentPeer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentPeer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentPeer&&const DeepCollectionEquality().equals(other.approvals, _this.approvals)&&const DeepCollectionEquality().equals(other.canApply, _this.canApply)&&const DeepCollectionEquality().equals(other.blocks, _this.blocks)&&const DeepCollectionEquality().equals(other.toJoin, _this.toJoin)&&const DeepCollectionEquality().equals(other.teaching, _this.teaching)&&const DeepCollectionEquality().equals(other.periods, _this.periods)&&const DeepCollectionEquality().equals(other.rooms, _this.rooms)&&(identical(other.lastDay, _this.lastDay) || other.lastDay == _this.lastDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentPeer;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.approvals),const DeepCollectionEquality().hash(_this.canApply),const DeepCollectionEquality().hash(_this.blocks),const DeepCollectionEquality().hash(_this.toJoin),const DeepCollectionEquality().hash(_this.teaching),const DeepCollectionEquality().hash(_this.periods),const DeepCollectionEquality().hash(_this.rooms),_this.lastDay);
}

@override
String toString() {
  final _this = this as StudentPeer;
  return 'StudentPeer(approvals: ${_this.approvals}, canApply: ${_this.canApply}, blocks: ${_this.blocks}, toJoin: ${_this.toJoin}, teaching: ${_this.teaching}, periods: ${_this.periods}, rooms: ${_this.rooms}, lastDay: ${_this.lastDay})';
}


}

/// @nodoc
abstract mixin class $StudentPeerCopyWith<$Res>  {
  factory $StudentPeerCopyWith(StudentPeer value, $Res Function(StudentPeer) _then) = _$StudentPeerCopyWithImpl;
@useResult
$Res call({
 List<TutorApprovalRow> approvals,@JsonKey(name: 'can_apply') List<NamedRef> canApply, List<String> blocks,@JsonKey(name: 'to_join') List<PeerClassRow> toJoin, List<PeerClassRow> teaching, List<PeriodOption> periods, List<RoomOption> rooms,@JsonKey(name: 'last_day') String? lastDay
});




}
/// @nodoc
class _$StudentPeerCopyWithImpl<$Res>
    implements $StudentPeerCopyWith<$Res> {
  _$StudentPeerCopyWithImpl(this._self, this._then);

  final StudentPeer _self;
  final $Res Function(StudentPeer) _then;

/// Create a copy of StudentPeer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? approvals = null,Object? canApply = null,Object? blocks = null,Object? toJoin = null,Object? teaching = null,Object? periods = null,Object? rooms = null,Object? lastDay = freezed,}) {
  return _then(StudentPeer(
approvals: null == approvals ? _self.approvals : approvals // ignore: cast_nullable_to_non_nullable
as List<TutorApprovalRow>,canApply: null == canApply ? _self.canApply : canApply // ignore: cast_nullable_to_non_nullable
as List<NamedRef>,blocks: null == blocks ? _self.blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<String>,toJoin: null == toJoin ? _self.toJoin : toJoin // ignore: cast_nullable_to_non_nullable
as List<PeerClassRow>,teaching: null == teaching ? _self.teaching : teaching // ignore: cast_nullable_to_non_nullable
as List<PeerClassRow>,periods: null == periods ? _self.periods : periods // ignore: cast_nullable_to_non_nullable
as List<PeriodOption>,rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as List<RoomOption>,lastDay: freezed == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentPeer].
extension StudentPeerPatterns on StudentPeer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentPeer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentPeer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentPeer value)  $default,){
final _that = this;
switch (_that) {
case _StudentPeer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentPeer value)?  $default,){
final _that = this;
switch (_that) {
case _StudentPeer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TutorApprovalRow> approvals, @JsonKey(name: 'can_apply')  List<NamedRef> canApply,  List<String> blocks, @JsonKey(name: 'to_join')  List<PeerClassRow> toJoin,  List<PeerClassRow> teaching,  List<PeriodOption> periods,  List<RoomOption> rooms, @JsonKey(name: 'last_day')  String? lastDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentPeer() when $default != null:
return $default(_that.approvals,_that.canApply,_that.blocks,_that.toJoin,_that.teaching,_that.periods,_that.rooms,_that.lastDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TutorApprovalRow> approvals, @JsonKey(name: 'can_apply')  List<NamedRef> canApply,  List<String> blocks, @JsonKey(name: 'to_join')  List<PeerClassRow> toJoin,  List<PeerClassRow> teaching,  List<PeriodOption> periods,  List<RoomOption> rooms, @JsonKey(name: 'last_day')  String? lastDay)  $default,) {final _that = this;
switch (_that) {
case _StudentPeer():
return $default(_that.approvals,_that.canApply,_that.blocks,_that.toJoin,_that.teaching,_that.periods,_that.rooms,_that.lastDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TutorApprovalRow> approvals, @JsonKey(name: 'can_apply')  List<NamedRef> canApply,  List<String> blocks, @JsonKey(name: 'to_join')  List<PeerClassRow> toJoin,  List<PeerClassRow> teaching,  List<PeriodOption> periods,  List<RoomOption> rooms, @JsonKey(name: 'last_day')  String? lastDay)?  $default,) {final _that = this;
switch (_that) {
case _StudentPeer() when $default != null:
return $default(_that.approvals,_that.canApply,_that.blocks,_that.toJoin,_that.teaching,_that.periods,_that.rooms,_that.lastDay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentPeer implements StudentPeer {
  const _StudentPeer({ List<TutorApprovalRow> approvals = const <TutorApprovalRow>[], @JsonKey(name: 'can_apply')  List<NamedRef> canApply = const <NamedRef>[],  List<String> blocks = const <String>[], @JsonKey(name: 'to_join')  List<PeerClassRow> toJoin = const <PeerClassRow>[],  List<PeerClassRow> teaching = const <PeerClassRow>[],  List<PeriodOption> periods = const <PeriodOption>[],  List<RoomOption> rooms = const <RoomOption>[], @JsonKey(name: 'last_day') this.lastDay}): _approvals = approvals,_canApply = canApply,_blocks = blocks,_toJoin = toJoin,_teaching = teaching,_periods = periods,_rooms = rooms;
  factory _StudentPeer.fromJson(Map<String, dynamic> json) => _$StudentPeerFromJson(json);

 final  List<TutorApprovalRow> _approvals;
@override@JsonKey() List<TutorApprovalRow> get approvals {
  if (_approvals is EqualUnmodifiableListView) return _approvals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_approvals);
}

 final  List<NamedRef> _canApply;
@override@JsonKey(name: 'can_apply') List<NamedRef> get canApply {
  if (_canApply is EqualUnmodifiableListView) return _canApply;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_canApply);
}

/// Why the student can't tutor now ("On probation", …).
 final  List<String> _blocks;
/// Why the student can't tutor now ("On probation", …).
@override@JsonKey() List<String> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}

 final  List<PeerClassRow> _toJoin;
@override@JsonKey(name: 'to_join') List<PeerClassRow> get toJoin {
  if (_toJoin is EqualUnmodifiableListView) return _toJoin;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_toJoin);
}

 final  List<PeerClassRow> _teaching;
@override@JsonKey() List<PeerClassRow> get teaching {
  if (_teaching is EqualUnmodifiableListView) return _teaching;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_teaching);
}

 final  List<PeriodOption> _periods;
@override@JsonKey() List<PeriodOption> get periods {
  if (_periods is EqualUnmodifiableListView) return _periods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_periods);
}

 final  List<RoomOption> _rooms;
@override@JsonKey() List<RoomOption> get rooms {
  if (_rooms is EqualUnmodifiableListView) return _rooms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rooms);
}

@override@JsonKey(name: 'last_day') final  String? lastDay;

/// Create a copy of StudentPeer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentPeerCopyWith<_StudentPeer> get copyWith => __$StudentPeerCopyWithImpl<_StudentPeer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentPeerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentPeer&&const DeepCollectionEquality().equals(other.approvals, _approvals)&&const DeepCollectionEquality().equals(other.canApply, _canApply)&&const DeepCollectionEquality().equals(other.blocks, _blocks)&&const DeepCollectionEquality().equals(other.toJoin, _toJoin)&&const DeepCollectionEquality().equals(other.teaching, _teaching)&&const DeepCollectionEquality().equals(other.periods, _periods)&&const DeepCollectionEquality().equals(other.rooms, _rooms)&&(identical(other.lastDay, lastDay) || other.lastDay == lastDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_approvals),const DeepCollectionEquality().hash(_canApply),const DeepCollectionEquality().hash(_blocks),const DeepCollectionEquality().hash(_toJoin),const DeepCollectionEquality().hash(_teaching),const DeepCollectionEquality().hash(_periods),const DeepCollectionEquality().hash(_rooms),lastDay);
}

@override
String toString() {
    return 'StudentPeer(approvals: $approvals, canApply: $canApply, blocks: $blocks, toJoin: $toJoin, teaching: $teaching, periods: $periods, rooms: $rooms, lastDay: $lastDay)';
}


}

/// @nodoc
abstract mixin class _$StudentPeerCopyWith<$Res> implements $StudentPeerCopyWith<$Res> {
  factory _$StudentPeerCopyWith(_StudentPeer value, $Res Function(_StudentPeer) _then) = __$StudentPeerCopyWithImpl;
@override @useResult
$Res call({
 List<TutorApprovalRow> approvals,@JsonKey(name: 'can_apply') List<NamedRef> canApply, List<String> blocks,@JsonKey(name: 'to_join') List<PeerClassRow> toJoin, List<PeerClassRow> teaching, List<PeriodOption> periods, List<RoomOption> rooms,@JsonKey(name: 'last_day') String? lastDay
});




}
/// @nodoc
class __$StudentPeerCopyWithImpl<$Res>
    implements _$StudentPeerCopyWith<$Res> {
  __$StudentPeerCopyWithImpl(this._self, this._then);

  final _StudentPeer _self;
  final $Res Function(_StudentPeer) _then;

/// Create a copy of StudentPeer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? approvals = null,Object? canApply = null,Object? blocks = null,Object? toJoin = null,Object? teaching = null,Object? periods = null,Object? rooms = null,Object? lastDay = freezed,}) {
  return _then(_StudentPeer(
approvals: null == approvals ? _self._approvals : approvals // ignore: cast_nullable_to_non_nullable
as List<TutorApprovalRow>,canApply: null == canApply ? _self._canApply : canApply // ignore: cast_nullable_to_non_nullable
as List<NamedRef>,blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<String>,toJoin: null == toJoin ? _self._toJoin : toJoin // ignore: cast_nullable_to_non_nullable
as List<PeerClassRow>,teaching: null == teaching ? _self._teaching : teaching // ignore: cast_nullable_to_non_nullable
as List<PeerClassRow>,periods: null == periods ? _self._periods : periods // ignore: cast_nullable_to_non_nullable
as List<PeriodOption>,rooms: null == rooms ? _self._rooms : rooms // ignore: cast_nullable_to_non_nullable
as List<RoomOption>,lastDay: freezed == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TutorApprovalRow {

 int get id; int get course; String get subject;/// `application` or `offer`.
 String get route;@JsonKey(unknownEnumValue: ApprovalStatus.unknown) ApprovalStatus get status;@JsonKey(name: 'status_label') String get statusLabel; String get note;@JsonKey(name: 'decision_note') String get decisionNote;@JsonKey(name: 'end_reason') String get endReason;
/// Create a copy of TutorApprovalRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TutorApprovalRowCopyWith<TutorApprovalRow> get copyWith => _$TutorApprovalRowCopyWithImpl<TutorApprovalRow>(this as TutorApprovalRow, _$identity);

  /// Serializes this TutorApprovalRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TutorApprovalRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TutorApprovalRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.route, _this.route) || other.route == _this.route)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.decisionNote, _this.decisionNote) || other.decisionNote == _this.decisionNote)&&(identical(other.endReason, _this.endReason) || other.endReason == _this.endReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TutorApprovalRow;
  return Object.hash(runtimeType,_this.id,_this.course,_this.subject,_this.route,_this.status,_this.statusLabel,_this.note,_this.decisionNote,_this.endReason);
}

@override
String toString() {
  final _this = this as TutorApprovalRow;
  return 'TutorApprovalRow(id: ${_this.id}, course: ${_this.course}, subject: ${_this.subject}, route: ${_this.route}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, note: ${_this.note}, decisionNote: ${_this.decisionNote}, endReason: ${_this.endReason})';
}


}

/// @nodoc
abstract mixin class $TutorApprovalRowCopyWith<$Res>  {
  factory $TutorApprovalRowCopyWith(TutorApprovalRow value, $Res Function(TutorApprovalRow) _then) = _$TutorApprovalRowCopyWithImpl;
@useResult
$Res call({
 int id, int course, String subject, String route,@JsonKey(unknownEnumValue: ApprovalStatus.unknown) ApprovalStatus status,@JsonKey(name: 'status_label') String statusLabel, String note,@JsonKey(name: 'decision_note') String decisionNote,@JsonKey(name: 'end_reason') String endReason
});




}
/// @nodoc
class _$TutorApprovalRowCopyWithImpl<$Res>
    implements $TutorApprovalRowCopyWith<$Res> {
  _$TutorApprovalRowCopyWithImpl(this._self, this._then);

  final TutorApprovalRow _self;
  final $Res Function(TutorApprovalRow) _then;

/// Create a copy of TutorApprovalRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? course = null,Object? subject = null,Object? route = null,Object? status = null,Object? statusLabel = null,Object? note = null,Object? decisionNote = null,Object? endReason = null,}) {
  return _then(TutorApprovalRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApprovalStatus,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,decisionNote: null == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String,endReason: null == endReason ? _self.endReason : endReason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TutorApprovalRow].
extension TutorApprovalRowPatterns on TutorApprovalRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TutorApprovalRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TutorApprovalRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TutorApprovalRow value)  $default,){
final _that = this;
switch (_that) {
case _TutorApprovalRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TutorApprovalRow value)?  $default,){
final _that = this;
switch (_that) {
case _TutorApprovalRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int course,  String subject,  String route, @JsonKey(unknownEnumValue: ApprovalStatus.unknown)  ApprovalStatus status, @JsonKey(name: 'status_label')  String statusLabel,  String note, @JsonKey(name: 'decision_note')  String decisionNote, @JsonKey(name: 'end_reason')  String endReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TutorApprovalRow() when $default != null:
return $default(_that.id,_that.course,_that.subject,_that.route,_that.status,_that.statusLabel,_that.note,_that.decisionNote,_that.endReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int course,  String subject,  String route, @JsonKey(unknownEnumValue: ApprovalStatus.unknown)  ApprovalStatus status, @JsonKey(name: 'status_label')  String statusLabel,  String note, @JsonKey(name: 'decision_note')  String decisionNote, @JsonKey(name: 'end_reason')  String endReason)  $default,) {final _that = this;
switch (_that) {
case _TutorApprovalRow():
return $default(_that.id,_that.course,_that.subject,_that.route,_that.status,_that.statusLabel,_that.note,_that.decisionNote,_that.endReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int course,  String subject,  String route, @JsonKey(unknownEnumValue: ApprovalStatus.unknown)  ApprovalStatus status, @JsonKey(name: 'status_label')  String statusLabel,  String note, @JsonKey(name: 'decision_note')  String decisionNote, @JsonKey(name: 'end_reason')  String endReason)?  $default,) {final _that = this;
switch (_that) {
case _TutorApprovalRow() when $default != null:
return $default(_that.id,_that.course,_that.subject,_that.route,_that.status,_that.statusLabel,_that.note,_that.decisionNote,_that.endReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TutorApprovalRow implements TutorApprovalRow {
  const _TutorApprovalRow({required this.id, this.course = 0, this.subject = '', this.route = '', @JsonKey(unknownEnumValue: ApprovalStatus.unknown) this.status = ApprovalStatus.applied, @JsonKey(name: 'status_label') this.statusLabel = '', this.note = '', @JsonKey(name: 'decision_note') this.decisionNote = '', @JsonKey(name: 'end_reason') this.endReason = ''});
  factory _TutorApprovalRow.fromJson(Map<String, dynamic> json) => _$TutorApprovalRowFromJson(json);

@override final  int id;
@override@JsonKey() final  int course;
@override@JsonKey() final  String subject;
/// `application` or `offer`.
@override@JsonKey() final  String route;
@override@JsonKey(unknownEnumValue: ApprovalStatus.unknown) final  ApprovalStatus status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey() final  String note;
@override@JsonKey(name: 'decision_note') final  String decisionNote;
@override@JsonKey(name: 'end_reason') final  String endReason;

/// Create a copy of TutorApprovalRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TutorApprovalRowCopyWith<_TutorApprovalRow> get copyWith => __$TutorApprovalRowCopyWithImpl<_TutorApprovalRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TutorApprovalRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TutorApprovalRow&&(identical(other.id, id) || other.id == id)&&(identical(other.course, course) || other.course == course)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.route, route) || other.route == route)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.note, note) || other.note == note)&&(identical(other.decisionNote, decisionNote) || other.decisionNote == decisionNote)&&(identical(other.endReason, endReason) || other.endReason == endReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,course,subject,route,status,statusLabel,note,decisionNote,endReason);
}

@override
String toString() {
    return 'TutorApprovalRow(id: $id, course: $course, subject: $subject, route: $route, status: $status, statusLabel: $statusLabel, note: $note, decisionNote: $decisionNote, endReason: $endReason)';
}


}

/// @nodoc
abstract mixin class _$TutorApprovalRowCopyWith<$Res> implements $TutorApprovalRowCopyWith<$Res> {
  factory _$TutorApprovalRowCopyWith(_TutorApprovalRow value, $Res Function(_TutorApprovalRow) _then) = __$TutorApprovalRowCopyWithImpl;
@override @useResult
$Res call({
 int id, int course, String subject, String route,@JsonKey(unknownEnumValue: ApprovalStatus.unknown) ApprovalStatus status,@JsonKey(name: 'status_label') String statusLabel, String note,@JsonKey(name: 'decision_note') String decisionNote,@JsonKey(name: 'end_reason') String endReason
});




}
/// @nodoc
class __$TutorApprovalRowCopyWithImpl<$Res>
    implements _$TutorApprovalRowCopyWith<$Res> {
  __$TutorApprovalRowCopyWithImpl(this._self, this._then);

  final _TutorApprovalRow _self;
  final $Res Function(_TutorApprovalRow) _then;

/// Create a copy of TutorApprovalRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? course = null,Object? subject = null,Object? route = null,Object? status = null,Object? statusLabel = null,Object? note = null,Object? decisionNote = null,Object? endReason = null,}) {
  return _then(_TutorApprovalRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApprovalStatus,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,decisionNote: null == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String,endReason: null == endReason ? _self.endReason : endReason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PeerClassRow {

 int get id; String get title; String get subject; String get tutor; int get approval; String get room;@JsonKey(name: 'room_id') int? get roomId;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt;/// 0 = Monday.
 int get weekday;@JsonKey(name: 'starts_on') String? get startsOn; String? get until; bool get series; int get capacity; int get joined; bool get cancelled;@JsonKey(name: 'cancel_reason') String get cancelReason; PeerSessionRow? get next; List<PeerSessionRow> get upcoming;/// The tutor's own class only: sessions cancelled from today on.
@JsonKey(name: 'cancelled_sessions') List<PeerSessionRow> get cancelledSessions; List<RosterRow>? get roster;@JsonKey(name: 'is_joined') bool get isJoined;
/// Create a copy of PeerClassRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerClassRowCopyWith<PeerClassRow> get copyWith => _$PeerClassRowCopyWithImpl<PeerClassRow>(this as PeerClassRow, _$identity);

  /// Serializes this PeerClassRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PeerClassRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerClassRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.tutor, _this.tutor) || other.tutor == _this.tutor)&&(identical(other.approval, _this.approval) || other.approval == _this.approval)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.roomId, _this.roomId) || other.roomId == _this.roomId)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.weekday, _this.weekday) || other.weekday == _this.weekday)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.until, _this.until) || other.until == _this.until)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.joined, _this.joined) || other.joined == _this.joined)&&(identical(other.cancelled, _this.cancelled) || other.cancelled == _this.cancelled)&&(identical(other.cancelReason, _this.cancelReason) || other.cancelReason == _this.cancelReason)&&(identical(other.next, _this.next) || other.next == _this.next)&&const DeepCollectionEquality().equals(other.upcoming, _this.upcoming)&&const DeepCollectionEquality().equals(other.cancelledSessions, _this.cancelledSessions)&&const DeepCollectionEquality().equals(other.roster, _this.roster)&&(identical(other.isJoined, _this.isJoined) || other.isJoined == _this.isJoined));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PeerClassRow;
  return Object.hashAll([runtimeType,_this.id,_this.title,_this.subject,_this.tutor,_this.approval,_this.room,_this.roomId,_this.startsAt,_this.endsAt,_this.weekday,_this.startsOn,_this.until,_this.series,_this.capacity,_this.joined,_this.cancelled,_this.cancelReason,_this.next,const DeepCollectionEquality().hash(_this.upcoming),const DeepCollectionEquality().hash(_this.cancelledSessions),const DeepCollectionEquality().hash(_this.roster),_this.isJoined]);
}

@override
String toString() {
  final _this = this as PeerClassRow;
  return 'PeerClassRow(id: ${_this.id}, title: ${_this.title}, subject: ${_this.subject}, tutor: ${_this.tutor}, approval: ${_this.approval}, room: ${_this.room}, roomId: ${_this.roomId}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, weekday: ${_this.weekday}, startsOn: ${_this.startsOn}, until: ${_this.until}, series: ${_this.series}, capacity: ${_this.capacity}, joined: ${_this.joined}, cancelled: ${_this.cancelled}, cancelReason: ${_this.cancelReason}, next: ${_this.next}, upcoming: ${_this.upcoming}, cancelledSessions: ${_this.cancelledSessions}, roster: ${_this.roster}, isJoined: ${_this.isJoined})';
}


}

/// @nodoc
abstract mixin class $PeerClassRowCopyWith<$Res>  {
  factory $PeerClassRowCopyWith(PeerClassRow value, $Res Function(PeerClassRow) _then) = _$PeerClassRowCopyWithImpl;
@useResult
$Res call({
 int id, String title, String subject, String tutor, int approval, String room,@JsonKey(name: 'room_id') int? roomId,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, int weekday,@JsonKey(name: 'starts_on') String? startsOn, String? until, bool series, int capacity, int joined, bool cancelled,@JsonKey(name: 'cancel_reason') String cancelReason, PeerSessionRow? next, List<PeerSessionRow> upcoming,@JsonKey(name: 'cancelled_sessions') List<PeerSessionRow> cancelledSessions, List<RosterRow>? roster,@JsonKey(name: 'is_joined') bool isJoined
});


$PeerSessionRowCopyWith<$Res>? get next;

}
/// @nodoc
class _$PeerClassRowCopyWithImpl<$Res>
    implements $PeerClassRowCopyWith<$Res> {
  _$PeerClassRowCopyWithImpl(this._self, this._then);

  final PeerClassRow _self;
  final $Res Function(PeerClassRow) _then;

/// Create a copy of PeerClassRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subject = null,Object? tutor = null,Object? approval = null,Object? room = null,Object? roomId = freezed,Object? startsAt = null,Object? endsAt = null,Object? weekday = null,Object? startsOn = freezed,Object? until = freezed,Object? series = null,Object? capacity = null,Object? joined = null,Object? cancelled = null,Object? cancelReason = null,Object? next = freezed,Object? upcoming = null,Object? cancelledSessions = null,Object? roster = freezed,Object? isJoined = null,}) {
  return _then(PeerClassRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,tutor: null == tutor ? _self.tutor : tutor // ignore: cast_nullable_to_non_nullable
as String,approval: null == approval ? _self.approval : approval // ignore: cast_nullable_to_non_nullable
as int,room: null == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String,roomId: freezed == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as int?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as String?,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as bool,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,joined: null == joined ? _self.joined : joined // ignore: cast_nullable_to_non_nullable
as int,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,cancelReason: null == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as PeerSessionRow?,upcoming: null == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<PeerSessionRow>,cancelledSessions: null == cancelledSessions ? _self.cancelledSessions : cancelledSessions // ignore: cast_nullable_to_non_nullable
as List<PeerSessionRow>,roster: freezed == roster ? _self.roster : roster // ignore: cast_nullable_to_non_nullable
as List<RosterRow>?,isJoined: null == isJoined ? _self.isJoined : isJoined // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PeerClassRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerSessionRowCopyWith<$Res>? get next {
    if (_self.next == null) {
    return null;
  }

  return $PeerSessionRowCopyWith<$Res>(_self.next!, (value) {
    return _then(_self.copyWith(next: value));
  });
}
}


/// Adds pattern-matching-related methods to [PeerClassRow].
extension PeerClassRowPatterns on PeerClassRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeerClassRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeerClassRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeerClassRow value)  $default,){
final _that = this;
switch (_that) {
case _PeerClassRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeerClassRow value)?  $default,){
final _that = this;
switch (_that) {
case _PeerClassRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String subject,  String tutor,  int approval,  String room, @JsonKey(name: 'room_id')  int? roomId, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  int weekday, @JsonKey(name: 'starts_on')  String? startsOn,  String? until,  bool series,  int capacity,  int joined,  bool cancelled, @JsonKey(name: 'cancel_reason')  String cancelReason,  PeerSessionRow? next,  List<PeerSessionRow> upcoming, @JsonKey(name: 'cancelled_sessions')  List<PeerSessionRow> cancelledSessions,  List<RosterRow>? roster, @JsonKey(name: 'is_joined')  bool isJoined)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeerClassRow() when $default != null:
return $default(_that.id,_that.title,_that.subject,_that.tutor,_that.approval,_that.room,_that.roomId,_that.startsAt,_that.endsAt,_that.weekday,_that.startsOn,_that.until,_that.series,_that.capacity,_that.joined,_that.cancelled,_that.cancelReason,_that.next,_that.upcoming,_that.cancelledSessions,_that.roster,_that.isJoined);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String subject,  String tutor,  int approval,  String room, @JsonKey(name: 'room_id')  int? roomId, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  int weekday, @JsonKey(name: 'starts_on')  String? startsOn,  String? until,  bool series,  int capacity,  int joined,  bool cancelled, @JsonKey(name: 'cancel_reason')  String cancelReason,  PeerSessionRow? next,  List<PeerSessionRow> upcoming, @JsonKey(name: 'cancelled_sessions')  List<PeerSessionRow> cancelledSessions,  List<RosterRow>? roster, @JsonKey(name: 'is_joined')  bool isJoined)  $default,) {final _that = this;
switch (_that) {
case _PeerClassRow():
return $default(_that.id,_that.title,_that.subject,_that.tutor,_that.approval,_that.room,_that.roomId,_that.startsAt,_that.endsAt,_that.weekday,_that.startsOn,_that.until,_that.series,_that.capacity,_that.joined,_that.cancelled,_that.cancelReason,_that.next,_that.upcoming,_that.cancelledSessions,_that.roster,_that.isJoined);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String subject,  String tutor,  int approval,  String room, @JsonKey(name: 'room_id')  int? roomId, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  int weekday, @JsonKey(name: 'starts_on')  String? startsOn,  String? until,  bool series,  int capacity,  int joined,  bool cancelled, @JsonKey(name: 'cancel_reason')  String cancelReason,  PeerSessionRow? next,  List<PeerSessionRow> upcoming, @JsonKey(name: 'cancelled_sessions')  List<PeerSessionRow> cancelledSessions,  List<RosterRow>? roster, @JsonKey(name: 'is_joined')  bool isJoined)?  $default,) {final _that = this;
switch (_that) {
case _PeerClassRow() when $default != null:
return $default(_that.id,_that.title,_that.subject,_that.tutor,_that.approval,_that.room,_that.roomId,_that.startsAt,_that.endsAt,_that.weekday,_that.startsOn,_that.until,_that.series,_that.capacity,_that.joined,_that.cancelled,_that.cancelReason,_that.next,_that.upcoming,_that.cancelledSessions,_that.roster,_that.isJoined);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeerClassRow implements PeerClassRow {
  const _PeerClassRow({required this.id, this.title = '', this.subject = '', this.tutor = '', this.approval = 0, this.room = '', @JsonKey(name: 'room_id') this.roomId, @JsonKey(name: 'starts_at') this.startsAt = '', @JsonKey(name: 'ends_at') this.endsAt = '', this.weekday = 0, @JsonKey(name: 'starts_on') this.startsOn, this.until, this.series = false, this.capacity = 0, this.joined = 0, this.cancelled = false, @JsonKey(name: 'cancel_reason') this.cancelReason = '', this.next,  List<PeerSessionRow> upcoming = const <PeerSessionRow>[], @JsonKey(name: 'cancelled_sessions')  List<PeerSessionRow> cancelledSessions = const <PeerSessionRow>[],  List<RosterRow>? roster, @JsonKey(name: 'is_joined') this.isJoined = false}): _upcoming = upcoming,_cancelledSessions = cancelledSessions,_roster = roster;
  factory _PeerClassRow.fromJson(Map<String, dynamic> json) => _$PeerClassRowFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String tutor;
@override@JsonKey() final  int approval;
@override@JsonKey() final  String room;
@override@JsonKey(name: 'room_id') final  int? roomId;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
/// 0 = Monday.
@override@JsonKey() final  int weekday;
@override@JsonKey(name: 'starts_on') final  String? startsOn;
@override final  String? until;
@override@JsonKey() final  bool series;
@override@JsonKey() final  int capacity;
@override@JsonKey() final  int joined;
@override@JsonKey() final  bool cancelled;
@override@JsonKey(name: 'cancel_reason') final  String cancelReason;
@override final  PeerSessionRow? next;
 final  List<PeerSessionRow> _upcoming;
@override@JsonKey() List<PeerSessionRow> get upcoming {
  if (_upcoming is EqualUnmodifiableListView) return _upcoming;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upcoming);
}

/// The tutor's own class only: sessions cancelled from today on.
 final  List<PeerSessionRow> _cancelledSessions;
/// The tutor's own class only: sessions cancelled from today on.
@override@JsonKey(name: 'cancelled_sessions') List<PeerSessionRow> get cancelledSessions {
  if (_cancelledSessions is EqualUnmodifiableListView) return _cancelledSessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cancelledSessions);
}

 final  List<RosterRow>? _roster;
@override List<RosterRow>? get roster {
  final value = _roster;
  if (value == null) return null;
  if (_roster is EqualUnmodifiableListView) return _roster;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'is_joined') final  bool isJoined;

/// Create a copy of PeerClassRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeerClassRowCopyWith<_PeerClassRow> get copyWith => __$PeerClassRowCopyWithImpl<_PeerClassRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeerClassRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeerClassRow&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.tutor, tutor) || other.tutor == tutor)&&(identical(other.approval, approval) || other.approval == approval)&&(identical(other.room, room) || other.room == room)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.until, until) || other.until == until)&&(identical(other.series, series) || other.series == series)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.joined, joined) || other.joined == joined)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason)&&(identical(other.next, next) || other.next == next)&&const DeepCollectionEquality().equals(other.upcoming, _upcoming)&&const DeepCollectionEquality().equals(other.cancelledSessions, _cancelledSessions)&&const DeepCollectionEquality().equals(other.roster, _roster)&&(identical(other.isJoined, isJoined) || other.isJoined == isJoined));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,title,subject,tutor,approval,room,roomId,startsAt,endsAt,weekday,startsOn,until,series,capacity,joined,cancelled,cancelReason,next,const DeepCollectionEquality().hash(_upcoming),const DeepCollectionEquality().hash(_cancelledSessions),const DeepCollectionEquality().hash(_roster),isJoined]);
}

@override
String toString() {
    return 'PeerClassRow(id: $id, title: $title, subject: $subject, tutor: $tutor, approval: $approval, room: $room, roomId: $roomId, startsAt: $startsAt, endsAt: $endsAt, weekday: $weekday, startsOn: $startsOn, until: $until, series: $series, capacity: $capacity, joined: $joined, cancelled: $cancelled, cancelReason: $cancelReason, next: $next, upcoming: $upcoming, cancelledSessions: $cancelledSessions, roster: $roster, isJoined: $isJoined)';
}


}

/// @nodoc
abstract mixin class _$PeerClassRowCopyWith<$Res> implements $PeerClassRowCopyWith<$Res> {
  factory _$PeerClassRowCopyWith(_PeerClassRow value, $Res Function(_PeerClassRow) _then) = __$PeerClassRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String subject, String tutor, int approval, String room,@JsonKey(name: 'room_id') int? roomId,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, int weekday,@JsonKey(name: 'starts_on') String? startsOn, String? until, bool series, int capacity, int joined, bool cancelled,@JsonKey(name: 'cancel_reason') String cancelReason, PeerSessionRow? next, List<PeerSessionRow> upcoming,@JsonKey(name: 'cancelled_sessions') List<PeerSessionRow> cancelledSessions, List<RosterRow>? roster,@JsonKey(name: 'is_joined') bool isJoined
});


@override $PeerSessionRowCopyWith<$Res>? get next;

}
/// @nodoc
class __$PeerClassRowCopyWithImpl<$Res>
    implements _$PeerClassRowCopyWith<$Res> {
  __$PeerClassRowCopyWithImpl(this._self, this._then);

  final _PeerClassRow _self;
  final $Res Function(_PeerClassRow) _then;

/// Create a copy of PeerClassRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subject = null,Object? tutor = null,Object? approval = null,Object? room = null,Object? roomId = freezed,Object? startsAt = null,Object? endsAt = null,Object? weekday = null,Object? startsOn = freezed,Object? until = freezed,Object? series = null,Object? capacity = null,Object? joined = null,Object? cancelled = null,Object? cancelReason = null,Object? next = freezed,Object? upcoming = null,Object? cancelledSessions = null,Object? roster = freezed,Object? isJoined = null,}) {
  return _then(_PeerClassRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,tutor: null == tutor ? _self.tutor : tutor // ignore: cast_nullable_to_non_nullable
as String,approval: null == approval ? _self.approval : approval // ignore: cast_nullable_to_non_nullable
as int,room: null == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String,roomId: freezed == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as int?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as String?,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as bool,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,joined: null == joined ? _self.joined : joined // ignore: cast_nullable_to_non_nullable
as int,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,cancelReason: null == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as PeerSessionRow?,upcoming: null == upcoming ? _self._upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<PeerSessionRow>,cancelledSessions: null == cancelledSessions ? _self._cancelledSessions : cancelledSessions // ignore: cast_nullable_to_non_nullable
as List<PeerSessionRow>,roster: freezed == roster ? _self._roster : roster // ignore: cast_nullable_to_non_nullable
as List<RosterRow>?,isJoined: null == isJoined ? _self.isJoined : isJoined // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PeerClassRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerSessionRowCopyWith<$Res>? get next {
    if (_self.next == null) {
    return null;
  }

  return $PeerSessionRowCopyWith<$Res>(_self.next!, (value) {
    return _then(_self.copyWith(next: value));
  });
}
}


/// @nodoc
mixin _$PeerSessionRow {

 int get id; String get date;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt; String? get room; bool get cancelled;@JsonKey(name: 'cancel_note') String get cancelNote;
/// Create a copy of PeerSessionRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerSessionRowCopyWith<PeerSessionRow> get copyWith => _$PeerSessionRowCopyWithImpl<PeerSessionRow>(this as PeerSessionRow, _$identity);

  /// Serializes this PeerSessionRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PeerSessionRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerSessionRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.cancelled, _this.cancelled) || other.cancelled == _this.cancelled)&&(identical(other.cancelNote, _this.cancelNote) || other.cancelNote == _this.cancelNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PeerSessionRow;
  return Object.hash(runtimeType,_this.id,_this.date,_this.startsAt,_this.endsAt,_this.room,_this.cancelled,_this.cancelNote);
}

@override
String toString() {
  final _this = this as PeerSessionRow;
  return 'PeerSessionRow(id: ${_this.id}, date: ${_this.date}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, room: ${_this.room}, cancelled: ${_this.cancelled}, cancelNote: ${_this.cancelNote})';
}


}

/// @nodoc
abstract mixin class $PeerSessionRowCopyWith<$Res>  {
  factory $PeerSessionRowCopyWith(PeerSessionRow value, $Res Function(PeerSessionRow) _then) = _$PeerSessionRowCopyWithImpl;
@useResult
$Res call({
 int id, String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, String? room, bool cancelled,@JsonKey(name: 'cancel_note') String cancelNote
});




}
/// @nodoc
class _$PeerSessionRowCopyWithImpl<$Res>
    implements $PeerSessionRowCopyWith<$Res> {
  _$PeerSessionRowCopyWithImpl(this._self, this._then);

  final PeerSessionRow _self;
  final $Res Function(PeerSessionRow) _then;

/// Create a copy of PeerSessionRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? room = freezed,Object? cancelled = null,Object? cancelNote = null,}) {
  return _then(PeerSessionRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,cancelNote: null == cancelNote ? _self.cancelNote : cancelNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PeerSessionRow].
extension PeerSessionRowPatterns on PeerSessionRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeerSessionRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeerSessionRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeerSessionRow value)  $default,){
final _that = this;
switch (_that) {
case _PeerSessionRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeerSessionRow value)?  $default,){
final _that = this;
switch (_that) {
case _PeerSessionRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String? room,  bool cancelled, @JsonKey(name: 'cancel_note')  String cancelNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeerSessionRow() when $default != null:
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.room,_that.cancelled,_that.cancelNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String? room,  bool cancelled, @JsonKey(name: 'cancel_note')  String cancelNote)  $default,) {final _that = this;
switch (_that) {
case _PeerSessionRow():
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.room,_that.cancelled,_that.cancelNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String? room,  bool cancelled, @JsonKey(name: 'cancel_note')  String cancelNote)?  $default,) {final _that = this;
switch (_that) {
case _PeerSessionRow() when $default != null:
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.room,_that.cancelled,_that.cancelNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeerSessionRow implements PeerSessionRow {
  const _PeerSessionRow({required this.id, required this.date, @JsonKey(name: 'starts_at') this.startsAt = '', @JsonKey(name: 'ends_at') this.endsAt = '', this.room, this.cancelled = false, @JsonKey(name: 'cancel_note') this.cancelNote = ''});
  factory _PeerSessionRow.fromJson(Map<String, dynamic> json) => _$PeerSessionRowFromJson(json);

@override final  int id;
@override final  String date;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
@override final  String? room;
@override@JsonKey() final  bool cancelled;
@override@JsonKey(name: 'cancel_note') final  String cancelNote;

/// Create a copy of PeerSessionRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeerSessionRowCopyWith<_PeerSessionRow> get copyWith => __$PeerSessionRowCopyWithImpl<_PeerSessionRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeerSessionRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeerSessionRow&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.room, room) || other.room == room)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.cancelNote, cancelNote) || other.cancelNote == cancelNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,startsAt,endsAt,room,cancelled,cancelNote);
}

@override
String toString() {
    return 'PeerSessionRow(id: $id, date: $date, startsAt: $startsAt, endsAt: $endsAt, room: $room, cancelled: $cancelled, cancelNote: $cancelNote)';
}


}

/// @nodoc
abstract mixin class _$PeerSessionRowCopyWith<$Res> implements $PeerSessionRowCopyWith<$Res> {
  factory _$PeerSessionRowCopyWith(_PeerSessionRow value, $Res Function(_PeerSessionRow) _then) = __$PeerSessionRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, String? room, bool cancelled,@JsonKey(name: 'cancel_note') String cancelNote
});




}
/// @nodoc
class __$PeerSessionRowCopyWithImpl<$Res>
    implements _$PeerSessionRowCopyWith<$Res> {
  __$PeerSessionRowCopyWithImpl(this._self, this._then);

  final _PeerSessionRow _self;
  final $Res Function(_PeerSessionRow) _then;

/// Create a copy of PeerSessionRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? room = freezed,Object? cancelled = null,Object? cancelNote = null,}) {
  return _then(_PeerSessionRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,cancelNote: null == cancelNote ? _self.cancelNote : cancelNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RosterRow {

 int get student; String get name;@JsonKey(name: 'joined_on') String? get joinedOn;
/// Create a copy of RosterRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterRowCopyWith<RosterRow> get copyWith => _$RosterRowCopyWithImpl<RosterRow>(this as RosterRow, _$identity);

  /// Serializes this RosterRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RosterRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterRow&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.joinedOn, _this.joinedOn) || other.joinedOn == _this.joinedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RosterRow;
  return Object.hash(runtimeType,_this.student,_this.name,_this.joinedOn);
}

@override
String toString() {
  final _this = this as RosterRow;
  return 'RosterRow(student: ${_this.student}, name: ${_this.name}, joinedOn: ${_this.joinedOn})';
}


}

/// @nodoc
abstract mixin class $RosterRowCopyWith<$Res>  {
  factory $RosterRowCopyWith(RosterRow value, $Res Function(RosterRow) _then) = _$RosterRowCopyWithImpl;
@useResult
$Res call({
 int student, String name,@JsonKey(name: 'joined_on') String? joinedOn
});




}
/// @nodoc
class _$RosterRowCopyWithImpl<$Res>
    implements $RosterRowCopyWith<$Res> {
  _$RosterRowCopyWithImpl(this._self, this._then);

  final RosterRow _self;
  final $Res Function(RosterRow) _then;

/// Create a copy of RosterRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? name = null,Object? joinedOn = freezed,}) {
  return _then(RosterRow(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,joinedOn: freezed == joinedOn ? _self.joinedOn : joinedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RosterRow].
extension RosterRowPatterns on RosterRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterRow value)  $default,){
final _that = this;
switch (_that) {
case _RosterRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterRow value)?  $default,){
final _that = this;
switch (_that) {
case _RosterRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int student,  String name, @JsonKey(name: 'joined_on')  String? joinedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RosterRow() when $default != null:
return $default(_that.student,_that.name,_that.joinedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int student,  String name, @JsonKey(name: 'joined_on')  String? joinedOn)  $default,) {final _that = this;
switch (_that) {
case _RosterRow():
return $default(_that.student,_that.name,_that.joinedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int student,  String name, @JsonKey(name: 'joined_on')  String? joinedOn)?  $default,) {final _that = this;
switch (_that) {
case _RosterRow() when $default != null:
return $default(_that.student,_that.name,_that.joinedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RosterRow implements RosterRow {
  const _RosterRow({required this.student, this.name = '', @JsonKey(name: 'joined_on') this.joinedOn});
  factory _RosterRow.fromJson(Map<String, dynamic> json) => _$RosterRowFromJson(json);

@override final  int student;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'joined_on') final  String? joinedOn;

/// Create a copy of RosterRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterRowCopyWith<_RosterRow> get copyWith => __$RosterRowCopyWithImpl<_RosterRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RosterRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterRow&&(identical(other.student, student) || other.student == student)&&(identical(other.name, name) || other.name == name)&&(identical(other.joinedOn, joinedOn) || other.joinedOn == joinedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,name,joinedOn);
}

@override
String toString() {
    return 'RosterRow(student: $student, name: $name, joinedOn: $joinedOn)';
}


}

/// @nodoc
abstract mixin class _$RosterRowCopyWith<$Res> implements $RosterRowCopyWith<$Res> {
  factory _$RosterRowCopyWith(_RosterRow value, $Res Function(_RosterRow) _then) = __$RosterRowCopyWithImpl;
@override @useResult
$Res call({
 int student, String name,@JsonKey(name: 'joined_on') String? joinedOn
});




}
/// @nodoc
class __$RosterRowCopyWithImpl<$Res>
    implements _$RosterRowCopyWith<$Res> {
  __$RosterRowCopyWithImpl(this._self, this._then);

  final _RosterRow _self;
  final $Res Function(_RosterRow) _then;

/// Create a copy of RosterRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? name = null,Object? joinedOn = freezed,}) {
  return _then(_RosterRow(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,joinedOn: freezed == joinedOn ? _self.joinedOn : joinedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PeriodOption {

 int get id; String get name;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt;
/// Create a copy of PeriodOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeriodOptionCopyWith<PeriodOption> get copyWith => _$PeriodOptionCopyWithImpl<PeriodOption>(this as PeriodOption, _$identity);

  /// Serializes this PeriodOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PeriodOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeriodOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PeriodOption;
  return Object.hash(runtimeType,_this.id,_this.name,_this.startsAt,_this.endsAt);
}

@override
String toString() {
  final _this = this as PeriodOption;
  return 'PeriodOption(id: ${_this.id}, name: ${_this.name}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt})';
}


}

/// @nodoc
abstract mixin class $PeriodOptionCopyWith<$Res>  {
  factory $PeriodOptionCopyWith(PeriodOption value, $Res Function(PeriodOption) _then) = _$PeriodOptionCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt
});




}
/// @nodoc
class _$PeriodOptionCopyWithImpl<$Res>
    implements $PeriodOptionCopyWith<$Res> {
  _$PeriodOptionCopyWithImpl(this._self, this._then);

  final PeriodOption _self;
  final $Res Function(PeriodOption) _then;

/// Create a copy of PeriodOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? startsAt = null,Object? endsAt = null,}) {
  return _then(PeriodOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PeriodOption].
extension PeriodOptionPatterns on PeriodOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeriodOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeriodOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeriodOption value)  $default,){
final _that = this;
switch (_that) {
case _PeriodOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeriodOption value)?  $default,){
final _that = this;
switch (_that) {
case _PeriodOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeriodOption() when $default != null:
return $default(_that.id,_that.name,_that.startsAt,_that.endsAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt)  $default,) {final _that = this;
switch (_that) {
case _PeriodOption():
return $default(_that.id,_that.name,_that.startsAt,_that.endsAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt)?  $default,) {final _that = this;
switch (_that) {
case _PeriodOption() when $default != null:
return $default(_that.id,_that.name,_that.startsAt,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeriodOption implements PeriodOption {
  const _PeriodOption({required this.id, this.name = '', @JsonKey(name: 'starts_at') this.startsAt = '', @JsonKey(name: 'ends_at') this.endsAt = ''});
  factory _PeriodOption.fromJson(Map<String, dynamic> json) => _$PeriodOptionFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;

/// Create a copy of PeriodOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeriodOptionCopyWith<_PeriodOption> get copyWith => __$PeriodOptionCopyWithImpl<_PeriodOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeriodOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeriodOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,startsAt,endsAt);
}

@override
String toString() {
    return 'PeriodOption(id: $id, name: $name, startsAt: $startsAt, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class _$PeriodOptionCopyWith<$Res> implements $PeriodOptionCopyWith<$Res> {
  factory _$PeriodOptionCopyWith(_PeriodOption value, $Res Function(_PeriodOption) _then) = __$PeriodOptionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt
});




}
/// @nodoc
class __$PeriodOptionCopyWithImpl<$Res>
    implements _$PeriodOptionCopyWith<$Res> {
  __$PeriodOptionCopyWithImpl(this._self, this._then);

  final _PeriodOption _self;
  final $Res Function(_PeriodOption) _then;

/// Create a copy of PeriodOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? startsAt = null,Object? endsAt = null,}) {
  return _then(_PeriodOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RoomOption {

 int get id; String get name; int? get capacity;
/// Create a copy of RoomOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoomOptionCopyWith<RoomOption> get copyWith => _$RoomOptionCopyWithImpl<RoomOption>(this as RoomOption, _$identity);

  /// Serializes this RoomOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoomOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoomOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoomOption;
  return Object.hash(runtimeType,_this.id,_this.name,_this.capacity);
}

@override
String toString() {
  final _this = this as RoomOption;
  return 'RoomOption(id: ${_this.id}, name: ${_this.name}, capacity: ${_this.capacity})';
}


}

/// @nodoc
abstract mixin class $RoomOptionCopyWith<$Res>  {
  factory $RoomOptionCopyWith(RoomOption value, $Res Function(RoomOption) _then) = _$RoomOptionCopyWithImpl;
@useResult
$Res call({
 int id, String name, int? capacity
});




}
/// @nodoc
class _$RoomOptionCopyWithImpl<$Res>
    implements $RoomOptionCopyWith<$Res> {
  _$RoomOptionCopyWithImpl(this._self, this._then);

  final RoomOption _self;
  final $Res Function(RoomOption) _then;

/// Create a copy of RoomOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? capacity = freezed,}) {
  return _then(RoomOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [RoomOption].
extension RoomOptionPatterns on RoomOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoomOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoomOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoomOption value)  $default,){
final _that = this;
switch (_that) {
case _RoomOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoomOption value)?  $default,){
final _that = this;
switch (_that) {
case _RoomOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int? capacity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoomOption() when $default != null:
return $default(_that.id,_that.name,_that.capacity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int? capacity)  $default,) {final _that = this;
switch (_that) {
case _RoomOption():
return $default(_that.id,_that.name,_that.capacity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int? capacity)?  $default,) {final _that = this;
switch (_that) {
case _RoomOption() when $default != null:
return $default(_that.id,_that.name,_that.capacity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoomOption implements RoomOption {
  const _RoomOption({required this.id, this.name = '', this.capacity});
  factory _RoomOption.fromJson(Map<String, dynamic> json) => _$RoomOptionFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override final  int? capacity;

/// Create a copy of RoomOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoomOptionCopyWith<_RoomOption> get copyWith => __$RoomOptionCopyWithImpl<_RoomOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoomOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoomOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.capacity, capacity) || other.capacity == capacity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,capacity);
}

@override
String toString() {
    return 'RoomOption(id: $id, name: $name, capacity: $capacity)';
}


}

/// @nodoc
abstract mixin class _$RoomOptionCopyWith<$Res> implements $RoomOptionCopyWith<$Res> {
  factory _$RoomOptionCopyWith(_RoomOption value, $Res Function(_RoomOption) _then) = __$RoomOptionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int? capacity
});




}
/// @nodoc
class __$RoomOptionCopyWithImpl<$Res>
    implements _$RoomOptionCopyWith<$Res> {
  __$RoomOptionCopyWithImpl(this._self, this._then);

  final _RoomOption _self;
  final $Res Function(_RoomOption) _then;

/// Create a copy of RoomOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? capacity = freezed,}) {
  return _then(_RoomOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$PeerCheck {

 List<String> get blocks; List<String> get warnings;
/// Create a copy of PeerCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerCheckCopyWith<PeerCheck> get copyWith => _$PeerCheckCopyWithImpl<PeerCheck>(this as PeerCheck, _$identity);

  /// Serializes this PeerCheck to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PeerCheck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerCheck&&const DeepCollectionEquality().equals(other.blocks, _this.blocks)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PeerCheck;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.blocks),const DeepCollectionEquality().hash(_this.warnings));
}

@override
String toString() {
  final _this = this as PeerCheck;
  return 'PeerCheck(blocks: ${_this.blocks}, warnings: ${_this.warnings})';
}


}

/// @nodoc
abstract mixin class $PeerCheckCopyWith<$Res>  {
  factory $PeerCheckCopyWith(PeerCheck value, $Res Function(PeerCheck) _then) = _$PeerCheckCopyWithImpl;
@useResult
$Res call({
 List<String> blocks, List<String> warnings
});




}
/// @nodoc
class _$PeerCheckCopyWithImpl<$Res>
    implements $PeerCheckCopyWith<$Res> {
  _$PeerCheckCopyWithImpl(this._self, this._then);

  final PeerCheck _self;
  final $Res Function(PeerCheck) _then;

/// Create a copy of PeerCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocks = null,Object? warnings = null,}) {
  return _then(PeerCheck(
blocks: null == blocks ? _self.blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<String>,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PeerCheck].
extension PeerCheckPatterns on PeerCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeerCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeerCheck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeerCheck value)  $default,){
final _that = this;
switch (_that) {
case _PeerCheck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeerCheck value)?  $default,){
final _that = this;
switch (_that) {
case _PeerCheck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> blocks,  List<String> warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeerCheck() when $default != null:
return $default(_that.blocks,_that.warnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> blocks,  List<String> warnings)  $default,) {final _that = this;
switch (_that) {
case _PeerCheck():
return $default(_that.blocks,_that.warnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> blocks,  List<String> warnings)?  $default,) {final _that = this;
switch (_that) {
case _PeerCheck() when $default != null:
return $default(_that.blocks,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeerCheck implements PeerCheck {
  const _PeerCheck({ List<String> blocks = const <String>[],  List<String> warnings = const <String>[]}): _blocks = blocks,_warnings = warnings;
  factory _PeerCheck.fromJson(Map<String, dynamic> json) => _$PeerCheckFromJson(json);

 final  List<String> _blocks;
@override@JsonKey() List<String> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}

 final  List<String> _warnings;
@override@JsonKey() List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}


/// Create a copy of PeerCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeerCheckCopyWith<_PeerCheck> get copyWith => __$PeerCheckCopyWithImpl<_PeerCheck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeerCheckToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeerCheck&&const DeepCollectionEquality().equals(other.blocks, _blocks)&&const DeepCollectionEquality().equals(other.warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_blocks),const DeepCollectionEquality().hash(_warnings));
}

@override
String toString() {
    return 'PeerCheck(blocks: $blocks, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$PeerCheckCopyWith<$Res> implements $PeerCheckCopyWith<$Res> {
  factory _$PeerCheckCopyWith(_PeerCheck value, $Res Function(_PeerCheck) _then) = __$PeerCheckCopyWithImpl;
@override @useResult
$Res call({
 List<String> blocks, List<String> warnings
});




}
/// @nodoc
class __$PeerCheckCopyWithImpl<$Res>
    implements _$PeerCheckCopyWith<$Res> {
  __$PeerCheckCopyWithImpl(this._self, this._then);

  final _PeerCheck _self;
  final $Res Function(_PeerCheck) _then;

/// Create a copy of PeerCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocks = null,Object? warnings = null,}) {
  return _then(_PeerCheck(
blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<String>,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
