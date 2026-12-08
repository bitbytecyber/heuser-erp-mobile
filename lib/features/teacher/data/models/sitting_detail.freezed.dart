// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sitting_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkSheetRow {

 String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'submitted_by') String? get submittedBy;@JsonKey(name: 'submitted_at') String? get submittedAt;@JsonKey(name: 'decided_by') String? get decidedBy;@JsonKey(name: 'decided_at') String? get decidedAt; String get reason;
/// Create a copy of MarkSheetRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkSheetRowCopyWith<MarkSheetRow> get copyWith => _$MarkSheetRowCopyWithImpl<MarkSheetRow>(this as MarkSheetRow, _$identity);

  /// Serializes this MarkSheetRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkSheetRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkSheetRow&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.submittedBy, _this.submittedBy) || other.submittedBy == _this.submittedBy)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.decidedBy, _this.decidedBy) || other.decidedBy == _this.decidedBy)&&(identical(other.decidedAt, _this.decidedAt) || other.decidedAt == _this.decidedAt)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkSheetRow;
  return Object.hash(runtimeType,_this.status,_this.statusLabel,_this.submittedBy,_this.submittedAt,_this.decidedBy,_this.decidedAt,_this.reason);
}

@override
String toString() {
  final _this = this as MarkSheetRow;
  return 'MarkSheetRow(status: ${_this.status}, statusLabel: ${_this.statusLabel}, submittedBy: ${_this.submittedBy}, submittedAt: ${_this.submittedAt}, decidedBy: ${_this.decidedBy}, decidedAt: ${_this.decidedAt}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $MarkSheetRowCopyWith<$Res>  {
  factory $MarkSheetRowCopyWith(MarkSheetRow value, $Res Function(MarkSheetRow) _then) = _$MarkSheetRowCopyWithImpl;
@useResult
$Res call({
 String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'submitted_by') String? submittedBy,@JsonKey(name: 'submitted_at') String? submittedAt,@JsonKey(name: 'decided_by') String? decidedBy,@JsonKey(name: 'decided_at') String? decidedAt, String reason
});




}
/// @nodoc
class _$MarkSheetRowCopyWithImpl<$Res>
    implements $MarkSheetRowCopyWith<$Res> {
  _$MarkSheetRowCopyWithImpl(this._self, this._then);

  final MarkSheetRow _self;
  final $Res Function(MarkSheetRow) _then;

/// Create a copy of MarkSheetRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? statusLabel = null,Object? submittedBy = freezed,Object? submittedAt = freezed,Object? decidedBy = freezed,Object? decidedAt = freezed,Object? reason = null,}) {
  return _then(MarkSheetRow(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,submittedBy: freezed == submittedBy ? _self.submittedBy : submittedBy // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkSheetRow].
extension MarkSheetRowPatterns on MarkSheetRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkSheetRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkSheetRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkSheetRow value)  $default,){
final _that = this;
switch (_that) {
case _MarkSheetRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkSheetRow value)?  $default,){
final _that = this;
switch (_that) {
case _MarkSheetRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'submitted_by')  String? submittedBy, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'decided_by')  String? decidedBy, @JsonKey(name: 'decided_at')  String? decidedAt,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkSheetRow() when $default != null:
return $default(_that.status,_that.statusLabel,_that.submittedBy,_that.submittedAt,_that.decidedBy,_that.decidedAt,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'submitted_by')  String? submittedBy, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'decided_by')  String? decidedBy, @JsonKey(name: 'decided_at')  String? decidedAt,  String reason)  $default,) {final _that = this;
switch (_that) {
case _MarkSheetRow():
return $default(_that.status,_that.statusLabel,_that.submittedBy,_that.submittedAt,_that.decidedBy,_that.decidedAt,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'submitted_by')  String? submittedBy, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'decided_by')  String? decidedBy, @JsonKey(name: 'decided_at')  String? decidedAt,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _MarkSheetRow() when $default != null:
return $default(_that.status,_that.statusLabel,_that.submittedBy,_that.submittedAt,_that.decidedBy,_that.decidedAt,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkSheetRow implements MarkSheetRow {
  const _MarkSheetRow({required this.status, @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'submitted_by') this.submittedBy, @JsonKey(name: 'submitted_at') this.submittedAt, @JsonKey(name: 'decided_by') this.decidedBy, @JsonKey(name: 'decided_at') this.decidedAt, this.reason = ''});
  factory _MarkSheetRow.fromJson(Map<String, dynamic> json) => _$MarkSheetRowFromJson(json);

@override final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'submitted_by') final  String? submittedBy;
@override@JsonKey(name: 'submitted_at') final  String? submittedAt;
@override@JsonKey(name: 'decided_by') final  String? decidedBy;
@override@JsonKey(name: 'decided_at') final  String? decidedAt;
@override@JsonKey() final  String reason;

/// Create a copy of MarkSheetRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkSheetRowCopyWith<_MarkSheetRow> get copyWith => __$MarkSheetRowCopyWithImpl<_MarkSheetRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkSheetRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkSheetRow&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.submittedBy, submittedBy) || other.submittedBy == submittedBy)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,statusLabel,submittedBy,submittedAt,decidedBy,decidedAt,reason);
}

