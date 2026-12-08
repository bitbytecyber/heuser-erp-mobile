// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'peer_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PeerFacts {

 String? get band; double? get average; double? get attendance; List<String> get blocks;
/// Create a copy of PeerFacts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerFactsCopyWith<PeerFacts> get copyWith => _$PeerFactsCopyWithImpl<PeerFacts>(this as PeerFacts, _$identity);

  /// Serializes this PeerFacts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PeerFacts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerFacts&&(identical(other.band, _this.band) || other.band == _this.band)&&(identical(other.average, _this.average) || other.average == _this.average)&&(identical(other.attendance, _this.attendance) || other.attendance == _this.attendance)&&const DeepCollectionEquality().equals(other.blocks, _this.blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PeerFacts;
  return Object.hash(runtimeType,_this.band,_this.average,_this.attendance,const DeepCollectionEquality().hash(_this.blocks));
}

@override
String toString() {
  final _this = this as PeerFacts;
  return 'PeerFacts(band: ${_this.band}, average: ${_this.average}, attendance: ${_this.attendance}, blocks: ${_this.blocks})';
}


}

/// @nodoc
abstract mixin class $PeerFactsCopyWith<$Res>  {
  factory $PeerFactsCopyWith(PeerFacts value, $Res Function(PeerFacts) _then) = _$PeerFactsCopyWithImpl;
@useResult
$Res call({
 String? band, double? average, double? attendance, List<String> blocks
});




}
/// @nodoc
class _$PeerFactsCopyWithImpl<$Res>
    implements $PeerFactsCopyWith<$Res> {
  _$PeerFactsCopyWithImpl(this._self, this._then);

  final PeerFacts _self;
  final $Res Function(PeerFacts) _then;

/// Create a copy of PeerFacts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? band = freezed,Object? average = freezed,Object? attendance = freezed,Object? blocks = null,}) {
  return _then(PeerFacts(
band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as String?,average: freezed == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as double?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as double?,blocks: null == blocks ? _self.blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PeerFacts].
extension PeerFactsPatterns on PeerFacts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeerFacts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeerFacts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeerFacts value)  $default,){
final _that = this;
switch (_that) {
case _PeerFacts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeerFacts value)?  $default,){
final _that = this;
switch (_that) {
case _PeerFacts() when $default != null:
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
case _PeerFacts() when $default != null:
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
case _PeerFacts():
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
case _PeerFacts() when $default != null:
return $default(_that.band,_that.average,_that.attendance,_that.blocks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeerFacts implements PeerFacts {
  const _PeerFacts({this.band, this.average, this.attendance,  List<String> blocks = const <String>[]}): _blocks = blocks;
  factory _PeerFacts.fromJson(Map<String, dynamic> json) => _$PeerFactsFromJson(json);

@override final  String? band;
@override final  double? average;
@override final  double? attendance;
 final  List<String> _blocks;
@override@JsonKey() List<String> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}


/// Create a copy of PeerFacts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeerFactsCopyWith<_PeerFacts> get copyWith => __$PeerFactsCopyWithImpl<_PeerFacts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeerFactsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeerFacts&&(identical(other.band, band) || other.band == band)&&(identical(other.average, average) || other.average == average)&&(identical(other.attendance, attendance) || other.attendance == attendance)&&const DeepCollectionEquality().equals(other.blocks, _blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,band,average,attendance,const DeepCollectionEquality().hash(_blocks));
}

@override
String toString() {
    return 'PeerFacts(band: $band, average: $average, attendance: $attendance, blocks: $blocks)';
}


}

/// @nodoc
abstract mixin class _$PeerFactsCopyWith<$Res> implements $PeerFactsCopyWith<$Res> {
  factory _$PeerFactsCopyWith(_PeerFacts value, $Res Function(_PeerFacts) _then) = __$PeerFactsCopyWithImpl;
@override @useResult
$Res call({
 String? band, double? average, double? attendance, List<String> blocks
});




}
/// @nodoc
class __$PeerFactsCopyWithImpl<$Res>
    implements _$PeerFactsCopyWith<$Res> {
  __$PeerFactsCopyWithImpl(this._self, this._then);

  final _PeerFacts _self;
  final $Res Function(_PeerFacts) _then;

/// Create a copy of PeerFacts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? band = freezed,Object? average = freezed,Object? attendance = freezed,Object? blocks = null,}) {
  return _then(_PeerFacts(
band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as String?,average: freezed == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as double?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as double?,blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PeerApproval {

 int get id; int get student;@JsonKey(name: 'student_name') String get studentName;@JsonKey(name: 'std_id') String get stdId; String get subject; String get route;@JsonKey(name: 'route_label') String get routeLabel; String get status;@JsonKey(name: 'status_label') String get statusLabel; String get note;@JsonKey(name: 'raised_by') String? get raisedBy;@JsonKey(name: 'decided_by') String? get decidedBy;@JsonKey(name: 'decision_note') String get decisionNote;@JsonKey(name: 'end_reason') String get endReason;@JsonKey(name: 'no_shows') int get noShows;@JsonKey(name: 'sessions_this_week') int? get sessionsThisWeek;@JsonKey(name: 'can_decide') bool get canDecide; PeerFacts? get facts;
/// Create a copy of PeerApproval
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerApprovalCopyWith<PeerApproval> get copyWith => _$PeerApprovalCopyWithImpl<PeerApproval>(this as PeerApproval, _$identity);

  /// Serializes this PeerApproval to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PeerApproval;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerApproval&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.route, _this.route) || other.route == _this.route)&&(identical(other.routeLabel, _this.routeLabel) || other.routeLabel == _this.routeLabel)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.raisedBy, _this.raisedBy) || other.raisedBy == _this.raisedBy)&&(identical(other.decidedBy, _this.decidedBy) || other.decidedBy == _this.decidedBy)&&(identical(other.decisionNote, _this.decisionNote) || other.decisionNote == _this.decisionNote)&&(identical(other.endReason, _this.endReason) || other.endReason == _this.endReason)&&(identical(other.noShows, _this.noShows) || other.noShows == _this.noShows)&&(identical(other.sessionsThisWeek, _this.sessionsThisWeek) || other.sessionsThisWeek == _this.sessionsThisWeek)&&(identical(other.canDecide, _this.canDecide) || other.canDecide == _this.canDecide)&&(identical(other.facts, _this.facts) || other.facts == _this.facts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PeerApproval;
  return Object.hash(runtimeType,_this.id,_this.student,_this.studentName,_this.stdId,_this.subject,_this.route,_this.routeLabel,_this.status,_this.statusLabel,_this.note,_this.raisedBy,_this.decidedBy,_this.decisionNote,_this.endReason,_this.noShows,_this.sessionsThisWeek,_this.canDecide,_this.facts);
}

@override
String toString() {
  final _this = this as PeerApproval;
  return 'PeerApproval(id: ${_this.id}, student: ${_this.student}, studentName: ${_this.studentName}, stdId: ${_this.stdId}, subject: ${_this.subject}, route: ${_this.route}, routeLabel: ${_this.routeLabel}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, note: ${_this.note}, raisedBy: ${_this.raisedBy}, decidedBy: ${_this.decidedBy}, decisionNote: ${_this.decisionNote}, endReason: ${_this.endReason}, noShows: ${_this.noShows}, sessionsThisWeek: ${_this.sessionsThisWeek}, canDecide: ${_this.canDecide}, facts: ${_this.facts})';
}


}

/// @nodoc
abstract mixin class $PeerApprovalCopyWith<$Res>  {
  factory $PeerApprovalCopyWith(PeerApproval value, $Res Function(PeerApproval) _then) = _$PeerApprovalCopyWithImpl;
@useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String subject, String route,@JsonKey(name: 'route_label') String routeLabel, String status,@JsonKey(name: 'status_label') String statusLabel, String note,@JsonKey(name: 'raised_by') String? raisedBy,@JsonKey(name: 'decided_by') String? decidedBy,@JsonKey(name: 'decision_note') String decisionNote,@JsonKey(name: 'end_reason') String endReason,@JsonKey(name: 'no_shows') int noShows,@JsonKey(name: 'sessions_this_week') int? sessionsThisWeek,@JsonKey(name: 'can_decide') bool canDecide, PeerFacts? facts
});


$PeerFactsCopyWith<$Res>? get facts;

}
/// @nodoc
class _$PeerApprovalCopyWithImpl<$Res>
    implements $PeerApprovalCopyWith<$Res> {
  _$PeerApprovalCopyWithImpl(this._self, this._then);

  final PeerApproval _self;
  final $Res Function(PeerApproval) _then;

/// Create a copy of PeerApproval
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? subject = null,Object? route = null,Object? routeLabel = null,Object? status = null,Object? statusLabel = null,Object? note = null,Object? raisedBy = freezed,Object? decidedBy = freezed,Object? decisionNote = null,Object? endReason = null,Object? noShows = null,Object? sessionsThisWeek = freezed,Object? canDecide = null,Object? facts = freezed,}) {
  return _then(PeerApproval(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String,routeLabel: null == routeLabel ? _self.routeLabel : routeLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,raisedBy: freezed == raisedBy ? _self.raisedBy : raisedBy // ignore: cast_nullable_to_non_nullable
as String?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,decisionNote: null == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String,endReason: null == endReason ? _self.endReason : endReason // ignore: cast_nullable_to_non_nullable
as String,noShows: null == noShows ? _self.noShows : noShows // ignore: cast_nullable_to_non_nullable
as int,sessionsThisWeek: freezed == sessionsThisWeek ? _self.sessionsThisWeek : sessionsThisWeek // ignore: cast_nullable_to_non_nullable
as int?,canDecide: null == canDecide ? _self.canDecide : canDecide // ignore: cast_nullable_to_non_nullable
as bool,facts: freezed == facts ? _self.facts : facts // ignore: cast_nullable_to_non_nullable
as PeerFacts?,
  ));
}
/// Create a copy of PeerApproval
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerFactsCopyWith<$Res>? get facts {
    if (_self.facts == null) {
    return null;
  }

  return $PeerFactsCopyWith<$Res>(_self.facts!, (value) {
    return _then(_self.copyWith(facts: value));
  });
}
}


