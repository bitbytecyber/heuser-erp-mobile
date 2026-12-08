// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'counselling_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionCan {

 bool get act;@JsonKey(name: 'edit_notes') bool get editNotes; bool get repeat; bool get share; bool get commit;
/// Create a copy of SessionCan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCanCopyWith<SessionCan> get copyWith => _$SessionCanCopyWithImpl<SessionCan>(this as SessionCan, _$identity);

  /// Serializes this SessionCan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionCan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCan&&(identical(other.act, _this.act) || other.act == _this.act)&&(identical(other.editNotes, _this.editNotes) || other.editNotes == _this.editNotes)&&(identical(other.repeat, _this.repeat) || other.repeat == _this.repeat)&&(identical(other.share, _this.share) || other.share == _this.share)&&(identical(other.commit, _this.commit) || other.commit == _this.commit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionCan;
  return Object.hash(runtimeType,_this.act,_this.editNotes,_this.repeat,_this.share,_this.commit);
}

@override
String toString() {
  final _this = this as SessionCan;
  return 'SessionCan(act: ${_this.act}, editNotes: ${_this.editNotes}, repeat: ${_this.repeat}, share: ${_this.share}, commit: ${_this.commit})';
}


}

/// @nodoc
abstract mixin class $SessionCanCopyWith<$Res>  {
  factory $SessionCanCopyWith(SessionCan value, $Res Function(SessionCan) _then) = _$SessionCanCopyWithImpl;
@useResult
$Res call({
 bool act,@JsonKey(name: 'edit_notes') bool editNotes, bool repeat, bool share, bool commit
});




}
/// @nodoc
class _$SessionCanCopyWithImpl<$Res>
    implements $SessionCanCopyWith<$Res> {
  _$SessionCanCopyWithImpl(this._self, this._then);

  final SessionCan _self;
  final $Res Function(SessionCan) _then;

/// Create a copy of SessionCan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? act = null,Object? editNotes = null,Object? repeat = null,Object? share = null,Object? commit = null,}) {
  return _then(SessionCan(
act: null == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as bool,editNotes: null == editNotes ? _self.editNotes : editNotes // ignore: cast_nullable_to_non_nullable
as bool,repeat: null == repeat ? _self.repeat : repeat // ignore: cast_nullable_to_non_nullable
as bool,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as bool,commit: null == commit ? _self.commit : commit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionCan].
extension SessionCanPatterns on SessionCan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionCan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionCan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionCan value)  $default,){
final _that = this;
switch (_that) {
case _SessionCan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionCan value)?  $default,){
final _that = this;
switch (_that) {
case _SessionCan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool act, @JsonKey(name: 'edit_notes')  bool editNotes,  bool repeat,  bool share,  bool commit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionCan() when $default != null:
return $default(_that.act,_that.editNotes,_that.repeat,_that.share,_that.commit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool act, @JsonKey(name: 'edit_notes')  bool editNotes,  bool repeat,  bool share,  bool commit)  $default,) {final _that = this;
switch (_that) {
case _SessionCan():
return $default(_that.act,_that.editNotes,_that.repeat,_that.share,_that.commit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool act, @JsonKey(name: 'edit_notes')  bool editNotes,  bool repeat,  bool share,  bool commit)?  $default,) {final _that = this;
switch (_that) {
case _SessionCan() when $default != null:
return $default(_that.act,_that.editNotes,_that.repeat,_that.share,_that.commit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionCan implements SessionCan {
  const _SessionCan({this.act = false, @JsonKey(name: 'edit_notes') this.editNotes = false, this.repeat = false, this.share = false, this.commit = false});
  factory _SessionCan.fromJson(Map<String, dynamic> json) => _$SessionCanFromJson(json);

@override@JsonKey() final  bool act;
@override@JsonKey(name: 'edit_notes') final  bool editNotes;
@override@JsonKey() final  bool repeat;
@override@JsonKey() final  bool share;
@override@JsonKey() final  bool commit;

/// Create a copy of SessionCan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCanCopyWith<_SessionCan> get copyWith => __$SessionCanCopyWithImpl<_SessionCan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionCanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionCan&&(identical(other.act, act) || other.act == act)&&(identical(other.editNotes, editNotes) || other.editNotes == editNotes)&&(identical(other.repeat, repeat) || other.repeat == repeat)&&(identical(other.share, share) || other.share == share)&&(identical(other.commit, commit) || other.commit == commit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,act,editNotes,repeat,share,commit);
}

@override
String toString() {
    return 'SessionCan(act: $act, editNotes: $editNotes, repeat: $repeat, share: $share, commit: $commit)';
}


}

/// @nodoc
abstract mixin class _$SessionCanCopyWith<$Res> implements $SessionCanCopyWith<$Res> {
  factory _$SessionCanCopyWith(_SessionCan value, $Res Function(_SessionCan) _then) = __$SessionCanCopyWithImpl;
@override @useResult
$Res call({
 bool act,@JsonKey(name: 'edit_notes') bool editNotes, bool repeat, bool share, bool commit
});




}
/// @nodoc
class __$SessionCanCopyWithImpl<$Res>
    implements _$SessionCanCopyWith<$Res> {
  __$SessionCanCopyWithImpl(this._self, this._then);

  final _SessionCan _self;
  final $Res Function(_SessionCan) _then;

/// Create a copy of SessionCan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? act = null,Object? editNotes = null,Object? repeat = null,Object? share = null,Object? commit = null,}) {
  return _then(_SessionCan(
act: null == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as bool,editNotes: null == editNotes ? _self.editNotes : editNotes // ignore: cast_nullable_to_non_nullable
as bool,repeat: null == repeat ? _self.repeat : repeat // ignore: cast_nullable_to_non_nullable
as bool,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as bool,commit: null == commit ? _self.commit : commit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SessionLogEntry {

 String get action; String? get by; String? get at;
/// Create a copy of SessionLogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionLogEntryCopyWith<SessionLogEntry> get copyWith => _$SessionLogEntryCopyWithImpl<SessionLogEntry>(this as SessionLogEntry, _$identity);

  /// Serializes this SessionLogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionLogEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionLogEntry&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.by, _this.by) || other.by == _this.by)&&(identical(other.at, _this.at) || other.at == _this.at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionLogEntry;
  return Object.hash(runtimeType,_this.action,_this.by,_this.at);
}

@override
String toString() {
  final _this = this as SessionLogEntry;
  return 'SessionLogEntry(action: ${_this.action}, by: ${_this.by}, at: ${_this.at})';
}


}

/// @nodoc
abstract mixin class $SessionLogEntryCopyWith<$Res>  {
  factory $SessionLogEntryCopyWith(SessionLogEntry value, $Res Function(SessionLogEntry) _then) = _$SessionLogEntryCopyWithImpl;
@useResult
$Res call({
 String action, String? by, String? at
});




}
/// @nodoc
class _$SessionLogEntryCopyWithImpl<$Res>
    implements $SessionLogEntryCopyWith<$Res> {
  _$SessionLogEntryCopyWithImpl(this._self, this._then);

  final SessionLogEntry _self;
  final $Res Function(SessionLogEntry) _then;

/// Create a copy of SessionLogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = null,Object? by = freezed,Object? at = freezed,}) {
  return _then(SessionLogEntry(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,by: freezed == by ? _self.by : by // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionLogEntry].
extension SessionLogEntryPatterns on SessionLogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionLogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionLogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionLogEntry value)  $default,){
final _that = this;
switch (_that) {
case _SessionLogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionLogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _SessionLogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action,  String? by,  String? at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionLogEntry() when $default != null:
return $default(_that.action,_that.by,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action,  String? by,  String? at)  $default,) {final _that = this;
switch (_that) {
case _SessionLogEntry():
return $default(_that.action,_that.by,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action,  String? by,  String? at)?  $default,) {final _that = this;
switch (_that) {
case _SessionLogEntry() when $default != null:
return $default(_that.action,_that.by,_that.at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionLogEntry implements SessionLogEntry {
  const _SessionLogEntry({this.action = '', this.by, this.at});
  factory _SessionLogEntry.fromJson(Map<String, dynamic> json) => _$SessionLogEntryFromJson(json);

@override@JsonKey() final  String action;
@override final  String? by;
@override final  String? at;

/// Create a copy of SessionLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionLogEntryCopyWith<_SessionLogEntry> get copyWith => __$SessionLogEntryCopyWithImpl<_SessionLogEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionLogEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionLogEntry&&(identical(other.action, action) || other.action == action)&&(identical(other.by, by) || other.by == by)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,action,by,at);
}

@override
String toString() {
    return 'SessionLogEntry(action: $action, by: $by, at: $at)';
}


}

/// @nodoc
abstract mixin class _$SessionLogEntryCopyWith<$Res> implements $SessionLogEntryCopyWith<$Res> {
  factory _$SessionLogEntryCopyWith(_SessionLogEntry value, $Res Function(_SessionLogEntry) _then) = __$SessionLogEntryCopyWithImpl;
@override @useResult
$Res call({
 String action, String? by, String? at
});




}
/// @nodoc
class __$SessionLogEntryCopyWithImpl<$Res>
    implements _$SessionLogEntryCopyWith<$Res> {
  __$SessionLogEntryCopyWithImpl(this._self, this._then);

  final _SessionLogEntry _self;
  final $Res Function(_SessionLogEntry) _then;

/// Create a copy of SessionLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,Object? by = freezed,Object? at = freezed,}) {
  return _then(_SessionLogEntry(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,by: freezed == by ? _self.by : by // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Commitment {

 int get id; String get what;@JsonKey(name: 'due_on') String? get dueOn; String get consequence; String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'answer_by') String? get answerBy;@JsonKey(name: 'reject_reason') String get rejectReason;@JsonKey(name: 'close_note') String get closeNote;
/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommitmentCopyWith<Commitment> get copyWith => _$CommitmentCopyWithImpl<Commitment>(this as Commitment, _$identity);

  /// Serializes this Commitment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Commitment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Commitment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.what, _this.what) || other.what == _this.what)&&(identical(other.dueOn, _this.dueOn) || other.dueOn == _this.dueOn)&&(identical(other.consequence, _this.consequence) || other.consequence == _this.consequence)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.answerBy, _this.answerBy) || other.answerBy == _this.answerBy)&&(identical(other.rejectReason, _this.rejectReason) || other.rejectReason == _this.rejectReason)&&(identical(other.closeNote, _this.closeNote) || other.closeNote == _this.closeNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Commitment;
  return Object.hash(runtimeType,_this.id,_this.what,_this.dueOn,_this.consequence,_this.status,_this.statusLabel,_this.answerBy,_this.rejectReason,_this.closeNote);
}

@override
String toString() {
  final _this = this as Commitment;
  return 'Commitment(id: ${_this.id}, what: ${_this.what}, dueOn: ${_this.dueOn}, consequence: ${_this.consequence}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, answerBy: ${_this.answerBy}, rejectReason: ${_this.rejectReason}, closeNote: ${_this.closeNote})';
}


}

/// @nodoc
abstract mixin class $CommitmentCopyWith<$Res>  {
  factory $CommitmentCopyWith(Commitment value, $Res Function(Commitment) _then) = _$CommitmentCopyWithImpl;
@useResult
$Res call({
 int id, String what,@JsonKey(name: 'due_on') String? dueOn, String consequence, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'answer_by') String? answerBy,@JsonKey(name: 'reject_reason') String rejectReason,@JsonKey(name: 'close_note') String closeNote
});




}
/// @nodoc
class _$CommitmentCopyWithImpl<$Res>
    implements $CommitmentCopyWith<$Res> {
  _$CommitmentCopyWithImpl(this._self, this._then);

  final Commitment _self;
  final $Res Function(Commitment) _then;

/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? what = null,Object? dueOn = freezed,Object? consequence = null,Object? status = null,Object? statusLabel = null,Object? answerBy = freezed,Object? rejectReason = null,Object? closeNote = null,}) {
  return _then(Commitment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,dueOn: freezed == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as String?,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,answerBy: freezed == answerBy ? _self.answerBy : answerBy // ignore: cast_nullable_to_non_nullable
as String?,rejectReason: null == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String,closeNote: null == closeNote ? _self.closeNote : closeNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Commitment].
extension CommitmentPatterns on Commitment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Commitment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Commitment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Commitment value)  $default,){
final _that = this;
switch (_that) {
case _Commitment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Commitment value)?  $default,){
final _that = this;
switch (_that) {
case _Commitment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String what, @JsonKey(name: 'due_on')  String? dueOn,  String consequence,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'answer_by')  String? answerBy, @JsonKey(name: 'reject_reason')  String rejectReason, @JsonKey(name: 'close_note')  String closeNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Commitment() when $default != null:
return $default(_that.id,_that.what,_that.dueOn,_that.consequence,_that.status,_that.statusLabel,_that.answerBy,_that.rejectReason,_that.closeNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String what, @JsonKey(name: 'due_on')  String? dueOn,  String consequence,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'answer_by')  String? answerBy, @JsonKey(name: 'reject_reason')  String rejectReason, @JsonKey(name: 'close_note')  String closeNote)  $default,) {final _that = this;
switch (_that) {
case _Commitment():
return $default(_that.id,_that.what,_that.dueOn,_that.consequence,_that.status,_that.statusLabel,_that.answerBy,_that.rejectReason,_that.closeNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String what, @JsonKey(name: 'due_on')  String? dueOn,  String consequence,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'answer_by')  String? answerBy, @JsonKey(name: 'reject_reason')  String rejectReason, @JsonKey(name: 'close_note')  String closeNote)?  $default,) {final _that = this;
switch (_that) {
case _Commitment() when $default != null:
return $default(_that.id,_that.what,_that.dueOn,_that.consequence,_that.status,_that.statusLabel,_that.answerBy,_that.rejectReason,_that.closeNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Commitment extends Commitment {
  const _Commitment({required this.id, this.what = '', @JsonKey(name: 'due_on') this.dueOn, this.consequence = '', this.status = 'awaiting', @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'answer_by') this.answerBy, @JsonKey(name: 'reject_reason') this.rejectReason = '', @JsonKey(name: 'close_note') this.closeNote = ''}): super._();
  factory _Commitment.fromJson(Map<String, dynamic> json) => _$CommitmentFromJson(json);

@override final  int id;
@override@JsonKey() final  String what;
@override@JsonKey(name: 'due_on') final  String? dueOn;
@override@JsonKey() final  String consequence;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'answer_by') final  String? answerBy;
@override@JsonKey(name: 'reject_reason') final  String rejectReason;
@override@JsonKey(name: 'close_note') final  String closeNote;

/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommitmentCopyWith<_Commitment> get copyWith => __$CommitmentCopyWithImpl<_Commitment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommitmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Commitment&&(identical(other.id, id) || other.id == id)&&(identical(other.what, what) || other.what == what)&&(identical(other.dueOn, dueOn) || other.dueOn == dueOn)&&(identical(other.consequence, consequence) || other.consequence == consequence)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.answerBy, answerBy) || other.answerBy == answerBy)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.closeNote, closeNote) || other.closeNote == closeNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,what,dueOn,consequence,status,statusLabel,answerBy,rejectReason,closeNote);
}

@override
String toString() {
    return 'Commitment(id: $id, what: $what, dueOn: $dueOn, consequence: $consequence, status: $status, statusLabel: $statusLabel, answerBy: $answerBy, rejectReason: $rejectReason, closeNote: $closeNote)';
}


}

/// @nodoc
abstract mixin class _$CommitmentCopyWith<$Res> implements $CommitmentCopyWith<$Res> {
  factory _$CommitmentCopyWith(_Commitment value, $Res Function(_Commitment) _then) = __$CommitmentCopyWithImpl;
@override @useResult
$Res call({
 int id, String what,@JsonKey(name: 'due_on') String? dueOn, String consequence, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'answer_by') String? answerBy,@JsonKey(name: 'reject_reason') String rejectReason,@JsonKey(name: 'close_note') String closeNote
});




}
/// @nodoc
class __$CommitmentCopyWithImpl<$Res>
    implements _$CommitmentCopyWith<$Res> {
  __$CommitmentCopyWithImpl(this._self, this._then);

  final _Commitment _self;
  final $Res Function(_Commitment) _then;

/// Create a copy of Commitment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? what = null,Object? dueOn = freezed,Object? consequence = null,Object? status = null,Object? statusLabel = null,Object? answerBy = freezed,Object? rejectReason = null,Object? closeNote = null,}) {
  return _then(_Commitment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,dueOn: freezed == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as String?,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,answerBy: freezed == answerBy ? _self.answerBy : answerBy // ignore: cast_nullable_to_non_nullable
as String?,rejectReason: null == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String,closeNote: null == closeNote ? _self.closeNote : closeNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$NoteShareRow {

 int get id; String get kind; String get target; bool get active;
/// Create a copy of NoteShareRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteShareRowCopyWith<NoteShareRow> get copyWith => _$NoteShareRowCopyWithImpl<NoteShareRow>(this as NoteShareRow, _$identity);

  /// Serializes this NoteShareRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteShareRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteShareRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteShareRow;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.target,_this.active);
}

@override
String toString() {
  final _this = this as NoteShareRow;
  return 'NoteShareRow(id: ${_this.id}, kind: ${_this.kind}, target: ${_this.target}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $NoteShareRowCopyWith<$Res>  {
  factory $NoteShareRowCopyWith(NoteShareRow value, $Res Function(NoteShareRow) _then) = _$NoteShareRowCopyWithImpl;
@useResult
$Res call({
 int id, String kind, String target, bool active
});




}
/// @nodoc
class _$NoteShareRowCopyWithImpl<$Res>
    implements $NoteShareRowCopyWith<$Res> {
  _$NoteShareRowCopyWithImpl(this._self, this._then);

  final NoteShareRow _self;
  final $Res Function(NoteShareRow) _then;

/// Create a copy of NoteShareRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? target = null,Object? active = null,}) {
  return _then(NoteShareRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteShareRow].
extension NoteShareRowPatterns on NoteShareRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteShareRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteShareRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteShareRow value)  $default,){
final _that = this;
switch (_that) {
case _NoteShareRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteShareRow value)?  $default,){
final _that = this;
switch (_that) {
case _NoteShareRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String kind,  String target,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteShareRow() when $default != null:
return $default(_that.id,_that.kind,_that.target,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String kind,  String target,  bool active)  $default,) {final _that = this;
switch (_that) {
case _NoteShareRow():
return $default(_that.id,_that.kind,_that.target,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String kind,  String target,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _NoteShareRow() when $default != null:
return $default(_that.id,_that.kind,_that.target,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteShareRow implements NoteShareRow {
  const _NoteShareRow({required this.id, this.kind = 'person', this.target = '', this.active = true});
  factory _NoteShareRow.fromJson(Map<String, dynamic> json) => _$NoteShareRowFromJson(json);

@override final  int id;
@override@JsonKey() final  String kind;
@override@JsonKey() final  String target;
@override@JsonKey() final  bool active;

/// Create a copy of NoteShareRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteShareRowCopyWith<_NoteShareRow> get copyWith => __$NoteShareRowCopyWithImpl<_NoteShareRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteShareRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteShareRow&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.target, target) || other.target == target)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,target,active);
}

@override
String toString() {
    return 'NoteShareRow(id: $id, kind: $kind, target: $target, active: $active)';
}


}

/// @nodoc
abstract mixin class _$NoteShareRowCopyWith<$Res> implements $NoteShareRowCopyWith<$Res> {
  factory _$NoteShareRowCopyWith(_NoteShareRow value, $Res Function(_NoteShareRow) _then) = __$NoteShareRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String kind, String target, bool active
});




}
/// @nodoc
class __$NoteShareRowCopyWithImpl<$Res>
    implements _$NoteShareRowCopyWith<$Res> {
  __$NoteShareRowCopyWithImpl(this._self, this._then);

  final _NoteShareRow _self;
  final $Res Function(_NoteShareRow) _then;

/// Create a copy of NoteShareRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? target = null,Object? active = null,}) {
  return _then(_NoteShareRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CounsellingSession {

 int get id; int get student;@JsonKey(name: 'student_name') String get studentName;@JsonKey(name: 'std_id') String get stdId; String get kind;@JsonKey(name: 'kind_label') String get kindLabel; String get status;@JsonKey(name: 'status_label') String get statusLabel; String get topic;@JsonKey(name: 'scheduled_at') String? get scheduledAt; String get place;@JsonKey(name: 'held_on') String? get heldOn; String? get counsellor;@JsonKey(name: 'student_note') String get studentNote;@JsonKey(name: 'private_note') String? get privateNote;@JsonKey(name: 'private_hidden') bool get privateHidden;@JsonKey(name: 'follow_up_on') String? get followUpOn;@JsonKey(name: 'cancel_reason') String get cancelReason;@JsonKey(name: 'duration_minutes') int get durationMinutes;@JsonKey(name: 'excuse_problem') String? get excuseProblem; SessionCan get can;@JsonKey(name: 'editable_until') String? get editableUntil;@JsonKey(name: 'excused_classes') List<String> get excusedClasses; List<SessionLogEntry> get log; List<NoteShareRow> get shares; List<Commitment> get commitments;
/// Create a copy of CounsellingSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounsellingSessionCopyWith<CounsellingSession> get copyWith => _$CounsellingSessionCopyWithImpl<CounsellingSession>(this as CounsellingSession, _$identity);

  /// Serializes this CounsellingSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CounsellingSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.kindLabel, _this.kindLabel) || other.kindLabel == _this.kindLabel)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.heldOn, _this.heldOn) || other.heldOn == _this.heldOn)&&(identical(other.counsellor, _this.counsellor) || other.counsellor == _this.counsellor)&&(identical(other.studentNote, _this.studentNote) || other.studentNote == _this.studentNote)&&(identical(other.privateNote, _this.privateNote) || other.privateNote == _this.privateNote)&&(identical(other.privateHidden, _this.privateHidden) || other.privateHidden == _this.privateHidden)&&(identical(other.followUpOn, _this.followUpOn) || other.followUpOn == _this.followUpOn)&&(identical(other.cancelReason, _this.cancelReason) || other.cancelReason == _this.cancelReason)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.excuseProblem, _this.excuseProblem) || other.excuseProblem == _this.excuseProblem)&&(identical(other.can, _this.can) || other.can == _this.can)&&(identical(other.editableUntil, _this.editableUntil) || other.editableUntil == _this.editableUntil)&&const DeepCollectionEquality().equals(other.excusedClasses, _this.excusedClasses)&&const DeepCollectionEquality().equals(other.log, _this.log)&&const DeepCollectionEquality().equals(other.shares, _this.shares)&&const DeepCollectionEquality().equals(other.commitments, _this.commitments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CounsellingSession;
  return Object.hashAll([runtimeType,_this.id,_this.student,_this.studentName,_this.stdId,_this.kind,_this.kindLabel,_this.status,_this.statusLabel,_this.topic,_this.scheduledAt,_this.place,_this.heldOn,_this.counsellor,_this.studentNote,_this.privateNote,_this.privateHidden,_this.followUpOn,_this.cancelReason,_this.durationMinutes,_this.excuseProblem,_this.can,_this.editableUntil,const DeepCollectionEquality().hash(_this.excusedClasses),const DeepCollectionEquality().hash(_this.log),const DeepCollectionEquality().hash(_this.shares),const DeepCollectionEquality().hash(_this.commitments)]);
}

@override
String toString() {
  final _this = this as CounsellingSession;
  return 'CounsellingSession(id: ${_this.id}, student: ${_this.student}, studentName: ${_this.studentName}, stdId: ${_this.stdId}, kind: ${_this.kind}, kindLabel: ${_this.kindLabel}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, topic: ${_this.topic}, scheduledAt: ${_this.scheduledAt}, place: ${_this.place}, heldOn: ${_this.heldOn}, counsellor: ${_this.counsellor}, studentNote: ${_this.studentNote}, privateNote: ${_this.privateNote}, privateHidden: ${_this.privateHidden}, followUpOn: ${_this.followUpOn}, cancelReason: ${_this.cancelReason}, durationMinutes: ${_this.durationMinutes}, excuseProblem: ${_this.excuseProblem}, can: ${_this.can}, editableUntil: ${_this.editableUntil}, excusedClasses: ${_this.excusedClasses}, log: ${_this.log}, shares: ${_this.shares}, commitments: ${_this.commitments})';
}


}

/// @nodoc
abstract mixin class $CounsellingSessionCopyWith<$Res>  {
  factory $CounsellingSessionCopyWith(CounsellingSession value, $Res Function(CounsellingSession) _then) = _$CounsellingSessionCopyWithImpl;
@useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String kind,@JsonKey(name: 'kind_label') String kindLabel, String status,@JsonKey(name: 'status_label') String statusLabel, String topic,@JsonKey(name: 'scheduled_at') String? scheduledAt, String place,@JsonKey(name: 'held_on') String? heldOn, String? counsellor,@JsonKey(name: 'student_note') String studentNote,@JsonKey(name: 'private_note') String? privateNote,@JsonKey(name: 'private_hidden') bool privateHidden,@JsonKey(name: 'follow_up_on') String? followUpOn,@JsonKey(name: 'cancel_reason') String cancelReason,@JsonKey(name: 'duration_minutes') int durationMinutes,@JsonKey(name: 'excuse_problem') String? excuseProblem, SessionCan can,@JsonKey(name: 'editable_until') String? editableUntil,@JsonKey(name: 'excused_classes') List<String> excusedClasses, List<SessionLogEntry> log, List<NoteShareRow> shares, List<Commitment> commitments
});


$SessionCanCopyWith<$Res> get can;

}
/// @nodoc
class _$CounsellingSessionCopyWithImpl<$Res>
    implements $CounsellingSessionCopyWith<$Res> {
  _$CounsellingSessionCopyWithImpl(this._self, this._then);

  final CounsellingSession _self;
  final $Res Function(CounsellingSession) _then;

/// Create a copy of CounsellingSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? kind = null,Object? kindLabel = null,Object? status = null,Object? statusLabel = null,Object? topic = null,Object? scheduledAt = freezed,Object? place = null,Object? heldOn = freezed,Object? counsellor = freezed,Object? studentNote = null,Object? privateNote = freezed,Object? privateHidden = null,Object? followUpOn = freezed,Object? cancelReason = null,Object? durationMinutes = null,Object? excuseProblem = freezed,Object? can = null,Object? editableUntil = freezed,Object? excusedClasses = null,Object? log = null,Object? shares = null,Object? commitments = null,}) {
  return _then(CounsellingSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as String?,counsellor: freezed == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String?,studentNote: null == studentNote ? _self.studentNote : studentNote // ignore: cast_nullable_to_non_nullable
as String,privateNote: freezed == privateNote ? _self.privateNote : privateNote // ignore: cast_nullable_to_non_nullable
as String?,privateHidden: null == privateHidden ? _self.privateHidden : privateHidden // ignore: cast_nullable_to_non_nullable
as bool,followUpOn: freezed == followUpOn ? _self.followUpOn : followUpOn // ignore: cast_nullable_to_non_nullable
as String?,cancelReason: null == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,excuseProblem: freezed == excuseProblem ? _self.excuseProblem : excuseProblem // ignore: cast_nullable_to_non_nullable
as String?,can: null == can ? _self.can : can // ignore: cast_nullable_to_non_nullable
as SessionCan,editableUntil: freezed == editableUntil ? _self.editableUntil : editableUntil // ignore: cast_nullable_to_non_nullable
as String?,excusedClasses: null == excusedClasses ? _self.excusedClasses : excusedClasses // ignore: cast_nullable_to_non_nullable
as List<String>,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as List<SessionLogEntry>,shares: null == shares ? _self.shares : shares // ignore: cast_nullable_to_non_nullable
as List<NoteShareRow>,commitments: null == commitments ? _self.commitments : commitments // ignore: cast_nullable_to_non_nullable
as List<Commitment>,
  ));
}
/// Create a copy of CounsellingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCanCopyWith<$Res> get can {
  
  return $SessionCanCopyWith<$Res>(_self.can, (value) {
    return _then(_self.copyWith(can: value));
  });
}
}


/// Adds pattern-matching-related methods to [CounsellingSession].
extension CounsellingSessionPatterns on CounsellingSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CounsellingSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CounsellingSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CounsellingSession value)  $default,){
final _that = this;
switch (_that) {
case _CounsellingSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CounsellingSession value)?  $default,){
final _that = this;
switch (_that) {
case _CounsellingSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String topic, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String place, @JsonKey(name: 'held_on')  String? heldOn,  String? counsellor, @JsonKey(name: 'student_note')  String studentNote, @JsonKey(name: 'private_note')  String? privateNote, @JsonKey(name: 'private_hidden')  bool privateHidden, @JsonKey(name: 'follow_up_on')  String? followUpOn, @JsonKey(name: 'cancel_reason')  String cancelReason, @JsonKey(name: 'duration_minutes')  int durationMinutes, @JsonKey(name: 'excuse_problem')  String? excuseProblem,  SessionCan can, @JsonKey(name: 'editable_until')  String? editableUntil, @JsonKey(name: 'excused_classes')  List<String> excusedClasses,  List<SessionLogEntry> log,  List<NoteShareRow> shares,  List<Commitment> commitments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CounsellingSession() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.kind,_that.kindLabel,_that.status,_that.statusLabel,_that.topic,_that.scheduledAt,_that.place,_that.heldOn,_that.counsellor,_that.studentNote,_that.privateNote,_that.privateHidden,_that.followUpOn,_that.cancelReason,_that.durationMinutes,_that.excuseProblem,_that.can,_that.editableUntil,_that.excusedClasses,_that.log,_that.shares,_that.commitments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String topic, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String place, @JsonKey(name: 'held_on')  String? heldOn,  String? counsellor, @JsonKey(name: 'student_note')  String studentNote, @JsonKey(name: 'private_note')  String? privateNote, @JsonKey(name: 'private_hidden')  bool privateHidden, @JsonKey(name: 'follow_up_on')  String? followUpOn, @JsonKey(name: 'cancel_reason')  String cancelReason, @JsonKey(name: 'duration_minutes')  int durationMinutes, @JsonKey(name: 'excuse_problem')  String? excuseProblem,  SessionCan can, @JsonKey(name: 'editable_until')  String? editableUntil, @JsonKey(name: 'excused_classes')  List<String> excusedClasses,  List<SessionLogEntry> log,  List<NoteShareRow> shares,  List<Commitment> commitments)  $default,) {final _that = this;
switch (_that) {
case _CounsellingSession():
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.kind,_that.kindLabel,_that.status,_that.statusLabel,_that.topic,_that.scheduledAt,_that.place,_that.heldOn,_that.counsellor,_that.studentNote,_that.privateNote,_that.privateHidden,_that.followUpOn,_that.cancelReason,_that.durationMinutes,_that.excuseProblem,_that.can,_that.editableUntil,_that.excusedClasses,_that.log,_that.shares,_that.commitments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String topic, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String place, @JsonKey(name: 'held_on')  String? heldOn,  String? counsellor, @JsonKey(name: 'student_note')  String studentNote, @JsonKey(name: 'private_note')  String? privateNote, @JsonKey(name: 'private_hidden')  bool privateHidden, @JsonKey(name: 'follow_up_on')  String? followUpOn, @JsonKey(name: 'cancel_reason')  String cancelReason, @JsonKey(name: 'duration_minutes')  int durationMinutes, @JsonKey(name: 'excuse_problem')  String? excuseProblem,  SessionCan can, @JsonKey(name: 'editable_until')  String? editableUntil, @JsonKey(name: 'excused_classes')  List<String> excusedClasses,  List<SessionLogEntry> log,  List<NoteShareRow> shares,  List<Commitment> commitments)?  $default,) {final _that = this;
switch (_that) {
case _CounsellingSession() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.kind,_that.kindLabel,_that.status,_that.statusLabel,_that.topic,_that.scheduledAt,_that.place,_that.heldOn,_that.counsellor,_that.studentNote,_that.privateNote,_that.privateHidden,_that.followUpOn,_that.cancelReason,_that.durationMinutes,_that.excuseProblem,_that.can,_that.editableUntil,_that.excusedClasses,_that.log,_that.shares,_that.commitments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CounsellingSession extends CounsellingSession {
  const _CounsellingSession({required this.id, this.student = 0, @JsonKey(name: 'student_name') this.studentName = '', @JsonKey(name: 'std_id') this.stdId = '', this.kind = 'academic', @JsonKey(name: 'kind_label') this.kindLabel = '', this.status = 'proposed', @JsonKey(name: 'status_label') this.statusLabel = '', this.topic = '', @JsonKey(name: 'scheduled_at') this.scheduledAt, this.place = '', @JsonKey(name: 'held_on') this.heldOn, this.counsellor, @JsonKey(name: 'student_note') this.studentNote = '', @JsonKey(name: 'private_note') this.privateNote, @JsonKey(name: 'private_hidden') this.privateHidden = false, @JsonKey(name: 'follow_up_on') this.followUpOn, @JsonKey(name: 'cancel_reason') this.cancelReason = '', @JsonKey(name: 'duration_minutes') this.durationMinutes = 30, @JsonKey(name: 'excuse_problem') this.excuseProblem, this.can = const SessionCan(), @JsonKey(name: 'editable_until') this.editableUntil, @JsonKey(name: 'excused_classes')  List<String> excusedClasses = const <String>[],  List<SessionLogEntry> log = const <SessionLogEntry>[],  List<NoteShareRow> shares = const <NoteShareRow>[],  List<Commitment> commitments = const <Commitment>[]}): _excusedClasses = excusedClasses,_log = log,_shares = shares,_commitments = commitments,super._();
  factory _CounsellingSession.fromJson(Map<String, dynamic> json) => _$CounsellingSessionFromJson(json);

@override final  int id;
@override@JsonKey() final  int student;
@override@JsonKey(name: 'student_name') final  String studentName;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey() final  String kind;
@override@JsonKey(name: 'kind_label') final  String kindLabel;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey() final  String topic;
@override@JsonKey(name: 'scheduled_at') final  String? scheduledAt;
@override@JsonKey() final  String place;
@override@JsonKey(name: 'held_on') final  String? heldOn;
@override final  String? counsellor;
@override@JsonKey(name: 'student_note') final  String studentNote;
@override@JsonKey(name: 'private_note') final  String? privateNote;
@override@JsonKey(name: 'private_hidden') final  bool privateHidden;
@override@JsonKey(name: 'follow_up_on') final  String? followUpOn;
@override@JsonKey(name: 'cancel_reason') final  String cancelReason;
@override@JsonKey(name: 'duration_minutes') final  int durationMinutes;
@override@JsonKey(name: 'excuse_problem') final  String? excuseProblem;
@override@JsonKey() final  SessionCan can;
@override@JsonKey(name: 'editable_until') final  String? editableUntil;
 final  List<String> _excusedClasses;
@override@JsonKey(name: 'excused_classes') List<String> get excusedClasses {
  if (_excusedClasses is EqualUnmodifiableListView) return _excusedClasses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_excusedClasses);
}

 final  List<SessionLogEntry> _log;
@override@JsonKey() List<SessionLogEntry> get log {
  if (_log is EqualUnmodifiableListView) return _log;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_log);
}

 final  List<NoteShareRow> _shares;
@override@JsonKey() List<NoteShareRow> get shares {
  if (_shares is EqualUnmodifiableListView) return _shares;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shares);
}

 final  List<Commitment> _commitments;
