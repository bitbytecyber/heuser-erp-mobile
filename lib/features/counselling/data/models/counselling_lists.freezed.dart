// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'counselling_lists.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PortalFreeze {

 int get id; int get student;@JsonKey(name: 'student_name') String get studentName;@JsonKey(name: 'std_id') String get stdId; String get reason;@JsonKey(name: 'frozen_by') String? get frozenBy; String? get since;@JsonKey(name: 'review_on') String? get reviewOn;@JsonKey(name: 'lifted_at') String? get liftedAt;@JsonKey(name: 'lifted_by') String? get liftedBy;@JsonKey(name: 'lift_note') String get liftNote;
/// Create a copy of PortalFreeze
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalFreezeCopyWith<PortalFreeze> get copyWith => _$PortalFreezeCopyWithImpl<PortalFreeze>(this as PortalFreeze, _$identity);

  /// Serializes this PortalFreeze to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalFreeze;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalFreeze&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.frozenBy, _this.frozenBy) || other.frozenBy == _this.frozenBy)&&(identical(other.since, _this.since) || other.since == _this.since)&&(identical(other.reviewOn, _this.reviewOn) || other.reviewOn == _this.reviewOn)&&(identical(other.liftedAt, _this.liftedAt) || other.liftedAt == _this.liftedAt)&&(identical(other.liftedBy, _this.liftedBy) || other.liftedBy == _this.liftedBy)&&(identical(other.liftNote, _this.liftNote) || other.liftNote == _this.liftNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalFreeze;
  return Object.hash(runtimeType,_this.id,_this.student,_this.studentName,_this.stdId,_this.reason,_this.frozenBy,_this.since,_this.reviewOn,_this.liftedAt,_this.liftedBy,_this.liftNote);
}

@override
String toString() {
  final _this = this as PortalFreeze;
  return 'PortalFreeze(id: ${_this.id}, student: ${_this.student}, studentName: ${_this.studentName}, stdId: ${_this.stdId}, reason: ${_this.reason}, frozenBy: ${_this.frozenBy}, since: ${_this.since}, reviewOn: ${_this.reviewOn}, liftedAt: ${_this.liftedAt}, liftedBy: ${_this.liftedBy}, liftNote: ${_this.liftNote})';
}


}

/// @nodoc
abstract mixin class $PortalFreezeCopyWith<$Res>  {
  factory $PortalFreezeCopyWith(PortalFreeze value, $Res Function(PortalFreeze) _then) = _$PortalFreezeCopyWithImpl;
@useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String reason,@JsonKey(name: 'frozen_by') String? frozenBy, String? since,@JsonKey(name: 'review_on') String? reviewOn,@JsonKey(name: 'lifted_at') String? liftedAt,@JsonKey(name: 'lifted_by') String? liftedBy,@JsonKey(name: 'lift_note') String liftNote
});




}
/// @nodoc
class _$PortalFreezeCopyWithImpl<$Res>
    implements $PortalFreezeCopyWith<$Res> {
  _$PortalFreezeCopyWithImpl(this._self, this._then);

  final PortalFreeze _self;
  final $Res Function(PortalFreeze) _then;

/// Create a copy of PortalFreeze
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? reason = null,Object? frozenBy = freezed,Object? since = freezed,Object? reviewOn = freezed,Object? liftedAt = freezed,Object? liftedBy = freezed,Object? liftNote = null,}) {
  return _then(PortalFreeze(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,frozenBy: freezed == frozenBy ? _self.frozenBy : frozenBy // ignore: cast_nullable_to_non_nullable
as String?,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,reviewOn: freezed == reviewOn ? _self.reviewOn : reviewOn // ignore: cast_nullable_to_non_nullable
as String?,liftedAt: freezed == liftedAt ? _self.liftedAt : liftedAt // ignore: cast_nullable_to_non_nullable
as String?,liftedBy: freezed == liftedBy ? _self.liftedBy : liftedBy // ignore: cast_nullable_to_non_nullable
as String?,liftNote: null == liftNote ? _self.liftNote : liftNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PortalFreeze].
extension PortalFreezePatterns on PortalFreeze {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalFreeze value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalFreeze() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalFreeze value)  $default,){
final _that = this;
switch (_that) {
case _PortalFreeze():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalFreeze value)?  $default,){
final _that = this;
switch (_that) {
case _PortalFreeze() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String reason, @JsonKey(name: 'frozen_by')  String? frozenBy,  String? since, @JsonKey(name: 'review_on')  String? reviewOn, @JsonKey(name: 'lifted_at')  String? liftedAt, @JsonKey(name: 'lifted_by')  String? liftedBy, @JsonKey(name: 'lift_note')  String liftNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalFreeze() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.reason,_that.frozenBy,_that.since,_that.reviewOn,_that.liftedAt,_that.liftedBy,_that.liftNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String reason, @JsonKey(name: 'frozen_by')  String? frozenBy,  String? since, @JsonKey(name: 'review_on')  String? reviewOn, @JsonKey(name: 'lifted_at')  String? liftedAt, @JsonKey(name: 'lifted_by')  String? liftedBy, @JsonKey(name: 'lift_note')  String liftNote)  $default,) {final _that = this;
switch (_that) {
case _PortalFreeze():
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.reason,_that.frozenBy,_that.since,_that.reviewOn,_that.liftedAt,_that.liftedBy,_that.liftNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String reason, @JsonKey(name: 'frozen_by')  String? frozenBy,  String? since, @JsonKey(name: 'review_on')  String? reviewOn, @JsonKey(name: 'lifted_at')  String? liftedAt, @JsonKey(name: 'lifted_by')  String? liftedBy, @JsonKey(name: 'lift_note')  String liftNote)?  $default,) {final _that = this;
switch (_that) {
case _PortalFreeze() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.reason,_that.frozenBy,_that.since,_that.reviewOn,_that.liftedAt,_that.liftedBy,_that.liftNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalFreeze extends PortalFreeze {
  const _PortalFreeze({required this.id, this.student = 0, @JsonKey(name: 'student_name') this.studentName = '', @JsonKey(name: 'std_id') this.stdId = '', this.reason = '', @JsonKey(name: 'frozen_by') this.frozenBy, this.since, @JsonKey(name: 'review_on') this.reviewOn, @JsonKey(name: 'lifted_at') this.liftedAt, @JsonKey(name: 'lifted_by') this.liftedBy, @JsonKey(name: 'lift_note') this.liftNote = ''}): super._();
  factory _PortalFreeze.fromJson(Map<String, dynamic> json) => _$PortalFreezeFromJson(json);

@override final  int id;
@override@JsonKey() final  int student;
@override@JsonKey(name: 'student_name') final  String studentName;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey() final  String reason;
@override@JsonKey(name: 'frozen_by') final  String? frozenBy;
@override final  String? since;
@override@JsonKey(name: 'review_on') final  String? reviewOn;
@override@JsonKey(name: 'lifted_at') final  String? liftedAt;
@override@JsonKey(name: 'lifted_by') final  String? liftedBy;
@override@JsonKey(name: 'lift_note') final  String liftNote;

/// Create a copy of PortalFreeze
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalFreezeCopyWith<_PortalFreeze> get copyWith => __$PortalFreezeCopyWithImpl<_PortalFreeze>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalFreezeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalFreeze&&(identical(other.id, id) || other.id == id)&&(identical(other.student, student) || other.student == student)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.frozenBy, frozenBy) || other.frozenBy == frozenBy)&&(identical(other.since, since) || other.since == since)&&(identical(other.reviewOn, reviewOn) || other.reviewOn == reviewOn)&&(identical(other.liftedAt, liftedAt) || other.liftedAt == liftedAt)&&(identical(other.liftedBy, liftedBy) || other.liftedBy == liftedBy)&&(identical(other.liftNote, liftNote) || other.liftNote == liftNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,student,studentName,stdId,reason,frozenBy,since,reviewOn,liftedAt,liftedBy,liftNote);
}

@override
String toString() {
    return 'PortalFreeze(id: $id, student: $student, studentName: $studentName, stdId: $stdId, reason: $reason, frozenBy: $frozenBy, since: $since, reviewOn: $reviewOn, liftedAt: $liftedAt, liftedBy: $liftedBy, liftNote: $liftNote)';
}


}

