// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ward_records.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardReports {

 bool get downloads; String? get message; List<IssuedReport> get reports;
/// Create a copy of WardReports
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardReportsCopyWith<WardReports> get copyWith => _$WardReportsCopyWithImpl<WardReports>(this as WardReports, _$identity);

  /// Serializes this WardReports to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardReports;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardReports&&(identical(other.downloads, _this.downloads) || other.downloads == _this.downloads)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.reports, _this.reports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardReports;
  return Object.hash(runtimeType,_this.downloads,_this.message,const DeepCollectionEquality().hash(_this.reports));
}

@override
String toString() {
  final _this = this as WardReports;
  return 'WardReports(downloads: ${_this.downloads}, message: ${_this.message}, reports: ${_this.reports})';
}


}

/// @nodoc
abstract mixin class $WardReportsCopyWith<$Res>  {
  factory $WardReportsCopyWith(WardReports value, $Res Function(WardReports) _then) = _$WardReportsCopyWithImpl;
@useResult
$Res call({
 bool downloads, String? message, List<IssuedReport> reports
});




}
/// @nodoc
class _$WardReportsCopyWithImpl<$Res>
    implements $WardReportsCopyWith<$Res> {
  _$WardReportsCopyWithImpl(this._self, this._then);

  final WardReports _self;
  final $Res Function(WardReports) _then;

/// Create a copy of WardReports
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? downloads = null,Object? message = freezed,Object? reports = null,}) {
  return _then(WardReports(
downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<IssuedReport>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardReports].
extension WardReportsPatterns on WardReports {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardReports value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardReports() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardReports value)  $default,){
final _that = this;
switch (_that) {
case _WardReports():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardReports value)?  $default,){
final _that = this;
switch (_that) {
case _WardReports() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool downloads,  String? message,  List<IssuedReport> reports)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardReports() when $default != null:
return $default(_that.downloads,_that.message,_that.reports);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool downloads,  String? message,  List<IssuedReport> reports)  $default,) {final _that = this;
switch (_that) {
case _WardReports():
return $default(_that.downloads,_that.message,_that.reports);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool downloads,  String? message,  List<IssuedReport> reports)?  $default,) {final _that = this;
switch (_that) {
case _WardReports() when $default != null:
return $default(_that.downloads,_that.message,_that.reports);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardReports implements WardReports {
  const _WardReports({this.downloads = true, this.message,  List<IssuedReport> reports = const <IssuedReport>[]}): _reports = reports;
  factory _WardReports.fromJson(Map<String, dynamic> json) => _$WardReportsFromJson(json);

@override@JsonKey() final  bool downloads;
@override final  String? message;
 final  List<IssuedReport> _reports;
@override@JsonKey() List<IssuedReport> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}


/// Create a copy of WardReports
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardReportsCopyWith<_WardReports> get copyWith => __$WardReportsCopyWithImpl<_WardReports>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardReportsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardReports&&(identical(other.downloads, downloads) || other.downloads == downloads)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.reports, _reports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,downloads,message,const DeepCollectionEquality().hash(_reports));
}

@override
String toString() {
    return 'WardReports(downloads: $downloads, message: $message, reports: $reports)';
}


}

/// @nodoc
abstract mixin class _$WardReportsCopyWith<$Res> implements $WardReportsCopyWith<$Res> {
  factory _$WardReportsCopyWith(_WardReports value, $Res Function(_WardReports) _then) = __$WardReportsCopyWithImpl;
@override @useResult
$Res call({
 bool downloads, String? message, List<IssuedReport> reports
});




}
/// @nodoc
class __$WardReportsCopyWithImpl<$Res>
    implements _$WardReportsCopyWith<$Res> {
  __$WardReportsCopyWithImpl(this._self, this._then);

  final _WardReports _self;
  final $Res Function(_WardReports) _then;

/// Create a copy of WardReports
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? downloads = null,Object? message = freezed,Object? reports = null,}) {
  return _then(_WardReports(
downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<IssuedReport>,
  ));
}


}


/// @nodoc
mixin _$WardAppeals {

 List<WardAppeal> get appeals;
/// Create a copy of WardAppeals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardAppealsCopyWith<WardAppeals> get copyWith => _$WardAppealsCopyWithImpl<WardAppeals>(this as WardAppeals, _$identity);

  /// Serializes this WardAppeals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardAppeals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardAppeals&&const DeepCollectionEquality().equals(other.appeals, _this.appeals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardAppeals;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.appeals));
}