@override
String toString() {
    return 'MarkSheetRow(status: $status, statusLabel: $statusLabel, submittedBy: $submittedBy, submittedAt: $submittedAt, decidedBy: $decidedBy, decidedAt: $decidedAt, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$MarkSheetRowCopyWith<$Res> implements $MarkSheetRowCopyWith<$Res> {
  factory _$MarkSheetRowCopyWith(_MarkSheetRow value, $Res Function(_MarkSheetRow) _then) = __$MarkSheetRowCopyWithImpl;
@override @useResult
$Res call({
 String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'submitted_by') String? submittedBy,@JsonKey(name: 'submitted_at') String? submittedAt,@JsonKey(name: 'decided_by') String? decidedBy,@JsonKey(name: 'decided_at') String? decidedAt, String reason
});




}
/// @nodoc
class __$MarkSheetRowCopyWithImpl<$Res>
    implements _$MarkSheetRowCopyWith<$Res> {
  __$MarkSheetRowCopyWithImpl(this._self, this._then);

  final _MarkSheetRow _self;
  final $Res Function(_MarkSheetRow) _then;

/// Create a copy of MarkSheetRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? statusLabel = null,Object? submittedBy = freezed,Object? submittedAt = freezed,Object? decidedBy = freezed,Object? decidedAt = freezed,Object? reason = null,}) {
  return _then(_MarkSheetRow(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,submittedBy: freezed == submittedBy ? _self.submittedBy : submittedBy // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SittingSection {

 int get id; String get name;@JsonKey(name: 'handed_in_on') String? get handedInOn; bool get mine; MarkSheetRow? get sheet;
/// Create a copy of SittingSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SittingSectionCopyWith<SittingSection> get copyWith => _$SittingSectionCopyWithImpl<SittingSection>(this as SittingSection, _$identity);

  /// Serializes this SittingSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SittingSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingSection&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.handedInOn, _this.handedInOn) || other.handedInOn == _this.handedInOn)&&(identical(other.mine, _this.mine) || other.mine == _this.mine)&&(identical(other.sheet, _this.sheet) || other.sheet == _this.sheet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SittingSection;
  return Object.hash(runtimeType,_this.id,_this.name,_this.handedInOn,_this.mine,_this.sheet);
}

@override
String toString() {
  final _this = this as SittingSection;
  return 'SittingSection(id: ${_this.id}, name: ${_this.name}, handedInOn: ${_this.handedInOn}, mine: ${_this.mine}, sheet: ${_this.sheet})';
}


}

/// @nodoc
abstract mixin class $SittingSectionCopyWith<$Res>  {
  factory $SittingSectionCopyWith(SittingSection value, $Res Function(SittingSection) _then) = _$SittingSectionCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'handed_in_on') String? handedInOn, bool mine, MarkSheetRow? sheet
});