/// @nodoc
abstract mixin class _$PortalFreezeCopyWith<$Res> implements $PortalFreezeCopyWith<$Res> {
  factory _$PortalFreezeCopyWith(_PortalFreeze value, $Res Function(_PortalFreeze) _then) = __$PortalFreezeCopyWithImpl;
@override @useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String reason,@JsonKey(name: 'frozen_by') String? frozenBy, String? since,@JsonKey(name: 'review_on') String? reviewOn,@JsonKey(name: 'lifted_at') String? liftedAt,@JsonKey(name: 'lifted_by') String? liftedBy,@JsonKey(name: 'lift_note') String liftNote
});




}
/// @nodoc
class __$PortalFreezeCopyWithImpl<$Res>
    implements _$PortalFreezeCopyWith<$Res> {
  __$PortalFreezeCopyWithImpl(this._self, this._then);

  final _PortalFreeze _self;
  final $Res Function(_PortalFreeze) _then;

/// Create a copy of PortalFreeze
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? reason = null,Object? frozenBy = freezed,Object? since = freezed,Object? reviewOn = freezed,Object? liftedAt = freezed,Object? liftedBy = freezed,Object? liftNote = null,}) {
  return _then(_PortalFreeze(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,frozenBy: freezed == frozenBy ? _self.frozenBy : frozenBy // ignore: cast_nullable_to_non_nullable
as String?,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,reviewOn: freezed == reviewOn ? _self.reviewOn : reviewOn // ignore: cast_nullable_to_non_nullable
as String?,liftedAt: freezed == liftedAt ? _self.liftedAt : liftedAt // ignore: cast_nullable_to_non_nullable
as String?,liftedBy: freezed == liftedBy ? _self.liftedBy : liftedBy // ignore: cast_nullable_to_non_nullable
as String?,liftNote: null == liftNote ? _self.liftNote : liftNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FreezeList {

 List<PortalFreeze> get freezes;
/// Create a copy of FreezeList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FreezeListCopyWith<FreezeList> get copyWith => _$FreezeListCopyWithImpl<FreezeList>(this as FreezeList, _$identity);

  /// Serializes this FreezeList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FreezeList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreezeList&&const DeepCollectionEquality().equals(other.freezes, _this.freezes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FreezeList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.freezes));
}

@override
String toString() {
  final _this = this as FreezeList;
  return 'FreezeList(freezes: ${_this.freezes})';
}


}

/// @nodoc
abstract mixin class $FreezeListCopyWith<$Res>  {
  factory $FreezeListCopyWith(FreezeList value, $Res Function(FreezeList) _then) = _$FreezeListCopyWithImpl;
@useResult
$Res call({
 List<PortalFreeze> freezes
});




}
/// @nodoc
class _$FreezeListCopyWithImpl<$Res>
    implements $FreezeListCopyWith<$Res> {
  _$FreezeListCopyWithImpl(this._self, this._then);

  final FreezeList _self;
  final $Res Function(FreezeList) _then;

/// Create a copy of FreezeList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? freezes = null,}) {
  return _then(FreezeList(
freezes: null == freezes ? _self.freezes : freezes // ignore: cast_nullable_to_non_nullable
as List<PortalFreeze>,
  ));
}

}


/// Adds pattern-matching-related methods to [FreezeList].
extension FreezeListPatterns on FreezeList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FreezeList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FreezeList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FreezeList value)  $default,){
final _that = this;
switch (_that) {
case _FreezeList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FreezeList value)?  $default,){
final _that = this;
switch (_that) {
case _FreezeList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PortalFreeze> freezes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FreezeList() when $default != null:
return $default(_that.freezes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PortalFreeze> freezes)  $default,) {final _that = this;
switch (_that) {
case _FreezeList():
return $default(_that.freezes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PortalFreeze> freezes)?  $default,) {final _that = this;
switch (_that) {
case _FreezeList() when $default != null:
return $default(_that.freezes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FreezeList implements FreezeList {
  const _FreezeList({ List<PortalFreeze> freezes = const <PortalFreeze>[]}): _freezes = freezes;
  factory _FreezeList.fromJson(Map<String, dynamic> json) => _$FreezeListFromJson(json);

 final  List<PortalFreeze> _freezes;
@override@JsonKey() List<PortalFreeze> get freezes {
  if (_freezes is EqualUnmodifiableListView) return _freezes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_freezes);
}


/// Create a copy of FreezeList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FreezeListCopyWith<_FreezeList> get copyWith => __$FreezeListCopyWithImpl<_FreezeList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FreezeListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FreezeList&&const DeepCollectionEquality().equals(other.freezes, _freezes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_freezes));
}

@override
String toString() {
    return 'FreezeList(freezes: $freezes)';
}


}

/// @nodoc
abstract mixin class _$FreezeListCopyWith<$Res> implements $FreezeListCopyWith<$Res> {
  factory _$FreezeListCopyWith(_FreezeList value, $Res Function(_FreezeList) _then) = __$FreezeListCopyWithImpl;
@override @useResult
$Res call({
 List<PortalFreeze> freezes
});




}
/// @nodoc
class __$FreezeListCopyWithImpl<$Res>
    implements _$FreezeListCopyWith<$Res> {
  __$FreezeListCopyWithImpl(this._self, this._then);

  final _FreezeList _self;
  final $Res Function(_FreezeList) _then;

/// Create a copy of FreezeList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? freezes = null,}) {
  return _then(_FreezeList(
freezes: null == freezes ? _self._freezes : freezes // ignore: cast_nullable_to_non_nullable
as List<PortalFreeze>,
  ));
}


}


/// @nodoc
mixin _$Recommendation {

 int get id; int get student;@JsonKey(name: 'student_name') String get studentName;@JsonKey(name: 'std_id') String get stdId; String get wants;@JsonKey(name: 'wants_label') String get wantsLabel; String get reason; String? get by; String? get at; String get outcome;@JsonKey(name: 'outcome_label') String get outcomeLabel;@JsonKey(name: 'decline_note') String get declineNote;@JsonKey(name: 'decided_by') String? get decidedBy;@JsonKey(name: 'decided_at') String? get decidedAt;
/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendationCopyWith<Recommendation> get copyWith => _$RecommendationCopyWithImpl<Recommendation>(this as Recommendation, _$identity);

  /// Serializes this Recommendation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Recommendation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Recommendation&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.wants, _this.wants) || other.wants == _this.wants)&&(identical(other.wantsLabel, _this.wantsLabel) || other.wantsLabel == _this.wantsLabel)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.by, _this.by) || other.by == _this.by)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.outcomeLabel, _this.outcomeLabel) || other.outcomeLabel == _this.outcomeLabel)&&(identical(other.declineNote, _this.declineNote) || other.declineNote == _this.declineNote)&&(identical(other.decidedBy, _this.decidedBy) || other.decidedBy == _this.decidedBy)&&(identical(other.decidedAt, _this.decidedAt) || other.decidedAt == _this.decidedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Recommendation;
  return Object.hash(runtimeType,_this.id,_this.student,_this.studentName,_this.stdId,_this.wants,_this.wantsLabel,_this.reason,_this.by,_this.at,_this.outcome,_this.outcomeLabel,_this.declineNote,_this.decidedBy,_this.decidedAt);
}

@override
String toString() {
  final _this = this as Recommendation;
  return 'Recommendation(id: ${_this.id}, student: ${_this.student}, studentName: ${_this.studentName}, stdId: ${_this.stdId}, wants: ${_this.wants}, wantsLabel: ${_this.wantsLabel}, reason: ${_this.reason}, by: ${_this.by}, at: ${_this.at}, outcome: ${_this.outcome}, outcomeLabel: ${_this.outcomeLabel}, declineNote: ${_this.declineNote}, decidedBy: ${_this.decidedBy}, decidedAt: ${_this.decidedAt})';
}


}

/// @nodoc
abstract mixin class $RecommendationCopyWith<$Res>  {
  factory $RecommendationCopyWith(Recommendation value, $Res Function(Recommendation) _then) = _$RecommendationCopyWithImpl;
@useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String wants,@JsonKey(name: 'wants_label') String wantsLabel, String reason, String? by, String? at, String outcome,@JsonKey(name: 'outcome_label') String outcomeLabel,@JsonKey(name: 'decline_note') String declineNote,@JsonKey(name: 'decided_by') String? decidedBy,@JsonKey(name: 'decided_at') String? decidedAt
});




}
/// @nodoc
class _$RecommendationCopyWithImpl<$Res>
    implements $RecommendationCopyWith<$Res> {
  _$RecommendationCopyWithImpl(this._self, this._then);

  final Recommendation _self;
  final $Res Function(Recommendation) _then;

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? wants = null,Object? wantsLabel = null,Object? reason = null,Object? by = freezed,Object? at = freezed,Object? outcome = null,Object? outcomeLabel = null,Object? declineNote = null,Object? decidedBy = freezed,Object? decidedAt = freezed,}) {
  return _then(Recommendation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,wants: null == wants ? _self.wants : wants // ignore: cast_nullable_to_non_nullable
as String,wantsLabel: null == wantsLabel ? _self.wantsLabel : wantsLabel // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,by: freezed == by ? _self.by : by // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,outcomeLabel: null == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String,declineNote: null == declineNote ? _self.declineNote : declineNote // ignore: cast_nullable_to_non_nullable
as String,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Recommendation].
extension RecommendationPatterns on Recommendation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Recommendation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Recommendation value)  $default,){
final _that = this;
switch (_that) {
case _Recommendation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Recommendation value)?  $default,){
final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String wants, @JsonKey(name: 'wants_label')  String wantsLabel,  String reason,  String? by,  String? at,  String outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel, @JsonKey(name: 'decline_note')  String declineNote, @JsonKey(name: 'decided_by')  String? decidedBy, @JsonKey(name: 'decided_at')  String? decidedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.wants,_that.wantsLabel,_that.reason,_that.by,_that.at,_that.outcome,_that.outcomeLabel,_that.declineNote,_that.decidedBy,_that.decidedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String wants, @JsonKey(name: 'wants_label')  String wantsLabel,  String reason,  String? by,  String? at,  String outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel, @JsonKey(name: 'decline_note')  String declineNote, @JsonKey(name: 'decided_by')  String? decidedBy, @JsonKey(name: 'decided_at')  String? decidedAt)  $default,) {final _that = this;
switch (_that) {
case _Recommendation():
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.wants,_that.wantsLabel,_that.reason,_that.by,_that.at,_that.outcome,_that.outcomeLabel,_that.declineNote,_that.decidedBy,_that.decidedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId,  String wants, @JsonKey(name: 'wants_label')  String wantsLabel,  String reason,  String? by,  String? at,  String outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel, @JsonKey(name: 'decline_note')  String declineNote, @JsonKey(name: 'decided_by')  String? decidedBy, @JsonKey(name: 'decided_at')  String? decidedAt)?  $default,) {final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.wants,_that.wantsLabel,_that.reason,_that.by,_that.at,_that.outcome,_that.outcomeLabel,_that.declineNote,_that.decidedBy,_that.decidedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Recommendation extends Recommendation {
  const _Recommendation({required this.id, this.student = 0, @JsonKey(name: 'student_name') this.studentName = '', @JsonKey(name: 'std_id') this.stdId = '', this.wants = 'probation', @JsonKey(name: 'wants_label') this.wantsLabel = '', this.reason = '', this.by, this.at, this.outcome = 'open', @JsonKey(name: 'outcome_label') this.outcomeLabel = '', @JsonKey(name: 'decline_note') this.declineNote = '', @JsonKey(name: 'decided_by') this.decidedBy, @JsonKey(name: 'decided_at') this.decidedAt}): super._();
  factory _Recommendation.fromJson(Map<String, dynamic> json) => _$RecommendationFromJson(json);

@override final  int id;
@override@JsonKey() final  int student;
@override@JsonKey(name: 'student_name') final  String studentName;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey() final  String wants;
@override@JsonKey(name: 'wants_label') final  String wantsLabel;
@override@JsonKey() final  String reason;
@override final  String? by;
@override final  String? at;
@override@JsonKey() final  String outcome;
@override@JsonKey(name: 'outcome_label') final  String outcomeLabel;
@override@JsonKey(name: 'decline_note') final  String declineNote;
@override@JsonKey(name: 'decided_by') final  String? decidedBy;
@override@JsonKey(name: 'decided_at') final  String? decidedAt;

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendationCopyWith<_Recommendation> get copyWith => __$RecommendationCopyWithImpl<_Recommendation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecommendationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Recommendation&&(identical(other.id, id) || other.id == id)&&(identical(other.student, student) || other.student == student)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.wants, wants) || other.wants == wants)&&(identical(other.wantsLabel, wantsLabel) || other.wantsLabel == wantsLabel)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.by, by) || other.by == by)&&(identical(other.at, at) || other.at == at)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.outcomeLabel, outcomeLabel) || other.outcomeLabel == outcomeLabel)&&(identical(other.declineNote, declineNote) || other.declineNote == declineNote)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,student,studentName,stdId,wants,wantsLabel,reason,by,at,outcome,outcomeLabel,declineNote,decidedBy,decidedAt);
}