/// Adds pattern-matching-related methods to [PeerApproval].
extension PeerApprovalPatterns on PeerApproval {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeerApproval value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeerApproval() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeerApproval value)  $default,){
final _that = this;
switch (_that) {
case _PeerApproval():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeerApproval value)?  $default,){
final _that = this;
switch (_that) {
case _PeerApproval() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String subject,  String route, @JsonKey(name: 'route_label')  String routeLabel,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String note, @JsonKey(name: 'raised_by')  String? raisedBy, @JsonKey(name: 'decided_by')  String? decidedBy, @JsonKey(name: 'decision_note')  String decisionNote, @JsonKey(name: 'end_reason')  String endReason, @JsonKey(name: 'no_shows')  int noShows, @JsonKey(name: 'sessions_this_week')  int? sessionsThisWeek, @JsonKey(name: 'can_decide')  bool canDecide,  PeerFacts? facts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeerApproval() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.subject,_that.route,_that.routeLabel,_that.status,_that.statusLabel,_that.note,_that.raisedBy,_that.decidedBy,_that.decisionNote,_that.endReason,_that.noShows,_that.sessionsThisWeek,_that.canDecide,_that.facts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String subject,  String route, @JsonKey(name: 'route_label')  String routeLabel,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String note, @JsonKey(name: 'raised_by')  String? raisedBy, @JsonKey(name: 'decided_by')  String? decidedBy, @JsonKey(name: 'decision_note')  String decisionNote, @JsonKey(name: 'end_reason')  String endReason, @JsonKey(name: 'no_shows')  int noShows, @JsonKey(name: 'sessions_this_week')  int? sessionsThisWeek, @JsonKey(name: 'can_decide')  bool canDecide,  PeerFacts? facts)  $default,) {final _that = this;
switch (_that) {
case _PeerApproval():
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.subject,_that.route,_that.routeLabel,_that.status,_that.statusLabel,_that.note,_that.raisedBy,_that.decidedBy,_that.decisionNote,_that.endReason,_that.noShows,_that.sessionsThisWeek,_that.canDecide,_that.facts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String subject,  String route, @JsonKey(name: 'route_label')  String routeLabel,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String note, @JsonKey(name: 'raised_by')  String? raisedBy, @JsonKey(name: 'decided_by')  String? decidedBy, @JsonKey(name: 'decision_note')  String decisionNote, @JsonKey(name: 'end_reason')  String endReason, @JsonKey(name: 'no_shows')  int noShows, @JsonKey(name: 'sessions_this_week')  int? sessionsThisWeek, @JsonKey(name: 'can_decide')  bool canDecide,  PeerFacts? facts)?  $default,) {final _that = this;
switch (_that) {
case _PeerApproval() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.subject,_that.route,_that.routeLabel,_that.status,_that.statusLabel,_that.note,_that.raisedBy,_that.decidedBy,_that.decisionNote,_that.endReason,_that.noShows,_that.sessionsThisWeek,_that.canDecide,_that.facts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeerApproval implements PeerApproval {
  const _PeerApproval({required this.id, required this.student, @JsonKey(name: 'student_name') this.studentName = '', @JsonKey(name: 'std_id') this.stdId = '', this.subject = '', this.route = '', @JsonKey(name: 'route_label') this.routeLabel = '', this.status = '', @JsonKey(name: 'status_label') this.statusLabel = '', this.note = '', @JsonKey(name: 'raised_by') this.raisedBy, @JsonKey(name: 'decided_by') this.decidedBy, @JsonKey(name: 'decision_note') this.decisionNote = '', @JsonKey(name: 'end_reason') this.endReason = '', @JsonKey(name: 'no_shows') this.noShows = 0, @JsonKey(name: 'sessions_this_week') this.sessionsThisWeek, @JsonKey(name: 'can_decide') this.canDecide = false, this.facts});
  factory _PeerApproval.fromJson(Map<String, dynamic> json) => _$PeerApprovalFromJson(json);

@override final  int id;
@override final  int student;
@override@JsonKey(name: 'student_name') final  String studentName;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String route;
@override@JsonKey(name: 'route_label') final  String routeLabel;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey() final  String note;
@override@JsonKey(name: 'raised_by') final  String? raisedBy;
@override@JsonKey(name: 'decided_by') final  String? decidedBy;
@override@JsonKey(name: 'decision_note') final  String decisionNote;
@override@JsonKey(name: 'end_reason') final  String endReason;
@override@JsonKey(name: 'no_shows') final  int noShows;
@override@JsonKey(name: 'sessions_this_week') final  int? sessionsThisWeek;
@override@JsonKey(name: 'can_decide') final  bool canDecide;
@override final  PeerFacts? facts;

/// Create a copy of PeerApproval
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeerApprovalCopyWith<_PeerApproval> get copyWith => __$PeerApprovalCopyWithImpl<_PeerApproval>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeerApprovalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeerApproval&&(identical(other.id, id) || other.id == id)&&(identical(other.student, student) || other.student == student)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.route, route) || other.route == route)&&(identical(other.routeLabel, routeLabel) || other.routeLabel == routeLabel)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.note, note) || other.note == note)&&(identical(other.raisedBy, raisedBy) || other.raisedBy == raisedBy)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy)&&(identical(other.decisionNote, decisionNote) || other.decisionNote == decisionNote)&&(identical(other.endReason, endReason) || other.endReason == endReason)&&(identical(other.noShows, noShows) || other.noShows == noShows)&&(identical(other.sessionsThisWeek, sessionsThisWeek) || other.sessionsThisWeek == sessionsThisWeek)&&(identical(other.canDecide, canDecide) || other.canDecide == canDecide)&&(identical(other.facts, facts) || other.facts == facts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,student,studentName,stdId,subject,route,routeLabel,status,statusLabel,note,raisedBy,decidedBy,decisionNote,endReason,noShows,sessionsThisWeek,canDecide,facts);
}