$MarkSheetRowCopyWith<$Res>? get sheet;

}
/// @nodoc
class _$SittingSectionCopyWithImpl<$Res>
    implements $SittingSectionCopyWith<$Res> {
  _$SittingSectionCopyWithImpl(this._self, this._then);

  final SittingSection _self;
  final $Res Function(SittingSection) _then;

/// Create a copy of SittingSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? handedInOn = freezed,Object? mine = null,Object? sheet = freezed,}) {
  return _then(SittingSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,handedInOn: freezed == handedInOn ? _self.handedInOn : handedInOn // ignore: cast_nullable_to_non_nullable
as String?,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,sheet: freezed == sheet ? _self.sheet : sheet // ignore: cast_nullable_to_non_nullable
as MarkSheetRow?,
  ));
}
/// Create a copy of SittingSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarkSheetRowCopyWith<$Res>? get sheet {
    if (_self.sheet == null) {
    return null;
  }

  return $MarkSheetRowCopyWith<$Res>(_self.sheet!, (value) {
    return _then(_self.copyWith(sheet: value));
  });
}
}


/// Adds pattern-matching-related methods to [SittingSection].
extension SittingSectionPatterns on SittingSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SittingSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SittingSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SittingSection value)  $default,){
final _that = this;
switch (_that) {
case _SittingSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SittingSection value)?  $default,){
final _that = this;
switch (_that) {
case _SittingSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'handed_in_on')  String? handedInOn,  bool mine,  MarkSheetRow? sheet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SittingSection() when $default != null:
return $default(_that.id,_that.name,_that.handedInOn,_that.mine,_that.sheet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'handed_in_on')  String? handedInOn,  bool mine,  MarkSheetRow? sheet)  $default,) {final _that = this;
switch (_that) {
case _SittingSection():
return $default(_that.id,_that.name,_that.handedInOn,_that.mine,_that.sheet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'handed_in_on')  String? handedInOn,  bool mine,  MarkSheetRow? sheet)?  $default,) {final _that = this;
switch (_that) {
case _SittingSection() when $default != null:
return $default(_that.id,_that.name,_that.handedInOn,_that.mine,_that.sheet);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SittingSection implements SittingSection {
  const _SittingSection({required this.id, this.name = '', @JsonKey(name: 'handed_in_on') this.handedInOn, this.mine = false, this.sheet});
  factory _SittingSection.fromJson(Map<String, dynamic> json) => _$SittingSectionFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'handed_in_on') final  String? handedInOn;
@override@JsonKey() final  bool mine;
@override final  MarkSheetRow? sheet;

/// Create a copy of SittingSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SittingSectionCopyWith<_SittingSection> get copyWith => __$SittingSectionCopyWithImpl<_SittingSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SittingSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SittingSection&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.handedInOn, handedInOn) || other.handedInOn == handedInOn)&&(identical(other.mine, mine) || other.mine == mine)&&(identical(other.sheet, sheet) || other.sheet == sheet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,handedInOn,mine,sheet);
}

@override
String toString() {
    return 'SittingSection(id: $id, name: $name, handedInOn: $handedInOn, mine: $mine, sheet: $sheet)';
}


}

/// @nodoc
abstract mixin class _$SittingSectionCopyWith<$Res> implements $SittingSectionCopyWith<$Res> {
  factory _$SittingSectionCopyWith(_SittingSection value, $Res Function(_SittingSection) _then) = __$SittingSectionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'handed_in_on') String? handedInOn, bool mine, MarkSheetRow? sheet
});


@override $MarkSheetRowCopyWith<$Res>? get sheet;

}
/// @nodoc
class __$SittingSectionCopyWithImpl<$Res>
    implements _$SittingSectionCopyWith<$Res> {
  __$SittingSectionCopyWithImpl(this._self, this._then);

  final _SittingSection _self;
  final $Res Function(_SittingSection) _then;

/// Create a copy of SittingSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? handedInOn = freezed,Object? mine = null,Object? sheet = freezed,}) {
  return _then(_SittingSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,handedInOn: freezed == handedInOn ? _self.handedInOn : handedInOn // ignore: cast_nullable_to_non_nullable
as String?,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,sheet: freezed == sheet ? _self.sheet : sheet // ignore: cast_nullable_to_non_nullable
as MarkSheetRow?,
  ));
}

/// Create a copy of SittingSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarkSheetRowCopyWith<$Res>? get sheet {
    if (_self.sheet == null) {
    return null;
  }

  return $MarkSheetRowCopyWith<$Res>(_self.sheet!, (value) {
    return _then(_self.copyWith(sheet: value));
  });
}
}