@override
String toString() {
  final _this = this as WardAppeals;
  return 'WardAppeals(appeals: ${_this.appeals})';
}


}

/// @nodoc
abstract mixin class $WardAppealsCopyWith<$Res>  {
  factory $WardAppealsCopyWith(WardAppeals value, $Res Function(WardAppeals) _then) = _$WardAppealsCopyWithImpl;
@useResult
$Res call({
 List<WardAppeal> appeals
});




}
/// @nodoc
class _$WardAppealsCopyWithImpl<$Res>
    implements $WardAppealsCopyWith<$Res> {
  _$WardAppealsCopyWithImpl(this._self, this._then);

  final WardAppeals _self;
  final $Res Function(WardAppeals) _then;

/// Create a copy of WardAppeals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appeals = null,}) {
  return _then(WardAppeals(
appeals: null == appeals ? _self.appeals : appeals // ignore: cast_nullable_to_non_nullable
as List<WardAppeal>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardAppeals].
extension WardAppealsPatterns on WardAppeals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardAppeals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardAppeals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardAppeals value)  $default,){
final _that = this;
switch (_that) {
case _WardAppeals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardAppeals value)?  $default,){
final _that = this;
switch (_that) {
case _WardAppeals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardAppeal> appeals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardAppeals() when $default != null:
return $default(_that.appeals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardAppeal> appeals)  $default,) {final _that = this;
switch (_that) {
case _WardAppeals():
return $default(_that.appeals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardAppeal> appeals)?  $default,) {final _that = this;
switch (_that) {
case _WardAppeals() when $default != null:
return $default(_that.appeals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardAppeals implements WardAppeals {
  const _WardAppeals({ List<WardAppeal> appeals = const <WardAppeal>[]}): _appeals = appeals;
  factory _WardAppeals.fromJson(Map<String, dynamic> json) => _$WardAppealsFromJson(json);

 final  List<WardAppeal> _appeals;
@override@JsonKey() List<WardAppeal> get appeals {
  if (_appeals is EqualUnmodifiableListView) return _appeals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_appeals);
}


/// Create a copy of WardAppeals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardAppealsCopyWith<_WardAppeals> get copyWith => __$WardAppealsCopyWithImpl<_WardAppeals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardAppealsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardAppeals&&const DeepCollectionEquality().equals(other.appeals, _appeals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_appeals));
}

@override
String toString() {
    return 'WardAppeals(appeals: $appeals)';
}


}

/// @nodoc
abstract mixin class _$WardAppealsCopyWith<$Res> implements $WardAppealsCopyWith<$Res> {
  factory _$WardAppealsCopyWith(_WardAppeals value, $Res Function(_WardAppeals) _then) = __$WardAppealsCopyWithImpl;
@override @useResult
$Res call({
 List<WardAppeal> appeals
});




}
/// @nodoc
class __$WardAppealsCopyWithImpl<$Res>
    implements _$WardAppealsCopyWith<$Res> {
  __$WardAppealsCopyWithImpl(this._self, this._then);

  final _WardAppeals _self;
  final $Res Function(_WardAppeals) _then;

/// Create a copy of WardAppeals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appeals = null,}) {
  return _then(_WardAppeals(
appeals: null == appeals ? _self._appeals : appeals // ignore: cast_nullable_to_non_nullable
as List<WardAppeal>,
  ));
}


}


/// @nodoc
mixin _$WardAppeal {

 int get id;@JsonKey(name: 'kind_label') String get kindLabel; String get consequence;@JsonKey(name: 'authority_label') String get authorityLabel;@JsonKey(name: 'filed_at') String? get filedAt;/// `pending`, `upheld`, `dismissed`, `out_of_time`…
 String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'decision_due') String? get decisionDue;@JsonKey(name: 'decided_at') String? get decidedAt;
/// Create a copy of WardAppeal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardAppealCopyWith<WardAppeal> get copyWith => _$WardAppealCopyWithImpl<WardAppeal>(this as WardAppeal, _$identity);

  /// Serializes this WardAppeal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardAppeal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardAppeal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kindLabel, _this.kindLabel) || other.kindLabel == _this.kindLabel)&&(identical(other.consequence, _this.consequence) || other.consequence == _this.consequence)&&(identical(other.authorityLabel, _this.authorityLabel) || other.authorityLabel == _this.authorityLabel)&&(identical(other.filedAt, _this.filedAt) || other.filedAt == _this.filedAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.decisionDue, _this.decisionDue) || other.decisionDue == _this.decisionDue)&&(identical(other.decidedAt, _this.decidedAt) || other.decidedAt == _this.decidedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardAppeal;
  return Object.hash(runtimeType,_this.id,_this.kindLabel,_this.consequence,_this.authorityLabel,_this.filedAt,_this.status,_this.statusLabel,_this.decisionDue,_this.decidedAt);
}

@override
String toString() {
  final _this = this as WardAppeal;
  return 'WardAppeal(id: ${_this.id}, kindLabel: ${_this.kindLabel}, consequence: ${_this.consequence}, authorityLabel: ${_this.authorityLabel}, filedAt: ${_this.filedAt}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, decisionDue: ${_this.decisionDue}, decidedAt: ${_this.decidedAt})';
}


}