@override@JsonKey() List<Commitment> get commitments {
  if (_commitments is EqualUnmodifiableListView) return _commitments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commitments);
}


/// Create a copy of CounsellingSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CounsellingSessionCopyWith<_CounsellingSession> get copyWith => __$CounsellingSessionCopyWithImpl<_CounsellingSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CounsellingSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CounsellingSession&&(identical(other.id, id) || other.id == id)&&(identical(other.student, student) || other.student == student)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.kindLabel, kindLabel) || other.kindLabel == kindLabel)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.place, place) || other.place == place)&&(identical(other.heldOn, heldOn) || other.heldOn == heldOn)&&(identical(other.counsellor, counsellor) || other.counsellor == counsellor)&&(identical(other.studentNote, studentNote) || other.studentNote == studentNote)&&(identical(other.privateNote, privateNote) || other.privateNote == privateNote)&&(identical(other.privateHidden, privateHidden) || other.privateHidden == privateHidden)&&(identical(other.followUpOn, followUpOn) || other.followUpOn == followUpOn)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.excuseProblem, excuseProblem) || other.excuseProblem == excuseProblem)&&(identical(other.can, can) || other.can == can)&&(identical(other.editableUntil, editableUntil) || other.editableUntil == editableUntil)&&const DeepCollectionEquality().equals(other.excusedClasses, _excusedClasses)&&const DeepCollectionEquality().equals(other.log, _log)&&const DeepCollectionEquality().equals(other.shares, _shares)&&const DeepCollectionEquality().equals(other.commitments, _commitments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,student,studentName,stdId,kind,kindLabel,status,statusLabel,topic,scheduledAt,place,heldOn,counsellor,studentNote,privateNote,privateHidden,followUpOn,cancelReason,durationMinutes,excuseProblem,can,editableUntil,const DeepCollectionEquality().hash(_excusedClasses),const DeepCollectionEquality().hash(_log),const DeepCollectionEquality().hash(_shares),const DeepCollectionEquality().hash(_commitments)]);
}