@override
String toString() {
    return 'PeerApproval(id: $id, student: $student, studentName: $studentName, stdId: $stdId, subject: $subject, route: $route, routeLabel: $routeLabel, status: $status, statusLabel: $statusLabel, note: $note, raisedBy: $raisedBy, decidedBy: $decidedBy, decisionNote: $decisionNote, endReason: $endReason, noShows: $noShows, sessionsThisWeek: $sessionsThisWeek, canDecide: $canDecide, facts: $facts)';
}


}

/// @nodoc
abstract mixin class _$PeerApprovalCopyWith<$Res> implements $PeerApprovalCopyWith<$Res> {
  factory _$PeerApprovalCopyWith(_PeerApproval value, $Res Function(_PeerApproval) _then) = __$PeerApprovalCopyWithImpl;
@override @useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String subject, String route,@JsonKey(name: 'route_label') String routeLabel, String status,@JsonKey(name: 'status_label') String statusLabel, String note,@JsonKey(name: 'raised_by') String? raisedBy,@JsonKey(name: 'decided_by') String? decidedBy,@JsonKey(name: 'decision_note') String decisionNote,@JsonKey(name: 'end_reason') String endReason,@JsonKey(name: 'no_shows') int noShows,@JsonKey(name: 'sessions_this_week') int? sessionsThisWeek,@JsonKey(name: 'can_decide') bool canDecide, PeerFacts? facts
});