/// @nodoc
abstract mixin class $WardAppealCopyWith<$Res>  {
  factory $WardAppealCopyWith(WardAppeal value, $Res Function(WardAppeal) _then) = _$WardAppealCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'kind_label') String kindLabel, String consequence,@JsonKey(name: 'authority_label') String authorityLabel,@JsonKey(name: 'filed_at') String? filedAt, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'decision_due') String? decisionDue,@JsonKey(name: 'decided_at') String? decidedAt
});




}
/// @nodoc
class _$WardAppealCopyWithImpl<$Res>
    implements $WardAppealCopyWith<$Res> {
  _$WardAppealCopyWithImpl(this._self, this._then);

  final WardAppeal _self;
  final $Res Function(WardAppeal) _then;

/// Create a copy of WardAppeal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kindLabel = null,Object? consequence = null,Object? authorityLabel = null,Object? filedAt = freezed,Object? status = null,Object? statusLabel = null,Object? decisionDue = freezed,Object? decidedAt = freezed,}) {
  return _then(WardAppeal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,authorityLabel: null == authorityLabel ? _self.authorityLabel : authorityLabel // ignore: cast_nullable_to_non_nullable
as String,filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,decisionDue: freezed == decisionDue ? _self.decisionDue : decisionDue // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardAppeal].
extension WardAppealPatterns on WardAppeal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardAppeal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardAppeal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardAppeal value)  $default,){
final _that = this;
switch (_that) {
case _WardAppeal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardAppeal value)?  $default,){
final _that = this;
switch (_that) {
case _WardAppeal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'kind_label')  String kindLabel,  String consequence, @JsonKey(name: 'authority_label')  String authorityLabel, @JsonKey(name: 'filed_at')  String? filedAt,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'decision_due')  String? decisionDue, @JsonKey(name: 'decided_at')  String? decidedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardAppeal() when $default != null:
return $default(_that.id,_that.kindLabel,_that.consequence,_that.authorityLabel,_that.filedAt,_that.status,_that.statusLabel,_that.decisionDue,_that.decidedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'kind_label')  String kindLabel,  String consequence, @JsonKey(name: 'authority_label')  String authorityLabel, @JsonKey(name: 'filed_at')  String? filedAt,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'decision_due')  String? decisionDue, @JsonKey(name: 'decided_at')  String? decidedAt)  $default,) {final _that = this;
switch (_that) {
case _WardAppeal():
return $default(_that.id,_that.kindLabel,_that.consequence,_that.authorityLabel,_that.filedAt,_that.status,_that.statusLabel,_that.decisionDue,_that.decidedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'kind_label')  String kindLabel,  String consequence, @JsonKey(name: 'authority_label')  String authorityLabel, @JsonKey(name: 'filed_at')  String? filedAt,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'decision_due')  String? decisionDue, @JsonKey(name: 'decided_at')  String? decidedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardAppeal() when $default != null:
return $default(_that.id,_that.kindLabel,_that.consequence,_that.authorityLabel,_that.filedAt,_that.status,_that.statusLabel,_that.decisionDue,_that.decidedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardAppeal implements WardAppeal {
  const _WardAppeal({required this.id, @JsonKey(name: 'kind_label') this.kindLabel = '', this.consequence = '', @JsonKey(name: 'authority_label') this.authorityLabel = '', @JsonKey(name: 'filed_at') this.filedAt, this.status = '', @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'decision_due') this.decisionDue, @JsonKey(name: 'decided_at') this.decidedAt});
  factory _WardAppeal.fromJson(Map<String, dynamic> json) => _$WardAppealFromJson(json);

@override final  int id;
@override@JsonKey(name: 'kind_label') final  String kindLabel;
@override@JsonKey() final  String consequence;
@override@JsonKey(name: 'authority_label') final  String authorityLabel;
@override@JsonKey(name: 'filed_at') final  String? filedAt;
/// `pending`, `upheld`, `dismissed`, `out_of_time`…
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'decision_due') final  String? decisionDue;
@override@JsonKey(name: 'decided_at') final  String? decidedAt;

/// Create a copy of WardAppeal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardAppealCopyWith<_WardAppeal> get copyWith => __$WardAppealCopyWithImpl<_WardAppeal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardAppealToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardAppeal&&(identical(other.id, id) || other.id == id)&&(identical(other.kindLabel, kindLabel) || other.kindLabel == kindLabel)&&(identical(other.consequence, consequence) || other.consequence == consequence)&&(identical(other.authorityLabel, authorityLabel) || other.authorityLabel == authorityLabel)&&(identical(other.filedAt, filedAt) || other.filedAt == filedAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.decisionDue, decisionDue) || other.decisionDue == decisionDue)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kindLabel,consequence,authorityLabel,filedAt,status,statusLabel,decisionDue,decidedAt);
}