@override
String toString() {
    return 'CounsellingSession(id: $id, student: $student, studentName: $studentName, stdId: $stdId, kind: $kind, kindLabel: $kindLabel, status: $status, statusLabel: $statusLabel, topic: $topic, scheduledAt: $scheduledAt, place: $place, heldOn: $heldOn, counsellor: $counsellor, studentNote: $studentNote, privateNote: $privateNote, privateHidden: $privateHidden, followUpOn: $followUpOn, cancelReason: $cancelReason, durationMinutes: $durationMinutes, excuseProblem: $excuseProblem, can: $can, editableUntil: $editableUntil, excusedClasses: $excusedClasses, log: $log, shares: $shares, commitments: $commitments)';
}


}

/// @nodoc
abstract mixin class _$CounsellingSessionCopyWith<$Res> implements $CounsellingSessionCopyWith<$Res> {
  factory _$CounsellingSessionCopyWith(_CounsellingSession value, $Res Function(_CounsellingSession) _then) = __$CounsellingSessionCopyWithImpl;
@override @useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String kind,@JsonKey(name: 'kind_label') String kindLabel, String status,@JsonKey(name: 'status_label') String statusLabel, String topic,@JsonKey(name: 'scheduled_at') String? scheduledAt, String place,@JsonKey(name: 'held_on') String? heldOn, String? counsellor,@JsonKey(name: 'student_note') String studentNote,@JsonKey(name: 'private_note') String? privateNote,@JsonKey(name: 'private_hidden') bool privateHidden,@JsonKey(name: 'follow_up_on') String? followUpOn,@JsonKey(name: 'cancel_reason') String cancelReason,@JsonKey(name: 'duration_minutes') int durationMinutes,@JsonKey(name: 'excuse_problem') String? excuseProblem, SessionCan can,@JsonKey(name: 'editable_until') String? editableUntil,@JsonKey(name: 'excused_classes') List<String> excusedClasses, List<SessionLogEntry> log, List<NoteShareRow> shares, List<Commitment> commitments
});


