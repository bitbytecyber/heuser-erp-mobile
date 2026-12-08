// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_appeals.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentAppeals {

 List<Appealable> get appealable; List<AppealRow> get appeals;
/// Create a copy of StudentAppeals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentAppealsCopyWith<StudentAppeals> get copyWith => _$StudentAppealsCopyWithImpl<StudentAppeals>(this as StudentAppeals, _$identity);

  /// Serializes this StudentAppeals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentAppeals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentAppeals&&const DeepCollectionEquality().equals(other.appealable, _this.appealable)&&const DeepCollectionEquality().equals(other.appeals, _this.appeals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentAppeals;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.appealable),const DeepCollectionEquality().hash(_this.appeals));
}

@override
String toString() {
  final _this = this as StudentAppeals;
  return 'StudentAppeals(appealable: ${_this.appealable}, appeals: ${_this.appeals})';
}


}

/// @nodoc
abstract mixin class $StudentAppealsCopyWith<$Res>  {
  factory $StudentAppealsCopyWith(StudentAppeals value, $Res Function(StudentAppeals) _then) = _$StudentAppealsCopyWithImpl;
@useResult
$Res call({
 List<Appealable> appealable, List<AppealRow> appeals
});




}
/// @nodoc
class _$StudentAppealsCopyWithImpl<$Res>
    implements $StudentAppealsCopyWith<$Res> {
  _$StudentAppealsCopyWithImpl(this._self, this._then);

  final StudentAppeals _self;
  final $Res Function(StudentAppeals) _then;

/// Create a copy of StudentAppeals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appealable = null,Object? appeals = null,}) {
  return _then(StudentAppeals(
appealable: null == appealable ? _self.appealable : appealable // ignore: cast_nullable_to_non_nullable
as List<Appealable>,appeals: null == appeals ? _self.appeals : appeals // ignore: cast_nullable_to_non_nullable
as List<AppealRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentAppeals].
extension StudentAppealsPatterns on StudentAppeals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentAppeals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentAppeals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentAppeals value)  $default,){
final _that = this;
switch (_that) {
case _StudentAppeals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentAppeals value)?  $default,){
final _that = this;
switch (_that) {
case _StudentAppeals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Appealable> appealable,  List<AppealRow> appeals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentAppeals() when $default != null:
return $default(_that.appealable,_that.appeals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Appealable> appealable,  List<AppealRow> appeals)  $default,) {final _that = this;
switch (_that) {
case _StudentAppeals():
return $default(_that.appealable,_that.appeals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Appealable> appealable,  List<AppealRow> appeals)?  $default,) {final _that = this;
switch (_that) {
case _StudentAppeals() when $default != null:
return $default(_that.appealable,_that.appeals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentAppeals implements StudentAppeals {
  const _StudentAppeals({ List<Appealable> appealable = const <Appealable>[],  List<AppealRow> appeals = const <AppealRow>[]}): _appealable = appealable,_appeals = appeals;
  factory _StudentAppeals.fromJson(Map<String, dynamic> json) => _$StudentAppealsFromJson(json);

 final  List<Appealable> _appealable;
@override@JsonKey() List<Appealable> get appealable {
  if (_appealable is EqualUnmodifiableListView) return _appealable;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_appealable);
}

 final  List<AppealRow> _appeals;
@override@JsonKey() List<AppealRow> get appeals {
  if (_appeals is EqualUnmodifiableListView) return _appeals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_appeals);
}


/// Create a copy of StudentAppeals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentAppealsCopyWith<_StudentAppeals> get copyWith => __$StudentAppealsCopyWithImpl<_StudentAppeals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentAppealsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentAppeals&&const DeepCollectionEquality().equals(other.appealable, _appealable)&&const DeepCollectionEquality().equals(other.appeals, _appeals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_appealable),const DeepCollectionEquality().hash(_appeals));
}

@override
String toString() {
    return 'StudentAppeals(appealable: $appealable, appeals: $appeals)';
}


}

/// @nodoc
abstract mixin class _$StudentAppealsCopyWith<$Res> implements $StudentAppealsCopyWith<$Res> {
  factory _$StudentAppealsCopyWith(_StudentAppeals value, $Res Function(_StudentAppeals) _then) = __$StudentAppealsCopyWithImpl;
@override @useResult
$Res call({
 List<Appealable> appealable, List<AppealRow> appeals
});




}
/// @nodoc
class __$StudentAppealsCopyWithImpl<$Res>
    implements _$StudentAppealsCopyWith<$Res> {
  __$StudentAppealsCopyWithImpl(this._self, this._then);

  final _StudentAppeals _self;
  final $Res Function(_StudentAppeals) _then;

/// Create a copy of StudentAppeals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appealable = null,Object? appeals = null,}) {
  return _then(_StudentAppeals(
appealable: null == appealable ? _self._appealable : appealable // ignore: cast_nullable_to_non_nullable
as List<Appealable>,appeals: null == appeals ? _self._appeals : appeals // ignore: cast_nullable_to_non_nullable
as List<AppealRow>,
  ));
}


}


/// @nodoc
mixin _$Appealable {

/// `flag`, `probation` or `suspension`.
 String get kind; int get id; String get label;@JsonKey(name: 'communicated_on') String? get communicatedOn;@JsonKey(name: 'filing_deadline') String? get filingDeadline;/// Still within the three working days; after them an appeal is
/// recorded but not heard.
@JsonKey(name: 'in_time') bool get inTime;@JsonKey(name: 'authority_label') String get authorityLabel;
/// Create a copy of Appealable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppealableCopyWith<Appealable> get copyWith => _$AppealableCopyWithImpl<Appealable>(this as Appealable, _$identity);

  /// Serializes this Appealable to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Appealable;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Appealable&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.communicatedOn, _this.communicatedOn) || other.communicatedOn == _this.communicatedOn)&&(identical(other.filingDeadline, _this.filingDeadline) || other.filingDeadline == _this.filingDeadline)&&(identical(other.inTime, _this.inTime) || other.inTime == _this.inTime)&&(identical(other.authorityLabel, _this.authorityLabel) || other.authorityLabel == _this.authorityLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Appealable;
  return Object.hash(runtimeType,_this.kind,_this.id,_this.label,_this.communicatedOn,_this.filingDeadline,_this.inTime,_this.authorityLabel);
}

@override
String toString() {
  final _this = this as Appealable;
  return 'Appealable(kind: ${_this.kind}, id: ${_this.id}, label: ${_this.label}, communicatedOn: ${_this.communicatedOn}, filingDeadline: ${_this.filingDeadline}, inTime: ${_this.inTime}, authorityLabel: ${_this.authorityLabel})';
}


}