@override
String toString() {
    return 'Recommendation(id: $id, student: $student, studentName: $studentName, stdId: $stdId, wants: $wants, wantsLabel: $wantsLabel, reason: $reason, by: $by, at: $at, outcome: $outcome, outcomeLabel: $outcomeLabel, declineNote: $declineNote, decidedBy: $decidedBy, decidedAt: $decidedAt)';
}


}

/// @nodoc
abstract mixin class _$RecommendationCopyWith<$Res> implements $RecommendationCopyWith<$Res> {
  factory _$RecommendationCopyWith(_Recommendation value, $Res Function(_Recommendation) _then) = __$RecommendationCopyWithImpl;
@override @useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId, String wants,@JsonKey(name: 'wants_label') String wantsLabel, String reason, String? by, String? at, String outcome,@JsonKey(name: 'outcome_label') String outcomeLabel,@JsonKey(name: 'decline_note') String declineNote,@JsonKey(name: 'decided_by') String? decidedBy,@JsonKey(name: 'decided_at') String? decidedAt
});




}
/// @nodoc
class __$RecommendationCopyWithImpl<$Res>
    implements _$RecommendationCopyWith<$Res> {
  __$RecommendationCopyWithImpl(this._self, this._then);

  final _Recommendation _self;
  final $Res Function(_Recommendation) _then;

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? wants = null,Object? wantsLabel = null,Object? reason = null,Object? by = freezed,Object? at = freezed,Object? outcome = null,Object? outcomeLabel = null,Object? declineNote = null,Object? decidedBy = freezed,Object? decidedAt = freezed,}) {
  return _then(_Recommendation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,wants: null == wants ? _self.wants : wants // ignore: cast_nullable_to_non_nullable
as String,wantsLabel: null == wantsLabel ? _self.wantsLabel : wantsLabel // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,by: freezed == by ? _self.by : by // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,outcomeLabel: null == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String,declineNote: null == declineNote ? _self.declineNote : declineNote // ignore: cast_nullable_to_non_nullable
as String,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RecommendationList {

@JsonKey(name: 'can_decide') bool get canDecide; List<Recommendation> get recommendations;
/// Create a copy of RecommendationList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendationListCopyWith<RecommendationList> get copyWith => _$RecommendationListCopyWithImpl<RecommendationList>(this as RecommendationList, _$identity);

  /// Serializes this RecommendationList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecommendationList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecommendationList&&(identical(other.canDecide, _this.canDecide) || other.canDecide == _this.canDecide)&&const DeepCollectionEquality().equals(other.recommendations, _this.recommendations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecommendationList;
  return Object.hash(runtimeType,_this.canDecide,const DeepCollectionEquality().hash(_this.recommendations));
}

@override
String toString() {
  final _this = this as RecommendationList;
  return 'RecommendationList(canDecide: ${_this.canDecide}, recommendations: ${_this.recommendations})';
}


}

/// @nodoc
abstract mixin class $RecommendationListCopyWith<$Res>  {
  factory $RecommendationListCopyWith(RecommendationList value, $Res Function(RecommendationList) _then) = _$RecommendationListCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'can_decide') bool canDecide, List<Recommendation> recommendations
});




}
/// @nodoc
class _$RecommendationListCopyWithImpl<$Res>
    implements $RecommendationListCopyWith<$Res> {
  _$RecommendationListCopyWithImpl(this._self, this._then);

  final RecommendationList _self;
  final $Res Function(RecommendationList) _then;

/// Create a copy of RecommendationList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? canDecide = null,Object? recommendations = null,}) {
  return _then(RecommendationList(
canDecide: null == canDecide ? _self.canDecide : canDecide // ignore: cast_nullable_to_non_nullable
as bool,recommendations: null == recommendations ? _self.recommendations : recommendations // ignore: cast_nullable_to_non_nullable
as List<Recommendation>,
  ));
}

}