@override $SessionCanCopyWith<$Res> get can;

}
/// @nodoc
class __$CounsellingSessionCopyWithImpl<$Res>
    implements _$CounsellingSessionCopyWith<$Res> {
  __$CounsellingSessionCopyWithImpl(this._self, this._then);

  final _CounsellingSession _self;
  final $Res Function(_CounsellingSession) _then;

/// Create a copy of CounsellingSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? kind = null,Object? kindLabel = null,Object? status = null,Object? statusLabel = null,Object? topic = null,Object? scheduledAt = freezed,Object? place = null,Object? heldOn = freezed,Object? counsellor = freezed,Object? studentNote = null,Object? privateNote = freezed,Object? privateHidden = null,Object? followUpOn = freezed,Object? cancelReason = null,Object? durationMinutes = null,Object? excuseProblem = freezed,Object? can = null,Object? editableUntil = freezed,Object? excusedClasses = null,Object? log = null,Object? shares = null,Object? commitments = null,}) {
  return _then(_CounsellingSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as String?,counsellor: freezed == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String?,studentNote: null == studentNote ? _self.studentNote : studentNote // ignore: cast_nullable_to_non_nullable
as String,privateNote: freezed == privateNote ? _self.privateNote : privateNote // ignore: cast_nullable_to_non_nullable
as String?,privateHidden: null == privateHidden ? _self.privateHidden : privateHidden // ignore: cast_nullable_to_non_nullable
as bool,followUpOn: freezed == followUpOn ? _self.followUpOn : followUpOn // ignore: cast_nullable_to_non_nullable
as String?,cancelReason: null == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,excuseProblem: freezed == excuseProblem ? _self.excuseProblem : excuseProblem // ignore: cast_nullable_to_non_nullable
as String?,can: null == can ? _self.can : can // ignore: cast_nullable_to_non_nullable
as SessionCan,editableUntil: freezed == editableUntil ? _self.editableUntil : editableUntil // ignore: cast_nullable_to_non_nullable
as String?,excusedClasses: null == excusedClasses ? _self._excusedClasses : excusedClasses // ignore: cast_nullable_to_non_nullable
as List<String>,log: null == log ? _self._log : log // ignore: cast_nullable_to_non_nullable
as List<SessionLogEntry>,shares: null == shares ? _self._shares : shares // ignore: cast_nullable_to_non_nullable
as List<NoteShareRow>,commitments: null == commitments ? _self._commitments : commitments // ignore: cast_nullable_to_non_nullable
as List<Commitment>,
  ));
}

