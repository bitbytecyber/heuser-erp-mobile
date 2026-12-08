// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_complaint.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaffPerson {

 int get id; String get name; String get code; String get department; String get designation;
/// Create a copy of StaffPerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffPersonCopyWith<StaffPerson> get copyWith => _$StaffPersonCopyWithImpl<StaffPerson>(this as StaffPerson, _$identity);

  /// Serializes this StaffPerson to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffPerson;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffPerson&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.designation, _this.designation) || other.designation == _this.designation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffPerson;
  return Object.hash(runtimeType,_this.id,_this.name,_this.code,_this.department,_this.designation);
}

@override
String toString() {
  final _this = this as StaffPerson;
  return 'StaffPerson(id: ${_this.id}, name: ${_this.name}, code: ${_this.code}, department: ${_this.department}, designation: ${_this.designation})';
}


}

/// @nodoc
abstract mixin class $StaffPersonCopyWith<$Res>  {
  factory $StaffPersonCopyWith(StaffPerson value, $Res Function(StaffPerson) _then) = _$StaffPersonCopyWithImpl;
@useResult
$Res call({
 int id, String name, String code, String department, String designation
});




}
/// @nodoc
class _$StaffPersonCopyWithImpl<$Res>
    implements $StaffPersonCopyWith<$Res> {
  _$StaffPersonCopyWithImpl(this._self, this._then);

  final StaffPerson _self;
  final $Res Function(StaffPerson) _then;

/// Create a copy of StaffPerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? code = null,Object? department = null,Object? designation = null,}) {
  return _then(StaffPerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffPerson].
extension StaffPersonPatterns on StaffPerson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffPerson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffPerson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffPerson value)  $default,){
final _that = this;
switch (_that) {
case _StaffPerson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffPerson value)?  $default,){
final _that = this;
switch (_that) {
case _StaffPerson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String code,  String department,  String designation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffPerson() when $default != null:
return $default(_that.id,_that.name,_that.code,_that.department,_that.designation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String code,  String department,  String designation)  $default,) {final _that = this;
switch (_that) {
case _StaffPerson():
return $default(_that.id,_that.name,_that.code,_that.department,_that.designation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String code,  String department,  String designation)?  $default,) {final _that = this;
switch (_that) {
case _StaffPerson() when $default != null:
return $default(_that.id,_that.name,_that.code,_that.department,_that.designation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffPerson implements StaffPerson {
  const _StaffPerson({required this.id, this.name = '', this.code = '', this.department = '', this.designation = ''});
  factory _StaffPerson.fromJson(Map<String, dynamic> json) => _$StaffPersonFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String code;
@override@JsonKey() final  String department;
@override@JsonKey() final  String designation;

/// Create a copy of StaffPerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffPersonCopyWith<_StaffPerson> get copyWith => __$StaffPersonCopyWithImpl<_StaffPerson>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffPersonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffPerson&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.code, code) || other.code == code)&&(identical(other.department, department) || other.department == department)&&(identical(other.designation, designation) || other.designation == designation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,code,department,designation);
}

@override
String toString() {
    return 'StaffPerson(id: $id, name: $name, code: $code, department: $department, designation: $designation)';
}


}

/// @nodoc
abstract mixin class _$StaffPersonCopyWith<$Res> implements $StaffPersonCopyWith<$Res> {
  factory _$StaffPersonCopyWith(_StaffPerson value, $Res Function(_StaffPerson) _then) = __$StaffPersonCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String code, String department, String designation
});




}
/// @nodoc
class __$StaffPersonCopyWithImpl<$Res>
    implements _$StaffPersonCopyWith<$Res> {
  __$StaffPersonCopyWithImpl(this._self, this._then);

  final _StaffPerson _self;
  final $Res Function(_StaffPerson) _then;

/// Create a copy of StaffPerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? code = null,Object? department = null,Object? designation = null,}) {
  return _then(_StaffPerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$HrHistoryLine {

 String? get at; String? get by; String get text;
/// Create a copy of HrHistoryLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HrHistoryLineCopyWith<HrHistoryLine> get copyWith => _$HrHistoryLineCopyWithImpl<HrHistoryLine>(this as HrHistoryLine, _$identity);

  /// Serializes this HrHistoryLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HrHistoryLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HrHistoryLine&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.by, _this.by) || other.by == _this.by)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HrHistoryLine;
  return Object.hash(runtimeType,_this.at,_this.by,_this.text);
}

@override
String toString() {
  final _this = this as HrHistoryLine;
  return 'HrHistoryLine(at: ${_this.at}, by: ${_this.by}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $HrHistoryLineCopyWith<$Res>  {
  factory $HrHistoryLineCopyWith(HrHistoryLine value, $Res Function(HrHistoryLine) _then) = _$HrHistoryLineCopyWithImpl;
@useResult
$Res call({
 String? at, String? by, String text
});




}
/// @nodoc
class _$HrHistoryLineCopyWithImpl<$Res>
    implements $HrHistoryLineCopyWith<$Res> {
  _$HrHistoryLineCopyWithImpl(this._self, this._then);

  final HrHistoryLine _self;
  final $Res Function(HrHistoryLine) _then;

/// Create a copy of HrHistoryLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? at = freezed,Object? by = freezed,Object? text = null,}) {
  return _then(HrHistoryLine(
at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,by: freezed == by ? _self.by : by // ignore: cast_nullable_to_non_nullable
as String?,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HrHistoryLine].
extension HrHistoryLinePatterns on HrHistoryLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HrHistoryLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HrHistoryLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HrHistoryLine value)  $default,){
final _that = this;
switch (_that) {
case _HrHistoryLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HrHistoryLine value)?  $default,){
final _that = this;
switch (_that) {
case _HrHistoryLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? at,  String? by,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HrHistoryLine() when $default != null:
return $default(_that.at,_that.by,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? at,  String? by,  String text)  $default,) {final _that = this;
switch (_that) {
case _HrHistoryLine():
return $default(_that.at,_that.by,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? at,  String? by,  String text)?  $default,) {final _that = this;
switch (_that) {
case _HrHistoryLine() when $default != null:
return $default(_that.at,_that.by,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HrHistoryLine implements HrHistoryLine {
  const _HrHistoryLine({this.at, this.by, this.text = ''});
  factory _HrHistoryLine.fromJson(Map<String, dynamic> json) => _$HrHistoryLineFromJson(json);

@override final  String? at;
@override final  String? by;
@override@JsonKey() final  String text;

/// Create a copy of HrHistoryLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HrHistoryLineCopyWith<_HrHistoryLine> get copyWith => __$HrHistoryLineCopyWithImpl<_HrHistoryLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HrHistoryLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HrHistoryLine&&(identical(other.at, at) || other.at == at)&&(identical(other.by, by) || other.by == by)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,at,by,text);
}

@override
String toString() {
    return 'HrHistoryLine(at: $at, by: $by, text: $text)';
}


}

/// @nodoc
abstract mixin class _$HrHistoryLineCopyWith<$Res> implements $HrHistoryLineCopyWith<$Res> {
  factory _$HrHistoryLineCopyWith(_HrHistoryLine value, $Res Function(_HrHistoryLine) _then) = __$HrHistoryLineCopyWithImpl;
@override @useResult
$Res call({
 String? at, String? by, String text
});




}
/// @nodoc
class __$HrHistoryLineCopyWithImpl<$Res>
    implements _$HrHistoryLineCopyWith<$Res> {
  __$HrHistoryLineCopyWithImpl(this._self, this._then);

  final _HrHistoryLine _self;
  final $Res Function(_HrHistoryLine) _then;

/// Create a copy of HrHistoryLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? at = freezed,Object? by = freezed,Object? text = null,}) {
  return _then(_HrHistoryLine(
at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,by: freezed == by ? _self.by : by // ignore: cast_nullable_to_non_nullable
as String?,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StaffComplaint {

 int get id; StaffPerson get complainant; List<StaffPerson> get subjects; String get category;@JsonKey(name: 'category_label') String get categoryLabel; String get description;@JsonKey(name: 'incident_on') String? get incidentOn; String get status;@JsonKey(name: 'status_label') String get statusLabel; String get outcome;@JsonKey(name: 'filed_by') String? get filedBy;@JsonKey(name: 'filed_at') String? get filedAt;@JsonKey(name: 'closed_at') String? get closedAt; List<HrHistoryLine> get history;
/// Create a copy of StaffComplaint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffComplaintCopyWith<StaffComplaint> get copyWith => _$StaffComplaintCopyWithImpl<StaffComplaint>(this as StaffComplaint, _$identity);

  /// Serializes this StaffComplaint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffComplaint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffComplaint&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.complainant, _this.complainant) || other.complainant == _this.complainant)&&const DeepCollectionEquality().equals(other.subjects, _this.subjects)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.categoryLabel, _this.categoryLabel) || other.categoryLabel == _this.categoryLabel)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.incidentOn, _this.incidentOn) || other.incidentOn == _this.incidentOn)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.filedBy, _this.filedBy) || other.filedBy == _this.filedBy)&&(identical(other.filedAt, _this.filedAt) || other.filedAt == _this.filedAt)&&(identical(other.closedAt, _this.closedAt) || other.closedAt == _this.closedAt)&&const DeepCollectionEquality().equals(other.history, _this.history));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffComplaint;
  return Object.hash(runtimeType,_this.id,_this.complainant,const DeepCollectionEquality().hash(_this.subjects),_this.category,_this.categoryLabel,_this.description,_this.incidentOn,_this.status,_this.statusLabel,_this.outcome,_this.filedBy,_this.filedAt,_this.closedAt,const DeepCollectionEquality().hash(_this.history));
}

@override
String toString() {
  final _this = this as StaffComplaint;
  return 'StaffComplaint(id: ${_this.id}, complainant: ${_this.complainant}, subjects: ${_this.subjects}, category: ${_this.category}, categoryLabel: ${_this.categoryLabel}, description: ${_this.description}, incidentOn: ${_this.incidentOn}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, outcome: ${_this.outcome}, filedBy: ${_this.filedBy}, filedAt: ${_this.filedAt}, closedAt: ${_this.closedAt}, history: ${_this.history})';
}


}

/// @nodoc
abstract mixin class $StaffComplaintCopyWith<$Res>  {
  factory $StaffComplaintCopyWith(StaffComplaint value, $Res Function(StaffComplaint) _then) = _$StaffComplaintCopyWithImpl;
@useResult
$Res call({
 int id, StaffPerson complainant, List<StaffPerson> subjects, String category,@JsonKey(name: 'category_label') String categoryLabel, String description,@JsonKey(name: 'incident_on') String? incidentOn, String status,@JsonKey(name: 'status_label') String statusLabel, String outcome,@JsonKey(name: 'filed_by') String? filedBy,@JsonKey(name: 'filed_at') String? filedAt,@JsonKey(name: 'closed_at') String? closedAt, List<HrHistoryLine> history
});


$StaffPersonCopyWith<$Res> get complainant;

}
/// @nodoc
class _$StaffComplaintCopyWithImpl<$Res>
    implements $StaffComplaintCopyWith<$Res> {
  _$StaffComplaintCopyWithImpl(this._self, this._then);

  final StaffComplaint _self;
  final $Res Function(StaffComplaint) _then;

/// Create a copy of StaffComplaint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? complainant = null,Object? subjects = null,Object? category = null,Object? categoryLabel = null,Object? description = null,Object? incidentOn = freezed,Object? status = null,Object? statusLabel = null,Object? outcome = null,Object? filedBy = freezed,Object? filedAt = freezed,Object? closedAt = freezed,Object? history = null,}) {
  return _then(StaffComplaint(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,complainant: null == complainant ? _self.complainant : complainant // ignore: cast_nullable_to_non_nullable
as StaffPerson,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<StaffPerson>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryLabel: null == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,incidentOn: freezed == incidentOn ? _self.incidentOn : incidentOn // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,filedBy: freezed == filedBy ? _self.filedBy : filedBy // ignore: cast_nullable_to_non_nullable
as String?,filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as String?,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<HrHistoryLine>,
  ));
}
/// Create a copy of StaffComplaint
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffPersonCopyWith<$Res> get complainant {
  
  return $StaffPersonCopyWith<$Res>(_self.complainant, (value) {
    return _then(_self.copyWith(complainant: value));
  });
}
}


/// Adds pattern-matching-related methods to [StaffComplaint].
extension StaffComplaintPatterns on StaffComplaint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffComplaint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffComplaint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffComplaint value)  $default,){
final _that = this;
switch (_that) {
case _StaffComplaint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffComplaint value)?  $default,){
final _that = this;
switch (_that) {
case _StaffComplaint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  StaffPerson complainant,  List<StaffPerson> subjects,  String category, @JsonKey(name: 'category_label')  String categoryLabel,  String description, @JsonKey(name: 'incident_on')  String? incidentOn,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String outcome, @JsonKey(name: 'filed_by')  String? filedBy, @JsonKey(name: 'filed_at')  String? filedAt, @JsonKey(name: 'closed_at')  String? closedAt,  List<HrHistoryLine> history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffComplaint() when $default != null:
return $default(_that.id,_that.complainant,_that.subjects,_that.category,_that.categoryLabel,_that.description,_that.incidentOn,_that.status,_that.statusLabel,_that.outcome,_that.filedBy,_that.filedAt,_that.closedAt,_that.history);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  StaffPerson complainant,  List<StaffPerson> subjects,  String category, @JsonKey(name: 'category_label')  String categoryLabel,  String description, @JsonKey(name: 'incident_on')  String? incidentOn,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String outcome, @JsonKey(name: 'filed_by')  String? filedBy, @JsonKey(name: 'filed_at')  String? filedAt, @JsonKey(name: 'closed_at')  String? closedAt,  List<HrHistoryLine> history)  $default,) {final _that = this;
switch (_that) {
case _StaffComplaint():
return $default(_that.id,_that.complainant,_that.subjects,_that.category,_that.categoryLabel,_that.description,_that.incidentOn,_that.status,_that.statusLabel,_that.outcome,_that.filedBy,_that.filedAt,_that.closedAt,_that.history);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  StaffPerson complainant,  List<StaffPerson> subjects,  String category, @JsonKey(name: 'category_label')  String categoryLabel,  String description, @JsonKey(name: 'incident_on')  String? incidentOn,  String status, @JsonKey(name: 'status_label')  String statusLabel,  String outcome, @JsonKey(name: 'filed_by')  String? filedBy, @JsonKey(name: 'filed_at')  String? filedAt, @JsonKey(name: 'closed_at')  String? closedAt,  List<HrHistoryLine> history)?  $default,) {final _that = this;
switch (_that) {
case _StaffComplaint() when $default != null:
return $default(_that.id,_that.complainant,_that.subjects,_that.category,_that.categoryLabel,_that.description,_that.incidentOn,_that.status,_that.statusLabel,_that.outcome,_that.filedBy,_that.filedAt,_that.closedAt,_that.history);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffComplaint extends StaffComplaint {
  const _StaffComplaint({required this.id, required this.complainant,  List<StaffPerson> subjects = const <StaffPerson>[], this.category = 'other', @JsonKey(name: 'category_label') this.categoryLabel = '', this.description = '', @JsonKey(name: 'incident_on') this.incidentOn, this.status = 'open', @JsonKey(name: 'status_label') this.statusLabel = '', this.outcome = '', @JsonKey(name: 'filed_by') this.filedBy, @JsonKey(name: 'filed_at') this.filedAt, @JsonKey(name: 'closed_at') this.closedAt,  List<HrHistoryLine> history = const <HrHistoryLine>[]}): _subjects = subjects,_history = history,super._();
  factory _StaffComplaint.fromJson(Map<String, dynamic> json) => _$StaffComplaintFromJson(json);

@override final  int id;
@override final  StaffPerson complainant;
 final  List<StaffPerson> _subjects;
@override@JsonKey() List<StaffPerson> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

@override@JsonKey() final  String category;
@override@JsonKey(name: 'category_label') final  String categoryLabel;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'incident_on') final  String? incidentOn;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey() final  String outcome;
@override@JsonKey(name: 'filed_by') final  String? filedBy;
@override@JsonKey(name: 'filed_at') final  String? filedAt;
@override@JsonKey(name: 'closed_at') final  String? closedAt;
 final  List<HrHistoryLine> _history;
@override@JsonKey() List<HrHistoryLine> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of StaffComplaint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffComplaintCopyWith<_StaffComplaint> get copyWith => __$StaffComplaintCopyWithImpl<_StaffComplaint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffComplaintToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffComplaint&&(identical(other.id, id) || other.id == id)&&(identical(other.complainant, complainant) || other.complainant == complainant)&&const DeepCollectionEquality().equals(other.subjects, _subjects)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryLabel, categoryLabel) || other.categoryLabel == categoryLabel)&&(identical(other.description, description) || other.description == description)&&(identical(other.incidentOn, incidentOn) || other.incidentOn == incidentOn)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.filedBy, filedBy) || other.filedBy == filedBy)&&(identical(other.filedAt, filedAt) || other.filedAt == filedAt)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&const DeepCollectionEquality().equals(other.history, _history));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,complainant,const DeepCollectionEquality().hash(_subjects),category,categoryLabel,description,incidentOn,status,statusLabel,outcome,filedBy,filedAt,closedAt,const DeepCollectionEquality().hash(_history));
}

@override
String toString() {
    return 'StaffComplaint(id: $id, complainant: $complainant, subjects: $subjects, category: $category, categoryLabel: $categoryLabel, description: $description, incidentOn: $incidentOn, status: $status, statusLabel: $statusLabel, outcome: $outcome, filedBy: $filedBy, filedAt: $filedAt, closedAt: $closedAt, history: $history)';
}


}

/// @nodoc
abstract mixin class _$StaffComplaintCopyWith<$Res> implements $StaffComplaintCopyWith<$Res> {
  factory _$StaffComplaintCopyWith(_StaffComplaint value, $Res Function(_StaffComplaint) _then) = __$StaffComplaintCopyWithImpl;
@override @useResult
$Res call({
 int id, StaffPerson complainant, List<StaffPerson> subjects, String category,@JsonKey(name: 'category_label') String categoryLabel, String description,@JsonKey(name: 'incident_on') String? incidentOn, String status,@JsonKey(name: 'status_label') String statusLabel, String outcome,@JsonKey(name: 'filed_by') String? filedBy,@JsonKey(name: 'filed_at') String? filedAt,@JsonKey(name: 'closed_at') String? closedAt, List<HrHistoryLine> history
});


@override $StaffPersonCopyWith<$Res> get complainant;

}
/// @nodoc
class __$StaffComplaintCopyWithImpl<$Res>
    implements _$StaffComplaintCopyWith<$Res> {
  __$StaffComplaintCopyWithImpl(this._self, this._then);

  final _StaffComplaint _self;
  final $Res Function(_StaffComplaint) _then;

/// Create a copy of StaffComplaint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? complainant = null,Object? subjects = null,Object? category = null,Object? categoryLabel = null,Object? description = null,Object? incidentOn = freezed,Object? status = null,Object? statusLabel = null,Object? outcome = null,Object? filedBy = freezed,Object? filedAt = freezed,Object? closedAt = freezed,Object? history = null,}) {
  return _then(_StaffComplaint(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,complainant: null == complainant ? _self.complainant : complainant // ignore: cast_nullable_to_non_nullable
as StaffPerson,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<StaffPerson>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryLabel: null == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,incidentOn: freezed == incidentOn ? _self.incidentOn : incidentOn // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,filedBy: freezed == filedBy ? _self.filedBy : filedBy // ignore: cast_nullable_to_non_nullable
as String?,filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as String?,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<HrHistoryLine>,
  ));
}

/// Create a copy of StaffComplaint
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffPersonCopyWith<$Res> get complainant {
  
  return $StaffPersonCopyWith<$Res>(_self.complainant, (value) {
    return _then(_self.copyWith(complainant: value));
  });
}
}