/// Adds pattern-matching-related methods to [RecommendationList].
extension RecommendationListPatterns on RecommendationList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecommendationList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecommendationList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecommendationList value)  $default,){
final _that = this;
switch (_that) {
case _RecommendationList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecommendationList value)?  $default,){
final _that = this;
switch (_that) {
case _RecommendationList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'can_decide')  bool canDecide,  List<Recommendation> recommendations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecommendationList() when $default != null:
return $default(_that.canDecide,_that.recommendations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'can_decide')  bool canDecide,  List<Recommendation> recommendations)  $default,) {final _that = this;
switch (_that) {
case _RecommendationList():
return $default(_that.canDecide,_that.recommendations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'can_decide')  bool canDecide,  List<Recommendation> recommendations)?  $default,) {final _that = this;
switch (_that) {
case _RecommendationList() when $default != null:
return $default(_that.canDecide,_that.recommendations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecommendationList implements RecommendationList {
  const _RecommendationList({@JsonKey(name: 'can_decide') this.canDecide = false,  List<Recommendation> recommendations = const <Recommendation>[]}): _recommendations = recommendations;
  factory _RecommendationList.fromJson(Map<String, dynamic> json) => _$RecommendationListFromJson(json);

@override@JsonKey(name: 'can_decide') final  bool canDecide;
 final  List<Recommendation> _recommendations;
@override@JsonKey() List<Recommendation> get recommendations {
  if (_recommendations is EqualUnmodifiableListView) return _recommendations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommendations);
}


/// Create a copy of RecommendationList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendationListCopyWith<_RecommendationList> get copyWith => __$RecommendationListCopyWithImpl<_RecommendationList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecommendationListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecommendationList&&(identical(other.canDecide, canDecide) || other.canDecide == canDecide)&&const DeepCollectionEquality().equals(other.recommendations, _recommendations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,canDecide,const DeepCollectionEquality().hash(_recommendations));
}

@override
String toString() {
    return 'RecommendationList(canDecide: $canDecide, recommendations: $recommendations)';
}


}

/// @nodoc
abstract mixin class _$RecommendationListCopyWith<$Res> implements $RecommendationListCopyWith<$Res> {
  factory _$RecommendationListCopyWith(_RecommendationList value, $Res Function(_RecommendationList) _then) = __$RecommendationListCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'can_decide') bool canDecide, List<Recommendation> recommendations
});




}
/// @nodoc
class __$RecommendationListCopyWithImpl<$Res>
    implements _$RecommendationListCopyWith<$Res> {
  __$RecommendationListCopyWithImpl(this._self, this._then);

  final _RecommendationList _self;
  final $Res Function(_RecommendationList) _then;

/// Create a copy of RecommendationList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? canDecide = null,Object? recommendations = null,}) {
  return _then(_RecommendationList(
canDecide: null == canDecide ? _self.canDecide : canDecide // ignore: cast_nullable_to_non_nullable
as bool,recommendations: null == recommendations ? _self._recommendations : recommendations // ignore: cast_nullable_to_non_nullable
as List<Recommendation>,
  ));
}


}