@override $PeerFactsCopyWith<$Res>? get facts;

}
/// @nodoc
class __$PeerApprovalCopyWithImpl<$Res>
    implements _$PeerApprovalCopyWith<$Res> {
  __$PeerApprovalCopyWithImpl(this._self, this._then);

  final _PeerApproval _self;
  final $Res Function(_PeerApproval) _then;

/// Create a copy of PeerApproval
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? subject = null,Object? route = null,Object? routeLabel = null,Object? status = null,Object? statusLabel = null,Object? note = null,Object? raisedBy = freezed,Object? decidedBy = freezed,Object? decisionNote = null,Object? endReason = null,Object? noShows = null,Object? sessionsThisWeek = freezed,Object? canDecide = null,Object? facts = freezed,}) {
  return _then(_PeerApproval(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String,routeLabel: null == routeLabel ? _self.routeLabel : routeLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,raisedBy: freezed == raisedBy ? _self.raisedBy : raisedBy // ignore: cast_nullable_to_non_nullable
as String?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,decisionNote: null == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String,endReason: null == endReason ? _self.endReason : endReason // ignore: cast_nullable_to_non_nullable
as String,noShows: null == noShows ? _self.noShows : noShows // ignore: cast_nullable_to_non_nullable
as int,sessionsThisWeek: freezed == sessionsThisWeek ? _self.sessionsThisWeek : sessionsThisWeek // ignore: cast_nullable_to_non_nullable
as int?,canDecide: null == canDecide ? _self.canDecide : canDecide // ignore: cast_nullable_to_non_nullable
as bool,facts: freezed == facts ? _self.facts : facts // ignore: cast_nullable_to_non_nullable
as PeerFacts?,
  ));
}

/// Create a copy of PeerApproval
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerFactsCopyWith<$Res>? get facts {
    if (_self.facts == null) {
    return null;
  }

  return $PeerFactsCopyWith<$Res>(_self.facts!, (value) {
    return _then(_self.copyWith(facts: value));
  });
}
}


/// @nodoc
mixin _$PeerSession {

 int get id; String get date;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt; String? get room; bool get cancelled;@JsonKey(name: 'no_show') bool get noShow;
/// Create a copy of PeerSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerSessionCopyWith<PeerSession> get copyWith => _$PeerSessionCopyWithImpl<PeerSession>(this as PeerSession, _$identity);

  /// Serializes this PeerSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PeerSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.cancelled, _this.cancelled) || other.cancelled == _this.cancelled)&&(identical(other.noShow, _this.noShow) || other.noShow == _this.noShow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PeerSession;
  return Object.hash(runtimeType,_this.id,_this.date,_this.startsAt,_this.endsAt,_this.room,_this.cancelled,_this.noShow);
}

