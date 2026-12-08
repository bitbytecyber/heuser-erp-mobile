// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_records.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentRecords {

 StudentResults get results; List<IssuedReport> get reports; DownloadsStatus get downloads;
/// Create a copy of StudentRecords
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentRecordsCopyWith<StudentRecords> get copyWith => _$StudentRecordsCopyWithImpl<StudentRecords>(this as StudentRecords, _$identity);

  /// Serializes this StudentRecords to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentRecords;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentRecords&&(identical(other.results, _this.results) || other.results == _this.results)&&const DeepCollectionEquality().equals(other.reports, _this.reports)&&(identical(other.downloads, _this.downloads) || other.downloads == _this.downloads));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentRecords;
  return Object.hash(runtimeType,_this.results,const DeepCollectionEquality().hash(_this.reports),_this.downloads);
}

@override
String toString() {
  final _this = this as StudentRecords;
  return 'StudentRecords(results: ${_this.results}, reports: ${_this.reports}, downloads: ${_this.downloads})';
}


}

/// @nodoc
abstract mixin class $StudentRecordsCopyWith<$Res>  {
  factory $StudentRecordsCopyWith(StudentRecords value, $Res Function(StudentRecords) _then) = _$StudentRecordsCopyWithImpl;
@useResult
$Res call({
 StudentResults results, List<IssuedReport> reports, DownloadsStatus downloads
});


$StudentResultsCopyWith<$Res> get results;$DownloadsStatusCopyWith<$Res> get downloads;

}
/// @nodoc
class _$StudentRecordsCopyWithImpl<$Res>
    implements $StudentRecordsCopyWith<$Res> {
  _$StudentRecordsCopyWithImpl(this._self, this._then);

  final StudentRecords _self;
  final $Res Function(StudentRecords) _then;

/// Create a copy of StudentRecords
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,Object? reports = null,Object? downloads = null,}) {
  return _then(StudentRecords(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as StudentResults,reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<IssuedReport>,downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as DownloadsStatus,
  ));
}
/// Create a copy of StudentRecords
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentResultsCopyWith<$Res> get results {
  
  return $StudentResultsCopyWith<$Res>(_self.results, (value) {
    return _then(_self.copyWith(results: value));
  });
}/// Create a copy of StudentRecords
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadsStatusCopyWith<$Res> get downloads {
  
  return $DownloadsStatusCopyWith<$Res>(_self.downloads, (value) {
    return _then(_self.copyWith(downloads: value));
  });
}
}


/// Adds pattern-matching-related methods to [StudentRecords].
extension StudentRecordsPatterns on StudentRecords {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentRecords value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentRecords() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentRecords value)  $default,){
final _that = this;
switch (_that) {
case _StudentRecords():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentRecords value)?  $default,){
final _that = this;
switch (_that) {
case _StudentRecords() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StudentResults results,  List<IssuedReport> reports,  DownloadsStatus downloads)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentRecords() when $default != null:
return $default(_that.results,_that.reports,_that.downloads);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StudentResults results,  List<IssuedReport> reports,  DownloadsStatus downloads)  $default,) {final _that = this;
switch (_that) {
case _StudentRecords():
return $default(_that.results,_that.reports,_that.downloads);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StudentResults results,  List<IssuedReport> reports,  DownloadsStatus downloads)?  $default,) {final _that = this;
switch (_that) {
case _StudentRecords() when $default != null:
return $default(_that.results,_that.reports,_that.downloads);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentRecords implements StudentRecords {
  const _StudentRecords({required this.results,  List<IssuedReport> reports = const <IssuedReport>[], this.downloads = const DownloadsStatus()}): _reports = reports;
  factory _StudentRecords.fromJson(Map<String, dynamic> json) => _$StudentRecordsFromJson(json);

@override final  StudentResults results;
 final  List<IssuedReport> _reports;
@override@JsonKey() List<IssuedReport> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}

@override@JsonKey() final  DownloadsStatus downloads;

/// Create a copy of StudentRecords
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentRecordsCopyWith<_StudentRecords> get copyWith => __$StudentRecordsCopyWithImpl<_StudentRecords>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentRecordsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentRecords&&(identical(other.results, results) || other.results == results)&&const DeepCollectionEquality().equals(other.reports, _reports)&&(identical(other.downloads, downloads) || other.downloads == downloads));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,results,const DeepCollectionEquality().hash(_reports),downloads);
}

@override
String toString() {
    return 'StudentRecords(results: $results, reports: $reports, downloads: $downloads)';
}


}

/// @nodoc
abstract mixin class _$StudentRecordsCopyWith<$Res> implements $StudentRecordsCopyWith<$Res> {
  factory _$StudentRecordsCopyWith(_StudentRecords value, $Res Function(_StudentRecords) _then) = __$StudentRecordsCopyWithImpl;
@override @useResult
$Res call({
 StudentResults results, List<IssuedReport> reports, DownloadsStatus downloads
});


@override $StudentResultsCopyWith<$Res> get results;@override $DownloadsStatusCopyWith<$Res> get downloads;

}
/// @nodoc
class __$StudentRecordsCopyWithImpl<$Res>
    implements _$StudentRecordsCopyWith<$Res> {
  __$StudentRecordsCopyWithImpl(this._self, this._then);

  final _StudentRecords _self;
  final $Res Function(_StudentRecords) _then;

/// Create a copy of StudentRecords
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,Object? reports = null,Object? downloads = null,}) {
  return _then(_StudentRecords(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as StudentResults,reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<IssuedReport>,downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as DownloadsStatus,
  ));
}

/// Create a copy of StudentRecords
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentResultsCopyWith<$Res> get results {
  
  return $StudentResultsCopyWith<$Res>(_self.results, (value) {
    return _then(_self.copyWith(results: value));
  });
}/// Create a copy of StudentRecords
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadsStatusCopyWith<$Res> get downloads {
  
  return $DownloadsStatusCopyWith<$Res>(_self.downloads, (value) {
    return _then(_self.copyWith(downloads: value));
  });
}
}

// dart format on