/// @nodoc
mixin _$SharedNote {

 int get id; int get student;@JsonKey(name: 'student_name') String get studentName;@JsonKey(name: 'std_id') String get stdId;@JsonKey(name: 'kind_label') String get kindLabel; String get topic;@JsonKey(name: 'held_on') String? get heldOn; String? get counsellor;@JsonKey(name: 'private_note') String get privateNote;@JsonKey(name: 'student_note') String get studentNote;
/// Create a copy of SharedNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedNoteCopyWith<SharedNote> get copyWith => _$SharedNoteCopyWithImpl<SharedNote>(this as SharedNote, _$identity);

  /// Serializes this SharedNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SharedNote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedNote&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.kindLabel, _this.kindLabel) || other.kindLabel == _this.kindLabel)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.heldOn, _this.heldOn) || other.heldOn == _this.heldOn)&&(identical(other.counsellor, _this.counsellor) || other.counsellor == _this.counsellor)&&(identical(other.privateNote, _this.privateNote) || other.privateNote == _this.privateNote)&&(identical(other.studentNote, _this.studentNote) || other.studentNote == _this.studentNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SharedNote;
  return Object.hash(runtimeType,_this.id,_this.student,_this.studentName,_this.stdId,_this.kindLabel,_this.topic,_this.heldOn,_this.counsellor,_this.privateNote,_this.studentNote);
}

@override
String toString() {
  final _this = this as SharedNote;
  return 'SharedNote(id: ${_this.id}, student: ${_this.student}, studentName: ${_this.studentName}, stdId: ${_this.stdId}, kindLabel: ${_this.kindLabel}, topic: ${_this.topic}, heldOn: ${_this.heldOn}, counsellor: ${_this.counsellor}, privateNote: ${_this.privateNote}, studentNote: ${_this.studentNote})';
}


}