@override
String toString() {
  final _this = this as PeerSession;
  return 'PeerSession(id: ${_this.id}, date: ${_this.date}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, room: ${_this.room}, cancelled: ${_this.cancelled}, noShow: ${_this.noShow})';
}


}

/// @nodoc
abstract mixin class $PeerSessionCopyWith<$Res>  {
  factory $PeerSessionCopyWith(PeerSession value, $Res Function(PeerSession) _then) = _$PeerSessionCopyWithImpl;
@useResult
$Res call({
 int id, String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, String? room, bool cancelled,@JsonKey(name: 'no_show') bool noShow
});




}
/// @nodoc
class _$PeerSessionCopyWithImpl<$Res>
    implements $PeerSessionCopyWith<$Res> {
  _$PeerSessionCopyWithImpl(this._self, this._then);

  final PeerSession _self;
  final $Res Function(PeerSession) _then;

/// Create a copy of PeerSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? room = freezed,Object? cancelled = null,Object? noShow = null,}) {
  return _then(PeerSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,noShow: null == noShow ? _self.noShow : noShow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PeerSession].
extension PeerSessionPatterns on PeerSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeerSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeerSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeerSession value)  $default,){
final _that = this;
switch (_that) {
case _PeerSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeerSession value)?  $default,){
final _that = this;
switch (_that) {
case _PeerSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String? room,  bool cancelled, @JsonKey(name: 'no_show')  bool noShow)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeerSession() when $default != null:
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.room,_that.cancelled,_that.noShow);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String? room,  bool cancelled, @JsonKey(name: 'no_show')  bool noShow)  $default,) {final _that = this;
switch (_that) {
case _PeerSession():
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.room,_that.cancelled,_that.noShow);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String date, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  String? room,  bool cancelled, @JsonKey(name: 'no_show')  bool noShow)?  $default,) {final _that = this;
switch (_that) {
case _PeerSession() when $default != null:
return $default(_that.id,_that.date,_that.startsAt,_that.endsAt,_that.room,_that.cancelled,_that.noShow);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeerSession implements PeerSession {
  const _PeerSession({required this.id, this.date = '', @JsonKey(name: 'starts_at') this.startsAt = '', @JsonKey(name: 'ends_at') this.endsAt = '', this.room, this.cancelled = false, @JsonKey(name: 'no_show') this.noShow = false});
  factory _PeerSession.fromJson(Map<String, dynamic> json) => _$PeerSessionFromJson(json);

@override final  int id;
@override@JsonKey() final  String date;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
@override final  String? room;
@override@JsonKey() final  bool cancelled;
@override@JsonKey(name: 'no_show') final  bool noShow;

/// Create a copy of PeerSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeerSessionCopyWith<_PeerSession> get copyWith => __$PeerSessionCopyWithImpl<_PeerSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeerSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeerSession&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.room, room) || other.room == room)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.noShow, noShow) || other.noShow == noShow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,startsAt,endsAt,room,cancelled,noShow);
}

@override
String toString() {
    return 'PeerSession(id: $id, date: $date, startsAt: $startsAt, endsAt: $endsAt, room: $room, cancelled: $cancelled, noShow: $noShow)';
}


}

/// @nodoc
abstract mixin class _$PeerSessionCopyWith<$Res> implements $PeerSessionCopyWith<$Res> {
  factory _$PeerSessionCopyWith(_PeerSession value, $Res Function(_PeerSession) _then) = __$PeerSessionCopyWithImpl;
@override @useResult
$Res call({
 int id, String date,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, String? room, bool cancelled,@JsonKey(name: 'no_show') bool noShow
});




}
/// @nodoc
class __$PeerSessionCopyWithImpl<$Res>
    implements _$PeerSessionCopyWith<$Res> {
  __$PeerSessionCopyWithImpl(this._self, this._then);

  final _PeerSession _self;
  final $Res Function(_PeerSession) _then;

/// Create a copy of PeerSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? startsAt = null,Object? endsAt = null,Object? room = freezed,Object? cancelled = null,Object? noShow = null,}) {
  return _then(_PeerSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,noShow: null == noShow ? _self.noShow : noShow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PeerClass {

 int get id; String get title; String get subject; String get tutor; String? get room;@JsonKey(name: 'starts_at') String get startsAt;@JsonKey(name: 'ends_at') String get endsAt; int get weekday; bool get series; int get capacity; int get joined; PeerSession? get next;@JsonKey(name: 'can_cancel') bool get canCancel; List<PeerSession> get today;
/// Create a copy of PeerClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerClassCopyWith<PeerClass> get copyWith => _$PeerClassCopyWithImpl<PeerClass>(this as PeerClass, _$identity);

  /// Serializes this PeerClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PeerClass;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerClass&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.tutor, _this.tutor) || other.tutor == _this.tutor)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.weekday, _this.weekday) || other.weekday == _this.weekday)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.joined, _this.joined) || other.joined == _this.joined)&&(identical(other.next, _this.next) || other.next == _this.next)&&(identical(other.canCancel, _this.canCancel) || other.canCancel == _this.canCancel)&&const DeepCollectionEquality().equals(other.today, _this.today));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PeerClass;
  return Object.hash(runtimeType,_this.id,_this.title,_this.subject,_this.tutor,_this.room,_this.startsAt,_this.endsAt,_this.weekday,_this.series,_this.capacity,_this.joined,_this.next,_this.canCancel,const DeepCollectionEquality().hash(_this.today));
}

@override
String toString() {
  final _this = this as PeerClass;
  return 'PeerClass(id: ${_this.id}, title: ${_this.title}, subject: ${_this.subject}, tutor: ${_this.tutor}, room: ${_this.room}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, weekday: ${_this.weekday}, series: ${_this.series}, capacity: ${_this.capacity}, joined: ${_this.joined}, next: ${_this.next}, canCancel: ${_this.canCancel}, today: ${_this.today})';
}


}

/// @nodoc
abstract mixin class $PeerClassCopyWith<$Res>  {
  factory $PeerClassCopyWith(PeerClass value, $Res Function(PeerClass) _then) = _$PeerClassCopyWithImpl;
@useResult
$Res call({
 int id, String title, String subject, String tutor, String? room,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, int weekday, bool series, int capacity, int joined, PeerSession? next,@JsonKey(name: 'can_cancel') bool canCancel, List<PeerSession> today
});


$PeerSessionCopyWith<$Res>? get next;

}
/// @nodoc
class _$PeerClassCopyWithImpl<$Res>
    implements $PeerClassCopyWith<$Res> {
  _$PeerClassCopyWithImpl(this._self, this._then);

  final PeerClass _self;
  final $Res Function(PeerClass) _then;

/// Create a copy of PeerClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subject = null,Object? tutor = null,Object? room = freezed,Object? startsAt = null,Object? endsAt = null,Object? weekday = null,Object? series = null,Object? capacity = null,Object? joined = null,Object? next = freezed,Object? canCancel = null,Object? today = null,}) {
  return _then(PeerClass(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,tutor: null == tutor ? _self.tutor : tutor // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as bool,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,joined: null == joined ? _self.joined : joined // ignore: cast_nullable_to_non_nullable
as int,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as PeerSession?,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as List<PeerSession>,
  ));
}
/// Create a copy of PeerClass
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerSessionCopyWith<$Res>? get next {
    if (_self.next == null) {
    return null;
  }

  return $PeerSessionCopyWith<$Res>(_self.next!, (value) {
    return _then(_self.copyWith(next: value));
  });
}
}


/// Adds pattern-matching-related methods to [PeerClass].
extension PeerClassPatterns on PeerClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeerClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeerClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeerClass value)  $default,){
final _that = this;
switch (_that) {
case _PeerClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeerClass value)?  $default,){
final _that = this;
switch (_that) {
case _PeerClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String subject,  String tutor,  String? room, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  int weekday,  bool series,  int capacity,  int joined,  PeerSession? next, @JsonKey(name: 'can_cancel')  bool canCancel,  List<PeerSession> today)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeerClass() when $default != null:
return $default(_that.id,_that.title,_that.subject,_that.tutor,_that.room,_that.startsAt,_that.endsAt,_that.weekday,_that.series,_that.capacity,_that.joined,_that.next,_that.canCancel,_that.today);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String subject,  String tutor,  String? room, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  int weekday,  bool series,  int capacity,  int joined,  PeerSession? next, @JsonKey(name: 'can_cancel')  bool canCancel,  List<PeerSession> today)  $default,) {final _that = this;
switch (_that) {
case _PeerClass():
return $default(_that.id,_that.title,_that.subject,_that.tutor,_that.room,_that.startsAt,_that.endsAt,_that.weekday,_that.series,_that.capacity,_that.joined,_that.next,_that.canCancel,_that.today);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String subject,  String tutor,  String? room, @JsonKey(name: 'starts_at')  String startsAt, @JsonKey(name: 'ends_at')  String endsAt,  int weekday,  bool series,  int capacity,  int joined,  PeerSession? next, @JsonKey(name: 'can_cancel')  bool canCancel,  List<PeerSession> today)?  $default,) {final _that = this;
switch (_that) {
case _PeerClass() when $default != null:
return $default(_that.id,_that.title,_that.subject,_that.tutor,_that.room,_that.startsAt,_that.endsAt,_that.weekday,_that.series,_that.capacity,_that.joined,_that.next,_that.canCancel,_that.today);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeerClass implements PeerClass {
  const _PeerClass({required this.id, this.title = '', this.subject = '', this.tutor = '', this.room, @JsonKey(name: 'starts_at') this.startsAt = '', @JsonKey(name: 'ends_at') this.endsAt = '', this.weekday = 0, this.series = false, this.capacity = 0, this.joined = 0, this.next, @JsonKey(name: 'can_cancel') this.canCancel = false,  List<PeerSession> today = const <PeerSession>[]}): _today = today;
  factory _PeerClass.fromJson(Map<String, dynamic> json) => _$PeerClassFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String tutor;
@override final  String? room;
@override@JsonKey(name: 'starts_at') final  String startsAt;
@override@JsonKey(name: 'ends_at') final  String endsAt;
@override@JsonKey() final  int weekday;
@override@JsonKey() final  bool series;
@override@JsonKey() final  int capacity;
@override@JsonKey() final  int joined;
@override final  PeerSession? next;
@override@JsonKey(name: 'can_cancel') final  bool canCancel;
 final  List<PeerSession> _today;
@override@JsonKey() List<PeerSession> get today {
  if (_today is EqualUnmodifiableListView) return _today;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_today);
}


/// Create a copy of PeerClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeerClassCopyWith<_PeerClass> get copyWith => __$PeerClassCopyWithImpl<_PeerClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeerClassToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeerClass&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.tutor, tutor) || other.tutor == tutor)&&(identical(other.room, room) || other.room == room)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.series, series) || other.series == series)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.joined, joined) || other.joined == joined)&&(identical(other.next, next) || other.next == next)&&(identical(other.canCancel, canCancel) || other.canCancel == canCancel)&&const DeepCollectionEquality().equals(other.today, _today));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,subject,tutor,room,startsAt,endsAt,weekday,series,capacity,joined,next,canCancel,const DeepCollectionEquality().hash(_today));
}

@override
String toString() {
    return 'PeerClass(id: $id, title: $title, subject: $subject, tutor: $tutor, room: $room, startsAt: $startsAt, endsAt: $endsAt, weekday: $weekday, series: $series, capacity: $capacity, joined: $joined, next: $next, canCancel: $canCancel, today: $today)';
}


}