/// @nodoc
mixin _$Candidate {

 int get student;@JsonKey(name: 'group_id') int get groupId;@JsonKey(name: 'std_id') String get stdId;@JsonKey(name: 'full_name') String get fullName; String get group; double? get marks; String? get state; String get note;@JsonKey(name: 'raised_by') String? get raisedBy;
/// Create a copy of Candidate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateCopyWith<Candidate> get copyWith => _$CandidateCopyWithImpl<Candidate>(this as Candidate, _$identity);

  /// Serializes this Candidate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Candidate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Candidate&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.marks, _this.marks) || other.marks == _this.marks)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.raisedBy, _this.raisedBy) || other.raisedBy == _this.raisedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Candidate;
  return Object.hash(runtimeType,_this.student,_this.groupId,_this.stdId,_this.fullName,_this.group,_this.marks,_this.state,_this.note,_this.raisedBy);
}

@override
String toString() {
  final _this = this as Candidate;
  return 'Candidate(student: ${_this.student}, groupId: ${_this.groupId}, stdId: ${_this.stdId}, fullName: ${_this.fullName}, group: ${_this.group}, marks: ${_this.marks}, state: ${_this.state}, note: ${_this.note}, raisedBy: ${_this.raisedBy})';
}


}

/// @nodoc
abstract mixin class $CandidateCopyWith<$Res>  {
  factory $CandidateCopyWith(Candidate value, $Res Function(Candidate) _then) = _$CandidateCopyWithImpl;
@useResult
$Res call({
 int student,@JsonKey(name: 'group_id') int groupId,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'full_name') String fullName, String group, double? marks, String? state, String note,@JsonKey(name: 'raised_by') String? raisedBy
});




}
/// @nodoc
class _$CandidateCopyWithImpl<$Res>
    implements $CandidateCopyWith<$Res> {
  _$CandidateCopyWithImpl(this._self, this._then);

  final Candidate _self;
  final $Res Function(Candidate) _then;

/// Create a copy of Candidate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? groupId = null,Object? stdId = null,Object? fullName = null,Object? group = null,Object? marks = freezed,Object? state = freezed,Object? note = null,Object? raisedBy = freezed,}) {
  return _then(Candidate(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as int,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,marks: freezed == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as double?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,raisedBy: freezed == raisedBy ? _self.raisedBy : raisedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Candidate].
extension CandidatePatterns on Candidate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Candidate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Candidate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Candidate value)  $default,){
final _that = this;
switch (_that) {
case _Candidate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Candidate value)?  $default,){
final _that = this;
switch (_that) {
case _Candidate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int student, @JsonKey(name: 'group_id')  int groupId, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName,  String group,  double? marks,  String? state,  String note, @JsonKey(name: 'raised_by')  String? raisedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Candidate() when $default != null:
return $default(_that.student,_that.groupId,_that.stdId,_that.fullName,_that.group,_that.marks,_that.state,_that.note,_that.raisedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int student, @JsonKey(name: 'group_id')  int groupId, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName,  String group,  double? marks,  String? state,  String note, @JsonKey(name: 'raised_by')  String? raisedBy)  $default,) {final _that = this;
switch (_that) {
case _Candidate():
return $default(_that.student,_that.groupId,_that.stdId,_that.fullName,_that.group,_that.marks,_that.state,_that.note,_that.raisedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int student, @JsonKey(name: 'group_id')  int groupId, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName,  String group,  double? marks,  String? state,  String note, @JsonKey(name: 'raised_by')  String? raisedBy)?  $default,) {final _that = this;
switch (_that) {
case _Candidate() when $default != null:
return $default(_that.student,_that.groupId,_that.stdId,_that.fullName,_that.group,_that.marks,_that.state,_that.note,_that.raisedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Candidate implements Candidate {
  const _Candidate({required this.student, @JsonKey(name: 'group_id') required this.groupId, @JsonKey(name: 'std_id') this.stdId = '', @JsonKey(name: 'full_name') this.fullName = '', this.group = '', this.marks, this.state, this.note = '', @JsonKey(name: 'raised_by') this.raisedBy});
  factory _Candidate.fromJson(Map<String, dynamic> json) => _$CandidateFromJson(json);

@override final  int student;
@override@JsonKey(name: 'group_id') final  int groupId;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey() final  String group;
@override final  double? marks;
@override final  String? state;
@override@JsonKey() final  String note;
@override@JsonKey(name: 'raised_by') final  String? raisedBy;

/// Create a copy of Candidate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateCopyWith<_Candidate> get copyWith => __$CandidateCopyWithImpl<_Candidate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CandidateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Candidate&&(identical(other.student, student) || other.student == student)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.group, group) || other.group == group)&&(identical(other.marks, marks) || other.marks == marks)&&(identical(other.state, state) || other.state == state)&&(identical(other.note, note) || other.note == note)&&(identical(other.raisedBy, raisedBy) || other.raisedBy == raisedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,groupId,stdId,fullName,group,marks,state,note,raisedBy);
}

@override
String toString() {
    return 'Candidate(student: $student, groupId: $groupId, stdId: $stdId, fullName: $fullName, group: $group, marks: $marks, state: $state, note: $note, raisedBy: $raisedBy)';
}


}

/// @nodoc
abstract mixin class _$CandidateCopyWith<$Res> implements $CandidateCopyWith<$Res> {
  factory _$CandidateCopyWith(_Candidate value, $Res Function(_Candidate) _then) = __$CandidateCopyWithImpl;
@override @useResult
$Res call({
 int student,@JsonKey(name: 'group_id') int groupId,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'full_name') String fullName, String group, double? marks, String? state, String note,@JsonKey(name: 'raised_by') String? raisedBy
});




}
/// @nodoc
class __$CandidateCopyWithImpl<$Res>
    implements _$CandidateCopyWith<$Res> {
  __$CandidateCopyWithImpl(this._self, this._then);

  final _Candidate _self;
  final $Res Function(_Candidate) _then;

/// Create a copy of Candidate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? groupId = null,Object? stdId = null,Object? fullName = null,Object? group = null,Object? marks = freezed,Object? state = freezed,Object? note = null,Object? raisedBy = freezed,}) {
  return _then(_Candidate(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as int,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,marks: freezed == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as double?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,raisedBy: freezed == raisedBy ? _self.raisedBy : raisedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SittingDetail {

 int get id; String get title; String get date; String get status;@JsonKey(name: 'max_marks') double get maxMarks;@JsonKey(name: 'instrument_name') String get instrumentName;@JsonKey(name: 'on_calendar') bool get onCalendar;@JsonKey(name: 'course_name') String get courseName;@JsonKey(name: 'cycle_title') String get cycleTitle;@JsonKey(name: 'marks_due_on') String? get marksDueOn;@JsonKey(name: 'declared_by') String? get declaredBy;@JsonKey(name: 'cancel_reason') String get cancelReason; Map<String, bool> get can; List<SittingSection> get sections; List<Candidate> get candidates;
/// Create a copy of SittingDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SittingDetailCopyWith<SittingDetail> get copyWith => _$SittingDetailCopyWithImpl<SittingDetail>(this as SittingDetail, _$identity);

  /// Serializes this SittingDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SittingDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.maxMarks, _this.maxMarks) || other.maxMarks == _this.maxMarks)&&(identical(other.instrumentName, _this.instrumentName) || other.instrumentName == _this.instrumentName)&&(identical(other.onCalendar, _this.onCalendar) || other.onCalendar == _this.onCalendar)&&(identical(other.courseName, _this.courseName) || other.courseName == _this.courseName)&&(identical(other.cycleTitle, _this.cycleTitle) || other.cycleTitle == _this.cycleTitle)&&(identical(other.marksDueOn, _this.marksDueOn) || other.marksDueOn == _this.marksDueOn)&&(identical(other.declaredBy, _this.declaredBy) || other.declaredBy == _this.declaredBy)&&(identical(other.cancelReason, _this.cancelReason) || other.cancelReason == _this.cancelReason)&&const DeepCollectionEquality().equals(other.can, _this.can)&&const DeepCollectionEquality().equals(other.sections, _this.sections)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SittingDetail;
  return Object.hash(runtimeType,_this.id,_this.title,_this.date,_this.status,_this.maxMarks,_this.instrumentName,_this.onCalendar,_this.courseName,_this.cycleTitle,_this.marksDueOn,_this.declaredBy,_this.cancelReason,const DeepCollectionEquality().hash(_this.can),const DeepCollectionEquality().hash(_this.sections),const DeepCollectionEquality().hash(_this.candidates));
}

@override
String toString() {
  final _this = this as SittingDetail;
  return 'SittingDetail(id: ${_this.id}, title: ${_this.title}, date: ${_this.date}, status: ${_this.status}, maxMarks: ${_this.maxMarks}, instrumentName: ${_this.instrumentName}, onCalendar: ${_this.onCalendar}, courseName: ${_this.courseName}, cycleTitle: ${_this.cycleTitle}, marksDueOn: ${_this.marksDueOn}, declaredBy: ${_this.declaredBy}, cancelReason: ${_this.cancelReason}, can: ${_this.can}, sections: ${_this.sections}, candidates: ${_this.candidates})';
}


}

/// @nodoc
abstract mixin class $SittingDetailCopyWith<$Res>  {
  factory $SittingDetailCopyWith(SittingDetail value, $Res Function(SittingDetail) _then) = _$SittingDetailCopyWithImpl;
@useResult
$Res call({
 int id, String title, String date, String status,@JsonKey(name: 'max_marks') double maxMarks,@JsonKey(name: 'instrument_name') String instrumentName,@JsonKey(name: 'on_calendar') bool onCalendar,@JsonKey(name: 'course_name') String courseName,@JsonKey(name: 'cycle_title') String cycleTitle,@JsonKey(name: 'marks_due_on') String? marksDueOn,@JsonKey(name: 'declared_by') String? declaredBy,@JsonKey(name: 'cancel_reason') String cancelReason, Map<String, bool> can, List<SittingSection> sections, List<Candidate> candidates
});




}
/// @nodoc
class _$SittingDetailCopyWithImpl<$Res>
    implements $SittingDetailCopyWith<$Res> {
  _$SittingDetailCopyWithImpl(this._self, this._then);

  final SittingDetail _self;
  final $Res Function(SittingDetail) _then;

/// Create a copy of SittingDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? date = null,Object? status = null,Object? maxMarks = null,Object? instrumentName = null,Object? onCalendar = null,Object? courseName = null,Object? cycleTitle = null,Object? marksDueOn = freezed,Object? declaredBy = freezed,Object? cancelReason = null,Object? can = null,Object? sections = null,Object? candidates = null,}) {
  return _then(SittingDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as double,instrumentName: null == instrumentName ? _self.instrumentName : instrumentName // ignore: cast_nullable_to_non_nullable
as String,onCalendar: null == onCalendar ? _self.onCalendar : onCalendar // ignore: cast_nullable_to_non_nullable
as bool,courseName: null == courseName ? _self.courseName : courseName // ignore: cast_nullable_to_non_nullable
as String,cycleTitle: null == cycleTitle ? _self.cycleTitle : cycleTitle // ignore: cast_nullable_to_non_nullable
as String,marksDueOn: freezed == marksDueOn ? _self.marksDueOn : marksDueOn // ignore: cast_nullable_to_non_nullable
as String?,declaredBy: freezed == declaredBy ? _self.declaredBy : declaredBy // ignore: cast_nullable_to_non_nullable
as String?,cancelReason: null == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String,can: null == can ? _self.can : can // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<SittingSection>,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<Candidate>,
  ));
}

}


/// Adds pattern-matching-related methods to [SittingDetail].
extension SittingDetailPatterns on SittingDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SittingDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SittingDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SittingDetail value)  $default,){
final _that = this;
switch (_that) {
case _SittingDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SittingDetail value)?  $default,){
final _that = this;
switch (_that) {
case _SittingDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String date,  String status, @JsonKey(name: 'max_marks')  double maxMarks, @JsonKey(name: 'instrument_name')  String instrumentName, @JsonKey(name: 'on_calendar')  bool onCalendar, @JsonKey(name: 'course_name')  String courseName, @JsonKey(name: 'cycle_title')  String cycleTitle, @JsonKey(name: 'marks_due_on')  String? marksDueOn, @JsonKey(name: 'declared_by')  String? declaredBy, @JsonKey(name: 'cancel_reason')  String cancelReason,  Map<String, bool> can,  List<SittingSection> sections,  List<Candidate> candidates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SittingDetail() when $default != null:
return $default(_that.id,_that.title,_that.date,_that.status,_that.maxMarks,_that.instrumentName,_that.onCalendar,_that.courseName,_that.cycleTitle,_that.marksDueOn,_that.declaredBy,_that.cancelReason,_that.can,_that.sections,_that.candidates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String date,  String status, @JsonKey(name: 'max_marks')  double maxMarks, @JsonKey(name: 'instrument_name')  String instrumentName, @JsonKey(name: 'on_calendar')  bool onCalendar, @JsonKey(name: 'course_name')  String courseName, @JsonKey(name: 'cycle_title')  String cycleTitle, @JsonKey(name: 'marks_due_on')  String? marksDueOn, @JsonKey(name: 'declared_by')  String? declaredBy, @JsonKey(name: 'cancel_reason')  String cancelReason,  Map<String, bool> can,  List<SittingSection> sections,  List<Candidate> candidates)  $default,) {final _that = this;
switch (_that) {
case _SittingDetail():
return $default(_that.id,_that.title,_that.date,_that.status,_that.maxMarks,_that.instrumentName,_that.onCalendar,_that.courseName,_that.cycleTitle,_that.marksDueOn,_that.declaredBy,_that.cancelReason,_that.can,_that.sections,_that.candidates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String date,  String status, @JsonKey(name: 'max_marks')  double maxMarks, @JsonKey(name: 'instrument_name')  String instrumentName, @JsonKey(name: 'on_calendar')  bool onCalendar, @JsonKey(name: 'course_name')  String courseName, @JsonKey(name: 'cycle_title')  String cycleTitle, @JsonKey(name: 'marks_due_on')  String? marksDueOn, @JsonKey(name: 'declared_by')  String? declaredBy, @JsonKey(name: 'cancel_reason')  String cancelReason,  Map<String, bool> can,  List<SittingSection> sections,  List<Candidate> candidates)?  $default,) {final _that = this;
switch (_that) {
case _SittingDetail() when $default != null:
return $default(_that.id,_that.title,_that.date,_that.status,_that.maxMarks,_that.instrumentName,_that.onCalendar,_that.courseName,_that.cycleTitle,_that.marksDueOn,_that.declaredBy,_that.cancelReason,_that.can,_that.sections,_that.candidates);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SittingDetail extends SittingDetail {
  const _SittingDetail({required this.id, this.title = '', this.date = '', this.status = '', @JsonKey(name: 'max_marks') this.maxMarks = 0, @JsonKey(name: 'instrument_name') this.instrumentName = '', @JsonKey(name: 'on_calendar') this.onCalendar = true, @JsonKey(name: 'course_name') this.courseName = '', @JsonKey(name: 'cycle_title') this.cycleTitle = '', @JsonKey(name: 'marks_due_on') this.marksDueOn, @JsonKey(name: 'declared_by') this.declaredBy, @JsonKey(name: 'cancel_reason') this.cancelReason = '',  Map<String, bool> can = const <String, bool>{},  List<SittingSection> sections = const <SittingSection>[],  List<Candidate> candidates = const <Candidate>[]}): _can = can,_sections = sections,_candidates = candidates,super._();
  factory _SittingDetail.fromJson(Map<String, dynamic> json) => _$SittingDetailFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String date;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'max_marks') final  double maxMarks;
@override@JsonKey(name: 'instrument_name') final  String instrumentName;
@override@JsonKey(name: 'on_calendar') final  bool onCalendar;
@override@JsonKey(name: 'course_name') final  String courseName;
@override@JsonKey(name: 'cycle_title') final  String cycleTitle;
@override@JsonKey(name: 'marks_due_on') final  String? marksDueOn;
@override@JsonKey(name: 'declared_by') final  String? declaredBy;
@override@JsonKey(name: 'cancel_reason') final  String cancelReason;
 final  Map<String, bool> _can;
@override@JsonKey() Map<String, bool> get can {
  if (_can is EqualUnmodifiableMapView) return _can;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_can);
}

 final  List<SittingSection> _sections;
@override@JsonKey() List<SittingSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}

 final  List<Candidate> _candidates;
@override@JsonKey() List<Candidate> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}


/// Create a copy of SittingDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SittingDetailCopyWith<_SittingDetail> get copyWith => __$SittingDetailCopyWithImpl<_SittingDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SittingDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SittingDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status)&&(identical(other.maxMarks, maxMarks) || other.maxMarks == maxMarks)&&(identical(other.instrumentName, instrumentName) || other.instrumentName == instrumentName)&&(identical(other.onCalendar, onCalendar) || other.onCalendar == onCalendar)&&(identical(other.courseName, courseName) || other.courseName == courseName)&&(identical(other.cycleTitle, cycleTitle) || other.cycleTitle == cycleTitle)&&(identical(other.marksDueOn, marksDueOn) || other.marksDueOn == marksDueOn)&&(identical(other.declaredBy, declaredBy) || other.declaredBy == declaredBy)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason)&&const DeepCollectionEquality().equals(other.can, _can)&&const DeepCollectionEquality().equals(other.sections, _sections)&&const DeepCollectionEquality().equals(other.candidates, _candidates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,date,status,maxMarks,instrumentName,onCalendar,courseName,cycleTitle,marksDueOn,declaredBy,cancelReason,const DeepCollectionEquality().hash(_can),const DeepCollectionEquality().hash(_sections),const DeepCollectionEquality().hash(_candidates));
}

@override
String toString() {
    return 'SittingDetail(id: $id, title: $title, date: $date, status: $status, maxMarks: $maxMarks, instrumentName: $instrumentName, onCalendar: $onCalendar, courseName: $courseName, cycleTitle: $cycleTitle, marksDueOn: $marksDueOn, declaredBy: $declaredBy, cancelReason: $cancelReason, can: $can, sections: $sections, candidates: $candidates)';
}


}

