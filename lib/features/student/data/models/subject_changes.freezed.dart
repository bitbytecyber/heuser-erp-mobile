// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subject_changes.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubjectChanges {

 ChangeOptions get options; List<ChangeRequestRow> get requests;
/// Create a copy of SubjectChanges
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectChangesCopyWith<SubjectChanges> get copyWith => _$SubjectChangesCopyWithImpl<SubjectChanges>(this as SubjectChanges, _$identity);

  /// Serializes this SubjectChanges to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubjectChanges;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectChanges&&(identical(other.options, _this.options) || other.options == _this.options)&&const DeepCollectionEquality().equals(other.requests, _this.requests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubjectChanges;
  return Object.hash(runtimeType,_this.options,const DeepCollectionEquality().hash(_this.requests));
}

@override
String toString() {
  final _this = this as SubjectChanges;
  return 'SubjectChanges(options: ${_this.options}, requests: ${_this.requests})';
}


}

/// @nodoc
abstract mixin class $SubjectChangesCopyWith<$Res>  {
  factory $SubjectChangesCopyWith(SubjectChanges value, $Res Function(SubjectChanges) _then) = _$SubjectChangesCopyWithImpl;
@useResult
$Res call({
 ChangeOptions options, List<ChangeRequestRow> requests
});


$ChangeOptionsCopyWith<$Res> get options;

}
/// @nodoc
class _$SubjectChangesCopyWithImpl<$Res>
    implements $SubjectChangesCopyWith<$Res> {
  _$SubjectChangesCopyWithImpl(this._self, this._then);

  final SubjectChanges _self;
  final $Res Function(SubjectChanges) _then;

/// Create a copy of SubjectChanges
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? options = null,Object? requests = null,}) {
  return _then(SubjectChanges(
options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as ChangeOptions,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<ChangeRequestRow>,
  ));
}
/// Create a copy of SubjectChanges
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeOptionsCopyWith<$Res> get options {
  
  return $ChangeOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubjectChanges].
extension SubjectChangesPatterns on SubjectChanges {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectChanges value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectChanges() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectChanges value)  $default,){
final _that = this;
switch (_that) {
case _SubjectChanges():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectChanges value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectChanges() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChangeOptions options,  List<ChangeRequestRow> requests)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectChanges() when $default != null:
return $default(_that.options,_that.requests);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChangeOptions options,  List<ChangeRequestRow> requests)  $default,) {final _that = this;
switch (_that) {
case _SubjectChanges():
return $default(_that.options,_that.requests);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChangeOptions options,  List<ChangeRequestRow> requests)?  $default,) {final _that = this;
switch (_that) {
case _SubjectChanges() when $default != null:
return $default(_that.options,_that.requests);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubjectChanges implements SubjectChanges {
  const _SubjectChanges({this.options = const ChangeOptions(),  List<ChangeRequestRow> requests = const <ChangeRequestRow>[]}): _requests = requests;
  factory _SubjectChanges.fromJson(Map<String, dynamic> json) => _$SubjectChangesFromJson(json);

@override@JsonKey() final  ChangeOptions options;
 final  List<ChangeRequestRow> _requests;
@override@JsonKey() List<ChangeRequestRow> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}


/// Create a copy of SubjectChanges
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectChangesCopyWith<_SubjectChanges> get copyWith => __$SubjectChangesCopyWithImpl<_SubjectChanges>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubjectChangesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectChanges&&(identical(other.options, options) || other.options == options)&&const DeepCollectionEquality().equals(other.requests, _requests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,options,const DeepCollectionEquality().hash(_requests));
}

@override
String toString() {
    return 'SubjectChanges(options: $options, requests: $requests)';
}


}

/// @nodoc
abstract mixin class _$SubjectChangesCopyWith<$Res> implements $SubjectChangesCopyWith<$Res> {
  factory _$SubjectChangesCopyWith(_SubjectChanges value, $Res Function(_SubjectChanges) _then) = __$SubjectChangesCopyWithImpl;
@override @useResult
$Res call({
 ChangeOptions options, List<ChangeRequestRow> requests
});


@override $ChangeOptionsCopyWith<$Res> get options;

}
/// @nodoc
class __$SubjectChangesCopyWithImpl<$Res>
    implements _$SubjectChangesCopyWith<$Res> {
  __$SubjectChangesCopyWithImpl(this._self, this._then);

  final _SubjectChanges _self;
  final $Res Function(_SubjectChanges) _then;

/// Create a copy of SubjectChanges
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? options = null,Object? requests = null,}) {
  return _then(_SubjectChanges(
options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as ChangeOptions,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<ChangeRequestRow>,
  ));
}

/// Create a copy of SubjectChanges
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeOptionsCopyWith<$Res> get options {
  
  return $ChangeOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$ChangeOptions {

 bool get enrolled; String? get program; int get count; List<HeldSubject> get held; List<AddableSubject> get addable; ChangeWindow? get window;/// `open`, `late` (after the window: the Dean, §27) or `closed`.
 String? get phase;/// The request still in progress, if any: only one at a time.
@JsonKey(name: 'open_request') int? get openRequest;
/// Create a copy of ChangeOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeOptionsCopyWith<ChangeOptions> get copyWith => _$ChangeOptionsCopyWithImpl<ChangeOptions>(this as ChangeOptions, _$identity);

  /// Serializes this ChangeOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangeOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeOptions&&(identical(other.enrolled, _this.enrolled) || other.enrolled == _this.enrolled)&&(identical(other.program, _this.program) || other.program == _this.program)&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.held, _this.held)&&const DeepCollectionEquality().equals(other.addable, _this.addable)&&(identical(other.window, _this.window) || other.window == _this.window)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.openRequest, _this.openRequest) || other.openRequest == _this.openRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangeOptions;
  return Object.hash(runtimeType,_this.enrolled,_this.program,_this.count,const DeepCollectionEquality().hash(_this.held),const DeepCollectionEquality().hash(_this.addable),_this.window,_this.phase,_this.openRequest);
}

@override
String toString() {
  final _this = this as ChangeOptions;
  return 'ChangeOptions(enrolled: ${_this.enrolled}, program: ${_this.program}, count: ${_this.count}, held: ${_this.held}, addable: ${_this.addable}, window: ${_this.window}, phase: ${_this.phase}, openRequest: ${_this.openRequest})';
}


}