/// Create a copy of CounsellingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCanCopyWith<$Res> get can {
  
  return $SessionCanCopyWith<$Res>(_self.can, (value) {
    return _then(_self.copyWith(can: value));
  });
}
}


/// @nodoc
mixin _$SessionList {

 List<CounsellingSession> get sessions;@JsonKey(name: 'can_log') bool get canLog;
/// Create a copy of SessionList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionListCopyWith<SessionList> get copyWith => _$SessionListCopyWithImpl<SessionList>(this as SessionList, _$identity);

  /// Serializes this SessionList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionList&&const DeepCollectionEquality().equals(other.sessions, _this.sessions)&&(identical(other.canLog, _this.canLog) || other.canLog == _this.canLog));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.sessions),_this.canLog);
}

@override
String toString() {
  final _this = this as SessionList;
  return 'SessionList(sessions: ${_this.sessions}, canLog: ${_this.canLog})';
}


}

/// @nodoc
abstract mixin class $SessionListCopyWith<$Res>  {
  factory $SessionListCopyWith(SessionList value, $Res Function(SessionList) _then) = _$SessionListCopyWithImpl;
@useResult
$Res call({
 List<CounsellingSession> sessions,@JsonKey(name: 'can_log') bool canLog
});




}
/// @nodoc
class _$SessionListCopyWithImpl<$Res>
    implements $SessionListCopyWith<$Res> {
  _$SessionListCopyWithImpl(this._self, this._then);

  final SessionList _self;
  final $Res Function(SessionList) _then;

/// Create a copy of SessionList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessions = null,Object? canLog = null,}) {
  return _then(SessionList(
sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<CounsellingSession>,canLog: null == canLog ? _self.canLog : canLog // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionList].
extension SessionListPatterns on SessionList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionList value)  $default,){
final _that = this;
switch (_that) {
case _SessionList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionList value)?  $default,){
final _that = this;
switch (_that) {
case _SessionList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CounsellingSession> sessions, @JsonKey(name: 'can_log')  bool canLog)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionList() when $default != null:
return $default(_that.sessions,_that.canLog);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CounsellingSession> sessions, @JsonKey(name: 'can_log')  bool canLog)  $default,) {final _that = this;
switch (_that) {
case _SessionList():
return $default(_that.sessions,_that.canLog);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CounsellingSession> sessions, @JsonKey(name: 'can_log')  bool canLog)?  $default,) {final _that = this;
switch (_that) {
case _SessionList() when $default != null:
return $default(_that.sessions,_that.canLog);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionList implements SessionList {
  const _SessionList({ List<CounsellingSession> sessions = const <CounsellingSession>[], @JsonKey(name: 'can_log') this.canLog = false}): _sessions = sessions;
  factory _SessionList.fromJson(Map<String, dynamic> json) => _$SessionListFromJson(json);

 final  List<CounsellingSession> _sessions;
@override@JsonKey() List<CounsellingSession> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

@override@JsonKey(name: 'can_log') final  bool canLog;

/// Create a copy of SessionList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionListCopyWith<_SessionList> get copyWith => __$SessionListCopyWithImpl<_SessionList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionList&&const DeepCollectionEquality().equals(other.sessions, _sessions)&&(identical(other.canLog, canLog) || other.canLog == canLog));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_sessions),canLog);
}

@override
String toString() {
    return 'SessionList(sessions: $sessions, canLog: $canLog)';
}


}

/// @nodoc
abstract mixin class _$SessionListCopyWith<$Res> implements $SessionListCopyWith<$Res> {
  factory _$SessionListCopyWith(_SessionList value, $Res Function(_SessionList) _then) = __$SessionListCopyWithImpl;
@override @useResult
$Res call({
 List<CounsellingSession> sessions,@JsonKey(name: 'can_log') bool canLog
});




}
/// @nodoc
class __$SessionListCopyWithImpl<$Res>
    implements _$SessionListCopyWith<$Res> {
  __$SessionListCopyWithImpl(this._self, this._then);

  final _SessionList _self;
  final $Res Function(_SessionList) _then;

/// Create a copy of SessionList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessions = null,Object? canLog = null,}) {
  return _then(_SessionList(
sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<CounsellingSession>,canLog: null == canLog ? _self.canLog : canLog // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