/// @nodoc
abstract mixin class $SharedNoteCopyWith<$Res>  {
  factory $SharedNoteCopyWith(SharedNote value, $Res Function(SharedNote) _then) = _$SharedNoteCopyWithImpl;
@useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'kind_label') String kindLabel, String topic,@JsonKey(name: 'held_on') String? heldOn, String? counsellor,@JsonKey(name: 'private_note') String privateNote,@JsonKey(name: 'student_note') String studentNote
});




}
/// @nodoc
class _$SharedNoteCopyWithImpl<$Res>
    implements $SharedNoteCopyWith<$Res> {
  _$SharedNoteCopyWithImpl(this._self, this._then);

  final SharedNote _self;
  final $Res Function(SharedNote) _then;

/// Create a copy of SharedNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? kindLabel = null,Object? topic = null,Object? heldOn = freezed,Object? counsellor = freezed,Object? privateNote = null,Object? studentNote = null,}) {
  return _then(SharedNote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as String?,counsellor: freezed == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String?,privateNote: null == privateNote ? _self.privateNote : privateNote // ignore: cast_nullable_to_non_nullable
as String,studentNote: null == studentNote ? _self.studentNote : studentNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedNote].
extension SharedNotePatterns on SharedNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedNote value)  $default,){
final _that = this;
switch (_that) {
case _SharedNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedNote value)?  $default,){
final _that = this;
switch (_that) {
case _SharedNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'kind_label')  String kindLabel,  String topic, @JsonKey(name: 'held_on')  String? heldOn,  String? counsellor, @JsonKey(name: 'private_note')  String privateNote, @JsonKey(name: 'student_note')  String studentNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedNote() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.kindLabel,_that.topic,_that.heldOn,_that.counsellor,_that.privateNote,_that.studentNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'kind_label')  String kindLabel,  String topic, @JsonKey(name: 'held_on')  String? heldOn,  String? counsellor, @JsonKey(name: 'private_note')  String privateNote, @JsonKey(name: 'student_note')  String studentNote)  $default,) {final _that = this;
switch (_that) {
case _SharedNote():
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.kindLabel,_that.topic,_that.heldOn,_that.counsellor,_that.privateNote,_that.studentNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int student, @JsonKey(name: 'student_name')  String studentName, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'kind_label')  String kindLabel,  String topic, @JsonKey(name: 'held_on')  String? heldOn,  String? counsellor, @JsonKey(name: 'private_note')  String privateNote, @JsonKey(name: 'student_note')  String studentNote)?  $default,) {final _that = this;
switch (_that) {
case _SharedNote() when $default != null:
return $default(_that.id,_that.student,_that.studentName,_that.stdId,_that.kindLabel,_that.topic,_that.heldOn,_that.counsellor,_that.privateNote,_that.studentNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedNote implements SharedNote {
  const _SharedNote({required this.id, this.student = 0, @JsonKey(name: 'student_name') this.studentName = '', @JsonKey(name: 'std_id') this.stdId = '', @JsonKey(name: 'kind_label') this.kindLabel = '', this.topic = '', @JsonKey(name: 'held_on') this.heldOn, this.counsellor, @JsonKey(name: 'private_note') this.privateNote = '', @JsonKey(name: 'student_note') this.studentNote = ''});
  factory _SharedNote.fromJson(Map<String, dynamic> json) => _$SharedNoteFromJson(json);

@override final  int id;
@override@JsonKey() final  int student;
@override@JsonKey(name: 'student_name') final  String studentName;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey(name: 'kind_label') final  String kindLabel;
@override@JsonKey() final  String topic;
@override@JsonKey(name: 'held_on') final  String? heldOn;
@override final  String? counsellor;
@override@JsonKey(name: 'private_note') final  String privateNote;
@override@JsonKey(name: 'student_note') final  String studentNote;

/// Create a copy of SharedNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedNoteCopyWith<_SharedNote> get copyWith => __$SharedNoteCopyWithImpl<_SharedNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedNoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedNote&&(identical(other.id, id) || other.id == id)&&(identical(other.student, student) || other.student == student)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.kindLabel, kindLabel) || other.kindLabel == kindLabel)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.heldOn, heldOn) || other.heldOn == heldOn)&&(identical(other.counsellor, counsellor) || other.counsellor == counsellor)&&(identical(other.privateNote, privateNote) || other.privateNote == privateNote)&&(identical(other.studentNote, studentNote) || other.studentNote == studentNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,student,studentName,stdId,kindLabel,topic,heldOn,counsellor,privateNote,studentNote);
}

@override
String toString() {
    return 'SharedNote(id: $id, student: $student, studentName: $studentName, stdId: $stdId, kindLabel: $kindLabel, topic: $topic, heldOn: $heldOn, counsellor: $counsellor, privateNote: $privateNote, studentNote: $studentNote)';
}


}

/// @nodoc
abstract mixin class _$SharedNoteCopyWith<$Res> implements $SharedNoteCopyWith<$Res> {
  factory _$SharedNoteCopyWith(_SharedNote value, $Res Function(_SharedNote) _then) = __$SharedNoteCopyWithImpl;
@override @useResult
$Res call({
 int id, int student,@JsonKey(name: 'student_name') String studentName,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'kind_label') String kindLabel, String topic,@JsonKey(name: 'held_on') String? heldOn, String? counsellor,@JsonKey(name: 'private_note') String privateNote,@JsonKey(name: 'student_note') String studentNote
});




}
/// @nodoc
class __$SharedNoteCopyWithImpl<$Res>
    implements _$SharedNoteCopyWith<$Res> {
  __$SharedNoteCopyWithImpl(this._self, this._then);

  final _SharedNote _self;
  final $Res Function(_SharedNote) _then;

/// Create a copy of SharedNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? student = null,Object? studentName = null,Object? stdId = null,Object? kindLabel = null,Object? topic = null,Object? heldOn = freezed,Object? counsellor = freezed,Object? privateNote = null,Object? studentNote = null,}) {
  return _then(_SharedNote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,heldOn: freezed == heldOn ? _self.heldOn : heldOn // ignore: cast_nullable_to_non_nullable
as String?,counsellor: freezed == counsellor ? _self.counsellor : counsellor // ignore: cast_nullable_to_non_nullable
as String?,privateNote: null == privateNote ? _self.privateNote : privateNote // ignore: cast_nullable_to_non_nullable
as String,studentNote: null == studentNote ? _self.studentNote : studentNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SharedNotes {

 List<SharedNote> get sessions;
/// Create a copy of SharedNotes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedNotesCopyWith<SharedNotes> get copyWith => _$SharedNotesCopyWithImpl<SharedNotes>(this as SharedNotes, _$identity);

  /// Serializes this SharedNotes to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SharedNotes;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedNotes&&const DeepCollectionEquality().equals(other.sessions, _this.sessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SharedNotes;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.sessions));
}

@override
String toString() {
  final _this = this as SharedNotes;
  return 'SharedNotes(sessions: ${_this.sessions})';
}


}

/// @nodoc
abstract mixin class $SharedNotesCopyWith<$Res>  {
  factory $SharedNotesCopyWith(SharedNotes value, $Res Function(SharedNotes) _then) = _$SharedNotesCopyWithImpl;
@useResult
$Res call({
 List<SharedNote> sessions
});




}
/// @nodoc
class _$SharedNotesCopyWithImpl<$Res>
    implements $SharedNotesCopyWith<$Res> {
  _$SharedNotesCopyWithImpl(this._self, this._then);

  final SharedNotes _self;
  final $Res Function(SharedNotes) _then;

/// Create a copy of SharedNotes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessions = null,}) {
  return _then(SharedNotes(
sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<SharedNote>,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedNotes].
extension SharedNotesPatterns on SharedNotes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedNotes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedNotes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedNotes value)  $default,){
final _that = this;
switch (_that) {
case _SharedNotes():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedNotes value)?  $default,){
final _that = this;
switch (_that) {
case _SharedNotes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SharedNote> sessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedNotes() when $default != null:
return $default(_that.sessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SharedNote> sessions)  $default,) {final _that = this;
switch (_that) {
case _SharedNotes():
return $default(_that.sessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SharedNote> sessions)?  $default,) {final _that = this;
switch (_that) {
case _SharedNotes() when $default != null:
return $default(_that.sessions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedNotes implements SharedNotes {
  const _SharedNotes({ List<SharedNote> sessions = const <SharedNote>[]}): _sessions = sessions;
  factory _SharedNotes.fromJson(Map<String, dynamic> json) => _$SharedNotesFromJson(json);

 final  List<SharedNote> _sessions;
@override@JsonKey() List<SharedNote> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}


/// Create a copy of SharedNotes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedNotesCopyWith<_SharedNotes> get copyWith => __$SharedNotesCopyWithImpl<_SharedNotes>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedNotesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedNotes&&const DeepCollectionEquality().equals(other.sessions, _sessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_sessions));
}

@override
String toString() {
    return 'SharedNotes(sessions: $sessions)';
}


}

/// @nodoc
abstract mixin class _$SharedNotesCopyWith<$Res> implements $SharedNotesCopyWith<$Res> {
  factory _$SharedNotesCopyWith(_SharedNotes value, $Res Function(_SharedNotes) _then) = __$SharedNotesCopyWithImpl;
@override @useResult
$Res call({
 List<SharedNote> sessions
});




}
/// @nodoc
class __$SharedNotesCopyWithImpl<$Res>
    implements _$SharedNotesCopyWith<$Res> {
  __$SharedNotesCopyWithImpl(this._self, this._then);

  final _SharedNotes _self;
  final $Res Function(_SharedNotes) _then;

/// Create a copy of SharedNotes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessions = null,}) {
  return _then(_SharedNotes(
sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<SharedNote>,
  ));
}


}


/// @nodoc
mixin _$ShareTarget {

 int get id; String get name; List<String> get roles;
/// Create a copy of ShareTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareTargetCopyWith<ShareTarget> get copyWith => _$ShareTargetCopyWithImpl<ShareTarget>(this as ShareTarget, _$identity);

  /// Serializes this ShareTarget to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShareTarget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareTarget&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.roles, _this.roles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShareTarget;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.roles));
}

@override
String toString() {
  final _this = this as ShareTarget;
  return 'ShareTarget(id: ${_this.id}, name: ${_this.name}, roles: ${_this.roles})';
}


}

/// @nodoc
abstract mixin class $ShareTargetCopyWith<$Res>  {
  factory $ShareTargetCopyWith(ShareTarget value, $Res Function(ShareTarget) _then) = _$ShareTargetCopyWithImpl;
@useResult
$Res call({
 int id, String name, List<String> roles
});




}
/// @nodoc
class _$ShareTargetCopyWithImpl<$Res>
    implements $ShareTargetCopyWith<$Res> {
  _$ShareTargetCopyWithImpl(this._self, this._then);

  final ShareTarget _self;
  final $Res Function(ShareTarget) _then;

/// Create a copy of ShareTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? roles = null,}) {
  return _then(ShareTarget(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ShareTarget].
extension ShareTargetPatterns on ShareTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShareTarget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShareTarget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShareTarget value)  $default,){
final _that = this;
switch (_that) {
case _ShareTarget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShareTarget value)?  $default,){
final _that = this;
switch (_that) {
case _ShareTarget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  List<String> roles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShareTarget() when $default != null:
return $default(_that.id,_that.name,_that.roles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  List<String> roles)  $default,) {final _that = this;
switch (_that) {
case _ShareTarget():
return $default(_that.id,_that.name,_that.roles);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  List<String> roles)?  $default,) {final _that = this;
switch (_that) {
case _ShareTarget() when $default != null:
return $default(_that.id,_that.name,_that.roles);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShareTarget implements ShareTarget {
  const _ShareTarget({required this.id, this.name = '',  List<String> roles = const <String>[]}): _roles = roles;
  factory _ShareTarget.fromJson(Map<String, dynamic> json) => _$ShareTargetFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
 final  List<String> _roles;
@override@JsonKey() List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}


/// Create a copy of ShareTarget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShareTargetCopyWith<_ShareTarget> get copyWith => __$ShareTargetCopyWithImpl<_ShareTarget>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShareTargetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareTarget&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.roles, _roles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_roles));
}

@override
String toString() {
    return 'ShareTarget(id: $id, name: $name, roles: $roles)';
}


}

/// @nodoc
abstract mixin class _$ShareTargetCopyWith<$Res> implements $ShareTargetCopyWith<$Res> {
  factory _$ShareTargetCopyWith(_ShareTarget value, $Res Function(_ShareTarget) _then) = __$ShareTargetCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, List<String> roles
});




}
/// @nodoc
class __$ShareTargetCopyWithImpl<$Res>
    implements _$ShareTargetCopyWith<$Res> {
  __$ShareTargetCopyWithImpl(this._self, this._then);

  final _ShareTarget _self;
  final $Res Function(_ShareTarget) _then;

/// Create a copy of ShareTarget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? roles = null,}) {
  return _then(_ShareTarget(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ShareOptions {

 List<ShareTarget> get departments; List<ShareTarget> get staff;
/// Create a copy of ShareOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareOptionsCopyWith<ShareOptions> get copyWith => _$ShareOptionsCopyWithImpl<ShareOptions>(this as ShareOptions, _$identity);

  /// Serializes this ShareOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShareOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareOptions&&const DeepCollectionEquality().equals(other.departments, _this.departments)&&const DeepCollectionEquality().equals(other.staff, _this.staff));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShareOptions;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.departments),const DeepCollectionEquality().hash(_this.staff));
}

@override
String toString() {
  final _this = this as ShareOptions;
  return 'ShareOptions(departments: ${_this.departments}, staff: ${_this.staff})';
}


}

/// @nodoc
abstract mixin class $ShareOptionsCopyWith<$Res>  {
  factory $ShareOptionsCopyWith(ShareOptions value, $Res Function(ShareOptions) _then) = _$ShareOptionsCopyWithImpl;
@useResult
$Res call({
 List<ShareTarget> departments, List<ShareTarget> staff
});




}
/// @nodoc
class _$ShareOptionsCopyWithImpl<$Res>
    implements $ShareOptionsCopyWith<$Res> {
  _$ShareOptionsCopyWithImpl(this._self, this._then);

  final ShareOptions _self;
  final $Res Function(ShareOptions) _then;

/// Create a copy of ShareOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? departments = null,Object? staff = null,}) {
  return _then(ShareOptions(
departments: null == departments ? _self.departments : departments // ignore: cast_nullable_to_non_nullable
as List<ShareTarget>,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as List<ShareTarget>,
  ));
}

}


/// Adds pattern-matching-related methods to [ShareOptions].
extension ShareOptionsPatterns on ShareOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShareOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShareOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShareOptions value)  $default,){
final _that = this;
switch (_that) {
case _ShareOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShareOptions value)?  $default,){
final _that = this;
switch (_that) {
case _ShareOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ShareTarget> departments,  List<ShareTarget> staff)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShareOptions() when $default != null:
return $default(_that.departments,_that.staff);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ShareTarget> departments,  List<ShareTarget> staff)  $default,) {final _that = this;
switch (_that) {
case _ShareOptions():
return $default(_that.departments,_that.staff);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ShareTarget> departments,  List<ShareTarget> staff)?  $default,) {final _that = this;
switch (_that) {
case _ShareOptions() when $default != null:
return $default(_that.departments,_that.staff);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShareOptions implements ShareOptions {
  const _ShareOptions({ List<ShareTarget> departments = const <ShareTarget>[],  List<ShareTarget> staff = const <ShareTarget>[]}): _departments = departments,_staff = staff;
  factory _ShareOptions.fromJson(Map<String, dynamic> json) => _$ShareOptionsFromJson(json);

 final  List<ShareTarget> _departments;
@override@JsonKey() List<ShareTarget> get departments {
  if (_departments is EqualUnmodifiableListView) return _departments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_departments);
}

 final  List<ShareTarget> _staff;
@override@JsonKey() List<ShareTarget> get staff {
  if (_staff is EqualUnmodifiableListView) return _staff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staff);
}


/// Create a copy of ShareOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShareOptionsCopyWith<_ShareOptions> get copyWith => __$ShareOptionsCopyWithImpl<_ShareOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShareOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareOptions&&const DeepCollectionEquality().equals(other.departments, _departments)&&const DeepCollectionEquality().equals(other.staff, _staff));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_departments),const DeepCollectionEquality().hash(_staff));
}

@override
String toString() {
    return 'ShareOptions(departments: $departments, staff: $staff)';
}


}

/// @nodoc
abstract mixin class _$ShareOptionsCopyWith<$Res> implements $ShareOptionsCopyWith<$Res> {
  factory _$ShareOptionsCopyWith(_ShareOptions value, $Res Function(_ShareOptions) _then) = __$ShareOptionsCopyWithImpl;
@override @useResult
$Res call({
 List<ShareTarget> departments, List<ShareTarget> staff
});




}
/// @nodoc
class __$ShareOptionsCopyWithImpl<$Res>
    implements _$ShareOptionsCopyWith<$Res> {
  __$ShareOptionsCopyWithImpl(this._self, this._then);

  final _ShareOptions _self;
  final $Res Function(_ShareOptions) _then;

/// Create a copy of ShareOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? departments = null,Object? staff = null,}) {
  return _then(_ShareOptions(
departments: null == departments ? _self._departments : departments // ignore: cast_nullable_to_non_nullable
as List<ShareTarget>,staff: null == staff ? _self._staff : staff // ignore: cast_nullable_to_non_nullable
as List<ShareTarget>,
  ));
}


}

// dart format on