/// @nodoc
abstract mixin class $ChangeOptionsCopyWith<$Res>  {
  factory $ChangeOptionsCopyWith(ChangeOptions value, $Res Function(ChangeOptions) _then) = _$ChangeOptionsCopyWithImpl;
@useResult
$Res call({
 bool enrolled, String? program, int count, List<HeldSubject> held, List<AddableSubject> addable, ChangeWindow? window, String? phase,@JsonKey(name: 'open_request') int? openRequest
});


$ChangeWindowCopyWith<$Res>? get window;

}
/// @nodoc
class _$ChangeOptionsCopyWithImpl<$Res>
    implements $ChangeOptionsCopyWith<$Res> {
  _$ChangeOptionsCopyWithImpl(this._self, this._then);

  final ChangeOptions _self;
  final $Res Function(ChangeOptions) _then;

/// Create a copy of ChangeOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enrolled = null,Object? program = freezed,Object? count = null,Object? held = null,Object? addable = null,Object? window = freezed,Object? phase = freezed,Object? openRequest = freezed,}) {
  return _then(ChangeOptions(
enrolled: null == enrolled ? _self.enrolled : enrolled // ignore: cast_nullable_to_non_nullable
as bool,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,held: null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as List<HeldSubject>,addable: null == addable ? _self.addable : addable // ignore: cast_nullable_to_non_nullable
as List<AddableSubject>,window: freezed == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as ChangeWindow?,phase: freezed == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String?,openRequest: freezed == openRequest ? _self.openRequest : openRequest // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ChangeOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeWindowCopyWith<$Res>? get window {
    if (_self.window == null) {
    return null;
  }

  return $ChangeWindowCopyWith<$Res>(_self.window!, (value) {
    return _then(_self.copyWith(window: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChangeOptions].
extension ChangeOptionsPatterns on ChangeOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeOptions value)  $default,){
final _that = this;
switch (_that) {
case _ChangeOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeOptions value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enrolled,  String? program,  int count,  List<HeldSubject> held,  List<AddableSubject> addable,  ChangeWindow? window,  String? phase, @JsonKey(name: 'open_request')  int? openRequest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeOptions() when $default != null:
return $default(_that.enrolled,_that.program,_that.count,_that.held,_that.addable,_that.window,_that.phase,_that.openRequest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enrolled,  String? program,  int count,  List<HeldSubject> held,  List<AddableSubject> addable,  ChangeWindow? window,  String? phase, @JsonKey(name: 'open_request')  int? openRequest)  $default,) {final _that = this;
switch (_that) {
case _ChangeOptions():
return $default(_that.enrolled,_that.program,_that.count,_that.held,_that.addable,_that.window,_that.phase,_that.openRequest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enrolled,  String? program,  int count,  List<HeldSubject> held,  List<AddableSubject> addable,  ChangeWindow? window,  String? phase, @JsonKey(name: 'open_request')  int? openRequest)?  $default,) {final _that = this;
switch (_that) {
case _ChangeOptions() when $default != null:
return $default(_that.enrolled,_that.program,_that.count,_that.held,_that.addable,_that.window,_that.phase,_that.openRequest);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangeOptions implements ChangeOptions {
  const _ChangeOptions({this.enrolled = false, this.program, this.count = 0,  List<HeldSubject> held = const <HeldSubject>[],  List<AddableSubject> addable = const <AddableSubject>[], this.window, this.phase, @JsonKey(name: 'open_request') this.openRequest}): _held = held,_addable = addable;
  factory _ChangeOptions.fromJson(Map<String, dynamic> json) => _$ChangeOptionsFromJson(json);

@override@JsonKey() final  bool enrolled;
@override final  String? program;
@override@JsonKey() final  int count;
 final  List<HeldSubject> _held;
@override@JsonKey() List<HeldSubject> get held {
  if (_held is EqualUnmodifiableListView) return _held;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_held);
}

 final  List<AddableSubject> _addable;
@override@JsonKey() List<AddableSubject> get addable {
  if (_addable is EqualUnmodifiableListView) return _addable;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addable);
}

@override final  ChangeWindow? window;
/// `open`, `late` (after the window: the Dean, §27) or `closed`.
@override final  String? phase;
/// The request still in progress, if any: only one at a time.
@override@JsonKey(name: 'open_request') final  int? openRequest;

/// Create a copy of ChangeOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeOptionsCopyWith<_ChangeOptions> get copyWith => __$ChangeOptionsCopyWithImpl<_ChangeOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangeOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeOptions&&(identical(other.enrolled, enrolled) || other.enrolled == enrolled)&&(identical(other.program, program) || other.program == program)&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.held, _held)&&const DeepCollectionEquality().equals(other.addable, _addable)&&(identical(other.window, window) || other.window == window)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.openRequest, openRequest) || other.openRequest == openRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enrolled,program,count,const DeepCollectionEquality().hash(_held),const DeepCollectionEquality().hash(_addable),window,phase,openRequest);
}

@override
String toString() {
    return 'ChangeOptions(enrolled: $enrolled, program: $program, count: $count, held: $held, addable: $addable, window: $window, phase: $phase, openRequest: $openRequest)';
}


}

/// @nodoc
abstract mixin class _$ChangeOptionsCopyWith<$Res> implements $ChangeOptionsCopyWith<$Res> {
  factory _$ChangeOptionsCopyWith(_ChangeOptions value, $Res Function(_ChangeOptions) _then) = __$ChangeOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool enrolled, String? program, int count, List<HeldSubject> held, List<AddableSubject> addable, ChangeWindow? window, String? phase,@JsonKey(name: 'open_request') int? openRequest
});


@override $ChangeWindowCopyWith<$Res>? get window;

}
/// @nodoc
class __$ChangeOptionsCopyWithImpl<$Res>
    implements _$ChangeOptionsCopyWith<$Res> {
  __$ChangeOptionsCopyWithImpl(this._self, this._then);

  final _ChangeOptions _self;
  final $Res Function(_ChangeOptions) _then;

/// Create a copy of ChangeOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enrolled = null,Object? program = freezed,Object? count = null,Object? held = null,Object? addable = null,Object? window = freezed,Object? phase = freezed,Object? openRequest = freezed,}) {
  return _then(_ChangeOptions(
enrolled: null == enrolled ? _self.enrolled : enrolled // ignore: cast_nullable_to_non_nullable
as bool,program: freezed == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as String?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,held: null == held ? _self._held : held // ignore: cast_nullable_to_non_nullable
as List<HeldSubject>,addable: null == addable ? _self._addable : addable // ignore: cast_nullable_to_non_nullable
as List<AddableSubject>,window: freezed == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as ChangeWindow?,phase: freezed == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String?,openRequest: freezed == openRequest ? _self.openRequest : openRequest // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ChangeOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeWindowCopyWith<$Res>? get window {
    if (_self.window == null) {
    return null;
  }

  return $ChangeWindowCopyWith<$Res>(_self.window!, (value) {
    return _then(_self.copyWith(window: value));
  });
}
}


/// @nodoc
mixin _$HeldSubject {

 int get course; String get name; String? get section; List<SectionChoice> get sections;
/// Create a copy of HeldSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HeldSubjectCopyWith<HeldSubject> get copyWith => _$HeldSubjectCopyWithImpl<HeldSubject>(this as HeldSubject, _$identity);

  /// Serializes this HeldSubject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HeldSubject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HeldSubject&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.section, _this.section) || other.section == _this.section)&&const DeepCollectionEquality().equals(other.sections, _this.sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HeldSubject;
  return Object.hash(runtimeType,_this.course,_this.name,_this.section,const DeepCollectionEquality().hash(_this.sections));
}

@override
String toString() {
  final _this = this as HeldSubject;
  return 'HeldSubject(course: ${_this.course}, name: ${_this.name}, section: ${_this.section}, sections: ${_this.sections})';
}


}

/// @nodoc
abstract mixin class $HeldSubjectCopyWith<$Res>  {
  factory $HeldSubjectCopyWith(HeldSubject value, $Res Function(HeldSubject) _then) = _$HeldSubjectCopyWithImpl;
@useResult
$Res call({
 int course, String name, String? section, List<SectionChoice> sections
});




}
/// @nodoc
class _$HeldSubjectCopyWithImpl<$Res>
    implements $HeldSubjectCopyWith<$Res> {
  _$HeldSubjectCopyWithImpl(this._self, this._then);

  final HeldSubject _self;
  final $Res Function(HeldSubject) _then;

/// Create a copy of HeldSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,Object? name = null,Object? section = freezed,Object? sections = null,}) {
  return _then(HeldSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<SectionChoice>,
  ));
}

}


/// Adds pattern-matching-related methods to [HeldSubject].
extension HeldSubjectPatterns on HeldSubject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HeldSubject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HeldSubject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HeldSubject value)  $default,){
final _that = this;
switch (_that) {
case _HeldSubject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HeldSubject value)?  $default,){
final _that = this;
switch (_that) {
case _HeldSubject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int course,  String name,  String? section,  List<SectionChoice> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HeldSubject() when $default != null:
return $default(_that.course,_that.name,_that.section,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int course,  String name,  String? section,  List<SectionChoice> sections)  $default,) {final _that = this;
switch (_that) {
case _HeldSubject():
return $default(_that.course,_that.name,_that.section,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int course,  String name,  String? section,  List<SectionChoice> sections)?  $default,) {final _that = this;
switch (_that) {
case _HeldSubject() when $default != null:
return $default(_that.course,_that.name,_that.section,_that.sections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HeldSubject implements HeldSubject {
  const _HeldSubject({required this.course, this.name = '', this.section,  List<SectionChoice> sections = const <SectionChoice>[]}): _sections = sections;
  factory _HeldSubject.fromJson(Map<String, dynamic> json) => _$HeldSubjectFromJson(json);

@override final  int course;
@override@JsonKey() final  String name;
@override final  String? section;
 final  List<SectionChoice> _sections;
@override@JsonKey() List<SectionChoice> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of HeldSubject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HeldSubjectCopyWith<_HeldSubject> get copyWith => __$HeldSubjectCopyWithImpl<_HeldSubject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HeldSubjectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HeldSubject&&(identical(other.course, course) || other.course == course)&&(identical(other.name, name) || other.name == name)&&(identical(other.section, section) || other.section == section)&&const DeepCollectionEquality().equals(other.sections, _sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,course,name,section,const DeepCollectionEquality().hash(_sections));
}

@override
String toString() {
    return 'HeldSubject(course: $course, name: $name, section: $section, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$HeldSubjectCopyWith<$Res> implements $HeldSubjectCopyWith<$Res> {
  factory _$HeldSubjectCopyWith(_HeldSubject value, $Res Function(_HeldSubject) _then) = __$HeldSubjectCopyWithImpl;
@override @useResult
$Res call({
 int course, String name, String? section, List<SectionChoice> sections
});




}
/// @nodoc
class __$HeldSubjectCopyWithImpl<$Res>
    implements _$HeldSubjectCopyWith<$Res> {
  __$HeldSubjectCopyWithImpl(this._self, this._then);

  final _HeldSubject _self;
  final $Res Function(_HeldSubject) _then;

/// Create a copy of HeldSubject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? name = null,Object? section = freezed,Object? sections = null,}) {
  return _then(_HeldSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<SectionChoice>,
  ));
}


}


/// @nodoc
mixin _$SectionChoice {

 int get id; String get name;
/// Create a copy of SectionChoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SectionChoiceCopyWith<SectionChoice> get copyWith => _$SectionChoiceCopyWithImpl<SectionChoice>(this as SectionChoice, _$identity);

  /// Serializes this SectionChoice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SectionChoice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SectionChoice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SectionChoice;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as SectionChoice;
  return 'SectionChoice(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $SectionChoiceCopyWith<$Res>  {
  factory $SectionChoiceCopyWith(SectionChoice value, $Res Function(SectionChoice) _then) = _$SectionChoiceCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$SectionChoiceCopyWithImpl<$Res>
    implements $SectionChoiceCopyWith<$Res> {
  _$SectionChoiceCopyWithImpl(this._self, this._then);

  final SectionChoice _self;
  final $Res Function(SectionChoice) _then;

/// Create a copy of SectionChoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(SectionChoice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SectionChoice].
extension SectionChoicePatterns on SectionChoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SectionChoice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SectionChoice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SectionChoice value)  $default,){
final _that = this;
switch (_that) {
case _SectionChoice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SectionChoice value)?  $default,){
final _that = this;
switch (_that) {
case _SectionChoice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SectionChoice() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _SectionChoice():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _SectionChoice() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SectionChoice implements SectionChoice {
  const _SectionChoice({required this.id, this.name = ''});
  factory _SectionChoice.fromJson(Map<String, dynamic> json) => _$SectionChoiceFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;

/// Create a copy of SectionChoice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SectionChoiceCopyWith<_SectionChoice> get copyWith => __$SectionChoiceCopyWithImpl<_SectionChoice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SectionChoiceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SectionChoice&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'SectionChoice(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$SectionChoiceCopyWith<$Res> implements $SectionChoiceCopyWith<$Res> {
  factory _$SectionChoiceCopyWith(_SectionChoice value, $Res Function(_SectionChoice) _then) = __$SectionChoiceCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$SectionChoiceCopyWithImpl<$Res>
    implements _$SectionChoiceCopyWith<$Res> {
  __$SectionChoiceCopyWithImpl(this._self, this._then);

  final _SectionChoice _self;
  final $Res Function(_SectionChoice) _then;

/// Create a copy of SectionChoice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_SectionChoice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AddableSubject {

 int get course; String get name;
/// Create a copy of AddableSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddableSubjectCopyWith<AddableSubject> get copyWith => _$AddableSubjectCopyWithImpl<AddableSubject>(this as AddableSubject, _$identity);

  /// Serializes this AddableSubject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddableSubject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddableSubject&&(identical(other.course, _this.course) || other.course == _this.course)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddableSubject;
  return Object.hash(runtimeType,_this.course,_this.name);
}

@override
String toString() {
  final _this = this as AddableSubject;
  return 'AddableSubject(course: ${_this.course}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $AddableSubjectCopyWith<$Res>  {
  factory $AddableSubjectCopyWith(AddableSubject value, $Res Function(AddableSubject) _then) = _$AddableSubjectCopyWithImpl;
@useResult
$Res call({
 int course, String name
});




}
/// @nodoc
class _$AddableSubjectCopyWithImpl<$Res>
    implements $AddableSubjectCopyWith<$Res> {
  _$AddableSubjectCopyWithImpl(this._self, this._then);

  final AddableSubject _self;
  final $Res Function(AddableSubject) _then;

/// Create a copy of AddableSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,Object? name = null,}) {
  return _then(AddableSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AddableSubject].
extension AddableSubjectPatterns on AddableSubject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddableSubject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddableSubject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddableSubject value)  $default,){
final _that = this;
switch (_that) {
case _AddableSubject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddableSubject value)?  $default,){
final _that = this;
switch (_that) {
case _AddableSubject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int course,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddableSubject() when $default != null:
return $default(_that.course,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int course,  String name)  $default,) {final _that = this;
switch (_that) {
case _AddableSubject():
return $default(_that.course,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int course,  String name)?  $default,) {final _that = this;
switch (_that) {
case _AddableSubject() when $default != null:
return $default(_that.course,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddableSubject implements AddableSubject {
  const _AddableSubject({required this.course, this.name = ''});
  factory _AddableSubject.fromJson(Map<String, dynamic> json) => _$AddableSubjectFromJson(json);

@override final  int course;
@override@JsonKey() final  String name;

/// Create a copy of AddableSubject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddableSubjectCopyWith<_AddableSubject> get copyWith => __$AddableSubjectCopyWithImpl<_AddableSubject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddableSubjectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddableSubject&&(identical(other.course, course) || other.course == course)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,course,name);
}

@override
String toString() {
    return 'AddableSubject(course: $course, name: $name)';
}


}

/// @nodoc
abstract mixin class _$AddableSubjectCopyWith<$Res> implements $AddableSubjectCopyWith<$Res> {
  factory _$AddableSubjectCopyWith(_AddableSubject value, $Res Function(_AddableSubject) _then) = __$AddableSubjectCopyWithImpl;
@override @useResult
$Res call({
 int course, String name
});




}
/// @nodoc
class __$AddableSubjectCopyWithImpl<$Res>
    implements _$AddableSubjectCopyWith<$Res> {
  __$AddableSubjectCopyWithImpl(this._self, this._then);

  final _AddableSubject _self;
  final $Res Function(_AddableSubject) _then;

/// Create a copy of AddableSubject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? name = null,}) {
  return _then(_AddableSubject(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ChangeWindow {

@JsonKey(name: 'opens_at') String? get opensAt;@JsonKey(name: 'closes_at') String? get closesAt;@JsonKey(name: 'decision_on') String? get decisionOn;@JsonKey(name: 'effective_on') String? get effectiveOn;@JsonKey(name: 'appeal_by') String? get appealBy;
/// Create a copy of ChangeWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeWindowCopyWith<ChangeWindow> get copyWith => _$ChangeWindowCopyWithImpl<ChangeWindow>(this as ChangeWindow, _$identity);

  /// Serializes this ChangeWindow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangeWindow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeWindow&&(identical(other.opensAt, _this.opensAt) || other.opensAt == _this.opensAt)&&(identical(other.closesAt, _this.closesAt) || other.closesAt == _this.closesAt)&&(identical(other.decisionOn, _this.decisionOn) || other.decisionOn == _this.decisionOn)&&(identical(other.effectiveOn, _this.effectiveOn) || other.effectiveOn == _this.effectiveOn)&&(identical(other.appealBy, _this.appealBy) || other.appealBy == _this.appealBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangeWindow;
  return Object.hash(runtimeType,_this.opensAt,_this.closesAt,_this.decisionOn,_this.effectiveOn,_this.appealBy);
}

@override
String toString() {
  final _this = this as ChangeWindow;
  return 'ChangeWindow(opensAt: ${_this.opensAt}, closesAt: ${_this.closesAt}, decisionOn: ${_this.decisionOn}, effectiveOn: ${_this.effectiveOn}, appealBy: ${_this.appealBy})';
}


}

/// @nodoc
abstract mixin class $ChangeWindowCopyWith<$Res>  {
  factory $ChangeWindowCopyWith(ChangeWindow value, $Res Function(ChangeWindow) _then) = _$ChangeWindowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'opens_at') String? opensAt,@JsonKey(name: 'closes_at') String? closesAt,@JsonKey(name: 'decision_on') String? decisionOn,@JsonKey(name: 'effective_on') String? effectiveOn,@JsonKey(name: 'appeal_by') String? appealBy
});




}
/// @nodoc
class _$ChangeWindowCopyWithImpl<$Res>
    implements $ChangeWindowCopyWith<$Res> {
  _$ChangeWindowCopyWithImpl(this._self, this._then);

  final ChangeWindow _self;
  final $Res Function(ChangeWindow) _then;

/// Create a copy of ChangeWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? opensAt = freezed,Object? closesAt = freezed,Object? decisionOn = freezed,Object? effectiveOn = freezed,Object? appealBy = freezed,}) {
  return _then(ChangeWindow(
opensAt: freezed == opensAt ? _self.opensAt : opensAt // ignore: cast_nullable_to_non_nullable
as String?,closesAt: freezed == closesAt ? _self.closesAt : closesAt // ignore: cast_nullable_to_non_nullable
as String?,decisionOn: freezed == decisionOn ? _self.decisionOn : decisionOn // ignore: cast_nullable_to_non_nullable
as String?,effectiveOn: freezed == effectiveOn ? _self.effectiveOn : effectiveOn // ignore: cast_nullable_to_non_nullable
as String?,appealBy: freezed == appealBy ? _self.appealBy : appealBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeWindow].
extension ChangeWindowPatterns on ChangeWindow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeWindow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeWindow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeWindow value)  $default,){
final _that = this;
switch (_that) {
case _ChangeWindow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeWindow value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeWindow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'opens_at')  String? opensAt, @JsonKey(name: 'closes_at')  String? closesAt, @JsonKey(name: 'decision_on')  String? decisionOn, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'appeal_by')  String? appealBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeWindow() when $default != null:
return $default(_that.opensAt,_that.closesAt,_that.decisionOn,_that.effectiveOn,_that.appealBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'opens_at')  String? opensAt, @JsonKey(name: 'closes_at')  String? closesAt, @JsonKey(name: 'decision_on')  String? decisionOn, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'appeal_by')  String? appealBy)  $default,) {final _that = this;
switch (_that) {
case _ChangeWindow():
return $default(_that.opensAt,_that.closesAt,_that.decisionOn,_that.effectiveOn,_that.appealBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'opens_at')  String? opensAt, @JsonKey(name: 'closes_at')  String? closesAt, @JsonKey(name: 'decision_on')  String? decisionOn, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'appeal_by')  String? appealBy)?  $default,) {final _that = this;
switch (_that) {
case _ChangeWindow() when $default != null:
return $default(_that.opensAt,_that.closesAt,_that.decisionOn,_that.effectiveOn,_that.appealBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangeWindow implements ChangeWindow {
  const _ChangeWindow({@JsonKey(name: 'opens_at') this.opensAt, @JsonKey(name: 'closes_at') this.closesAt, @JsonKey(name: 'decision_on') this.decisionOn, @JsonKey(name: 'effective_on') this.effectiveOn, @JsonKey(name: 'appeal_by') this.appealBy});
  factory _ChangeWindow.fromJson(Map<String, dynamic> json) => _$ChangeWindowFromJson(json);

@override@JsonKey(name: 'opens_at') final  String? opensAt;
@override@JsonKey(name: 'closes_at') final  String? closesAt;
@override@JsonKey(name: 'decision_on') final  String? decisionOn;
@override@JsonKey(name: 'effective_on') final  String? effectiveOn;
@override@JsonKey(name: 'appeal_by') final  String? appealBy;

/// Create a copy of ChangeWindow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeWindowCopyWith<_ChangeWindow> get copyWith => __$ChangeWindowCopyWithImpl<_ChangeWindow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangeWindowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeWindow&&(identical(other.opensAt, opensAt) || other.opensAt == opensAt)&&(identical(other.closesAt, closesAt) || other.closesAt == closesAt)&&(identical(other.decisionOn, decisionOn) || other.decisionOn == decisionOn)&&(identical(other.effectiveOn, effectiveOn) || other.effectiveOn == effectiveOn)&&(identical(other.appealBy, appealBy) || other.appealBy == appealBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,opensAt,closesAt,decisionOn,effectiveOn,appealBy);
}

@override
String toString() {
    return 'ChangeWindow(opensAt: $opensAt, closesAt: $closesAt, decisionOn: $decisionOn, effectiveOn: $effectiveOn, appealBy: $appealBy)';
}


}

/// @nodoc
abstract mixin class _$ChangeWindowCopyWith<$Res> implements $ChangeWindowCopyWith<$Res> {
  factory _$ChangeWindowCopyWith(_ChangeWindow value, $Res Function(_ChangeWindow) _then) = __$ChangeWindowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'opens_at') String? opensAt,@JsonKey(name: 'closes_at') String? closesAt,@JsonKey(name: 'decision_on') String? decisionOn,@JsonKey(name: 'effective_on') String? effectiveOn,@JsonKey(name: 'appeal_by') String? appealBy
});




}
/// @nodoc
class __$ChangeWindowCopyWithImpl<$Res>
    implements _$ChangeWindowCopyWith<$Res> {
  __$ChangeWindowCopyWithImpl(this._self, this._then);

  final _ChangeWindow _self;
  final $Res Function(_ChangeWindow) _then;

/// Create a copy of ChangeWindow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? opensAt = freezed,Object? closesAt = freezed,Object? decisionOn = freezed,Object? effectiveOn = freezed,Object? appealBy = freezed,}) {
  return _then(_ChangeWindow(
opensAt: freezed == opensAt ? _self.opensAt : opensAt // ignore: cast_nullable_to_non_nullable
as String?,closesAt: freezed == closesAt ? _self.closesAt : closesAt // ignore: cast_nullable_to_non_nullable
as String?,decisionOn: freezed == decisionOn ? _self.decisionOn : decisionOn // ignore: cast_nullable_to_non_nullable
as String?,effectiveOn: freezed == effectiveOn ? _self.effectiveOn : effectiveOn // ignore: cast_nullable_to_non_nullable
as String?,appealBy: freezed == appealBy ? _self.appealBy : appealBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ChangeRequestRow {

 int get id; String get category;@JsonKey(name: 'category_label') String get categoryLabel;/// "add Psychology", "Chemistry: change teacher from … to …".
 String get what; String get reason;/// `student`, `teacher` or `staff`.
@JsonKey(name: 'raised_as') String get raisedAs;@JsonKey(name: 'raised_as_label') String get raisedAsLabel;@JsonKey(name: 'submitted_at') String? get submittedAt; bool get late;/// `gate1`, `gate2`, `hoa`, `ready`, `issued`, `withdrawn`, …
 String get stage;/// `approved` / `refused` once issued.
 String get outcome; String get rule;@JsonKey(name: 'effective_on') String? get effectiveOn;@JsonKey(name: 'placed_group') String? get placedGroup;@JsonKey(name: 'student_status') String get studentStatus; ChangeAppealRow? get appeal;@JsonKey(name: 'can_appeal') bool get canAppeal;
/// Create a copy of ChangeRequestRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeRequestRowCopyWith<ChangeRequestRow> get copyWith => _$ChangeRequestRowCopyWithImpl<ChangeRequestRow>(this as ChangeRequestRow, _$identity);

  /// Serializes this ChangeRequestRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangeRequestRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeRequestRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.categoryLabel, _this.categoryLabel) || other.categoryLabel == _this.categoryLabel)&&(identical(other.what, _this.what) || other.what == _this.what)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.raisedAs, _this.raisedAs) || other.raisedAs == _this.raisedAs)&&(identical(other.raisedAsLabel, _this.raisedAsLabel) || other.raisedAsLabel == _this.raisedAsLabel)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.late, _this.late) || other.late == _this.late)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.effectiveOn, _this.effectiveOn) || other.effectiveOn == _this.effectiveOn)&&(identical(other.placedGroup, _this.placedGroup) || other.placedGroup == _this.placedGroup)&&(identical(other.studentStatus, _this.studentStatus) || other.studentStatus == _this.studentStatus)&&(identical(other.appeal, _this.appeal) || other.appeal == _this.appeal)&&(identical(other.canAppeal, _this.canAppeal) || other.canAppeal == _this.canAppeal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangeRequestRow;
  return Object.hash(runtimeType,_this.id,_this.category,_this.categoryLabel,_this.what,_this.reason,_this.raisedAs,_this.raisedAsLabel,_this.submittedAt,_this.late,_this.stage,_this.outcome,_this.rule,_this.effectiveOn,_this.placedGroup,_this.studentStatus,_this.appeal,_this.canAppeal);
}

@override
String toString() {
  final _this = this as ChangeRequestRow;
  return 'ChangeRequestRow(id: ${_this.id}, category: ${_this.category}, categoryLabel: ${_this.categoryLabel}, what: ${_this.what}, reason: ${_this.reason}, raisedAs: ${_this.raisedAs}, raisedAsLabel: ${_this.raisedAsLabel}, submittedAt: ${_this.submittedAt}, late: ${_this.late}, stage: ${_this.stage}, outcome: ${_this.outcome}, rule: ${_this.rule}, effectiveOn: ${_this.effectiveOn}, placedGroup: ${_this.placedGroup}, studentStatus: ${_this.studentStatus}, appeal: ${_this.appeal}, canAppeal: ${_this.canAppeal})';
}


}

/// @nodoc
abstract mixin class $ChangeRequestRowCopyWith<$Res>  {
  factory $ChangeRequestRowCopyWith(ChangeRequestRow value, $Res Function(ChangeRequestRow) _then) = _$ChangeRequestRowCopyWithImpl;
@useResult
$Res call({
 int id, String category,@JsonKey(name: 'category_label') String categoryLabel, String what, String reason,@JsonKey(name: 'raised_as') String raisedAs,@JsonKey(name: 'raised_as_label') String raisedAsLabel,@JsonKey(name: 'submitted_at') String? submittedAt, bool late, String stage, String outcome, String rule,@JsonKey(name: 'effective_on') String? effectiveOn,@JsonKey(name: 'placed_group') String? placedGroup,@JsonKey(name: 'student_status') String studentStatus, ChangeAppealRow? appeal,@JsonKey(name: 'can_appeal') bool canAppeal
});


$ChangeAppealRowCopyWith<$Res>? get appeal;

}
/// @nodoc
class _$ChangeRequestRowCopyWithImpl<$Res>
    implements $ChangeRequestRowCopyWith<$Res> {
  _$ChangeRequestRowCopyWithImpl(this._self, this._then);

  final ChangeRequestRow _self;
  final $Res Function(ChangeRequestRow) _then;

/// Create a copy of ChangeRequestRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? categoryLabel = null,Object? what = null,Object? reason = null,Object? raisedAs = null,Object? raisedAsLabel = null,Object? submittedAt = freezed,Object? late = null,Object? stage = null,Object? outcome = null,Object? rule = null,Object? effectiveOn = freezed,Object? placedGroup = freezed,Object? studentStatus = null,Object? appeal = freezed,Object? canAppeal = null,}) {
  return _then(ChangeRequestRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryLabel: null == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,raisedAs: null == raisedAs ? _self.raisedAs : raisedAs // ignore: cast_nullable_to_non_nullable
as String,raisedAsLabel: null == raisedAsLabel ? _self.raisedAsLabel : raisedAsLabel // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as bool,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,effectiveOn: freezed == effectiveOn ? _self.effectiveOn : effectiveOn // ignore: cast_nullable_to_non_nullable
as String?,placedGroup: freezed == placedGroup ? _self.placedGroup : placedGroup // ignore: cast_nullable_to_non_nullable
as String?,studentStatus: null == studentStatus ? _self.studentStatus : studentStatus // ignore: cast_nullable_to_non_nullable
as String,appeal: freezed == appeal ? _self.appeal : appeal // ignore: cast_nullable_to_non_nullable
as ChangeAppealRow?,canAppeal: null == canAppeal ? _self.canAppeal : canAppeal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ChangeRequestRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeAppealRowCopyWith<$Res>? get appeal {
    if (_self.appeal == null) {
    return null;
  }

  return $ChangeAppealRowCopyWith<$Res>(_self.appeal!, (value) {
    return _then(_self.copyWith(appeal: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChangeRequestRow].
extension ChangeRequestRowPatterns on ChangeRequestRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeRequestRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeRequestRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeRequestRow value)  $default,){
final _that = this;
switch (_that) {
case _ChangeRequestRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeRequestRow value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeRequestRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String category, @JsonKey(name: 'category_label')  String categoryLabel,  String what,  String reason, @JsonKey(name: 'raised_as')  String raisedAs, @JsonKey(name: 'raised_as_label')  String raisedAsLabel, @JsonKey(name: 'submitted_at')  String? submittedAt,  bool late,  String stage,  String outcome,  String rule, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'placed_group')  String? placedGroup, @JsonKey(name: 'student_status')  String studentStatus,  ChangeAppealRow? appeal, @JsonKey(name: 'can_appeal')  bool canAppeal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeRequestRow() when $default != null:
return $default(_that.id,_that.category,_that.categoryLabel,_that.what,_that.reason,_that.raisedAs,_that.raisedAsLabel,_that.submittedAt,_that.late,_that.stage,_that.outcome,_that.rule,_that.effectiveOn,_that.placedGroup,_that.studentStatus,_that.appeal,_that.canAppeal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String category, @JsonKey(name: 'category_label')  String categoryLabel,  String what,  String reason, @JsonKey(name: 'raised_as')  String raisedAs, @JsonKey(name: 'raised_as_label')  String raisedAsLabel, @JsonKey(name: 'submitted_at')  String? submittedAt,  bool late,  String stage,  String outcome,  String rule, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'placed_group')  String? placedGroup, @JsonKey(name: 'student_status')  String studentStatus,  ChangeAppealRow? appeal, @JsonKey(name: 'can_appeal')  bool canAppeal)  $default,) {final _that = this;
switch (_that) {
case _ChangeRequestRow():
return $default(_that.id,_that.category,_that.categoryLabel,_that.what,_that.reason,_that.raisedAs,_that.raisedAsLabel,_that.submittedAt,_that.late,_that.stage,_that.outcome,_that.rule,_that.effectiveOn,_that.placedGroup,_that.studentStatus,_that.appeal,_that.canAppeal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String category, @JsonKey(name: 'category_label')  String categoryLabel,  String what,  String reason, @JsonKey(name: 'raised_as')  String raisedAs, @JsonKey(name: 'raised_as_label')  String raisedAsLabel, @JsonKey(name: 'submitted_at')  String? submittedAt,  bool late,  String stage,  String outcome,  String rule, @JsonKey(name: 'effective_on')  String? effectiveOn, @JsonKey(name: 'placed_group')  String? placedGroup, @JsonKey(name: 'student_status')  String studentStatus,  ChangeAppealRow? appeal, @JsonKey(name: 'can_appeal')  bool canAppeal)?  $default,) {final _that = this;
switch (_that) {
case _ChangeRequestRow() when $default != null:
return $default(_that.id,_that.category,_that.categoryLabel,_that.what,_that.reason,_that.raisedAs,_that.raisedAsLabel,_that.submittedAt,_that.late,_that.stage,_that.outcome,_that.rule,_that.effectiveOn,_that.placedGroup,_that.studentStatus,_that.appeal,_that.canAppeal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangeRequestRow extends ChangeRequestRow {
  const _ChangeRequestRow({required this.id, this.category = '', @JsonKey(name: 'category_label') this.categoryLabel = '', this.what = '', this.reason = '', @JsonKey(name: 'raised_as') this.raisedAs = 'student', @JsonKey(name: 'raised_as_label') this.raisedAsLabel = '', @JsonKey(name: 'submitted_at') this.submittedAt, this.late = false, this.stage = '', this.outcome = '', this.rule = '', @JsonKey(name: 'effective_on') this.effectiveOn, @JsonKey(name: 'placed_group') this.placedGroup, @JsonKey(name: 'student_status') this.studentStatus = '', this.appeal, @JsonKey(name: 'can_appeal') this.canAppeal = false}): super._();
  factory _ChangeRequestRow.fromJson(Map<String, dynamic> json) => _$ChangeRequestRowFromJson(json);

@override final  int id;
@override@JsonKey() final  String category;
@override@JsonKey(name: 'category_label') final  String categoryLabel;
/// "add Psychology", "Chemistry: change teacher from … to …".
@override@JsonKey() final  String what;
@override@JsonKey() final  String reason;
/// `student`, `teacher` or `staff`.
@override@JsonKey(name: 'raised_as') final  String raisedAs;
@override@JsonKey(name: 'raised_as_label') final  String raisedAsLabel;
@override@JsonKey(name: 'submitted_at') final  String? submittedAt;
@override@JsonKey() final  bool late;
/// `gate1`, `gate2`, `hoa`, `ready`, `issued`, `withdrawn`, …
@override@JsonKey() final  String stage;
/// `approved` / `refused` once issued.
@override@JsonKey() final  String outcome;
@override@JsonKey() final  String rule;
@override@JsonKey(name: 'effective_on') final  String? effectiveOn;
@override@JsonKey(name: 'placed_group') final  String? placedGroup;
@override@JsonKey(name: 'student_status') final  String studentStatus;
@override final  ChangeAppealRow? appeal;
@override@JsonKey(name: 'can_appeal') final  bool canAppeal;

/// Create a copy of ChangeRequestRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeRequestRowCopyWith<_ChangeRequestRow> get copyWith => __$ChangeRequestRowCopyWithImpl<_ChangeRequestRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangeRequestRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeRequestRow&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryLabel, categoryLabel) || other.categoryLabel == categoryLabel)&&(identical(other.what, what) || other.what == what)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.raisedAs, raisedAs) || other.raisedAs == raisedAs)&&(identical(other.raisedAsLabel, raisedAsLabel) || other.raisedAsLabel == raisedAsLabel)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.late, late) || other.late == late)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.effectiveOn, effectiveOn) || other.effectiveOn == effectiveOn)&&(identical(other.placedGroup, placedGroup) || other.placedGroup == placedGroup)&&(identical(other.studentStatus, studentStatus) || other.studentStatus == studentStatus)&&(identical(other.appeal, appeal) || other.appeal == appeal)&&(identical(other.canAppeal, canAppeal) || other.canAppeal == canAppeal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,categoryLabel,what,reason,raisedAs,raisedAsLabel,submittedAt,late,stage,outcome,rule,effectiveOn,placedGroup,studentStatus,appeal,canAppeal);
}

@override
String toString() {
    return 'ChangeRequestRow(id: $id, category: $category, categoryLabel: $categoryLabel, what: $what, reason: $reason, raisedAs: $raisedAs, raisedAsLabel: $raisedAsLabel, submittedAt: $submittedAt, late: $late, stage: $stage, outcome: $outcome, rule: $rule, effectiveOn: $effectiveOn, placedGroup: $placedGroup, studentStatus: $studentStatus, appeal: $appeal, canAppeal: $canAppeal)';
}


}

/// @nodoc
abstract mixin class _$ChangeRequestRowCopyWith<$Res> implements $ChangeRequestRowCopyWith<$Res> {
  factory _$ChangeRequestRowCopyWith(_ChangeRequestRow value, $Res Function(_ChangeRequestRow) _then) = __$ChangeRequestRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String category,@JsonKey(name: 'category_label') String categoryLabel, String what, String reason,@JsonKey(name: 'raised_as') String raisedAs,@JsonKey(name: 'raised_as_label') String raisedAsLabel,@JsonKey(name: 'submitted_at') String? submittedAt, bool late, String stage, String outcome, String rule,@JsonKey(name: 'effective_on') String? effectiveOn,@JsonKey(name: 'placed_group') String? placedGroup,@JsonKey(name: 'student_status') String studentStatus, ChangeAppealRow? appeal,@JsonKey(name: 'can_appeal') bool canAppeal
});


@override $ChangeAppealRowCopyWith<$Res>? get appeal;

}
/// @nodoc
class __$ChangeRequestRowCopyWithImpl<$Res>
    implements _$ChangeRequestRowCopyWith<$Res> {
  __$ChangeRequestRowCopyWithImpl(this._self, this._then);

  final _ChangeRequestRow _self;
  final $Res Function(_ChangeRequestRow) _then;

/// Create a copy of ChangeRequestRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? categoryLabel = null,Object? what = null,Object? reason = null,Object? raisedAs = null,Object? raisedAsLabel = null,Object? submittedAt = freezed,Object? late = null,Object? stage = null,Object? outcome = null,Object? rule = null,Object? effectiveOn = freezed,Object? placedGroup = freezed,Object? studentStatus = null,Object? appeal = freezed,Object? canAppeal = null,}) {
  return _then(_ChangeRequestRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryLabel: null == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String,what: null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,raisedAs: null == raisedAs ? _self.raisedAs : raisedAs // ignore: cast_nullable_to_non_nullable
as String,raisedAsLabel: null == raisedAsLabel ? _self.raisedAsLabel : raisedAsLabel // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as bool,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,effectiveOn: freezed == effectiveOn ? _self.effectiveOn : effectiveOn // ignore: cast_nullable_to_non_nullable
as String?,placedGroup: freezed == placedGroup ? _self.placedGroup : placedGroup // ignore: cast_nullable_to_non_nullable
as String?,studentStatus: null == studentStatus ? _self.studentStatus : studentStatus // ignore: cast_nullable_to_non_nullable
as String,appeal: freezed == appeal ? _self.appeal : appeal // ignore: cast_nullable_to_non_nullable
as ChangeAppealRow?,canAppeal: null == canAppeal ? _self.canAppeal : canAppeal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ChangeRequestRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangeAppealRowCopyWith<$Res>? get appeal {
    if (_self.appeal == null) {
    return null;
  }

  return $ChangeAppealRowCopyWith<$Res>(_self.appeal!, (value) {
    return _then(_self.copyWith(appeal: value));
  });
}
}


/// @nodoc
mixin _$ChangeAppealRow {

@JsonKey(name: 'filed_at') String? get filedAt;/// `allowed` / `dismissed` once decided.
 String? get outcome;@JsonKey(name: 'outcome_label') String get outcomeLabel;/// Allowed: whether a place was free.
 bool? get placed;
/// Create a copy of ChangeAppealRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeAppealRowCopyWith<ChangeAppealRow> get copyWith => _$ChangeAppealRowCopyWithImpl<ChangeAppealRow>(this as ChangeAppealRow, _$identity);

  /// Serializes this ChangeAppealRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangeAppealRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeAppealRow&&(identical(other.filedAt, _this.filedAt) || other.filedAt == _this.filedAt)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.outcomeLabel, _this.outcomeLabel) || other.outcomeLabel == _this.outcomeLabel)&&(identical(other.placed, _this.placed) || other.placed == _this.placed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangeAppealRow;
  return Object.hash(runtimeType,_this.filedAt,_this.outcome,_this.outcomeLabel,_this.placed);
}

@override
String toString() {
  final _this = this as ChangeAppealRow;
  return 'ChangeAppealRow(filedAt: ${_this.filedAt}, outcome: ${_this.outcome}, outcomeLabel: ${_this.outcomeLabel}, placed: ${_this.placed})';
}


}

/// @nodoc
abstract mixin class $ChangeAppealRowCopyWith<$Res>  {
  factory $ChangeAppealRowCopyWith(ChangeAppealRow value, $Res Function(ChangeAppealRow) _then) = _$ChangeAppealRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'filed_at') String? filedAt, String? outcome,@JsonKey(name: 'outcome_label') String outcomeLabel, bool? placed
});




}
/// @nodoc
class _$ChangeAppealRowCopyWithImpl<$Res>
    implements $ChangeAppealRowCopyWith<$Res> {
  _$ChangeAppealRowCopyWithImpl(this._self, this._then);

  final ChangeAppealRow _self;
  final $Res Function(ChangeAppealRow) _then;

/// Create a copy of ChangeAppealRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filedAt = freezed,Object? outcome = freezed,Object? outcomeLabel = null,Object? placed = freezed,}) {
  return _then(ChangeAppealRow(
filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,outcomeLabel: null == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String,placed: freezed == placed ? _self.placed : placed // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeAppealRow].
extension ChangeAppealRowPatterns on ChangeAppealRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeAppealRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeAppealRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeAppealRow value)  $default,){
final _that = this;
switch (_that) {
case _ChangeAppealRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeAppealRow value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeAppealRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'filed_at')  String? filedAt,  String? outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel,  bool? placed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeAppealRow() when $default != null:
return $default(_that.filedAt,_that.outcome,_that.outcomeLabel,_that.placed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'filed_at')  String? filedAt,  String? outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel,  bool? placed)  $default,) {final _that = this;
switch (_that) {
case _ChangeAppealRow():
return $default(_that.filedAt,_that.outcome,_that.outcomeLabel,_that.placed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'filed_at')  String? filedAt,  String? outcome, @JsonKey(name: 'outcome_label')  String outcomeLabel,  bool? placed)?  $default,) {final _that = this;
switch (_that) {
case _ChangeAppealRow() when $default != null:
return $default(_that.filedAt,_that.outcome,_that.outcomeLabel,_that.placed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangeAppealRow implements ChangeAppealRow {
  const _ChangeAppealRow({@JsonKey(name: 'filed_at') this.filedAt, this.outcome, @JsonKey(name: 'outcome_label') this.outcomeLabel = '', this.placed});
  factory _ChangeAppealRow.fromJson(Map<String, dynamic> json) => _$ChangeAppealRowFromJson(json);

@override@JsonKey(name: 'filed_at') final  String? filedAt;
/// `allowed` / `dismissed` once decided.
@override final  String? outcome;
@override@JsonKey(name: 'outcome_label') final  String outcomeLabel;
/// Allowed: whether a place was free.
@override final  bool? placed;

/// Create a copy of ChangeAppealRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeAppealRowCopyWith<_ChangeAppealRow> get copyWith => __$ChangeAppealRowCopyWithImpl<_ChangeAppealRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangeAppealRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeAppealRow&&(identical(other.filedAt, filedAt) || other.filedAt == filedAt)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.outcomeLabel, outcomeLabel) || other.outcomeLabel == outcomeLabel)&&(identical(other.placed, placed) || other.placed == placed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,filedAt,outcome,outcomeLabel,placed);
}

@override
String toString() {
    return 'ChangeAppealRow(filedAt: $filedAt, outcome: $outcome, outcomeLabel: $outcomeLabel, placed: $placed)';
}


}

/// @nodoc
abstract mixin class _$ChangeAppealRowCopyWith<$Res> implements $ChangeAppealRowCopyWith<$Res> {
  factory _$ChangeAppealRowCopyWith(_ChangeAppealRow value, $Res Function(_ChangeAppealRow) _then) = __$ChangeAppealRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'filed_at') String? filedAt, String? outcome,@JsonKey(name: 'outcome_label') String outcomeLabel, bool? placed
});




}
/// @nodoc
class __$ChangeAppealRowCopyWithImpl<$Res>
    implements _$ChangeAppealRowCopyWith<$Res> {
  __$ChangeAppealRowCopyWithImpl(this._self, this._then);

  final _ChangeAppealRow _self;
  final $Res Function(_ChangeAppealRow) _then;

/// Create a copy of ChangeAppealRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filedAt = freezed,Object? outcome = freezed,Object? outcomeLabel = null,Object? placed = freezed,}) {
  return _then(_ChangeAppealRow(
filedAt: freezed == filedAt ? _self.filedAt : filedAt // ignore: cast_nullable_to_non_nullable
as String?,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,outcomeLabel: null == outcomeLabel ? _self.outcomeLabel : outcomeLabel // ignore: cast_nullable_to_non_nullable
as String,placed: freezed == placed ? _self.placed : placed // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
