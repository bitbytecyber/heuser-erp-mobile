// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_register.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HoldNotice {

 String get office;@JsonKey(name: 'placed_by') String? get placedBy; String? get since;
/// Create a copy of HoldNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HoldNoticeCopyWith<HoldNotice> get copyWith => _$HoldNoticeCopyWithImpl<HoldNotice>(this as HoldNotice, _$identity);

  /// Serializes this HoldNotice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HoldNotice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HoldNotice&&(identical(other.office, _this.office) || other.office == _this.office)&&(identical(other.placedBy, _this.placedBy) || other.placedBy == _this.placedBy)&&(identical(other.since, _this.since) || other.since == _this.since));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HoldNotice;
  return Object.hash(runtimeType,_this.office,_this.placedBy,_this.since);
}

@override
String toString() {
  final _this = this as HoldNotice;
  return 'HoldNotice(office: ${_this.office}, placedBy: ${_this.placedBy}, since: ${_this.since})';
}


}

/// @nodoc
abstract mixin class $HoldNoticeCopyWith<$Res>  {
  factory $HoldNoticeCopyWith(HoldNotice value, $Res Function(HoldNotice) _then) = _$HoldNoticeCopyWithImpl;
@useResult
$Res call({
 String office,@JsonKey(name: 'placed_by') String? placedBy, String? since
});




}
/// @nodoc
class _$HoldNoticeCopyWithImpl<$Res>
    implements $HoldNoticeCopyWith<$Res> {
  _$HoldNoticeCopyWithImpl(this._self, this._then);

  final HoldNotice _self;
  final $Res Function(HoldNotice) _then;

/// Create a copy of HoldNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? office = null,Object? placedBy = freezed,Object? since = freezed,}) {
  return _then(HoldNotice(
office: null == office ? _self.office : office // ignore: cast_nullable_to_non_nullable
as String,placedBy: freezed == placedBy ? _self.placedBy : placedBy // ignore: cast_nullable_to_non_nullable
as String?,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HoldNotice].
extension HoldNoticePatterns on HoldNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HoldNotice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HoldNotice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HoldNotice value)  $default,){
final _that = this;
switch (_that) {
case _HoldNotice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HoldNotice value)?  $default,){
final _that = this;
switch (_that) {
case _HoldNotice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String office, @JsonKey(name: 'placed_by')  String? placedBy,  String? since)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HoldNotice() when $default != null:
return $default(_that.office,_that.placedBy,_that.since);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String office, @JsonKey(name: 'placed_by')  String? placedBy,  String? since)  $default,) {final _that = this;
switch (_that) {
case _HoldNotice():
return $default(_that.office,_that.placedBy,_that.since);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String office, @JsonKey(name: 'placed_by')  String? placedBy,  String? since)?  $default,) {final _that = this;
switch (_that) {
case _HoldNotice() when $default != null:
return $default(_that.office,_that.placedBy,_that.since);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HoldNotice implements HoldNotice {
  const _HoldNotice({this.office = '', @JsonKey(name: 'placed_by') this.placedBy, this.since});
  factory _HoldNotice.fromJson(Map<String, dynamic> json) => _$HoldNoticeFromJson(json);

@override@JsonKey() final  String office;
@override@JsonKey(name: 'placed_by') final  String? placedBy;
@override final  String? since;

/// Create a copy of HoldNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HoldNoticeCopyWith<_HoldNotice> get copyWith => __$HoldNoticeCopyWithImpl<_HoldNotice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HoldNoticeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HoldNotice&&(identical(other.office, office) || other.office == office)&&(identical(other.placedBy, placedBy) || other.placedBy == placedBy)&&(identical(other.since, since) || other.since == since));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,office,placedBy,since);
}

@override
String toString() {
    return 'HoldNotice(office: $office, placedBy: $placedBy, since: $since)';
}


}

/// @nodoc
abstract mixin class _$HoldNoticeCopyWith<$Res> implements $HoldNoticeCopyWith<$Res> {
  factory _$HoldNoticeCopyWith(_HoldNotice value, $Res Function(_HoldNotice) _then) = __$HoldNoticeCopyWithImpl;
@override @useResult
$Res call({
 String office,@JsonKey(name: 'placed_by') String? placedBy, String? since
});




}
/// @nodoc
class __$HoldNoticeCopyWithImpl<$Res>
    implements _$HoldNoticeCopyWith<$Res> {
  __$HoldNoticeCopyWithImpl(this._self, this._then);

  final _HoldNotice _self;
  final $Res Function(_HoldNotice) _then;

/// Create a copy of HoldNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? office = null,Object? placedBy = freezed,Object? since = freezed,}) {
  return _then(_HoldNotice(
office: null == office ? _self.office : office // ignore: cast_nullable_to_non_nullable
as String,placedBy: freezed == placedBy ? _self.placedBy : placedBy // ignore: cast_nullable_to_non_nullable
as String?,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ExemptionNotice {

 int get id; String get department; String get category; String get note;/// "Department — Category: note", as the server words it.
 String get label;@JsonKey(name: 'starts_at') String? get startsAt;@JsonKey(name: 'ends_at') String? get endsAt;@JsonKey(name: 'off_campus') bool get offCampus;@JsonKey(name: 'issued_by') String? get issuedBy;
/// Create a copy of ExemptionNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExemptionNoticeCopyWith<ExemptionNotice> get copyWith => _$ExemptionNoticeCopyWithImpl<ExemptionNotice>(this as ExemptionNotice, _$identity);

  /// Serializes this ExemptionNotice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExemptionNotice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExemptionNotice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.offCampus, _this.offCampus) || other.offCampus == _this.offCampus)&&(identical(other.issuedBy, _this.issuedBy) || other.issuedBy == _this.issuedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExemptionNotice;
  return Object.hash(runtimeType,_this.id,_this.department,_this.category,_this.note,_this.label,_this.startsAt,_this.endsAt,_this.offCampus,_this.issuedBy);
}

@override
String toString() {
  final _this = this as ExemptionNotice;
  return 'ExemptionNotice(id: ${_this.id}, department: ${_this.department}, category: ${_this.category}, note: ${_this.note}, label: ${_this.label}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, offCampus: ${_this.offCampus}, issuedBy: ${_this.issuedBy})';
}


}

/// @nodoc
abstract mixin class $ExemptionNoticeCopyWith<$Res>  {
  factory $ExemptionNoticeCopyWith(ExemptionNotice value, $Res Function(ExemptionNotice) _then) = _$ExemptionNoticeCopyWithImpl;
@useResult
$Res call({
 int id, String department, String category, String note, String label,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'ends_at') String? endsAt,@JsonKey(name: 'off_campus') bool offCampus,@JsonKey(name: 'issued_by') String? issuedBy
});




}
/// @nodoc
class _$ExemptionNoticeCopyWithImpl<$Res>
    implements $ExemptionNoticeCopyWith<$Res> {
  _$ExemptionNoticeCopyWithImpl(this._self, this._then);

  final ExemptionNotice _self;
  final $Res Function(ExemptionNotice) _then;

/// Create a copy of ExemptionNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? department = null,Object? category = null,Object? note = null,Object? label = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? offCampus = null,Object? issuedBy = freezed,}) {
  return _then(ExemptionNotice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,offCampus: null == offCampus ? _self.offCampus : offCampus // ignore: cast_nullable_to_non_nullable
as bool,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExemptionNotice].
extension ExemptionNoticePatterns on ExemptionNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExemptionNotice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExemptionNotice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExemptionNotice value)  $default,){
final _that = this;
switch (_that) {
case _ExemptionNotice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExemptionNotice value)?  $default,){
final _that = this;
switch (_that) {
case _ExemptionNotice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String department,  String category,  String note,  String label, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt, @JsonKey(name: 'off_campus')  bool offCampus, @JsonKey(name: 'issued_by')  String? issuedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExemptionNotice() when $default != null:
return $default(_that.id,_that.department,_that.category,_that.note,_that.label,_that.startsAt,_that.endsAt,_that.offCampus,_that.issuedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String department,  String category,  String note,  String label, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt, @JsonKey(name: 'off_campus')  bool offCampus, @JsonKey(name: 'issued_by')  String? issuedBy)  $default,) {final _that = this;
switch (_that) {
case _ExemptionNotice():
return $default(_that.id,_that.department,_that.category,_that.note,_that.label,_that.startsAt,_that.endsAt,_that.offCampus,_that.issuedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String department,  String category,  String note,  String label, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt, @JsonKey(name: 'off_campus')  bool offCampus, @JsonKey(name: 'issued_by')  String? issuedBy)?  $default,) {final _that = this;
switch (_that) {
case _ExemptionNotice() when $default != null:
return $default(_that.id,_that.department,_that.category,_that.note,_that.label,_that.startsAt,_that.endsAt,_that.offCampus,_that.issuedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExemptionNotice implements ExemptionNotice {
  const _ExemptionNotice({required this.id, this.department = '', this.category = '', this.note = '', this.label = '', @JsonKey(name: 'starts_at') this.startsAt, @JsonKey(name: 'ends_at') this.endsAt, @JsonKey(name: 'off_campus') this.offCampus = false, @JsonKey(name: 'issued_by') this.issuedBy});
  factory _ExemptionNotice.fromJson(Map<String, dynamic> json) => _$ExemptionNoticeFromJson(json);

@override final  int id;
@override@JsonKey() final  String department;
@override@JsonKey() final  String category;
@override@JsonKey() final  String note;
/// "Department — Category: note", as the server words it.
@override@JsonKey() final  String label;
@override@JsonKey(name: 'starts_at') final  String? startsAt;
@override@JsonKey(name: 'ends_at') final  String? endsAt;
@override@JsonKey(name: 'off_campus') final  bool offCampus;
@override@JsonKey(name: 'issued_by') final  String? issuedBy;

/// Create a copy of ExemptionNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExemptionNoticeCopyWith<_ExemptionNotice> get copyWith => __$ExemptionNoticeCopyWithImpl<_ExemptionNotice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExemptionNoticeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExemptionNotice&&(identical(other.id, id) || other.id == id)&&(identical(other.department, department) || other.department == department)&&(identical(other.category, category) || other.category == category)&&(identical(other.note, note) || other.note == note)&&(identical(other.label, label) || other.label == label)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.offCampus, offCampus) || other.offCampus == offCampus)&&(identical(other.issuedBy, issuedBy) || other.issuedBy == issuedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,department,category,note,label,startsAt,endsAt,offCampus,issuedBy);
}

@override
String toString() {
    return 'ExemptionNotice(id: $id, department: $department, category: $category, note: $note, label: $label, startsAt: $startsAt, endsAt: $endsAt, offCampus: $offCampus, issuedBy: $issuedBy)';
}


}

/// @nodoc
abstract mixin class _$ExemptionNoticeCopyWith<$Res> implements $ExemptionNoticeCopyWith<$Res> {
  factory _$ExemptionNoticeCopyWith(_ExemptionNotice value, $Res Function(_ExemptionNotice) _then) = __$ExemptionNoticeCopyWithImpl;
@override @useResult
$Res call({
 int id, String department, String category, String note, String label,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'ends_at') String? endsAt,@JsonKey(name: 'off_campus') bool offCampus,@JsonKey(name: 'issued_by') String? issuedBy
});




}
/// @nodoc
class __$ExemptionNoticeCopyWithImpl<$Res>
    implements _$ExemptionNoticeCopyWith<$Res> {
  __$ExemptionNoticeCopyWithImpl(this._self, this._then);

  final _ExemptionNotice _self;
  final $Res Function(_ExemptionNotice) _then;

/// Create a copy of ExemptionNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? department = null,Object? category = null,Object? note = null,Object? label = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? offCampus = null,Object? issuedBy = freezed,}) {
  return _then(_ExemptionNotice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,offCampus: null == offCampus ? _self.offCampus : offCampus // ignore: cast_nullable_to_non_nullable
as bool,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BunkFlagInfo {

 int get id; bool get open; String get explanation;
/// Create a copy of BunkFlagInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BunkFlagInfoCopyWith<BunkFlagInfo> get copyWith => _$BunkFlagInfoCopyWithImpl<BunkFlagInfo>(this as BunkFlagInfo, _$identity);

  /// Serializes this BunkFlagInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BunkFlagInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BunkFlagInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.open, _this.open) || other.open == _this.open)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BunkFlagInfo;
  return Object.hash(runtimeType,_this.id,_this.open,_this.explanation);
}

@override
String toString() {
  final _this = this as BunkFlagInfo;
  return 'BunkFlagInfo(id: ${_this.id}, open: ${_this.open}, explanation: ${_this.explanation})';
}


}

/// @nodoc
abstract mixin class $BunkFlagInfoCopyWith<$Res>  {
  factory $BunkFlagInfoCopyWith(BunkFlagInfo value, $Res Function(BunkFlagInfo) _then) = _$BunkFlagInfoCopyWithImpl;
@useResult
$Res call({
 int id, bool open, String explanation
});




}
/// @nodoc
class _$BunkFlagInfoCopyWithImpl<$Res>
    implements $BunkFlagInfoCopyWith<$Res> {
  _$BunkFlagInfoCopyWithImpl(this._self, this._then);

  final BunkFlagInfo _self;
  final $Res Function(BunkFlagInfo) _then;

/// Create a copy of BunkFlagInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? open = null,Object? explanation = null,}) {
  return _then(BunkFlagInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as bool,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BunkFlagInfo].
extension BunkFlagInfoPatterns on BunkFlagInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BunkFlagInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BunkFlagInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BunkFlagInfo value)  $default,){
final _that = this;
switch (_that) {
case _BunkFlagInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BunkFlagInfo value)?  $default,){
final _that = this;
switch (_that) {
case _BunkFlagInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  bool open,  String explanation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BunkFlagInfo() when $default != null:
return $default(_that.id,_that.open,_that.explanation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  bool open,  String explanation)  $default,) {final _that = this;
switch (_that) {
case _BunkFlagInfo():
return $default(_that.id,_that.open,_that.explanation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  bool open,  String explanation)?  $default,) {final _that = this;
switch (_that) {
case _BunkFlagInfo() when $default != null:
return $default(_that.id,_that.open,_that.explanation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BunkFlagInfo implements BunkFlagInfo {
  const _BunkFlagInfo({required this.id, this.open = true, this.explanation = ''});
  factory _BunkFlagInfo.fromJson(Map<String, dynamic> json) => _$BunkFlagInfoFromJson(json);

@override final  int id;
@override@JsonKey() final  bool open;
@override@JsonKey() final  String explanation;

/// Create a copy of BunkFlagInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BunkFlagInfoCopyWith<_BunkFlagInfo> get copyWith => __$BunkFlagInfoCopyWithImpl<_BunkFlagInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BunkFlagInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BunkFlagInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.open, open) || other.open == open)&&(identical(other.explanation, explanation) || other.explanation == explanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,open,explanation);
}

@override
String toString() {
    return 'BunkFlagInfo(id: $id, open: $open, explanation: $explanation)';
}


}

/// @nodoc
abstract mixin class _$BunkFlagInfoCopyWith<$Res> implements $BunkFlagInfoCopyWith<$Res> {
  factory _$BunkFlagInfoCopyWith(_BunkFlagInfo value, $Res Function(_BunkFlagInfo) _then) = __$BunkFlagInfoCopyWithImpl;
@override @useResult
$Res call({
 int id, bool open, String explanation
});




}
/// @nodoc
class __$BunkFlagInfoCopyWithImpl<$Res>
    implements _$BunkFlagInfoCopyWith<$Res> {
  __$BunkFlagInfoCopyWithImpl(this._self, this._then);

  final _BunkFlagInfo _self;
  final $Res Function(_BunkFlagInfo) _then;

/// Create a copy of BunkFlagInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? open = null,Object? explanation = null,}) {
  return _then(_BunkFlagInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as bool,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RegisterStudent {

 int get student;@JsonKey(name: 'std_id') String get stdId;@JsonKey(name: 'full_name') String get fullName;@JsonKey(fromJson: MarkState.parse, toJson: _wire) MarkState? get state; String get note; String? get source;@JsonKey(name: 'bunk_flag') BunkFlagInfo? get bunkFlag; HoldNotice? get hold; ExemptionNotice? get exemption;@JsonKey(name: 'allowed_states', fromJson: _states, toJson: _wires) List<MarkState>? get allowedStates;@JsonKey(name: 'default_state', fromJson: MarkState.parse, toJson: _wire) MarkState? get defaultState;@JsonKey(name: 'default_reason') String get defaultReason;@JsonKey(name: 'gate_in') String? get gateIn; bool get locked;
/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterStudentCopyWith<RegisterStudent> get copyWith => _$RegisterStudentCopyWithImpl<RegisterStudent>(this as RegisterStudent, _$identity);

  /// Serializes this RegisterStudent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RegisterStudent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterStudent&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.bunkFlag, _this.bunkFlag) || other.bunkFlag == _this.bunkFlag)&&(identical(other.hold, _this.hold) || other.hold == _this.hold)&&(identical(other.exemption, _this.exemption) || other.exemption == _this.exemption)&&const DeepCollectionEquality().equals(other.allowedStates, _this.allowedStates)&&(identical(other.defaultState, _this.defaultState) || other.defaultState == _this.defaultState)&&(identical(other.defaultReason, _this.defaultReason) || other.defaultReason == _this.defaultReason)&&(identical(other.gateIn, _this.gateIn) || other.gateIn == _this.gateIn)&&(identical(other.locked, _this.locked) || other.locked == _this.locked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RegisterStudent;
  return Object.hash(runtimeType,_this.student,_this.stdId,_this.fullName,_this.state,_this.note,_this.source,_this.bunkFlag,_this.hold,_this.exemption,const DeepCollectionEquality().hash(_this.allowedStates),_this.defaultState,_this.defaultReason,_this.gateIn,_this.locked);
}

@override
String toString() {
  final _this = this as RegisterStudent;
  return 'RegisterStudent(student: ${_this.student}, stdId: ${_this.stdId}, fullName: ${_this.fullName}, state: ${_this.state}, note: ${_this.note}, source: ${_this.source}, bunkFlag: ${_this.bunkFlag}, hold: ${_this.hold}, exemption: ${_this.exemption}, allowedStates: ${_this.allowedStates}, defaultState: ${_this.defaultState}, defaultReason: ${_this.defaultReason}, gateIn: ${_this.gateIn}, locked: ${_this.locked})';
}


}

/// @nodoc
abstract mixin class $RegisterStudentCopyWith<$Res>  {
  factory $RegisterStudentCopyWith(RegisterStudent value, $Res Function(RegisterStudent) _then) = _$RegisterStudentCopyWithImpl;
@useResult
$Res call({
 int student,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'full_name') String fullName,@JsonKey(fromJson: MarkState.parse, toJson: _wire) MarkState? state, String note, String? source,@JsonKey(name: 'bunk_flag') BunkFlagInfo? bunkFlag, HoldNotice? hold, ExemptionNotice? exemption,@JsonKey(name: 'allowed_states', fromJson: _states, toJson: _wires) List<MarkState>? allowedStates,@JsonKey(name: 'default_state', fromJson: MarkState.parse, toJson: _wire) MarkState? defaultState,@JsonKey(name: 'default_reason') String defaultReason,@JsonKey(name: 'gate_in') String? gateIn, bool locked
});


$BunkFlagInfoCopyWith<$Res>? get bunkFlag;$HoldNoticeCopyWith<$Res>? get hold;$ExemptionNoticeCopyWith<$Res>? get exemption;

}
/// @nodoc
class _$RegisterStudentCopyWithImpl<$Res>
    implements $RegisterStudentCopyWith<$Res> {
  _$RegisterStudentCopyWithImpl(this._self, this._then);

  final RegisterStudent _self;
  final $Res Function(RegisterStudent) _then;

/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? stdId = null,Object? fullName = null,Object? state = freezed,Object? note = null,Object? source = freezed,Object? bunkFlag = freezed,Object? hold = freezed,Object? exemption = freezed,Object? allowedStates = freezed,Object? defaultState = freezed,Object? defaultReason = null,Object? gateIn = freezed,Object? locked = null,}) {
  return _then(RegisterStudent(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MarkState?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,bunkFlag: freezed == bunkFlag ? _self.bunkFlag : bunkFlag // ignore: cast_nullable_to_non_nullable
as BunkFlagInfo?,hold: freezed == hold ? _self.hold : hold // ignore: cast_nullable_to_non_nullable
as HoldNotice?,exemption: freezed == exemption ? _self.exemption : exemption // ignore: cast_nullable_to_non_nullable
as ExemptionNotice?,allowedStates: freezed == allowedStates ? _self.allowedStates : allowedStates // ignore: cast_nullable_to_non_nullable
as List<MarkState>?,defaultState: freezed == defaultState ? _self.defaultState : defaultState // ignore: cast_nullable_to_non_nullable
as MarkState?,defaultReason: null == defaultReason ? _self.defaultReason : defaultReason // ignore: cast_nullable_to_non_nullable
as String,gateIn: freezed == gateIn ? _self.gateIn : gateIn // ignore: cast_nullable_to_non_nullable
as String?,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BunkFlagInfoCopyWith<$Res>? get bunkFlag {
    if (_self.bunkFlag == null) {
    return null;
  }

  return $BunkFlagInfoCopyWith<$Res>(_self.bunkFlag!, (value) {
    return _then(_self.copyWith(bunkFlag: value));
  });
}/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HoldNoticeCopyWith<$Res>? get hold {
    if (_self.hold == null) {
    return null;
  }

  return $HoldNoticeCopyWith<$Res>(_self.hold!, (value) {
    return _then(_self.copyWith(hold: value));
  });
}/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExemptionNoticeCopyWith<$Res>? get exemption {
    if (_self.exemption == null) {
    return null;
  }

  return $ExemptionNoticeCopyWith<$Res>(_self.exemption!, (value) {
    return _then(_self.copyWith(exemption: value));
  });
}
}


/// Adds pattern-matching-related methods to [RegisterStudent].
extension RegisterStudentPatterns on RegisterStudent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterStudent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterStudent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterStudent value)  $default,){
final _that = this;
switch (_that) {
case _RegisterStudent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterStudent value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterStudent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int student, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName, @JsonKey(fromJson: MarkState.parse, toJson: _wire)  MarkState? state,  String note,  String? source, @JsonKey(name: 'bunk_flag')  BunkFlagInfo? bunkFlag,  HoldNotice? hold,  ExemptionNotice? exemption, @JsonKey(name: 'allowed_states', fromJson: _states, toJson: _wires)  List<MarkState>? allowedStates, @JsonKey(name: 'default_state', fromJson: MarkState.parse, toJson: _wire)  MarkState? defaultState, @JsonKey(name: 'default_reason')  String defaultReason, @JsonKey(name: 'gate_in')  String? gateIn,  bool locked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterStudent() when $default != null:
return $default(_that.student,_that.stdId,_that.fullName,_that.state,_that.note,_that.source,_that.bunkFlag,_that.hold,_that.exemption,_that.allowedStates,_that.defaultState,_that.defaultReason,_that.gateIn,_that.locked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int student, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName, @JsonKey(fromJson: MarkState.parse, toJson: _wire)  MarkState? state,  String note,  String? source, @JsonKey(name: 'bunk_flag')  BunkFlagInfo? bunkFlag,  HoldNotice? hold,  ExemptionNotice? exemption, @JsonKey(name: 'allowed_states', fromJson: _states, toJson: _wires)  List<MarkState>? allowedStates, @JsonKey(name: 'default_state', fromJson: MarkState.parse, toJson: _wire)  MarkState? defaultState, @JsonKey(name: 'default_reason')  String defaultReason, @JsonKey(name: 'gate_in')  String? gateIn,  bool locked)  $default,) {final _that = this;
switch (_that) {
case _RegisterStudent():
return $default(_that.student,_that.stdId,_that.fullName,_that.state,_that.note,_that.source,_that.bunkFlag,_that.hold,_that.exemption,_that.allowedStates,_that.defaultState,_that.defaultReason,_that.gateIn,_that.locked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int student, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'full_name')  String fullName, @JsonKey(fromJson: MarkState.parse, toJson: _wire)  MarkState? state,  String note,  String? source, @JsonKey(name: 'bunk_flag')  BunkFlagInfo? bunkFlag,  HoldNotice? hold,  ExemptionNotice? exemption, @JsonKey(name: 'allowed_states', fromJson: _states, toJson: _wires)  List<MarkState>? allowedStates, @JsonKey(name: 'default_state', fromJson: MarkState.parse, toJson: _wire)  MarkState? defaultState, @JsonKey(name: 'default_reason')  String defaultReason, @JsonKey(name: 'gate_in')  String? gateIn,  bool locked)?  $default,) {final _that = this;
switch (_that) {
case _RegisterStudent() when $default != null:
return $default(_that.student,_that.stdId,_that.fullName,_that.state,_that.note,_that.source,_that.bunkFlag,_that.hold,_that.exemption,_that.allowedStates,_that.defaultState,_that.defaultReason,_that.gateIn,_that.locked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegisterStudent implements RegisterStudent {
  const _RegisterStudent({required this.student, @JsonKey(name: 'std_id') this.stdId = '', @JsonKey(name: 'full_name') this.fullName = '', @JsonKey(fromJson: MarkState.parse, toJson: _wire) this.state, this.note = '', this.source, @JsonKey(name: 'bunk_flag') this.bunkFlag, this.hold, this.exemption, @JsonKey(name: 'allowed_states', fromJson: _states, toJson: _wires)  List<MarkState>? allowedStates, @JsonKey(name: 'default_state', fromJson: MarkState.parse, toJson: _wire) this.defaultState, @JsonKey(name: 'default_reason') this.defaultReason = '', @JsonKey(name: 'gate_in') this.gateIn, this.locked = false}): _allowedStates = allowedStates;
  factory _RegisterStudent.fromJson(Map<String, dynamic> json) => _$RegisterStudentFromJson(json);

@override final  int student;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(fromJson: MarkState.parse, toJson: _wire) final  MarkState? state;
@override@JsonKey() final  String note;
@override final  String? source;
@override@JsonKey(name: 'bunk_flag') final  BunkFlagInfo? bunkFlag;
@override final  HoldNotice? hold;
@override final  ExemptionNotice? exemption;
 final  List<MarkState>? _allowedStates;
@override@JsonKey(name: 'allowed_states', fromJson: _states, toJson: _wires) List<MarkState>? get allowedStates {
  final value = _allowedStates;
  if (value == null) return null;
  if (_allowedStates is EqualUnmodifiableListView) return _allowedStates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'default_state', fromJson: MarkState.parse, toJson: _wire) final  MarkState? defaultState;
@override@JsonKey(name: 'default_reason') final  String defaultReason;
@override@JsonKey(name: 'gate_in') final  String? gateIn;
@override@JsonKey() final  bool locked;

/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterStudentCopyWith<_RegisterStudent> get copyWith => __$RegisterStudentCopyWithImpl<_RegisterStudent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegisterStudentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterStudent&&(identical(other.student, student) || other.student == student)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.state, state) || other.state == state)&&(identical(other.note, note) || other.note == note)&&(identical(other.source, source) || other.source == source)&&(identical(other.bunkFlag, bunkFlag) || other.bunkFlag == bunkFlag)&&(identical(other.hold, hold) || other.hold == hold)&&(identical(other.exemption, exemption) || other.exemption == exemption)&&const DeepCollectionEquality().equals(other.allowedStates, _allowedStates)&&(identical(other.defaultState, defaultState) || other.defaultState == defaultState)&&(identical(other.defaultReason, defaultReason) || other.defaultReason == defaultReason)&&(identical(other.gateIn, gateIn) || other.gateIn == gateIn)&&(identical(other.locked, locked) || other.locked == locked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,stdId,fullName,state,note,source,bunkFlag,hold,exemption,const DeepCollectionEquality().hash(_allowedStates),defaultState,defaultReason,gateIn,locked);
}

@override
String toString() {
    return 'RegisterStudent(student: $student, stdId: $stdId, fullName: $fullName, state: $state, note: $note, source: $source, bunkFlag: $bunkFlag, hold: $hold, exemption: $exemption, allowedStates: $allowedStates, defaultState: $defaultState, defaultReason: $defaultReason, gateIn: $gateIn, locked: $locked)';
}


}

/// @nodoc
abstract mixin class _$RegisterStudentCopyWith<$Res> implements $RegisterStudentCopyWith<$Res> {
  factory _$RegisterStudentCopyWith(_RegisterStudent value, $Res Function(_RegisterStudent) _then) = __$RegisterStudentCopyWithImpl;
@override @useResult
$Res call({
 int student,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'full_name') String fullName,@JsonKey(fromJson: MarkState.parse, toJson: _wire) MarkState? state, String note, String? source,@JsonKey(name: 'bunk_flag') BunkFlagInfo? bunkFlag, HoldNotice? hold, ExemptionNotice? exemption,@JsonKey(name: 'allowed_states', fromJson: _states, toJson: _wires) List<MarkState>? allowedStates,@JsonKey(name: 'default_state', fromJson: MarkState.parse, toJson: _wire) MarkState? defaultState,@JsonKey(name: 'default_reason') String defaultReason,@JsonKey(name: 'gate_in') String? gateIn, bool locked
});


@override $BunkFlagInfoCopyWith<$Res>? get bunkFlag;@override $HoldNoticeCopyWith<$Res>? get hold;@override $ExemptionNoticeCopyWith<$Res>? get exemption;

}
/// @nodoc
class __$RegisterStudentCopyWithImpl<$Res>
    implements _$RegisterStudentCopyWith<$Res> {
  __$RegisterStudentCopyWithImpl(this._self, this._then);

  final _RegisterStudent _self;
  final $Res Function(_RegisterStudent) _then;

/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? stdId = null,Object? fullName = null,Object? state = freezed,Object? note = null,Object? source = freezed,Object? bunkFlag = freezed,Object? hold = freezed,Object? exemption = freezed,Object? allowedStates = freezed,Object? defaultState = freezed,Object? defaultReason = null,Object? gateIn = freezed,Object? locked = null,}) {
  return _then(_RegisterStudent(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MarkState?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,bunkFlag: freezed == bunkFlag ? _self.bunkFlag : bunkFlag // ignore: cast_nullable_to_non_nullable
as BunkFlagInfo?,hold: freezed == hold ? _self.hold : hold // ignore: cast_nullable_to_non_nullable
as HoldNotice?,exemption: freezed == exemption ? _self.exemption : exemption // ignore: cast_nullable_to_non_nullable
as ExemptionNotice?,allowedStates: freezed == allowedStates ? _self._allowedStates : allowedStates // ignore: cast_nullable_to_non_nullable
as List<MarkState>?,defaultState: freezed == defaultState ? _self.defaultState : defaultState // ignore: cast_nullable_to_non_nullable
as MarkState?,defaultReason: null == defaultReason ? _self.defaultReason : defaultReason // ignore: cast_nullable_to_non_nullable
as String,gateIn: freezed == gateIn ? _self.gateIn : gateIn // ignore: cast_nullable_to_non_nullable
as String?,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BunkFlagInfoCopyWith<$Res>? get bunkFlag {
    if (_self.bunkFlag == null) {
    return null;
  }

  return $BunkFlagInfoCopyWith<$Res>(_self.bunkFlag!, (value) {
    return _then(_self.copyWith(bunkFlag: value));
  });
}/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HoldNoticeCopyWith<$Res>? get hold {
    if (_self.hold == null) {
    return null;
  }

  return $HoldNoticeCopyWith<$Res>(_self.hold!, (value) {
    return _then(_self.copyWith(hold: value));
  });
}/// Create a copy of RegisterStudent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExemptionNoticeCopyWith<$Res>? get exemption {
    if (_self.exemption == null) {
    return null;
  }

  return $ExemptionNoticeCopyWith<$Res>(_self.exemption!, (value) {
    return _then(_self.copyWith(exemption: value));
  });
}
}


/// @nodoc
mixin _$SessionRegister {

 OpsSession get session; String get date;@JsonKey(name: 'day_status') String get dayStatus;@JsonKey(name: 'your_role') String? get yourRole;@JsonKey(name: 'gate_first') bool get gateFirst; List<RegisterStudent> get students;
/// Create a copy of SessionRegister
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionRegisterCopyWith<SessionRegister> get copyWith => _$SessionRegisterCopyWithImpl<SessionRegister>(this as SessionRegister, _$identity);

  /// Serializes this SessionRegister to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionRegister;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionRegister&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.dayStatus, _this.dayStatus) || other.dayStatus == _this.dayStatus)&&(identical(other.yourRole, _this.yourRole) || other.yourRole == _this.yourRole)&&(identical(other.gateFirst, _this.gateFirst) || other.gateFirst == _this.gateFirst)&&const DeepCollectionEquality().equals(other.students, _this.students));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionRegister;
  return Object.hash(runtimeType,_this.session,_this.date,_this.dayStatus,_this.yourRole,_this.gateFirst,const DeepCollectionEquality().hash(_this.students));
}

@override
String toString() {
  final _this = this as SessionRegister;
  return 'SessionRegister(session: ${_this.session}, date: ${_this.date}, dayStatus: ${_this.dayStatus}, yourRole: ${_this.yourRole}, gateFirst: ${_this.gateFirst}, students: ${_this.students})';
}


}

/// @nodoc
abstract mixin class $SessionRegisterCopyWith<$Res>  {
  factory $SessionRegisterCopyWith(SessionRegister value, $Res Function(SessionRegister) _then) = _$SessionRegisterCopyWithImpl;
@useResult
$Res call({
 OpsSession session, String date,@JsonKey(name: 'day_status') String dayStatus,@JsonKey(name: 'your_role') String? yourRole,@JsonKey(name: 'gate_first') bool gateFirst, List<RegisterStudent> students
});


$OpsSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$SessionRegisterCopyWithImpl<$Res>
    implements $SessionRegisterCopyWith<$Res> {
  _$SessionRegisterCopyWithImpl(this._self, this._then);

  final SessionRegister _self;
  final $Res Function(SessionRegister) _then;

/// Create a copy of SessionRegister
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = null,Object? date = null,Object? dayStatus = null,Object? yourRole = freezed,Object? gateFirst = null,Object? students = null,}) {
  return _then(SessionRegister(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as OpsSession,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dayStatus: null == dayStatus ? _self.dayStatus : dayStatus // ignore: cast_nullable_to_non_nullable
as String,yourRole: freezed == yourRole ? _self.yourRole : yourRole // ignore: cast_nullable_to_non_nullable
as String?,gateFirst: null == gateFirst ? _self.gateFirst : gateFirst // ignore: cast_nullable_to_non_nullable
as bool,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as List<RegisterStudent>,
  ));
}
/// Create a copy of SessionRegister
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpsSessionCopyWith<$Res> get session {
  
  return $OpsSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionRegister].
extension SessionRegisterPatterns on SessionRegister {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionRegister value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionRegister() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionRegister value)  $default,){
final _that = this;
switch (_that) {
case _SessionRegister():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionRegister value)?  $default,){
final _that = this;
switch (_that) {
case _SessionRegister() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpsSession session,  String date, @JsonKey(name: 'day_status')  String dayStatus, @JsonKey(name: 'your_role')  String? yourRole, @JsonKey(name: 'gate_first')  bool gateFirst,  List<RegisterStudent> students)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionRegister() when $default != null:
return $default(_that.session,_that.date,_that.dayStatus,_that.yourRole,_that.gateFirst,_that.students);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpsSession session,  String date, @JsonKey(name: 'day_status')  String dayStatus, @JsonKey(name: 'your_role')  String? yourRole, @JsonKey(name: 'gate_first')  bool gateFirst,  List<RegisterStudent> students)  $default,) {final _that = this;
switch (_that) {
case _SessionRegister():
return $default(_that.session,_that.date,_that.dayStatus,_that.yourRole,_that.gateFirst,_that.students);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpsSession session,  String date, @JsonKey(name: 'day_status')  String dayStatus, @JsonKey(name: 'your_role')  String? yourRole, @JsonKey(name: 'gate_first')  bool gateFirst,  List<RegisterStudent> students)?  $default,) {final _that = this;
switch (_that) {
case _SessionRegister() when $default != null:
return $default(_that.session,_that.date,_that.dayStatus,_that.yourRole,_that.gateFirst,_that.students);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionRegister implements SessionRegister {
  const _SessionRegister({required this.session, required this.date, @JsonKey(name: 'day_status') this.dayStatus = 'open', @JsonKey(name: 'your_role') this.yourRole, @JsonKey(name: 'gate_first') this.gateFirst = true,  List<RegisterStudent> students = const <RegisterStudent>[]}): _students = students;
  factory _SessionRegister.fromJson(Map<String, dynamic> json) => _$SessionRegisterFromJson(json);

@override final  OpsSession session;
@override final  String date;
@override@JsonKey(name: 'day_status') final  String dayStatus;
@override@JsonKey(name: 'your_role') final  String? yourRole;
@override@JsonKey(name: 'gate_first') final  bool gateFirst;
 final  List<RegisterStudent> _students;
@override@JsonKey() List<RegisterStudent> get students {
  if (_students is EqualUnmodifiableListView) return _students;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_students);
}


/// Create a copy of SessionRegister
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionRegisterCopyWith<_SessionRegister> get copyWith => __$SessionRegisterCopyWithImpl<_SessionRegister>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionRegisterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionRegister&&(identical(other.session, session) || other.session == session)&&(identical(other.date, date) || other.date == date)&&(identical(other.dayStatus, dayStatus) || other.dayStatus == dayStatus)&&(identical(other.yourRole, yourRole) || other.yourRole == yourRole)&&(identical(other.gateFirst, gateFirst) || other.gateFirst == gateFirst)&&const DeepCollectionEquality().equals(other.students, _students));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,session,date,dayStatus,yourRole,gateFirst,const DeepCollectionEquality().hash(_students));
}

@override
String toString() {
    return 'SessionRegister(session: $session, date: $date, dayStatus: $dayStatus, yourRole: $yourRole, gateFirst: $gateFirst, students: $students)';
}


}

/// @nodoc
abstract mixin class _$SessionRegisterCopyWith<$Res> implements $SessionRegisterCopyWith<$Res> {
  factory _$SessionRegisterCopyWith(_SessionRegister value, $Res Function(_SessionRegister) _then) = __$SessionRegisterCopyWithImpl;
@override @useResult
$Res call({
 OpsSession session, String date,@JsonKey(name: 'day_status') String dayStatus,@JsonKey(name: 'your_role') String? yourRole,@JsonKey(name: 'gate_first') bool gateFirst, List<RegisterStudent> students
});


@override $OpsSessionCopyWith<$Res> get session;

}
/// @nodoc
class __$SessionRegisterCopyWithImpl<$Res>
    implements _$SessionRegisterCopyWith<$Res> {
  __$SessionRegisterCopyWithImpl(this._self, this._then);

  final _SessionRegister _self;
  final $Res Function(_SessionRegister) _then;

/// Create a copy of SessionRegister
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? session = null,Object? date = null,Object? dayStatus = null,Object? yourRole = freezed,Object? gateFirst = null,Object? students = null,}) {
  return _then(_SessionRegister(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as OpsSession,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dayStatus: null == dayStatus ? _self.dayStatus : dayStatus // ignore: cast_nullable_to_non_nullable
as String,yourRole: freezed == yourRole ? _self.yourRole : yourRole // ignore: cast_nullable_to_non_nullable
as String?,gateFirst: null == gateFirst ? _self.gateFirst : gateFirst // ignore: cast_nullable_to_non_nullable
as bool,students: null == students ? _self._students : students // ignore: cast_nullable_to_non_nullable
as List<RegisterStudent>,
  ));
}

/// Create a copy of SessionRegister
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpsSessionCopyWith<$Res> get session {
  
  return $OpsSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}


/// @nodoc
mixin _$MarkResult {

 int get changed; String get state;@JsonKey(name: 'open_bunk_flags') int get openBunkFlags;
/// Create a copy of MarkResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkResultCopyWith<MarkResult> get copyWith => _$MarkResultCopyWithImpl<MarkResult>(this as MarkResult, _$identity);

  /// Serializes this MarkResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkResult&&(identical(other.changed, _this.changed) || other.changed == _this.changed)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.openBunkFlags, _this.openBunkFlags) || other.openBunkFlags == _this.openBunkFlags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkResult;
  return Object.hash(runtimeType,_this.changed,_this.state,_this.openBunkFlags);
}

@override
String toString() {
  final _this = this as MarkResult;
  return 'MarkResult(changed: ${_this.changed}, state: ${_this.state}, openBunkFlags: ${_this.openBunkFlags})';
}


}