/// @nodoc
abstract mixin class $AppealableCopyWith<$Res>  {
  factory $AppealableCopyWith(Appealable value, $Res Function(Appealable) _then) = _$AppealableCopyWithImpl;
@useResult
$Res call({
 String kind, int id, String label,@JsonKey(name: 'communicated_on') String? communicatedOn,@JsonKey(name: 'filing_deadline') String? filingDeadline,@JsonKey(name: 'in_time') bool inTime,@JsonKey(name: 'authority_label') String authorityLabel
});




}
/// @nodoc
class _$AppealableCopyWithImpl<$Res>
    implements $AppealableCopyWith<$Res> {
  _$AppealableCopyWithImpl(this._self, this._then);

  final Appealable _self;
  final $Res Function(Appealable) _then;

/// Create a copy of Appealable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? id = null,Object? label = null,Object? communicatedOn = freezed,Object? filingDeadline = freezed,Object? inTime = null,Object? authorityLabel = null,}) {
  return _then(Appealable(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,communicatedOn: freezed == communicatedOn ? _self.communicatedOn : communicatedOn // ignore: cast_nullable_to_non_nullable
as String?,filingDeadline: freezed == filingDeadline ? _self.filingDeadline : filingDeadline // ignore: cast_nullable_to_non_nullable
as String?,inTime: null == inTime ? _self.inTime : inTime // ignore: cast_nullable_to_non_nullable
as bool,authorityLabel: null == authorityLabel ? _self.authorityLabel : authorityLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Appealable].
extension AppealablePatterns on Appealable {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Appealable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Appealable() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Appealable value)  $default,){
final _that = this;
switch (_that) {
case _Appealable():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Appealable value)?  $default,){
final _that = this;
switch (_that) {
case _Appealable() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  int id,  String label, @JsonKey(name: 'communicated_on')  String? communicatedOn, @JsonKey(name: 'filing_deadline')  String? filingDeadline, @JsonKey(name: 'in_time')  bool inTime, @JsonKey(name: 'authority_label')  String authorityLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Appealable() when $default != null:
return $default(_that.kind,_that.id,_that.label,_that.communicatedOn,_that.filingDeadline,_that.inTime,_that.authorityLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  int id,  String label, @JsonKey(name: 'communicated_on')  String? communicatedOn, @JsonKey(name: 'filing_deadline')  String? filingDeadline, @JsonKey(name: 'in_time')  bool inTime, @JsonKey(name: 'authority_label')  String authorityLabel)  $default,) {final _that = this;
switch (_that) {
case _Appealable():
return $default(_that.kind,_that.id,_that.label,_that.communicatedOn,_that.filingDeadline,_that.inTime,_that.authorityLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  int id,  String label, @JsonKey(name: 'communicated_on')  String? communicatedOn, @JsonKey(name: 'filing_deadline')  String? filingDeadline, @JsonKey(name: 'in_time')  bool inTime, @JsonKey(name: 'authority_label')  String authorityLabel)?  $default,) {final _that = this;
switch (_that) {
case _Appealable() when $default != null:
return $default(_that.kind,_that.id,_that.label,_that.communicatedOn,_that.filingDeadline,_that.inTime,_that.authorityLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Appealable implements Appealable {
  const _Appealable({required this.kind, required this.id, this.label = '', @JsonKey(name: 'communicated_on') this.communicatedOn, @JsonKey(name: 'filing_deadline') this.filingDeadline, @JsonKey(name: 'in_time') this.inTime = true, @JsonKey(name: 'authority_label') this.authorityLabel = ''});
  factory _Appealable.fromJson(Map<String, dynamic> json) => _$AppealableFromJson(json);

/// `flag`, `probation` or `suspension`.
@override final  String kind;
@override final  int id;
@override@JsonKey() final  String label;
@override@JsonKey(name: 'communicated_on') final  String? communicatedOn;
@override@JsonKey(name: 'filing_deadline') final  String? filingDeadline;
/// Still within the three working days; after them an appeal is
/// recorded but not heard.
@override@JsonKey(name: 'in_time') final  bool inTime;
@override@JsonKey(name: 'authority_label') final  String authorityLabel;

/// Create a copy of Appealable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppealableCopyWith<_Appealable> get copyWith => __$AppealableCopyWithImpl<_Appealable>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppealableToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Appealable&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.communicatedOn, communicatedOn) || other.communicatedOn == communicatedOn)&&(identical(other.filingDeadline, filingDeadline) || other.filingDeadline == filingDeadline)&&(identical(other.inTime, inTime) || other.inTime == inTime)&&(identical(other.authorityLabel, authorityLabel) || other.authorityLabel == authorityLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,id,label,communicatedOn,filingDeadline,inTime,authorityLabel);
}

@override
String toString() {
    return 'Appealable(kind: $kind, id: $id, label: $label, communicatedOn: $communicatedOn, filingDeadline: $filingDeadline, inTime: $inTime, authorityLabel: $authorityLabel)';
}


}

/// @nodoc
abstract mixin class _$AppealableCopyWith<$Res> implements $AppealableCopyWith<$Res> {
  factory _$AppealableCopyWith(_Appealable value, $Res Function(_Appealable) _then) = __$AppealableCopyWithImpl;
@override @useResult
$Res call({
 String kind, int id, String label,@JsonKey(name: 'communicated_on') String? communicatedOn,@JsonKey(name: 'filing_deadline') String? filingDeadline,@JsonKey(name: 'in_time') bool inTime,@JsonKey(name: 'authority_label') String authorityLabel
});




}
/// @nodoc
class __$AppealableCopyWithImpl<$Res>
    implements _$AppealableCopyWith<$Res> {
  __$AppealableCopyWithImpl(this._self, this._then);

  final _Appealable _self;
  final $Res Function(_Appealable) _then;

/// Create a copy of Appealable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? id = null,Object? label = null,Object? communicatedOn = freezed,Object? filingDeadline = freezed,Object? inTime = null,Object? authorityLabel = null,}) {
  return _then(_Appealable(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,communicatedOn: freezed == communicatedOn ? _self.communicatedOn : communicatedOn // ignore: cast_nullable_to_non_nullable
as String?,filingDeadline: freezed == filingDeadline ? _self.filingDeadline : filingDeadline // ignore: cast_nullable_to_non_nullable
as String?,inTime: null == inTime ? _self.inTime : inTime // ignore: cast_nullable_to_non_nullable
as bool,authorityLabel: null == authorityLabel ? _self.authorityLabel : authorityLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AppealRow {

 int get id; String get kind;@JsonKey(name: 'kind_label') String get kindLabel; String get consequence;@JsonKey(name: 'authority_label') String get authorityLabel;@JsonKey(name: 'filed_at') String? get filedAt;/// `portal` or `office`.
@JsonKey(name: 'filed_via') String get filedVia; String get grounds;@JsonKey(unknownEnumValue: AppealStatus.unknown) AppealStatus get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'decision_due') String? get decisionDue;@JsonKey(name: 'decided_at') String? get decidedAt;
/// Create a copy of AppealRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppealRowCopyWith<AppealRow> get copyWith => _$AppealRowCopyWithImpl<AppealRow>(this as AppealRow, _$identity);

  /// Serializes this AppealRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppealRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.kindLabel, _this.kindLabel) || other.kindLabel == _this.kindLabel)&&(identical(other.consequence, _this.consequence) || other.consequence == _this.consequence)&&(identical(other.authorityLabel, _this.authorityLabel) || other.authorityLabel == _this.authorityLabel)&&(identical(other.filedAt, _this.filedAt) || other.filedAt == _this.filedAt)&&(identical(other.filedVia, _this.filedVia) || other.filedVia == _this.filedVia)&&(identical(other.grounds, _this.grounds) || other.grounds == _this.grounds)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.decisionDue, _this.decisionDue) || other.decisionDue == _this.decisionDue)&&(identical(other.decidedAt, _this.decidedAt) || other.decidedAt == _this.decidedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppealRow;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.kindLabel,_this.consequence,_this.authorityLabel,_this.filedAt,_this.filedVia,_this.grounds,_this.status,_this.statusLabel,_this.decisionDue,_this.decidedAt);
}

@override
String toString() {
  final _this = this as AppealRow;
  return 'AppealRow(id: ${_this.id}, kind: ${_this.kind}, kindLabel: ${_this.kindLabel}, consequence: ${_this.consequence}, authorityLabel: ${_this.authorityLabel}, filedAt: ${_this.filedAt}, filedVia: ${_this.filedVia}, grounds: ${_this.grounds}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, decisionDue: ${_this.decisionDue}, decidedAt: ${_this.decidedAt})';
}


}

/// @nodoc
abstract mixin class $AppealRowCopyWith<$Res>  {
  factory $AppealRowCopyWith(AppealRow value, $Res Function(AppealRow) _then) = _$AppealRowCopyWithImpl;
@useResult
$Res call({
 int id, String kind,@JsonKey(name: 'kind_label') String kindLabel, String consequence,@JsonKey(name: 'authority_label') String authorityLabel,@JsonKey(name: 'filed_at') String? filedAt,@JsonKey(name: 'filed_via') String filedVia, String grounds,@JsonKey(unknownEnumValue: AppealStatus.unknown) AppealStatus status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'decision_due') String? decisionDue,@JsonKey(name: 'decided_at') String? decidedAt
});




}
/// @nodoc
class _$AppealRowCopyWithImpl<$Res>
    implements $AppealRowCopyWith<$Res> {
  _$AppealRowCopyWithImpl(this._self, this._then);

  final AppealRow _self;
  final $Res Function(AppealRow) _then;

/// Create a copy of AppealRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? kindLabel = null,Object? consequence = null,Object? authorityLabel = null,Object? filedAt = freezed,Object? filedVia = null,Object? grounds = null,Object? status = null,Object? statusLabel = null,Object? decisionDue = freezed,Object? decidedAt = freezed,}) {
  return _then(AppealRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,authorityLabel: null == authorityLabel ? _self.authorityLabel : authorityLabel // ignore: cast_nullable_to_non_nullable
as String,filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,filedVia: null == filedVia ? _self.filedVia : filedVia // ignore: cast_nullable_to_non_nullable
as String,grounds: null == grounds ? _self.grounds : grounds // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppealStatus,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,decisionDue: freezed == decisionDue ? _self.decisionDue : decisionDue // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppealRow].
extension AppealRowPatterns on AppealRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppealRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppealRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppealRow value)  $default,){
final _that = this;
switch (_that) {
case _AppealRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppealRow value)?  $default,){
final _that = this;
switch (_that) {
case _AppealRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String consequence, @JsonKey(name: 'authority_label')  String authorityLabel, @JsonKey(name: 'filed_at')  String? filedAt, @JsonKey(name: 'filed_via')  String filedVia,  String grounds, @JsonKey(unknownEnumValue: AppealStatus.unknown)  AppealStatus status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'decision_due')  String? decisionDue, @JsonKey(name: 'decided_at')  String? decidedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppealRow() when $default != null:
return $default(_that.id,_that.kind,_that.kindLabel,_that.consequence,_that.authorityLabel,_that.filedAt,_that.filedVia,_that.grounds,_that.status,_that.statusLabel,_that.decisionDue,_that.decidedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String consequence, @JsonKey(name: 'authority_label')  String authorityLabel, @JsonKey(name: 'filed_at')  String? filedAt, @JsonKey(name: 'filed_via')  String filedVia,  String grounds, @JsonKey(unknownEnumValue: AppealStatus.unknown)  AppealStatus status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'decision_due')  String? decisionDue, @JsonKey(name: 'decided_at')  String? decidedAt)  $default,) {final _that = this;
switch (_that) {
case _AppealRow():
return $default(_that.id,_that.kind,_that.kindLabel,_that.consequence,_that.authorityLabel,_that.filedAt,_that.filedVia,_that.grounds,_that.status,_that.statusLabel,_that.decisionDue,_that.decidedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String kind, @JsonKey(name: 'kind_label')  String kindLabel,  String consequence, @JsonKey(name: 'authority_label')  String authorityLabel, @JsonKey(name: 'filed_at')  String? filedAt, @JsonKey(name: 'filed_via')  String filedVia,  String grounds, @JsonKey(unknownEnumValue: AppealStatus.unknown)  AppealStatus status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'decision_due')  String? decisionDue, @JsonKey(name: 'decided_at')  String? decidedAt)?  $default,) {final _that = this;
switch (_that) {
case _AppealRow() when $default != null:
return $default(_that.id,_that.kind,_that.kindLabel,_that.consequence,_that.authorityLabel,_that.filedAt,_that.filedVia,_that.grounds,_that.status,_that.statusLabel,_that.decisionDue,_that.decidedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppealRow implements AppealRow {
  const _AppealRow({required this.id, this.kind = '', @JsonKey(name: 'kind_label') this.kindLabel = '', this.consequence = '', @JsonKey(name: 'authority_label') this.authorityLabel = '', @JsonKey(name: 'filed_at') this.filedAt, @JsonKey(name: 'filed_via') this.filedVia = 'portal', this.grounds = '', @JsonKey(unknownEnumValue: AppealStatus.unknown) this.status = AppealStatus.unknown, @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'decision_due') this.decisionDue, @JsonKey(name: 'decided_at') this.decidedAt});
  factory _AppealRow.fromJson(Map<String, dynamic> json) => _$AppealRowFromJson(json);

@override final  int id;
@override@JsonKey() final  String kind;
@override@JsonKey(name: 'kind_label') final  String kindLabel;
@override@JsonKey() final  String consequence;
@override@JsonKey(name: 'authority_label') final  String authorityLabel;
@override@JsonKey(name: 'filed_at') final  String? filedAt;
/// `portal` or `office`.
@override@JsonKey(name: 'filed_via') final  String filedVia;
@override@JsonKey() final  String grounds;
@override@JsonKey(unknownEnumValue: AppealStatus.unknown) final  AppealStatus status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'decision_due') final  String? decisionDue;
@override@JsonKey(name: 'decided_at') final  String? decidedAt;

/// Create a copy of AppealRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppealRowCopyWith<_AppealRow> get copyWith => __$AppealRowCopyWithImpl<_AppealRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppealRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppealRow&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.kindLabel, kindLabel) || other.kindLabel == kindLabel)&&(identical(other.consequence, consequence) || other.consequence == consequence)&&(identical(other.authorityLabel, authorityLabel) || other.authorityLabel == authorityLabel)&&(identical(other.filedAt, filedAt) || other.filedAt == filedAt)&&(identical(other.filedVia, filedVia) || other.filedVia == filedVia)&&(identical(other.grounds, grounds) || other.grounds == grounds)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.decisionDue, decisionDue) || other.decisionDue == decisionDue)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,kindLabel,consequence,authorityLabel,filedAt,filedVia,grounds,status,statusLabel,decisionDue,decidedAt);
}

@override
String toString() {
    return 'AppealRow(id: $id, kind: $kind, kindLabel: $kindLabel, consequence: $consequence, authorityLabel: $authorityLabel, filedAt: $filedAt, filedVia: $filedVia, grounds: $grounds, status: $status, statusLabel: $statusLabel, decisionDue: $decisionDue, decidedAt: $decidedAt)';
}


}

/// @nodoc
abstract mixin class _$AppealRowCopyWith<$Res> implements $AppealRowCopyWith<$Res> {
  factory _$AppealRowCopyWith(_AppealRow value, $Res Function(_AppealRow) _then) = __$AppealRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String kind,@JsonKey(name: 'kind_label') String kindLabel, String consequence,@JsonKey(name: 'authority_label') String authorityLabel,@JsonKey(name: 'filed_at') String? filedAt,@JsonKey(name: 'filed_via') String filedVia, String grounds,@JsonKey(unknownEnumValue: AppealStatus.unknown) AppealStatus status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'decision_due') String? decisionDue,@JsonKey(name: 'decided_at') String? decidedAt
});




}
/// @nodoc
class __$AppealRowCopyWithImpl<$Res>
    implements _$AppealRowCopyWith<$Res> {
  __$AppealRowCopyWithImpl(this._self, this._then);

  final _AppealRow _self;
  final $Res Function(_AppealRow) _then;

/// Create a copy of AppealRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? kindLabel = null,Object? consequence = null,Object? authorityLabel = null,Object? filedAt = freezed,Object? filedVia = null,Object? grounds = null,Object? status = null,Object? statusLabel = null,Object? decisionDue = freezed,Object? decidedAt = freezed,}) {
  return _then(_AppealRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,authorityLabel: null == authorityLabel ? _self.authorityLabel : authorityLabel // ignore: cast_nullable_to_non_nullable
as String,filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,filedVia: null == filedVia ? _self.filedVia : filedVia // ignore: cast_nullable_to_non_nullable
as String,grounds: null == grounds ? _self.grounds : grounds // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppealStatus,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,decisionDue: freezed == decisionDue ? _self.decisionDue : decisionDue // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