@override
String toString() {
    return 'WardAppeal(id: $id, kindLabel: $kindLabel, consequence: $consequence, authorityLabel: $authorityLabel, filedAt: $filedAt, status: $status, statusLabel: $statusLabel, decisionDue: $decisionDue, decidedAt: $decidedAt)';
}


}

/// @nodoc
abstract mixin class _$WardAppealCopyWith<$Res> implements $WardAppealCopyWith<$Res> {
  factory _$WardAppealCopyWith(_WardAppeal value, $Res Function(_WardAppeal) _then) = __$WardAppealCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'kind_label') String kindLabel, String consequence,@JsonKey(name: 'authority_label') String authorityLabel,@JsonKey(name: 'filed_at') String? filedAt, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'decision_due') String? decisionDue,@JsonKey(name: 'decided_at') String? decidedAt
});




}
/// @nodoc
class __$WardAppealCopyWithImpl<$Res>
    implements _$WardAppealCopyWith<$Res> {
  __$WardAppealCopyWithImpl(this._self, this._then);

  final _WardAppeal _self;
  final $Res Function(_WardAppeal) _then;

/// Create a copy of WardAppeal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kindLabel = null,Object? consequence = null,Object? authorityLabel = null,Object? filedAt = freezed,Object? status = null,Object? statusLabel = null,Object? decisionDue = freezed,Object? decidedAt = freezed,}) {
  return _then(_WardAppeal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kindLabel: null == kindLabel ? _self.kindLabel : kindLabel // ignore: cast_nullable_to_non_nullable
as String,consequence: null == consequence ? _self.consequence : consequence // ignore: cast_nullable_to_non_nullable
as String,authorityLabel: null == authorityLabel ? _self.authorityLabel : authorityLabel // ignore: cast_nullable_to_non_nullable
as String,filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,decisionDue: freezed == decisionDue ? _self.decisionDue : decisionDue // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardSubjectChanges {

 List<WardSubjectChange> get requests;
/// Create a copy of WardSubjectChanges
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardSubjectChangesCopyWith<WardSubjectChanges> get copyWith => _$WardSubjectChangesCopyWithImpl<WardSubjectChanges>(this as WardSubjectChanges, _$identity);

  /// Serializes this WardSubjectChanges to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardSubjectChanges;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardSubjectChanges&&const DeepCollectionEquality().equals(other.requests, _this.requests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardSubjectChanges;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.requests));
}

@override
String toString() {
  final _this = this as WardSubjectChanges;
  return 'WardSubjectChanges(requests: ${_this.requests})';
}


}