/// @nodoc
abstract mixin class _$PeerClassCopyWith<$Res> implements $PeerClassCopyWith<$Res> {
  factory _$PeerClassCopyWith(_PeerClass value, $Res Function(_PeerClass) _then) = __$PeerClassCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String subject, String tutor, String? room,@JsonKey(name: 'starts_at') String startsAt,@JsonKey(name: 'ends_at') String endsAt, int weekday, bool series, int capacity, int joined, PeerSession? next,@JsonKey(name: 'can_cancel') bool canCancel, List<PeerSession> today
});


@override $PeerSessionCopyWith<$Res>? get next;

}
/// @nodoc
class __$PeerClassCopyWithImpl<$Res>
    implements _$PeerClassCopyWith<$Res> {
  __$PeerClassCopyWithImpl(this._self, this._then);

  final _PeerClass _self;
  final $Res Function(_PeerClass) _then;

/// Create a copy of PeerClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subject = null,Object? tutor = null,Object? room = freezed,Object? startsAt = null,Object? endsAt = null,Object? weekday = null,Object? series = null,Object? capacity = null,Object? joined = null,Object? next = freezed,Object? canCancel = null,Object? today = null,}) {
  return _then(_PeerClass(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,tutor: null == tutor ? _self.tutor : tutor // ignore: cast_nullable_to_non_nullable
as String,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as bool,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,joined: null == joined ? _self.joined : joined // ignore: cast_nullable_to_non_nullable
as int,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as PeerSession?,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,today: null == today ? _self._today : today // ignore: cast_nullable_to_non_nullable
as List<PeerSession>,
  ));
}

