// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'issued_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IssuedReport {

 int get id; String get kind; String? get title; String? get period; String? get cycle;@JsonKey(name: 'issued_on') String get issuedOn;
/// Create a copy of IssuedReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssuedReportCopyWith<IssuedReport> get copyWith => _$IssuedReportCopyWithImpl<IssuedReport>(this as IssuedReport, _$identity);

  /// Serializes this IssuedReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IssuedReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssuedReport&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.issuedOn, _this.issuedOn) || other.issuedOn == _this.issuedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IssuedReport;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.title,_this.period,_this.cycle,_this.issuedOn);
}

@override
String toString() {
  final _this = this as IssuedReport;
  return 'IssuedReport(id: ${_this.id}, kind: ${_this.kind}, title: ${_this.title}, period: ${_this.period}, cycle: ${_this.cycle}, issuedOn: ${_this.issuedOn})';
}


}

/// @nodoc
abstract mixin class $IssuedReportCopyWith<$Res>  {
  factory $IssuedReportCopyWith(IssuedReport value, $Res Function(IssuedReport) _then) = _$IssuedReportCopyWithImpl;
@useResult
$Res call({
 int id, String kind, String? title, String? period, String? cycle,@JsonKey(name: 'issued_on') String issuedOn
});




}
/// @nodoc
class _$IssuedReportCopyWithImpl<$Res>
    implements $IssuedReportCopyWith<$Res> {
  _$IssuedReportCopyWithImpl(this._self, this._then);

  final IssuedReport _self;
  final $Res Function(IssuedReport) _then;

/// Create a copy of IssuedReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? title = freezed,Object? period = freezed,Object? cycle = freezed,Object? issuedOn = null,}) {
  return _then(IssuedReport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String?,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String?,issuedOn: null == issuedOn ? _self.issuedOn : issuedOn // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [IssuedReport].
extension IssuedReportPatterns on IssuedReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssuedReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssuedReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssuedReport value)  $default,){
final _that = this;
switch (_that) {
case _IssuedReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssuedReport value)?  $default,){
final _that = this;
switch (_that) {
case _IssuedReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String kind,  String? title,  String? period,  String? cycle, @JsonKey(name: 'issued_on')  String issuedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssuedReport() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.period,_that.cycle,_that.issuedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String kind,  String? title,  String? period,  String? cycle, @JsonKey(name: 'issued_on')  String issuedOn)  $default,) {final _that = this;
switch (_that) {
case _IssuedReport():
return $default(_that.id,_that.kind,_that.title,_that.period,_that.cycle,_that.issuedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String kind,  String? title,  String? period,  String? cycle, @JsonKey(name: 'issued_on')  String issuedOn)?  $default,) {final _that = this;
switch (_that) {
case _IssuedReport() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.period,_that.cycle,_that.issuedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IssuedReport implements IssuedReport {
  const _IssuedReport({required this.id, this.kind = '', this.title, this.period, this.cycle, @JsonKey(name: 'issued_on') this.issuedOn = ''});
  factory _IssuedReport.fromJson(Map<String, dynamic> json) => _$IssuedReportFromJson(json);

@override final  int id;
@override@JsonKey() final  String kind;
@override final  String? title;
@override final  String? period;
@override final  String? cycle;
@override@JsonKey(name: 'issued_on') final  String issuedOn;

/// Create a copy of IssuedReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssuedReportCopyWith<_IssuedReport> get copyWith => __$IssuedReportCopyWithImpl<_IssuedReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IssuedReportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssuedReport&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.period, period) || other.period == period)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.issuedOn, issuedOn) || other.issuedOn == issuedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,title,period,cycle,issuedOn);
}

@override
String toString() {
    return 'IssuedReport(id: $id, kind: $kind, title: $title, period: $period, cycle: $cycle, issuedOn: $issuedOn)';
}


}

/// @nodoc
abstract mixin class _$IssuedReportCopyWith<$Res> implements $IssuedReportCopyWith<$Res> {
  factory _$IssuedReportCopyWith(_IssuedReport value, $Res Function(_IssuedReport) _then) = __$IssuedReportCopyWithImpl;
@override @useResult
$Res call({
 int id, String kind, String? title, String? period, String? cycle,@JsonKey(name: 'issued_on') String issuedOn
});




}
/// @nodoc
class __$IssuedReportCopyWithImpl<$Res>
    implements _$IssuedReportCopyWith<$Res> {
  __$IssuedReportCopyWithImpl(this._self, this._then);

  final _IssuedReport _self;
  final $Res Function(_IssuedReport) _then;

/// Create a copy of IssuedReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? title = freezed,Object? period = freezed,Object? cycle = freezed,Object? issuedOn = null,}) {
  return _then(_IssuedReport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String?,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String?,issuedOn: null == issuedOn ? _self.issuedOn : issuedOn // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DownloadsStatus {

 bool get downloads; String? get message;
/// Create a copy of DownloadsStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadsStatusCopyWith<DownloadsStatus> get copyWith => _$DownloadsStatusCopyWithImpl<DownloadsStatus>(this as DownloadsStatus, _$identity);

  /// Serializes this DownloadsStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DownloadsStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadsStatus&&(identical(other.downloads, _this.downloads) || other.downloads == _this.downloads)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DownloadsStatus;
  return Object.hash(runtimeType,_this.downloads,_this.message);
}

@override
String toString() {
  final _this = this as DownloadsStatus;
  return 'DownloadsStatus(downloads: ${_this.downloads}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $DownloadsStatusCopyWith<$Res>  {
  factory $DownloadsStatusCopyWith(DownloadsStatus value, $Res Function(DownloadsStatus) _then) = _$DownloadsStatusCopyWithImpl;
@useResult
$Res call({
 bool downloads, String? message
});




}
/// @nodoc
class _$DownloadsStatusCopyWithImpl<$Res>
    implements $DownloadsStatusCopyWith<$Res> {
  _$DownloadsStatusCopyWithImpl(this._self, this._then);

  final DownloadsStatus _self;
  final $Res Function(DownloadsStatus) _then;

/// Create a copy of DownloadsStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? downloads = null,Object? message = freezed,}) {
  return _then(DownloadsStatus(
downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DownloadsStatus].
extension DownloadsStatusPatterns on DownloadsStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadsStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadsStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadsStatus value)  $default,){
final _that = this;
switch (_that) {
case _DownloadsStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadsStatus value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadsStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool downloads,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadsStatus() when $default != null:
return $default(_that.downloads,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool downloads,  String? message)  $default,) {final _that = this;
switch (_that) {
case _DownloadsStatus():
return $default(_that.downloads,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool downloads,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _DownloadsStatus() when $default != null:
return $default(_that.downloads,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadsStatus implements DownloadsStatus {
  const _DownloadsStatus({this.downloads = true, this.message});
  factory _DownloadsStatus.fromJson(Map<String, dynamic> json) => _$DownloadsStatusFromJson(json);

@override@JsonKey() final  bool downloads;
@override final  String? message;

/// Create a copy of DownloadsStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadsStatusCopyWith<_DownloadsStatus> get copyWith => __$DownloadsStatusCopyWithImpl<_DownloadsStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadsStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadsStatus&&(identical(other.downloads, downloads) || other.downloads == downloads)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,downloads,message);
}

@override
String toString() {
    return 'DownloadsStatus(downloads: $downloads, message: $message)';
}


}

/// @nodoc
abstract mixin class _$DownloadsStatusCopyWith<$Res> implements $DownloadsStatusCopyWith<$Res> {
  factory _$DownloadsStatusCopyWith(_DownloadsStatus value, $Res Function(_DownloadsStatus) _then) = __$DownloadsStatusCopyWithImpl;
@override @useResult
$Res call({
 bool downloads, String? message
});




}
/// @nodoc
class __$DownloadsStatusCopyWithImpl<$Res>
    implements _$DownloadsStatusCopyWith<$Res> {
  __$DownloadsStatusCopyWithImpl(this._self, this._then);

  final _DownloadsStatus _self;
  final $Res Function(_DownloadsStatus) _then;

/// Create a copy of DownloadsStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? downloads = null,Object? message = freezed,}) {
  return _then(_DownloadsStatus(
downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