/// @nodoc
abstract mixin class _$SittingDetailCopyWith<$Res> implements $SittingDetailCopyWith<$Res> {
  factory _$SittingDetailCopyWith(_SittingDetail value, $Res Function(_SittingDetail) _then) = __$SittingDetailCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String date, String status,@JsonKey(name: 'max_marks') double maxMarks,@JsonKey(name: 'instrument_name') String instrumentName,@JsonKey(name: 'on_calendar') bool onCalendar,@JsonKey(name: 'course_name') String courseName,@JsonKey(name: 'cycle_title') String cycleTitle,@JsonKey(name: 'marks_due_on') String? marksDueOn,@JsonKey(name: 'declared_by') String? declaredBy,@JsonKey(name: 'cancel_reason') String cancelReason, Map<String, bool> can, List<SittingSection> sections, List<Candidate> candidates
});




}
/// @nodoc
class __$SittingDetailCopyWithImpl<$Res>
    implements _$SittingDetailCopyWith<$Res> {
  __$SittingDetailCopyWithImpl(this._self, this._then);

  final _SittingDetail _self;
  final $Res Function(_SittingDetail) _then;

/// Create a copy of SittingDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? date = null,Object? status = null,Object? maxMarks = null,Object? instrumentName = null,Object? onCalendar = null,Object? courseName = null,Object? cycleTitle = null,Object? marksDueOn = freezed,Object? declaredBy = freezed,Object? cancelReason = null,Object? can = null,Object? sections = null,Object? candidates = null,}) {
  return _then(_SittingDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as double,instrumentName: null == instrumentName ? _self.instrumentName : instrumentName // ignore: cast_nullable_to_non_nullable
as String,onCalendar: null == onCalendar ? _self.onCalendar : onCalendar // ignore: cast_nullable_to_non_nullable
as bool,courseName: null == courseName ? _self.courseName : courseName // ignore: cast_nullable_to_non_nullable
as String,cycleTitle: null == cycleTitle ? _self.cycleTitle : cycleTitle // ignore: cast_nullable_to_non_nullable
as String,marksDueOn: freezed == marksDueOn ? _self.marksDueOn : marksDueOn // ignore: cast_nullable_to_non_nullable
as String?,declaredBy: freezed == declaredBy ? _self.declaredBy : declaredBy // ignore: cast_nullable_to_non_nullable
as String?,cancelReason: null == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String,can: null == can ? _self._can : can // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<SittingSection>,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<Candidate>,
  ));
}


}

// dart format on