/// @nodoc
mixin _$ComplaintList {

 List<StaffComplaint> get complaints;@JsonKey(name: 'can_manage') bool get canManage;
/// Create a copy of ComplaintList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintListCopyWith<ComplaintList> get copyWith => _$ComplaintListCopyWithImpl<ComplaintList>(this as ComplaintList, _$identity);

  /// Serializes this ComplaintList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ComplaintList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintList&&const DeepCollectionEquality().equals(other.complaints, _this.complaints)&&(identical(other.canManage, _this.canManage) || other.canManage == _this.canManage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComplaintList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.complaints),_this.canManage);
}

@override
String toString() {
  final _this = this as ComplaintList;
  return 'ComplaintList(complaints: ${_this.complaints}, canManage: ${_this.canManage})';
}


}

/// @nodoc
abstract mixin class $ComplaintListCopyWith<$Res>  {
  factory $ComplaintListCopyWith(ComplaintList value, $Res Function(ComplaintList) _then) = _$ComplaintListCopyWithImpl;
@useResult
$Res call({
 List<StaffComplaint> complaints,@JsonKey(name: 'can_manage') bool canManage
});




}
/// @nodoc
class _$ComplaintListCopyWithImpl<$Res>
    implements $ComplaintListCopyWith<$Res> {
  _$ComplaintListCopyWithImpl(this._self, this._then);

  final ComplaintList _self;
  final $Res Function(ComplaintList) _then;

/// Create a copy of ComplaintList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? complaints = null,Object? canManage = null,}) {
  return _then(ComplaintList(
complaints: null == complaints ? _self.complaints : complaints // ignore: cast_nullable_to_non_nullable
as List<StaffComplaint>,canManage: null == canManage ? _self.canManage : canManage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ComplaintList].
extension ComplaintListPatterns on ComplaintList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComplaintList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComplaintList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComplaintList value)  $default,){
final _that = this;
switch (_that) {
case _ComplaintList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComplaintList value)?  $default,){
final _that = this;
switch (_that) {
case _ComplaintList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StaffComplaint> complaints, @JsonKey(name: 'can_manage')  bool canManage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComplaintList() when $default != null:
return $default(_that.complaints,_that.canManage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StaffComplaint> complaints, @JsonKey(name: 'can_manage')  bool canManage)  $default,) {final _that = this;
switch (_that) {
case _ComplaintList():
return $default(_that.complaints,_that.canManage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StaffComplaint> complaints, @JsonKey(name: 'can_manage')  bool canManage)?  $default,) {final _that = this;
switch (_that) {
case _ComplaintList() when $default != null:
return $default(_that.complaints,_that.canManage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ComplaintList implements ComplaintList {
  const _ComplaintList({ List<StaffComplaint> complaints = const <StaffComplaint>[], @JsonKey(name: 'can_manage') this.canManage = false}): _complaints = complaints;
  factory _ComplaintList.fromJson(Map<String, dynamic> json) => _$ComplaintListFromJson(json);

 final  List<StaffComplaint> _complaints;
@override@JsonKey() List<StaffComplaint> get complaints {
  if (_complaints is EqualUnmodifiableListView) return _complaints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_complaints);
}

@override@JsonKey(name: 'can_manage') final  bool canManage;

/// Create a copy of ComplaintList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintListCopyWith<_ComplaintList> get copyWith => __$ComplaintListCopyWithImpl<_ComplaintList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComplaintListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComplaintList&&const DeepCollectionEquality().equals(other.complaints, _complaints)&&(identical(other.canManage, canManage) || other.canManage == canManage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_complaints),canManage);
}

@override
String toString() {
    return 'ComplaintList(complaints: $complaints, canManage: $canManage)';
}


}

/// @nodoc
abstract mixin class _$ComplaintListCopyWith<$Res> implements $ComplaintListCopyWith<$Res> {
  factory _$ComplaintListCopyWith(_ComplaintList value, $Res Function(_ComplaintList) _then) = __$ComplaintListCopyWithImpl;
@override @useResult
$Res call({
 List<StaffComplaint> complaints,@JsonKey(name: 'can_manage') bool canManage
});




}
/// @nodoc
class __$ComplaintListCopyWithImpl<$Res>
    implements _$ComplaintListCopyWith<$Res> {
  __$ComplaintListCopyWithImpl(this._self, this._then);

  final _ComplaintList _self;
  final $Res Function(_ComplaintList) _then;

/// Create a copy of ComplaintList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? complaints = null,Object? canManage = null,}) {
  return _then(_ComplaintList(
complaints: null == complaints ? _self._complaints : complaints // ignore: cast_nullable_to_non_nullable
as List<StaffComplaint>,canManage: null == canManage ? _self.canManage : canManage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$HrChoice {

 String get value; String get label;
/// Create a copy of HrChoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HrChoiceCopyWith<HrChoice> get copyWith => _$HrChoiceCopyWithImpl<HrChoice>(this as HrChoice, _$identity);

  /// Serializes this HrChoice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HrChoice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HrChoice&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HrChoice;
  return Object.hash(runtimeType,_this.value,_this.label);
}

@override
String toString() {
  final _this = this as HrChoice;
  return 'HrChoice(value: ${_this.value}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $HrChoiceCopyWith<$Res>  {
  factory $HrChoiceCopyWith(HrChoice value, $Res Function(HrChoice) _then) = _$HrChoiceCopyWithImpl;
@useResult
$Res call({
 String value, String label
});




}
/// @nodoc
class _$HrChoiceCopyWithImpl<$Res>
    implements $HrChoiceCopyWith<$Res> {
  _$HrChoiceCopyWithImpl(this._self, this._then);

  final HrChoice _self;
  final $Res Function(HrChoice) _then;

/// Create a copy of HrChoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? label = null,}) {
  return _then(HrChoice(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HrChoice].
extension HrChoicePatterns on HrChoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HrChoice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HrChoice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HrChoice value)  $default,){
final _that = this;
switch (_that) {
case _HrChoice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HrChoice value)?  $default,){
final _that = this;
switch (_that) {
case _HrChoice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String value,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HrChoice() when $default != null:
return $default(_that.value,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String value,  String label)  $default,) {final _that = this;
switch (_that) {
case _HrChoice():
return $default(_that.value,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String value,  String label)?  $default,) {final _that = this;
switch (_that) {
case _HrChoice() when $default != null:
return $default(_that.value,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HrChoice implements HrChoice {
  const _HrChoice({required this.value, this.label = ''});
  factory _HrChoice.fromJson(Map<String, dynamic> json) => _$HrChoiceFromJson(json);

@override final  String value;
@override@JsonKey() final  String label;

/// Create a copy of HrChoice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HrChoiceCopyWith<_HrChoice> get copyWith => __$HrChoiceCopyWithImpl<_HrChoice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HrChoiceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HrChoice&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,label);
}

@override
String toString() {
    return 'HrChoice(value: $value, label: $label)';
}


}

/// @nodoc
abstract mixin class _$HrChoiceCopyWith<$Res> implements $HrChoiceCopyWith<$Res> {
  factory _$HrChoiceCopyWith(_HrChoice value, $Res Function(_HrChoice) _then) = __$HrChoiceCopyWithImpl;
@override @useResult
$Res call({
 String value, String label
});




}
/// @nodoc
class __$HrChoiceCopyWithImpl<$Res>
    implements _$HrChoiceCopyWith<$Res> {
  __$HrChoiceCopyWithImpl(this._self, this._then);

  final _HrChoice _self;
  final $Res Function(_HrChoice) _then;

/// Create a copy of HrChoice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? label = null,}) {
  return _then(_HrChoice(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ComplaintOptions {

 List<StaffPerson> get employees;@JsonKey(name: 'complaint_categories') List<HrChoice> get complaintCategories;
/// Create a copy of ComplaintOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintOptionsCopyWith<ComplaintOptions> get copyWith => _$ComplaintOptionsCopyWithImpl<ComplaintOptions>(this as ComplaintOptions, _$identity);

  /// Serializes this ComplaintOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ComplaintOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintOptions&&const DeepCollectionEquality().equals(other.employees, _this.employees)&&const DeepCollectionEquality().equals(other.complaintCategories, _this.complaintCategories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComplaintOptions;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.employees),const DeepCollectionEquality().hash(_this.complaintCategories));
}

@override
String toString() {
  final _this = this as ComplaintOptions;
  return 'ComplaintOptions(employees: ${_this.employees}, complaintCategories: ${_this.complaintCategories})';
}


}

/// @nodoc
abstract mixin class $ComplaintOptionsCopyWith<$Res>  {
  factory $ComplaintOptionsCopyWith(ComplaintOptions value, $Res Function(ComplaintOptions) _then) = _$ComplaintOptionsCopyWithImpl;
@useResult
$Res call({
 List<StaffPerson> employees,@JsonKey(name: 'complaint_categories') List<HrChoice> complaintCategories
});




}
/// @nodoc
class _$ComplaintOptionsCopyWithImpl<$Res>
    implements $ComplaintOptionsCopyWith<$Res> {
  _$ComplaintOptionsCopyWithImpl(this._self, this._then);

  final ComplaintOptions _self;
  final $Res Function(ComplaintOptions) _then;

/// Create a copy of ComplaintOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employees = null,Object? complaintCategories = null,}) {
  return _then(ComplaintOptions(
employees: null == employees ? _self.employees : employees // ignore: cast_nullable_to_non_nullable
as List<StaffPerson>,complaintCategories: null == complaintCategories ? _self.complaintCategories : complaintCategories // ignore: cast_nullable_to_non_nullable
as List<HrChoice>,
  ));
}

}


/// Adds pattern-matching-related methods to [ComplaintOptions].
extension ComplaintOptionsPatterns on ComplaintOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComplaintOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComplaintOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComplaintOptions value)  $default,){
final _that = this;
switch (_that) {
case _ComplaintOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComplaintOptions value)?  $default,){
final _that = this;
switch (_that) {
case _ComplaintOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StaffPerson> employees, @JsonKey(name: 'complaint_categories')  List<HrChoice> complaintCategories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComplaintOptions() when $default != null:
return $default(_that.employees,_that.complaintCategories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StaffPerson> employees, @JsonKey(name: 'complaint_categories')  List<HrChoice> complaintCategories)  $default,) {final _that = this;
switch (_that) {
case _ComplaintOptions():
return $default(_that.employees,_that.complaintCategories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StaffPerson> employees, @JsonKey(name: 'complaint_categories')  List<HrChoice> complaintCategories)?  $default,) {final _that = this;
switch (_that) {
case _ComplaintOptions() when $default != null:
return $default(_that.employees,_that.complaintCategories);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ComplaintOptions implements ComplaintOptions {
  const _ComplaintOptions({ List<StaffPerson> employees = const <StaffPerson>[], @JsonKey(name: 'complaint_categories')  List<HrChoice> complaintCategories = const <HrChoice>[]}): _employees = employees,_complaintCategories = complaintCategories;
  factory _ComplaintOptions.fromJson(Map<String, dynamic> json) => _$ComplaintOptionsFromJson(json);

 final  List<StaffPerson> _employees;
@override@JsonKey() List<StaffPerson> get employees {
  if (_employees is EqualUnmodifiableListView) return _employees;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_employees);
}

 final  List<HrChoice> _complaintCategories;
@override@JsonKey(name: 'complaint_categories') List<HrChoice> get complaintCategories {
  if (_complaintCategories is EqualUnmodifiableListView) return _complaintCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_complaintCategories);
}


/// Create a copy of ComplaintOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintOptionsCopyWith<_ComplaintOptions> get copyWith => __$ComplaintOptionsCopyWithImpl<_ComplaintOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComplaintOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComplaintOptions&&const DeepCollectionEquality().equals(other.employees, _employees)&&const DeepCollectionEquality().equals(other.complaintCategories, _complaintCategories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_employees),const DeepCollectionEquality().hash(_complaintCategories));
}

@override
String toString() {
    return 'ComplaintOptions(employees: $employees, complaintCategories: $complaintCategories)';
}


}

/// @nodoc
abstract mixin class _$ComplaintOptionsCopyWith<$Res> implements $ComplaintOptionsCopyWith<$Res> {
  factory _$ComplaintOptionsCopyWith(_ComplaintOptions value, $Res Function(_ComplaintOptions) _then) = __$ComplaintOptionsCopyWithImpl;
@override @useResult
$Res call({
 List<StaffPerson> employees,@JsonKey(name: 'complaint_categories') List<HrChoice> complaintCategories
});




}
/// @nodoc
class __$ComplaintOptionsCopyWithImpl<$Res>
    implements _$ComplaintOptionsCopyWith<$Res> {
  __$ComplaintOptionsCopyWithImpl(this._self, this._then);

  final _ComplaintOptions _self;
  final $Res Function(_ComplaintOptions) _then;

/// Create a copy of ComplaintOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employees = null,Object? complaintCategories = null,}) {
  return _then(_ComplaintOptions(
employees: null == employees ? _self._employees : employees // ignore: cast_nullable_to_non_nullable
as List<StaffPerson>,complaintCategories: null == complaintCategories ? _self._complaintCategories : complaintCategories // ignore: cast_nullable_to_non_nullable
as List<HrChoice>,
  ));
}


}

// dart format on