/// @nodoc
abstract mixin class $WardSubjectChangesCopyWith<$Res>  {
  factory $WardSubjectChangesCopyWith(WardSubjectChanges value, $Res Function(WardSubjectChanges) _then) = _$WardSubjectChangesCopyWithImpl;
@useResult
$Res call({
 List<WardSubjectChange> requests
});




}
/// @nodoc
class _$WardSubjectChangesCopyWithImpl<$Res>
    implements $WardSubjectChangesCopyWith<$Res> {
  _$WardSubjectChangesCopyWithImpl(this._self, this._then);

  final WardSubjectChanges _self;
  final $Res Function(WardSubjectChanges) _then;

/// Create a copy of WardSubjectChanges
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requests = null,}) {
  return _then(WardSubjectChanges(
requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<WardSubjectChange>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardSubjectChanges].
extension WardSubjectChangesPatterns on WardSubjectChanges {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardSubjectChanges value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardSubjectChanges() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardSubjectChanges value)  $default,){
final _that = this;
switch (_that) {
case _WardSubjectChanges():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardSubjectChanges value)?  $default,){
final _that = this;
switch (_that) {
case _WardSubjectChanges() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardSubjectChange> requests)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardSubjectChanges() when $default != null:
return $default(_that.requests);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardSubjectChange> requests)  $default,) {final _that = this;
switch (_that) {
case _WardSubjectChanges():
return $default(_that.requests);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardSubjectChange> requests)?  $default,) {final _that = this;
switch (_that) {
case _WardSubjectChanges() when $default != null:
return $default(_that.requests);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardSubjectChanges implements WardSubjectChanges {
  const _WardSubjectChanges({ List<WardSubjectChange> requests = const <WardSubjectChange>[]}): _requests = requests;
  factory _WardSubjectChanges.fromJson(Map<String, dynamic> json) => _$WardSubjectChangesFromJson(json);

 final  List<WardSubjectChange> _requests;
@override@JsonKey() List<WardSubjectChange> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}


/// Create a copy of WardSubjectChanges
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardSubjectChangesCopyWith<_WardSubjectChanges> get copyWith => __$WardSubjectChangesCopyWithImpl<_WardSubjectChanges>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardSubjectChangesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardSubjectChanges&&const DeepCollectionEquality().equals(other.requests, _requests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_requests));
}

@override
String toString() {
    return 'WardSubjectChanges(requests: $requests)';
}


}

/// @nodoc
abstract mixin class _$WardSubjectChangesCopyWith<$Res> implements $WardSubjectChangesCopyWith<$Res> {
  factory _$WardSubjectChangesCopyWith(_WardSubjectChanges value, $Res Function(_WardSubjectChanges) _then) = __$WardSubjectChangesCopyWithImpl;
@override @useResult
$Res call({
 List<WardSubjectChange> requests
});




}
/// @nodoc
class __$WardSubjectChangesCopyWithImpl<$Res>
    implements _$WardSubjectChangesCopyWith<$Res> {
  __$WardSubjectChangesCopyWithImpl(this._self, this._then);

  final _WardSubjectChanges _self;
  final $Res Function(_WardSubjectChanges) _then;

/// Create a copy of WardSubjectChanges
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requests = null,}) {
  return _then(_WardSubjectChanges(
requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<WardSubjectChange>,
  ));
}


}


