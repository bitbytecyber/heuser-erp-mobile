// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssessInstrument {

 String get code; String get name;@JsonKey(name: 'on_calendar') bool get onCalendar;
/// Create a copy of AssessInstrument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssessInstrumentCopyWith<AssessInstrument> get copyWith => _$AssessInstrumentCopyWithImpl<AssessInstrument>(this as AssessInstrument, _$identity);

  /// Serializes this AssessInstrument to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AssessInstrument;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssessInstrument&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.onCalendar, _this.onCalendar) || other.onCalendar == _this.onCalendar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AssessInstrument;
  return Object.hash(runtimeType,_this.code,_this.name,_this.onCalendar);
}

@override
String toString() {
  final _this = this as AssessInstrument;
  return 'AssessInstrument(code: ${_this.code}, name: ${_this.name}, onCalendar: ${_this.onCalendar})';
}


}

/// @nodoc
abstract mixin class $AssessInstrumentCopyWith<$Res>  {
  factory $AssessInstrumentCopyWith(AssessInstrument value, $Res Function(AssessInstrument) _then) = _$AssessInstrumentCopyWithImpl;
@useResult
$Res call({
 String code, String name,@JsonKey(name: 'on_calendar') bool onCalendar
});




}
/// @nodoc
class _$AssessInstrumentCopyWithImpl<$Res>
    implements $AssessInstrumentCopyWith<$Res> {
  _$AssessInstrumentCopyWithImpl(this._self, this._then);

  final AssessInstrument _self;
  final $Res Function(AssessInstrument) _then;

/// Create a copy of AssessInstrument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? name = null,Object? onCalendar = null,}) {
  return _then(AssessInstrument(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,onCalendar: null == onCalendar ? _self.onCalendar : onCalendar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AssessInstrument].
extension AssessInstrumentPatterns on AssessInstrument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssessInstrument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssessInstrument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssessInstrument value)  $default,){
final _that = this;
switch (_that) {
case _AssessInstrument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssessInstrument value)?  $default,){
final _that = this;
switch (_that) {
case _AssessInstrument() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String name, @JsonKey(name: 'on_calendar')  bool onCalendar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssessInstrument() when $default != null:
return $default(_that.code,_that.name,_that.onCalendar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String name, @JsonKey(name: 'on_calendar')  bool onCalendar)  $default,) {final _that = this;
switch (_that) {
case _AssessInstrument():
return $default(_that.code,_that.name,_that.onCalendar);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String name, @JsonKey(name: 'on_calendar')  bool onCalendar)?  $default,) {final _that = this;
switch (_that) {
case _AssessInstrument() when $default != null:
return $default(_that.code,_that.name,_that.onCalendar);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssessInstrument implements AssessInstrument {
  const _AssessInstrument({required this.code, this.name = '', @JsonKey(name: 'on_calendar') this.onCalendar = true});
  factory _AssessInstrument.fromJson(Map<String, dynamic> json) => _$AssessInstrumentFromJson(json);

@override final  String code;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'on_calendar') final  bool onCalendar;

/// Create a copy of AssessInstrument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssessInstrumentCopyWith<_AssessInstrument> get copyWith => __$AssessInstrumentCopyWithImpl<_AssessInstrument>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssessInstrumentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssessInstrument&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.onCalendar, onCalendar) || other.onCalendar == onCalendar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,name,onCalendar);
}

@override
String toString() {
    return 'AssessInstrument(code: $code, name: $name, onCalendar: $onCalendar)';
}


}

/// @nodoc
abstract mixin class _$AssessInstrumentCopyWith<$Res> implements $AssessInstrumentCopyWith<$Res> {
  factory _$AssessInstrumentCopyWith(_AssessInstrument value, $Res Function(_AssessInstrument) _then) = __$AssessInstrumentCopyWithImpl;
@override @useResult
$Res call({
 String code, String name,@JsonKey(name: 'on_calendar') bool onCalendar
});




}
/// @nodoc
class __$AssessInstrumentCopyWithImpl<$Res>
    implements _$AssessInstrumentCopyWith<$Res> {
  __$AssessInstrumentCopyWithImpl(this._self, this._then);

  final _AssessInstrument _self;
  final $Res Function(_AssessInstrument) _then;

/// Create a copy of AssessInstrument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? name = null,Object? onCalendar = null,}) {
  return _then(_AssessInstrument(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,onCalendar: null == onCalendar ? _self.onCalendar : onCalendar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AssessCycle {

 int get id; String get title;@JsonKey(name: 'starts_on') String? get startsOn;@JsonKey(name: 'ends_on') String? get endsOn;
/// Create a copy of AssessCycle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssessCycleCopyWith<AssessCycle> get copyWith => _$AssessCycleCopyWithImpl<AssessCycle>(this as AssessCycle, _$identity);

  /// Serializes this AssessCycle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AssessCycle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssessCycle&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.endsOn, _this.endsOn) || other.endsOn == _this.endsOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AssessCycle;
  return Object.hash(runtimeType,_this.id,_this.title,_this.startsOn,_this.endsOn);
}

@override
String toString() {
  final _this = this as AssessCycle;
  return 'AssessCycle(id: ${_this.id}, title: ${_this.title}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn})';
}


}

/// @nodoc
abstract mixin class $AssessCycleCopyWith<$Res>  {
  factory $AssessCycleCopyWith(AssessCycle value, $Res Function(AssessCycle) _then) = _$AssessCycleCopyWithImpl;
@useResult
$Res call({
 int id, String title,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'ends_on') String? endsOn
});




}
/// @nodoc
class _$AssessCycleCopyWithImpl<$Res>
    implements $AssessCycleCopyWith<$Res> {
  _$AssessCycleCopyWithImpl(this._self, this._then);

  final AssessCycle _self;
  final $Res Function(AssessCycle) _then;

/// Create a copy of AssessCycle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? startsOn = freezed,Object? endsOn = freezed,}) {
  return _then(AssessCycle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AssessCycle].
extension AssessCyclePatterns on AssessCycle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssessCycle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssessCycle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssessCycle value)  $default,){
final _that = this;
switch (_that) {
case _AssessCycle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssessCycle value)?  $default,){
final _that = this;
switch (_that) {
case _AssessCycle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'ends_on')  String? endsOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssessCycle() when $default != null:
return $default(_that.id,_that.title,_that.startsOn,_that.endsOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'ends_on')  String? endsOn)  $default,) {final _that = this;
switch (_that) {
case _AssessCycle():
return $default(_that.id,_that.title,_that.startsOn,_that.endsOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title, @JsonKey(name: 'starts_on')  String? startsOn, @JsonKey(name: 'ends_on')  String? endsOn)?  $default,) {final _that = this;
switch (_that) {
case _AssessCycle() when $default != null:
return $default(_that.id,_that.title,_that.startsOn,_that.endsOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssessCycle implements AssessCycle {
  const _AssessCycle({required this.id, this.title = '', @JsonKey(name: 'starts_on') this.startsOn, @JsonKey(name: 'ends_on') this.endsOn});
  factory _AssessCycle.fromJson(Map<String, dynamic> json) => _$AssessCycleFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey(name: 'starts_on') final  String? startsOn;
@override@JsonKey(name: 'ends_on') final  String? endsOn;

/// Create a copy of AssessCycle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssessCycleCopyWith<_AssessCycle> get copyWith => __$AssessCycleCopyWithImpl<_AssessCycle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssessCycleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssessCycle&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,startsOn,endsOn);
}

@override
String toString() {
    return 'AssessCycle(id: $id, title: $title, startsOn: $startsOn, endsOn: $endsOn)';
}


}

/// @nodoc
abstract mixin class _$AssessCycleCopyWith<$Res> implements $AssessCycleCopyWith<$Res> {
  factory _$AssessCycleCopyWith(_AssessCycle value, $Res Function(_AssessCycle) _then) = __$AssessCycleCopyWithImpl;
@override @useResult
$Res call({
 int id, String title,@JsonKey(name: 'starts_on') String? startsOn,@JsonKey(name: 'ends_on') String? endsOn
});




}
/// @nodoc
class __$AssessCycleCopyWithImpl<$Res>
    implements _$AssessCycleCopyWith<$Res> {
  __$AssessCycleCopyWithImpl(this._self, this._then);

  final _AssessCycle _self;
  final $Res Function(_AssessCycle) _then;

/// Create a copy of AssessCycle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? startsOn = freezed,Object? endsOn = freezed,}) {
  return _then(_AssessCycle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as String?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AssessSection {

 int get id; String get name; String get type;
/// Create a copy of AssessSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssessSectionCopyWith<AssessSection> get copyWith => _$AssessSectionCopyWithImpl<AssessSection>(this as AssessSection, _$identity);

  /// Serializes this AssessSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AssessSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssessSection&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AssessSection;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type);
}

@override
String toString() {
  final _this = this as AssessSection;
  return 'AssessSection(id: ${_this.id}, name: ${_this.name}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $AssessSectionCopyWith<$Res>  {
  factory $AssessSectionCopyWith(AssessSection value, $Res Function(AssessSection) _then) = _$AssessSectionCopyWithImpl;
@useResult
$Res call({
 int id, String name, String type
});




}
/// @nodoc
class _$AssessSectionCopyWithImpl<$Res>
    implements $AssessSectionCopyWith<$Res> {
  _$AssessSectionCopyWithImpl(this._self, this._then);

  final AssessSection _self;
  final $Res Function(AssessSection) _then;

/// Create a copy of AssessSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,}) {
  return _then(AssessSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AssessSection].
extension AssessSectionPatterns on AssessSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssessSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssessSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssessSection value)  $default,){
final _that = this;
switch (_that) {
case _AssessSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssessSection value)?  $default,){
final _that = this;
switch (_that) {
case _AssessSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssessSection() when $default != null:
return $default(_that.id,_that.name,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String type)  $default,) {final _that = this;
switch (_that) {
case _AssessSection():
return $default(_that.id,_that.name,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String type)?  $default,) {final _that = this;
switch (_that) {
case _AssessSection() when $default != null:
return $default(_that.id,_that.name,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssessSection implements AssessSection {
  const _AssessSection({required this.id, this.name = '', this.type = ''});
  factory _AssessSection.fromJson(Map<String, dynamic> json) => _$AssessSectionFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String type;

/// Create a copy of AssessSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssessSectionCopyWith<_AssessSection> get copyWith => __$AssessSectionCopyWithImpl<_AssessSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssessSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssessSection&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type);
}

@override
String toString() {
    return 'AssessSection(id: $id, name: $name, type: $type)';
}


}

/// @nodoc
abstract mixin class _$AssessSectionCopyWith<$Res> implements $AssessSectionCopyWith<$Res> {
  factory _$AssessSectionCopyWith(_AssessSection value, $Res Function(_AssessSection) _then) = __$AssessSectionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String type
});




}
/// @nodoc
class __$AssessSectionCopyWithImpl<$Res>
    implements _$AssessSectionCopyWith<$Res> {
  __$AssessSectionCopyWithImpl(this._self, this._then);

  final _AssessSection _self;
  final $Res Function(_AssessSection) _then;

/// Create a copy of AssessSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,}) {
  return _then(_AssessSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AssessSubject {

 int get id; String get name; List<AssessSection> get sections;
/// Create a copy of AssessSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssessSubjectCopyWith<AssessSubject> get copyWith => _$AssessSubjectCopyWithImpl<AssessSubject>(this as AssessSubject, _$identity);

  /// Serializes this AssessSubject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AssessSubject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssessSubject&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.sections, _this.sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AssessSubject;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.sections));
}

@override
String toString() {
  final _this = this as AssessSubject;
  return 'AssessSubject(id: ${_this.id}, name: ${_this.name}, sections: ${_this.sections})';
}


}

/// @nodoc
abstract mixin class $AssessSubjectCopyWith<$Res>  {
  factory $AssessSubjectCopyWith(AssessSubject value, $Res Function(AssessSubject) _then) = _$AssessSubjectCopyWithImpl;
@useResult
$Res call({
 int id, String name, List<AssessSection> sections
});




}
/// @nodoc
class _$AssessSubjectCopyWithImpl<$Res>
    implements $AssessSubjectCopyWith<$Res> {
  _$AssessSubjectCopyWithImpl(this._self, this._then);

  final AssessSubject _self;
  final $Res Function(AssessSubject) _then;

/// Create a copy of AssessSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? sections = null,}) {
  return _then(AssessSubject(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<AssessSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [AssessSubject].
extension AssessSubjectPatterns on AssessSubject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssessSubject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssessSubject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssessSubject value)  $default,){
final _that = this;
switch (_that) {
case _AssessSubject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssessSubject value)?  $default,){
final _that = this;
switch (_that) {
case _AssessSubject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  List<AssessSection> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssessSubject() when $default != null:
return $default(_that.id,_that.name,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  List<AssessSection> sections)  $default,) {final _that = this;
switch (_that) {
case _AssessSubject():
return $default(_that.id,_that.name,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  List<AssessSection> sections)?  $default,) {final _that = this;
switch (_that) {
case _AssessSubject() when $default != null:
return $default(_that.id,_that.name,_that.sections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssessSubject implements AssessSubject {
  const _AssessSubject({required this.id, this.name = '',  List<AssessSection> sections = const <AssessSection>[]}): _sections = sections;
  factory _AssessSubject.fromJson(Map<String, dynamic> json) => _$AssessSubjectFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
 final  List<AssessSection> _sections;
@override@JsonKey() List<AssessSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of AssessSubject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssessSubjectCopyWith<_AssessSubject> get copyWith => __$AssessSubjectCopyWithImpl<_AssessSubject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssessSubjectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssessSubject&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.sections, _sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_sections));
}

@override
String toString() {
    return 'AssessSubject(id: $id, name: $name, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$AssessSubjectCopyWith<$Res> implements $AssessSubjectCopyWith<$Res> {
  factory _$AssessSubjectCopyWith(_AssessSubject value, $Res Function(_AssessSubject) _then) = __$AssessSubjectCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, List<AssessSection> sections
});




}
/// @nodoc
class __$AssessSubjectCopyWithImpl<$Res>
    implements _$AssessSubjectCopyWith<$Res> {
  __$AssessSubjectCopyWithImpl(this._self, this._then);

  final _AssessSubject _self;
  final $Res Function(_AssessSubject) _then;

/// Create a copy of AssessSubject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? sections = null,}) {
  return _then(_AssessSubject(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<AssessSection>,
  ));
}


}


/// @nodoc
mixin _$QuizOptions {

@JsonKey(name: 'academic_year') int? get academicYear; List<AssessInstrument> get instruments; List<AssessCycle> get cycles; List<AssessSubject> get subjects;
/// Create a copy of QuizOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizOptionsCopyWith<QuizOptions> get copyWith => _$QuizOptionsCopyWithImpl<QuizOptions>(this as QuizOptions, _$identity);

  /// Serializes this QuizOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuizOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizOptions&&(identical(other.academicYear, _this.academicYear) || other.academicYear == _this.academicYear)&&const DeepCollectionEquality().equals(other.instruments, _this.instruments)&&const DeepCollectionEquality().equals(other.cycles, _this.cycles)&&const DeepCollectionEquality().equals(other.subjects, _this.subjects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuizOptions;
  return Object.hash(runtimeType,_this.academicYear,const DeepCollectionEquality().hash(_this.instruments),const DeepCollectionEquality().hash(_this.cycles),const DeepCollectionEquality().hash(_this.subjects));
}

@override
String toString() {
  final _this = this as QuizOptions;
  return 'QuizOptions(academicYear: ${_this.academicYear}, instruments: ${_this.instruments}, cycles: ${_this.cycles}, subjects: ${_this.subjects})';
}


}

/// @nodoc
abstract mixin class $QuizOptionsCopyWith<$Res>  {
  factory $QuizOptionsCopyWith(QuizOptions value, $Res Function(QuizOptions) _then) = _$QuizOptionsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'academic_year') int? academicYear, List<AssessInstrument> instruments, List<AssessCycle> cycles, List<AssessSubject> subjects
});




}
/// @nodoc
class _$QuizOptionsCopyWithImpl<$Res>
    implements $QuizOptionsCopyWith<$Res> {
  _$QuizOptionsCopyWithImpl(this._self, this._then);

  final QuizOptions _self;
  final $Res Function(QuizOptions) _then;

/// Create a copy of QuizOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? academicYear = freezed,Object? instruments = null,Object? cycles = null,Object? subjects = null,}) {
  return _then(QuizOptions(
academicYear: freezed == academicYear ? _self.academicYear : academicYear // ignore: cast_nullable_to_non_nullable
as int?,instruments: null == instruments ? _self.instruments : instruments // ignore: cast_nullable_to_non_nullable
as List<AssessInstrument>,cycles: null == cycles ? _self.cycles : cycles // ignore: cast_nullable_to_non_nullable
as List<AssessCycle>,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<AssessSubject>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizOptions].
extension QuizOptionsPatterns on QuizOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizOptions value)  $default,){
final _that = this;
switch (_that) {
case _QuizOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizOptions value)?  $default,){
final _that = this;
switch (_that) {
case _QuizOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'academic_year')  int? academicYear,  List<AssessInstrument> instruments,  List<AssessCycle> cycles,  List<AssessSubject> subjects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizOptions() when $default != null:
return $default(_that.academicYear,_that.instruments,_that.cycles,_that.subjects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'academic_year')  int? academicYear,  List<AssessInstrument> instruments,  List<AssessCycle> cycles,  List<AssessSubject> subjects)  $default,) {final _that = this;
switch (_that) {
case _QuizOptions():
return $default(_that.academicYear,_that.instruments,_that.cycles,_that.subjects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'academic_year')  int? academicYear,  List<AssessInstrument> instruments,  List<AssessCycle> cycles,  List<AssessSubject> subjects)?  $default,) {final _that = this;
switch (_that) {
case _QuizOptions() when $default != null:
return $default(_that.academicYear,_that.instruments,_that.cycles,_that.subjects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuizOptions extends QuizOptions {
  const _QuizOptions({@JsonKey(name: 'academic_year') this.academicYear,  List<AssessInstrument> instruments = const <AssessInstrument>[],  List<AssessCycle> cycles = const <AssessCycle>[],  List<AssessSubject> subjects = const <AssessSubject>[]}): _instruments = instruments,_cycles = cycles,_subjects = subjects,super._();
  factory _QuizOptions.fromJson(Map<String, dynamic> json) => _$QuizOptionsFromJson(json);

@override@JsonKey(name: 'academic_year') final  int? academicYear;
 final  List<AssessInstrument> _instruments;
@override@JsonKey() List<AssessInstrument> get instruments {
  if (_instruments is EqualUnmodifiableListView) return _instruments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_instruments);
}

 final  List<AssessCycle> _cycles;
@override@JsonKey() List<AssessCycle> get cycles {
  if (_cycles is EqualUnmodifiableListView) return _cycles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cycles);
}

 final  List<AssessSubject> _subjects;
@override@JsonKey() List<AssessSubject> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}


/// Create a copy of QuizOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizOptionsCopyWith<_QuizOptions> get copyWith => __$QuizOptionsCopyWithImpl<_QuizOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuizOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizOptions&&(identical(other.academicYear, academicYear) || other.academicYear == academicYear)&&const DeepCollectionEquality().equals(other.instruments, _instruments)&&const DeepCollectionEquality().equals(other.cycles, _cycles)&&const DeepCollectionEquality().equals(other.subjects, _subjects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,academicYear,const DeepCollectionEquality().hash(_instruments),const DeepCollectionEquality().hash(_cycles),const DeepCollectionEquality().hash(_subjects));
}

@override
String toString() {
    return 'QuizOptions(academicYear: $academicYear, instruments: $instruments, cycles: $cycles, subjects: $subjects)';
}


}

/// @nodoc
abstract mixin class _$QuizOptionsCopyWith<$Res> implements $QuizOptionsCopyWith<$Res> {
  factory _$QuizOptionsCopyWith(_QuizOptions value, $Res Function(_QuizOptions) _then) = __$QuizOptionsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'academic_year') int? academicYear, List<AssessInstrument> instruments, List<AssessCycle> cycles, List<AssessSubject> subjects
});




}
/// @nodoc
class __$QuizOptionsCopyWithImpl<$Res>
    implements _$QuizOptionsCopyWith<$Res> {
  __$QuizOptionsCopyWithImpl(this._self, this._then);

  final _QuizOptions _self;
  final $Res Function(_QuizOptions) _then;

/// Create a copy of QuizOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? academicYear = freezed,Object? instruments = null,Object? cycles = null,Object? subjects = null,}) {
  return _then(_QuizOptions(
academicYear: freezed == academicYear ? _self.academicYear : academicYear // ignore: cast_nullable_to_non_nullable
as int?,instruments: null == instruments ? _self._instruments : instruments // ignore: cast_nullable_to_non_nullable
as List<AssessInstrument>,cycles: null == cycles ? _self._cycles : cycles // ignore: cast_nullable_to_non_nullable
as List<AssessCycle>,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<AssessSubject>,
  ));
}


}

// dart format on