/// Create a copy of PeerClass
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerSessionCopyWith<$Res>? get next {
    if (_self.next == null) {
    return null;
  }

  return $PeerSessionCopyWith<$Res>(_self.next!, (value) {
    return _then(_self.copyWith(next: value));
  });
}
}


/// @nodoc
mixin _$PeerOverview {

 List<PeerApproval> get waiting; List<PeerApproval> get tutors; List<PeerApproval> get ended; List<PeerClass> get classes;
/// Create a copy of PeerOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerOverviewCopyWith<PeerOverview> get copyWith => _$PeerOverviewCopyWithImpl<PeerOverview>(this as PeerOverview, _$identity);

  /// Serializes this PeerOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PeerOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerOverview&&const DeepCollectionEquality().equals(other.waiting, _this.waiting)&&const DeepCollectionEquality().equals(other.tutors, _this.tutors)&&const DeepCollectionEquality().equals(other.ended, _this.ended)&&const DeepCollectionEquality().equals(other.classes, _this.classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PeerOverview;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.waiting),const DeepCollectionEquality().hash(_this.tutors),const DeepCollectionEquality().hash(_this.ended),const DeepCollectionEquality().hash(_this.classes));
}

@override
String toString() {
  final _this = this as PeerOverview;
  return 'PeerOverview(waiting: ${_this.waiting}, tutors: ${_this.tutors}, ended: ${_this.ended}, classes: ${_this.classes})';
}


}