/// @nodoc
mixin _$WardSubjectChange {

 int get id;@JsonKey(name: 'category_label') String get categoryLabel; String get what;@JsonKey(name: 'submitted_at') String? get submittedAt;@JsonKey(name: 'stage_label') String get stageLabel;@JsonKey(name: 'student_status') String get studentStatus;/// `approved`, `refused` or `null` while undecided.
 String? get outcome;@JsonKey(name: 'outcome_label') String? get outcomeLabel; String? get rule;@JsonKey(name: 'effective_on') String? get effectiveOn;@JsonKey(name: 'issued_at') String? get issuedAt;@JsonKey(name: 'withdrawn_at') String? get withdrawnAt;@JsonKey(name: 'appeal_outcome') String? get appealOutcome;
/// Create a copy of WardSubjectChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardSubjectChangeCopyWith<WardSubjectChange> get copyWith => _$WardSubjectChangeCopyWithImpl<WardSubjectChange>(this as WardSubjectChange, _$identity);

  /// Serializes this WardSubjectChange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardSubjectChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardSubjectChange&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.categoryLabel, _this.categoryLabel) || other.categoryLabel == _this.categoryLabel)&&(identical(other.what, _this.what) || other.what == _this.what)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.stageLabel, _this.stageLabel) || other.stageLabel == _this.stageLabel)&&(identical(other.studentStatus, _this.studentStatus) || other.studentStatus == _this.studentStatus)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.outcomeLabel, _this.outcomeLabel) || other.outcomeLabel == _this.outcomeLabel)&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.effectiveOn, _this.effectiveOn) || other.effectiveOn == _this.effectiveOn)&&(identical(other.issuedAt, _this.issuedAt) || other.issuedAt == _this.issuedAt)&&(identical(other.withdrawnAt, _this.withdrawnAt) || other.withdrawnAt == _this.withdrawnAt)&&(identical(other.appealOutcome, _this.appealOutcome) || other.appealOutcome == _this.appealOutcome));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardSubjectChange;
  return Object.hash(runtimeType,_this.id,_this.categoryLabel,_this.what,_this.submittedAt,_this.stageLabel,_this.studentStatus,_this.outcome,_this.outcomeLabel,_this.rule,_this.effectiveOn,_this.issuedAt,_this.withdrawnAt,_this.appealOutcome);
}

@override
String toString() {
  final _this = this as WardSubjectChange;
  return 'WardSubjectChange(id: ${_this.id}, categoryLabel: ${_this.categoryLabel}, what: ${_this.what}, submittedAt: ${_this.submittedAt}, stageLabel: ${_this.stageLabel}, studentStatus: ${_this.studentStatus}, outcome: ${_this.outcome}, outcomeLabel: ${_this.outcomeLabel}, rule: ${_this.rule}, effectiveOn: ${_this.effectiveOn}, issuedAt: ${_this.issuedAt}, withdrawnAt: ${_this.withdrawnAt}, appealOutcome: ${_this.appealOutcome})';
}


}