/// @nodoc
abstract mixin class $MarkResultCopyWith<$Res>  {
  factory $MarkResultCopyWith(MarkResult value, $Res Function(MarkResult) _then) = _$MarkResultCopyWithImpl;
@useResult
$Res call({
 int changed, String state,@JsonKey(name: 'open_bunk_flags') int openBunkFlags
});




}
/// @nodoc
class _$MarkResultCopyWithImpl<$Res>
    implements $MarkResultCopyWith<$Res> {
  _$MarkResultCopyWithImpl(this._self, this._then);

  final MarkResult _self;
  final $Res Function(MarkResult) _then;

/// Create a copy of MarkResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? changed = null,Object? state = null,Object? openBunkFlags = null,}) {
  return _then(MarkResult(
changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,openBunkFlags: null == openBunkFlags ? _self.openBunkFlags : openBunkFlags // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkResult].
extension MarkResultPatterns on MarkResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkResult value)  $default,){
final _that = this;
switch (_that) {
case _MarkResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkResult value)?  $default,){
final _that = this;
switch (_that) {
case _MarkResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int changed,  String state, @JsonKey(name: 'open_bunk_flags')  int openBunkFlags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkResult() when $default != null:
return $default(_that.changed,_that.state,_that.openBunkFlags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int changed,  String state, @JsonKey(name: 'open_bunk_flags')  int openBunkFlags)  $default,) {final _that = this;
switch (_that) {
case _MarkResult():
return $default(_that.changed,_that.state,_that.openBunkFlags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int changed,  String state, @JsonKey(name: 'open_bunk_flags')  int openBunkFlags)?  $default,) {final _that = this;
switch (_that) {
case _MarkResult() when $default != null:
return $default(_that.changed,_that.state,_that.openBunkFlags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkResult implements MarkResult {
  const _MarkResult({this.changed = 0, this.state = 'partial', @JsonKey(name: 'open_bunk_flags') this.openBunkFlags = 0});
  factory _MarkResult.fromJson(Map<String, dynamic> json) => _$MarkResultFromJson(json);

@override@JsonKey() final  int changed;
@override@JsonKey() final  String state;
@override@JsonKey(name: 'open_bunk_flags') final  int openBunkFlags;

/// Create a copy of MarkResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkResultCopyWith<_MarkResult> get copyWith => __$MarkResultCopyWithImpl<_MarkResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkResult&&(identical(other.changed, changed) || other.changed == changed)&&(identical(other.state, state) || other.state == state)&&(identical(other.openBunkFlags, openBunkFlags) || other.openBunkFlags == openBunkFlags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,changed,state,openBunkFlags);
}

@override
String toString() {
    return 'MarkResult(changed: $changed, state: $state, openBunkFlags: $openBunkFlags)';
}


}

/// @nodoc
abstract mixin class _$MarkResultCopyWith<$Res> implements $MarkResultCopyWith<$Res> {
  factory _$MarkResultCopyWith(_MarkResult value, $Res Function(_MarkResult) _then) = __$MarkResultCopyWithImpl;
@override @useResult
$Res call({
 int changed, String state,@JsonKey(name: 'open_bunk_flags') int openBunkFlags
});




}
/// @nodoc
class __$MarkResultCopyWithImpl<$Res>
    implements _$MarkResultCopyWith<$Res> {
  __$MarkResultCopyWithImpl(this._self, this._then);

  final _MarkResult _self;
  final $Res Function(_MarkResult) _then;

/// Create a copy of MarkResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? changed = null,Object? state = null,Object? openBunkFlags = null,}) {
  return _then(_MarkResult(
changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,openBunkFlags: null == openBunkFlags ? _self.openBunkFlags : openBunkFlags // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