/// @nodoc
abstract mixin class $PeerOverviewCopyWith<$Res>  {
  factory $PeerOverviewCopyWith(PeerOverview value, $Res Function(PeerOverview) _then) = _$PeerOverviewCopyWithImpl;
@useResult
$Res call({
 List<PeerApproval> waiting, List<PeerApproval> tutors, List<PeerApproval> ended, List<PeerClass> classes
});




}
/// @nodoc
class _$PeerOverviewCopyWithImpl<$Res>
    implements $PeerOverviewCopyWith<$Res> {
  _$PeerOverviewCopyWithImpl(this._self, this._then);

  final PeerOverview _self;
  final $Res Function(PeerOverview) _then;

/// Create a copy of PeerOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? waiting = null,Object? tutors = null,Object? ended = null,Object? classes = null,}) {
  return _then(PeerOverview(
waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as List<PeerApproval>,tutors: null == tutors ? _self.tutors : tutors // ignore: cast_nullable_to_non_nullable
as List<PeerApproval>,ended: null == ended ? _self.ended : ended // ignore: cast_nullable_to_non_nullable
as List<PeerApproval>,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<PeerClass>,
  ));
}

}


/// Adds pattern-matching-related methods to [PeerOverview].
extension PeerOverviewPatterns on PeerOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeerOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeerOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeerOverview value)  $default,){
final _that = this;
switch (_that) {
case _PeerOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeerOverview value)?  $default,){
final _that = this;
switch (_that) {
case _PeerOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PeerApproval> waiting,  List<PeerApproval> tutors,  List<PeerApproval> ended,  List<PeerClass> classes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeerOverview() when $default != null:
return $default(_that.waiting,_that.tutors,_that.ended,_that.classes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PeerApproval> waiting,  List<PeerApproval> tutors,  List<PeerApproval> ended,  List<PeerClass> classes)  $default,) {final _that = this;
switch (_that) {
case _PeerOverview():
return $default(_that.waiting,_that.tutors,_that.ended,_that.classes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PeerApproval> waiting,  List<PeerApproval> tutors,  List<PeerApproval> ended,  List<PeerClass> classes)?  $default,) {final _that = this;
switch (_that) {
case _PeerOverview() when $default != null:
return $default(_that.waiting,_that.tutors,_that.ended,_that.classes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeerOverview implements PeerOverview {
  const _PeerOverview({ List<PeerApproval> waiting = const <PeerApproval>[],  List<PeerApproval> tutors = const <PeerApproval>[],  List<PeerApproval> ended = const <PeerApproval>[],  List<PeerClass> classes = const <PeerClass>[]}): _waiting = waiting,_tutors = tutors,_ended = ended,_classes = classes;
  factory _PeerOverview.fromJson(Map<String, dynamic> json) => _$PeerOverviewFromJson(json);

 final  List<PeerApproval> _waiting;
@override@JsonKey() List<PeerApproval> get waiting {
  if (_waiting is EqualUnmodifiableListView) return _waiting;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_waiting);
}

 final  List<PeerApproval> _tutors;
@override@JsonKey() List<PeerApproval> get tutors {
  if (_tutors is EqualUnmodifiableListView) return _tutors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tutors);
}

 final  List<PeerApproval> _ended;
@override@JsonKey() List<PeerApproval> get ended {
  if (_ended is EqualUnmodifiableListView) return _ended;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ended);
}

 final  List<PeerClass> _classes;
@override@JsonKey() List<PeerClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}


/// Create a copy of PeerOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeerOverviewCopyWith<_PeerOverview> get copyWith => __$PeerOverviewCopyWithImpl<_PeerOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeerOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeerOverview&&const DeepCollectionEquality().equals(other.waiting, _waiting)&&const DeepCollectionEquality().equals(other.tutors, _tutors)&&const DeepCollectionEquality().equals(other.ended, _ended)&&const DeepCollectionEquality().equals(other.classes, _classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_waiting),const DeepCollectionEquality().hash(_tutors),const DeepCollectionEquality().hash(_ended),const DeepCollectionEquality().hash(_classes));
}

@override
String toString() {
    return 'PeerOverview(waiting: $waiting, tutors: $tutors, ended: $ended, classes: $classes)';
}


}

/// @nodoc
abstract mixin class _$PeerOverviewCopyWith<$Res> implements $PeerOverviewCopyWith<$Res> {
  factory _$PeerOverviewCopyWith(_PeerOverview value, $Res Function(_PeerOverview) _then) = __$PeerOverviewCopyWithImpl;
@override @useResult
$Res call({
 List<PeerApproval> waiting, List<PeerApproval> tutors, List<PeerApproval> ended, List<PeerClass> classes
});




}
/// @nodoc
class __$PeerOverviewCopyWithImpl<$Res>
    implements _$PeerOverviewCopyWith<$Res> {
  __$PeerOverviewCopyWithImpl(this._self, this._then);

  final _PeerOverview _self;
  final $Res Function(_PeerOverview) _then;

/// Create a copy of PeerOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? waiting = null,Object? tutors = null,Object? ended = null,Object? classes = null,}) {
  return _then(_PeerOverview(
waiting: null == waiting ? _self._waiting : waiting // ignore: cast_nullable_to_non_nullable
as List<PeerApproval>,tutors: null == tutors ? _self._tutors : tutors // ignore: cast_nullable_to_non_nullable
as List<PeerApproval>,ended: null == ended ? _self._ended : ended // ignore: cast_nullable_to_non_nullable
as List<PeerApproval>,classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<PeerClass>,
  ));
}


}

// dart format on