/// @nodoc
abstract mixin class $WardSubjectChangeCopyWith<$Res>  {
  factory $WardSubjectChangeCopyWith(WardSubjectChange value, $Res Function(WardSubjectChange) _then) = _$WardSubjectChangeCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'category_label') String categoryLabel, String what,@JsonKey(name: 'submitted_at') String? submittedAt,@JsonKey(name: 'stage_label') String stageLabel,@JsonKey(name: 'student_status') String studentStatus, String? outcome,@JsonKey(name: 'outcome_label') String? outcomeLabel, String? rule,@JsonKey(name: 'effective_on') String? effectiveOn,@JsonKey(name: 'issued_at') String? issuedAt,@JsonKey(name: 'withdrawn_at') String? withdrawnAt,@JsonKey(name: 'appeal_outcome') String? appealOutcome
});




}
/// @nodoc
class _$WardSubjectChangeCopyWithImpl<$Res>
    implements $WardSubjectChangeCopyWith<$Res> {
  _$WardSubjectChangeCopyWithImpl(this._self, this._then);

  final WardSubjectChange _self;
  final $Res Function(WardSubjectChange) _then;

/// Create a copy of WardSubjectChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryLabel = null,Object? what = null,Object? submittedAt = freezed,Object? stageLabel = null,Object? studentStatus = null,Object? outcome = freezed,Object? outcomeLabel = freezed,Object? rule = freezed,Object? effectiveOn = freezed,Object? issuedAt = freezed,Object? withdrawnAt = freezed,Object? appealOutcome = freezed,}) {
  return _then(WardSubjectChange(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,categoryLabel: null == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,stageLabel: null == stageLabel ? _self.stageLabel : stageLabel // ignore: cast_nullable_to_non_nullable
as String,studentStatus: null == studentStatus ? _self.studentStatus : studentStatus // ignore: cast_nullable_to_non_nullable
as String,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,outcomeLabel: freezed == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String?,rule: freezed == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String?,effectiveOn: freezed == effectiveOn ? _self.effectiveOn : effectiveOn // ignore: cast_nullable_to_non_nullable
as String?,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as String?,withdrawnAt: freezed == withdrawnAt ? _self.withdrawnAt : withdrawnAt // ignore: cast_nullable_to_non_nullable
as String?,appealOutcome: freezed == appealOutcome ? _self.appealOutcome : appealOutcome // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardSubjectChange].
extension WardSubjectChangePatterns on WardSubjectChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardSubjectChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardSubjectChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardSubjectChange value)  $default,){
final _that = this;
switch (_that) {
case _WardSubjectChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardSubjectChange value)?  $default,){
final _that = this;
switch (_that) {
case _WardSubjectChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'category_label')  String categoryLabel,  String what, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'stage_label')  String stageLabel, @JsonKey(name: 'student_status')  String studentStatus,  String? outcome, @JsonKey(name: 'outcome_label')  String? outcomeLabel,  String? rule, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'issued_at')  String? issuedAt, @JsonKey(name: 'withdrawn_at')  String? withdrawnAt, @JsonKey(name: 'appeal_outcome')  String? appealOutcome)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardSubjectChange() when $default != null:
return $default(_that.id,_that.categoryLabel,_that.what,_that.submittedAt,_that.stageLabel,_that.studentStatus,_that.outcome,_that.outcomeLabel,_that.rule,_that.effectiveOn,_that.issuedAt,_that.withdrawnAt,_that.appealOutcome);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'category_label')  String categoryLabel,  String what, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'stage_label')  String stageLabel, @JsonKey(name: 'student_status')  String studentStatus,  String? outcome, @JsonKey(name: 'outcome_label')  String? outcomeLabel,  String? rule, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'issued_at')  String? issuedAt, @JsonKey(name: 'withdrawn_at')  String? withdrawnAt, @JsonKey(name: 'appeal_outcome')  String? appealOutcome)  $default,) {final _that = this;
switch (_that) {
case _WardSubjectChange():
return $default(_that.id,_that.categoryLabel,_that.what,_that.submittedAt,_that.stageLabel,_that.studentStatus,_that.outcome,_that.outcomeLabel,_that.rule,_that.effectiveOn,_that.issuedAt,_that.withdrawnAt,_that.appealOutcome);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'category_label')  String categoryLabel,  String what, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'stage_label')  String stageLabel, @JsonKey(name: 'student_status')  String studentStatus,  String? outcome, @JsonKey(name: 'outcome_label')  String? outcomeLabel,  String? rule, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'issued_at')  String? issuedAt, @JsonKey(name: 'withdrawn_at')  String? withdrawnAt, @JsonKey(name: 'appeal_outcome')  String? appealOutcome)?  $default,) {final _that = this;
switch (_that) {
case _WardSubjectChange() when $default != null:
return $default(_that.id,_that.categoryLabel,_that.what,_that.submittedAt,_that.stageLabel,_that.studentStatus,_that.outcome,_that.outcomeLabel,_that.rule,_that.effectiveOn,_that.issuedAt,_that.withdrawnAt,_that.appealOutcome);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardSubjectChange implements WardSubjectChange {
  const _WardSubjectChange({required this.id, @JsonKey(name: 'category_label') this.categoryLabel = '', this.what = '', @JsonKey(name: 'submitted_at') this.submittedAt, @JsonKey(name: 'stage_label') this.stageLabel = '', @JsonKey(name: 'student_status') this.studentStatus = '', this.outcome, @JsonKey(name: 'outcome_label') this.outcomeLabel, this.rule, @JsonKey(name: 'effective_on') this.effectiveOn, @JsonKey(name: 'issued_at') this.issuedAt, @JsonKey(name: 'withdrawn_at') this.withdrawnAt, @JsonKey(name: 'appeal_outcome') this.appealOutcome});
  factory _WardSubjectChange.fromJson(Map<String, dynamic> json) => _$WardSubjectChangeFromJson(json);

@override final  int id;
@override@JsonKey(name: 'category_label') final  String categoryLabel;
@override@JsonKey() final  String what;
@override@JsonKey(name: 'submitted_at') final  String? submittedAt;
@override@JsonKey(name: 'stage_label') final  String stageLabel;
@override@JsonKey(name: 'student_status') final  String studentStatus;
/// `approved`, `refused` or `null` while undecided.
@override final  String? outcome;
@override@JsonKey(name: 'outcome_label') final  String? outcomeLabel;
@override final  String? rule;
@override@JsonKey(name: 'effective_on') final  String? effectiveOn;
@override@JsonKey(name: 'issued_at') final  String? issuedAt;
@override@JsonKey(name: 'withdrawn_at') final  String? withdrawnAt;
@override@JsonKey(name: 'appeal_outcome') final  String? appealOutcome;

/// Create a copy of WardSubjectChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardSubjectChangeCopyWith<_WardSubjectChange> get copyWith => __$WardSubjectChangeCopyWithImpl<_WardSubjectChange>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardSubjectChangeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardSubjectChange&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryLabel, categoryLabel) || other.categoryLabel == categoryLabel)&&(identical(other.what, what) || other.what == what)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.stageLabel, stageLabel) || other.stageLabel == stageLabel)&&(identical(other.studentStatus, studentStatus) || other.studentStatus == studentStatus)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.outcomeLabel, outcomeLabel) || other.outcomeLabel == outcomeLabel)&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.effectiveOn, effectiveOn) || other.effectiveOn == effectiveOn)&&(identical(other.issuedAt, issuedAt) || other.issuedAt == issuedAt)&&(identical(other.withdrawnAt, withdrawnAt) || other.withdrawnAt == withdrawnAt)&&(identical(other.appealOutcome, appealOutcome) || other.appealOutcome == appealOutcome));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,categoryLabel,what,submittedAt,stageLabel,studentStatus,outcome,outcomeLabel,rule,effectiveOn,issuedAt,withdrawnAt,appealOutcome);
}

@override
String toString() {
    return 'WardSubjectChange(id: $id, categoryLabel: $categoryLabel, what: $what, submittedAt: $submittedAt, stageLabel: $stageLabel, studentStatus: $studentStatus, outcome: $outcome, outcomeLabel: $outcomeLabel, rule: $rule, effectiveOn: $effectiveOn, issuedAt: $issuedAt, withdrawnAt: $withdrawnAt, appealOutcome: $appealOutcome)';
}


}

/// @nodoc
abstract mixin class _$WardSubjectChangeCopyWith<$Res> implements $WardSubjectChangeCopyWith<$Res> {
  factory _$WardSubjectChangeCopyWith(_WardSubjectChange value, $Res Function(_WardSubjectChange) _then) = __$WardSubjectChangeCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'category_label') String categoryLabel, String what,@JsonKey(name: 'submitted_at') String? submittedAt,@JsonKey(name: 'stage_label') String stageLabel,@JsonKey(name: 'student_status') String studentStatus, String? outcome,@JsonKey(name: 'outcome_label') String? outcomeLabel, String? rule,@JsonKey(name: 'effective_on') String? effectiveOn,@JsonKey(name: 'issued_at') String? issuedAt,@JsonKey(name: 'withdrawn_at') String? withdrawnAt,@JsonKey(name: 'appeal_outcome') String? appealOutcome
});




}
/// @nodoc
class __$WardSubjectChangeCopyWithImpl<$Res>
    implements _$WardSubjectChangeCopyWith<$Res> {
  __$WardSubjectChangeCopyWithImpl(this._self, this._then);

  final _WardSubjectChange _self;
  final $Res Function(_WardSubjectChange) _then;

/// Create a copy of WardSubjectChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryLabel = null,Object? what = null,Object? submittedAt = freezed,Object? stageLabel = null,Object? studentStatus = null,Object? outcome = freezed,Object? outcomeLabel = freezed,Object? rule = freezed,Object? effectiveOn = freezed,Object? issuedAt = freezed,Object? withdrawnAt = freezed,Object? appealOutcome = freezed,}) {
  return _then(_WardSubjectChange(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,categoryLabel: null == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,stageLabel: null == stageLabel ? _self.stageLabel : stageLabel // ignore: cast_nullable_to_non_nullable
as String,studentStatus: null == studentStatus ? _self.studentStatus : studentStatus // ignore: cast_nullable_to_non_nullable
as String,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,outcomeLabel: freezed == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String?,rule: freezed == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String?,effectiveOn: freezed == effectiveOn ? _self.effectiveOn : effectiveOn // ignore: cast_nullable_to_non_nullable
as String?,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as String?,withdrawnAt: freezed == withdrawnAt ? _self.withdrawnAt : withdrawnAt // ignore: cast_nullable_to_non_nullable
as String?,appealOutcome: freezed == appealOutcome ? _self.appealOutcome : appealOutcome // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
