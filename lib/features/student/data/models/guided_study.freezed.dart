// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guided_study.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GuidedStudy {

@JsonKey(name: 'guided_study') List<GuidedPlacement> get guided; List<DistinctionPlacement> get distinction;
/// Create a copy of GuidedStudy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidedStudyCopyWith<GuidedStudy> get copyWith => _$GuidedStudyCopyWithImpl<GuidedStudy>(this as GuidedStudy, _$identity);

  /// Serializes this GuidedStudy to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GuidedStudy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStudy&&const DeepCollectionEquality().equals(other.guided, _this.guided)&&const DeepCollectionEquality().equals(other.distinction, _this.distinction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GuidedStudy;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.guided),const DeepCollectionEquality().hash(_this.distinction));
}

@override
String toString() {
  final _this = this as GuidedStudy;
  return 'GuidedStudy(guided: ${_this.guided}, distinction: ${_this.distinction})';
}


}

/// @nodoc
abstract mixin class $GuidedStudyCopyWith<$Res>  {
  factory $GuidedStudyCopyWith(GuidedStudy value, $Res Function(GuidedStudy) _then) = _$GuidedStudyCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'guided_study') List<GuidedPlacement> guided, List<DistinctionPlacement> distinction
});




}
/// @nodoc
class _$GuidedStudyCopyWithImpl<$Res>
    implements $GuidedStudyCopyWith<$Res> {
  _$GuidedStudyCopyWithImpl(this._self, this._then);

  final GuidedStudy _self;
  final $Res Function(GuidedStudy) _then;

/// Create a copy of GuidedStudy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? guided = null,Object? distinction = null,}) {
  return _then(GuidedStudy(
guided: null == guided ? _self.guided : guided // ignore: cast_nullable_to_non_nullable
as List<GuidedPlacement>,distinction: null == distinction ? _self.distinction : distinction // ignore: cast_nullable_to_non_nullable
as List<DistinctionPlacement>,
  ));
}

}


/// Adds pattern-matching-related methods to [GuidedStudy].
extension GuidedStudyPatterns on GuidedStudy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuidedStudy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuidedStudy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuidedStudy value)  $default,){
final _that = this;
switch (_that) {
case _GuidedStudy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuidedStudy value)?  $default,){
final _that = this;
switch (_that) {
case _GuidedStudy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'guided_study')  List<GuidedPlacement> guided,  List<DistinctionPlacement> distinction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuidedStudy() when $default != null:
return $default(_that.guided,_that.distinction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'guided_study')  List<GuidedPlacement> guided,  List<DistinctionPlacement> distinction)  $default,) {final _that = this;
switch (_that) {
case _GuidedStudy():
return $default(_that.guided,_that.distinction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'guided_study')  List<GuidedPlacement> guided,  List<DistinctionPlacement> distinction)?  $default,) {final _that = this;
switch (_that) {
case _GuidedStudy() when $default != null:
return $default(_that.guided,_that.distinction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GuidedStudy extends GuidedStudy {
  const _GuidedStudy({@JsonKey(name: 'guided_study')  List<GuidedPlacement> guided = const <GuidedPlacement>[],  List<DistinctionPlacement> distinction = const <DistinctionPlacement>[]}): _guided = guided,_distinction = distinction,super._();
  factory _GuidedStudy.fromJson(Map<String, dynamic> json) => _$GuidedStudyFromJson(json);

 final  List<GuidedPlacement> _guided;
@override@JsonKey(name: 'guided_study') List<GuidedPlacement> get guided {
  if (_guided is EqualUnmodifiableListView) return _guided;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_guided);
}

 final  List<DistinctionPlacement> _distinction;
@override@JsonKey() List<DistinctionPlacement> get distinction {
  if (_distinction is EqualUnmodifiableListView) return _distinction;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_distinction);
}


/// Create a copy of GuidedStudy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuidedStudyCopyWith<_GuidedStudy> get copyWith => __$GuidedStudyCopyWithImpl<_GuidedStudy>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuidedStudyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuidedStudy&&const DeepCollectionEquality().equals(other.guided, _guided)&&const DeepCollectionEquality().equals(other.distinction, _distinction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_guided),const DeepCollectionEquality().hash(_distinction));
}

@override
String toString() {
    return 'GuidedStudy(guided: $guided, distinction: $distinction)';
}


}

/// @nodoc
abstract mixin class _$GuidedStudyCopyWith<$Res> implements $GuidedStudyCopyWith<$Res> {
  factory _$GuidedStudyCopyWith(_GuidedStudy value, $Res Function(_GuidedStudy) _then) = __$GuidedStudyCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'guided_study') List<GuidedPlacement> guided, List<DistinctionPlacement> distinction
});




}
/// @nodoc
class __$GuidedStudyCopyWithImpl<$Res>
    implements _$GuidedStudyCopyWith<$Res> {
  __$GuidedStudyCopyWithImpl(this._self, this._then);

  final _GuidedStudy _self;
  final $Res Function(_GuidedStudy) _then;

/// Create a copy of GuidedStudy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? guided = null,Object? distinction = null,}) {
  return _then(_GuidedStudy(
guided: null == guided ? _self._guided : guided // ignore: cast_nullable_to_non_nullable
as List<GuidedPlacement>,distinction: null == distinction ? _self._distinction : distinction // ignore: cast_nullable_to_non_nullable
as List<DistinctionPlacement>,
  ));
}


}


/// @nodoc
mixin _$GuidedPlacement {

 String get subject; String? get since;/// `null` until the Academics Office assigns a class.
 GuidedStream? get stream;
/// Create a copy of GuidedPlacement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidedPlacementCopyWith<GuidedPlacement> get copyWith => _$GuidedPlacementCopyWithImpl<GuidedPlacement>(this as GuidedPlacement, _$identity);

  /// Serializes this GuidedPlacement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GuidedPlacement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedPlacement&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.since, _this.since) || other.since == _this.since)&&(identical(other.stream, _this.stream) || other.stream == _this.stream));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GuidedPlacement;
  return Object.hash(runtimeType,_this.subject,_this.since,_this.stream);
}

@override
String toString() {
  final _this = this as GuidedPlacement;
  return 'GuidedPlacement(subject: ${_this.subject}, since: ${_this.since}, stream: ${_this.stream})';
}


}

/// @nodoc
abstract mixin class $GuidedPlacementCopyWith<$Res>  {
  factory $GuidedPlacementCopyWith(GuidedPlacement value, $Res Function(GuidedPlacement) _then) = _$GuidedPlacementCopyWithImpl;
@useResult
$Res call({
 String subject, String? since, GuidedStream? stream
});


$GuidedStreamCopyWith<$Res>? get stream;

}
/// @nodoc
class _$GuidedPlacementCopyWithImpl<$Res>
    implements $GuidedPlacementCopyWith<$Res> {
  _$GuidedPlacementCopyWithImpl(this._self, this._then);

  final GuidedPlacement _self;
  final $Res Function(GuidedPlacement) _then;

/// Create a copy of GuidedPlacement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subject = null,Object? since = freezed,Object? stream = freezed,}) {
  return _then(GuidedPlacement(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,stream: freezed == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as GuidedStream?,
  ));
}
/// Create a copy of GuidedPlacement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GuidedStreamCopyWith<$Res>? get stream {
    if (_self.stream == null) {
    return null;
  }

  return $GuidedStreamCopyWith<$Res>(_self.stream!, (value) {
    return _then(_self.copyWith(stream: value));
  });
}
}


/// Adds pattern-matching-related methods to [GuidedPlacement].
extension GuidedPlacementPatterns on GuidedPlacement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuidedPlacement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuidedPlacement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuidedPlacement value)  $default,){
final _that = this;
switch (_that) {
case _GuidedPlacement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuidedPlacement value)?  $default,){
final _that = this;
switch (_that) {
case _GuidedPlacement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String subject,  String? since,  GuidedStream? stream)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuidedPlacement() when $default != null:
return $default(_that.subject,_that.since,_that.stream);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String subject,  String? since,  GuidedStream? stream)  $default,) {final _that = this;
switch (_that) {
case _GuidedPlacement():
return $default(_that.subject,_that.since,_that.stream);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String subject,  String? since,  GuidedStream? stream)?  $default,) {final _that = this;
switch (_that) {
case _GuidedPlacement() when $default != null:
return $default(_that.subject,_that.since,_that.stream);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GuidedPlacement implements GuidedPlacement {
  const _GuidedPlacement({this.subject = '', this.since, this.stream});
  factory _GuidedPlacement.fromJson(Map<String, dynamic> json) => _$GuidedPlacementFromJson(json);

@override@JsonKey() final  String subject;
@override final  String? since;
/// `null` until the Academics Office assigns a class.
@override final  GuidedStream? stream;

/// Create a copy of GuidedPlacement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuidedPlacementCopyWith<_GuidedPlacement> get copyWith => __$GuidedPlacementCopyWithImpl<_GuidedPlacement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuidedPlacementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuidedPlacement&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.since, since) || other.since == since)&&(identical(other.stream, stream) || other.stream == stream));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subject,since,stream);
}

@override
String toString() {
    return 'GuidedPlacement(subject: $subject, since: $since, stream: $stream)';
}


}

/// @nodoc
abstract mixin class _$GuidedPlacementCopyWith<$Res> implements $GuidedPlacementCopyWith<$Res> {
  factory _$GuidedPlacementCopyWith(_GuidedPlacement value, $Res Function(_GuidedPlacement) _then) = __$GuidedPlacementCopyWithImpl;
@override @useResult
$Res call({
 String subject, String? since, GuidedStream? stream
});


@override $GuidedStreamCopyWith<$Res>? get stream;

}
/// @nodoc
class __$GuidedPlacementCopyWithImpl<$Res>
    implements _$GuidedPlacementCopyWith<$Res> {
  __$GuidedPlacementCopyWithImpl(this._self, this._then);

  final _GuidedPlacement _self;
  final $Res Function(_GuidedPlacement) _then;

/// Create a copy of GuidedPlacement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subject = null,Object? since = freezed,Object? stream = freezed,}) {
  return _then(_GuidedPlacement(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,stream: freezed == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as GuidedStream?,
  ));
}

/// Create a copy of GuidedPlacement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GuidedStreamCopyWith<$Res>? get stream {
    if (_self.stream == null) {
    return null;
  }

  return $GuidedStreamCopyWith<$Res>(_self.stream!, (value) {
    return _then(_self.copyWith(stream: value));
  });
}
}


/// @nodoc
mixin _$GuidedStream {

 String get name;/// `ta` (a Teacher Associate) or `peer` (a peer tutor).
 String get delivery; String? get weekday; String? get period;@JsonKey(name: 'starts_at') String? get startsAt;@JsonKey(name: 'ends_at') String? get endsAt; String? get room;@JsonKey(name: 'taken_by') String? get takenBy;
/// Create a copy of GuidedStream
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidedStreamCopyWith<GuidedStream> get copyWith => _$GuidedStreamCopyWithImpl<GuidedStream>(this as GuidedStream, _$identity);

  /// Serializes this GuidedStream to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GuidedStream;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedStream&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.delivery, _this.delivery) || other.delivery == _this.delivery)&&(identical(other.weekday, _this.weekday) || other.weekday == _this.weekday)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.takenBy, _this.takenBy) || other.takenBy == _this.takenBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GuidedStream;
  return Object.hash(runtimeType,_this.name,_this.delivery,_this.weekday,_this.period,_this.startsAt,_this.endsAt,_this.room,_this.takenBy);
}

@override
String toString() {
  final _this = this as GuidedStream;
  return 'GuidedStream(name: ${_this.name}, delivery: ${_this.delivery}, weekday: ${_this.weekday}, period: ${_this.period}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, room: ${_this.room}, takenBy: ${_this.takenBy})';
}


}

/// @nodoc
abstract mixin class $GuidedStreamCopyWith<$Res>  {
  factory $GuidedStreamCopyWith(GuidedStream value, $Res Function(GuidedStream) _then) = _$GuidedStreamCopyWithImpl;
@useResult
$Res call({
 String name, String delivery, String? weekday, String? period,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'ends_at') String? endsAt, String? room,@JsonKey(name: 'taken_by') String? takenBy
});




}
/// @nodoc
class _$GuidedStreamCopyWithImpl<$Res>
    implements $GuidedStreamCopyWith<$Res> {
  _$GuidedStreamCopyWithImpl(this._self, this._then);

  final GuidedStream _self;
  final $Res Function(GuidedStream) _then;

/// Create a copy of GuidedStream
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? delivery = null,Object? weekday = freezed,Object? period = freezed,Object? startsAt = freezed,Object? endsAt = freezed,Object? room = freezed,Object? takenBy = freezed,}) {
  return _then(GuidedStream(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,delivery: null == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as String,weekday: freezed == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as String?,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String?,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,takenBy: freezed == takenBy ? _self.takenBy : takenBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GuidedStream].
extension GuidedStreamPatterns on GuidedStream {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuidedStream value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuidedStream() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuidedStream value)  $default,){
final _that = this;
switch (_that) {
case _GuidedStream():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuidedStream value)?  $default,){
final _that = this;
switch (_that) {
case _GuidedStream() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String delivery,  String? weekday,  String? period, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String? room, @JsonKey(name: 'taken_by')  String? takenBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuidedStream() when $default != null:
return $default(_that.name,_that.delivery,_that.weekday,_that.period,_that.startsAt,_that.endsAt,_that.room,_that.takenBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String delivery,  String? weekday,  String? period, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String? room, @JsonKey(name: 'taken_by')  String? takenBy)  $default,) {final _that = this;
switch (_that) {
case _GuidedStream():
return $default(_that.name,_that.delivery,_that.weekday,_that.period,_that.startsAt,_that.endsAt,_that.room,_that.takenBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String delivery,  String? weekday,  String? period, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String? room, @JsonKey(name: 'taken_by')  String? takenBy)?  $default,) {final _that = this;
switch (_that) {
case _GuidedStream() when $default != null:
return $default(_that.name,_that.delivery,_that.weekday,_that.period,_that.startsAt,_that.endsAt,_that.room,_that.takenBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GuidedStream extends GuidedStream {
  const _GuidedStream({this.name = '', this.delivery = 'ta', this.weekday, this.period, @JsonKey(name: 'starts_at') this.startsAt, @JsonKey(name: 'ends_at') this.endsAt, this.room, @JsonKey(name: 'taken_by') this.takenBy}): super._();
  factory _GuidedStream.fromJson(Map<String, dynamic> json) => _$GuidedStreamFromJson(json);

@override@JsonKey() final  String name;
/// `ta` (a Teacher Associate) or `peer` (a peer tutor).
@override@JsonKey() final  String delivery;
@override final  String? weekday;
@override final  String? period;
@override@JsonKey(name: 'starts_at') final  String? startsAt;
@override@JsonKey(name: 'ends_at') final  String? endsAt;
@override final  String? room;
@override@JsonKey(name: 'taken_by') final  String? takenBy;

/// Create a copy of GuidedStream
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuidedStreamCopyWith<_GuidedStream> get copyWith => __$GuidedStreamCopyWithImpl<_GuidedStream>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuidedStreamToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuidedStream&&(identical(other.name, name) || other.name == name)&&(identical(other.delivery, delivery) || other.delivery == delivery)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.period, period) || other.period == period)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.room, room) || other.room == room)&&(identical(other.takenBy, takenBy) || other.takenBy == takenBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,delivery,weekday,period,startsAt,endsAt,room,takenBy);
}

@override
String toString() {
    return 'GuidedStream(name: $name, delivery: $delivery, weekday: $weekday, period: $period, startsAt: $startsAt, endsAt: $endsAt, room: $room, takenBy: $takenBy)';
}


}

/// @nodoc
abstract mixin class _$GuidedStreamCopyWith<$Res> implements $GuidedStreamCopyWith<$Res> {
  factory _$GuidedStreamCopyWith(_GuidedStream value, $Res Function(_GuidedStream) _then) = __$GuidedStreamCopyWithImpl;
@override @useResult
$Res call({
 String name, String delivery, String? weekday, String? period,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'ends_at') String? endsAt, String? room,@JsonKey(name: 'taken_by') String? takenBy
});




}
/// @nodoc
class __$GuidedStreamCopyWithImpl<$Res>
    implements _$GuidedStreamCopyWith<$Res> {
  __$GuidedStreamCopyWithImpl(this._self, this._then);

  final _GuidedStream _self;
  final $Res Function(_GuidedStream) _then;

/// Create a copy of GuidedStream
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? delivery = null,Object? weekday = freezed,Object? period = freezed,Object? startsAt = freezed,Object? endsAt = freezed,Object? room = freezed,Object? takenBy = freezed,}) {
  return _then(_GuidedStream(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,delivery: null == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as String,weekday: freezed == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as String?,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String?,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,takenBy: freezed == takenBy ? _self.takenBy : takenBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DistinctionPlacement {

 String get subject; String? get since;@JsonKey(name: 'extension_work') String get extensionWork;
/// Create a copy of DistinctionPlacement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DistinctionPlacementCopyWith<DistinctionPlacement> get copyWith => _$DistinctionPlacementCopyWithImpl<DistinctionPlacement>(this as DistinctionPlacement, _$identity);

  /// Serializes this DistinctionPlacement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DistinctionPlacement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DistinctionPlacement&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.since, _this.since) || other.since == _this.since)&&(identical(other.extensionWork, _this.extensionWork) || other.extensionWork == _this.extensionWork));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DistinctionPlacement;
  return Object.hash(runtimeType,_this.subject,_this.since,_this.extensionWork);
}

@override
String toString() {
  final _this = this as DistinctionPlacement;
  return 'DistinctionPlacement(subject: ${_this.subject}, since: ${_this.since}, extensionWork: ${_this.extensionWork})';
}


}

/// @nodoc
abstract mixin class $DistinctionPlacementCopyWith<$Res>  {
  factory $DistinctionPlacementCopyWith(DistinctionPlacement value, $Res Function(DistinctionPlacement) _then) = _$DistinctionPlacementCopyWithImpl;
@useResult
$Res call({
 String subject, String? since,@JsonKey(name: 'extension_work') String extensionWork
});




}
/// @nodoc
class _$DistinctionPlacementCopyWithImpl<$Res>
    implements $DistinctionPlacementCopyWith<$Res> {
  _$DistinctionPlacementCopyWithImpl(this._self, this._then);

  final DistinctionPlacement _self;
  final $Res Function(DistinctionPlacement) _then;

/// Create a copy of DistinctionPlacement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subject = null,Object? since = freezed,Object? extensionWork = null,}) {
  return _then(DistinctionPlacement(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,extensionWork: null == extensionWork ? _self.extensionWork : extensionWork // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DistinctionPlacement].
extension DistinctionPlacementPatterns on DistinctionPlacement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DistinctionPlacement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DistinctionPlacement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DistinctionPlacement value)  $default,){
final _that = this;
switch (_that) {
case _DistinctionPlacement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DistinctionPlacement value)?  $default,){
final _that = this;
switch (_that) {
case _DistinctionPlacement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String subject,  String? since, @JsonKey(name: 'extension_work')  String extensionWork)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DistinctionPlacement() when $default != null:
return $default(_that.subject,_that.since,_that.extensionWork);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String subject,  String? since, @JsonKey(name: 'extension_work')  String extensionWork)  $default,) {final _that = this;
switch (_that) {
case _DistinctionPlacement():
return $default(_that.subject,_that.since,_that.extensionWork);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String subject,  String? since, @JsonKey(name: 'extension_work')  String extensionWork)?  $default,) {final _that = this;
switch (_that) {
case _DistinctionPlacement() when $default != null:
return $default(_that.subject,_that.since,_that.extensionWork);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DistinctionPlacement implements DistinctionPlacement {
  const _DistinctionPlacement({this.subject = '', this.since, @JsonKey(name: 'extension_work') this.extensionWork = ''});
  factory _DistinctionPlacement.fromJson(Map<String, dynamic> json) => _$DistinctionPlacementFromJson(json);

@override@JsonKey() final  String subject;
@override final  String? since;
@override@JsonKey(name: 'extension_work') final  String extensionWork;

/// Create a copy of DistinctionPlacement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DistinctionPlacementCopyWith<_DistinctionPlacement> get copyWith => __$DistinctionPlacementCopyWithImpl<_DistinctionPlacement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DistinctionPlacementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DistinctionPlacement&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.since, since) || other.since == since)&&(identical(other.extensionWork, extensionWork) || other.extensionWork == extensionWork));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subject,since,extensionWork);
}

@override
String toString() {
    return 'DistinctionPlacement(subject: $subject, since: $since, extensionWork: $extensionWork)';
}


}

/// @nodoc
abstract mixin class _$DistinctionPlacementCopyWith<$Res> implements $DistinctionPlacementCopyWith<$Res> {
  factory _$DistinctionPlacementCopyWith(_DistinctionPlacement value, $Res Function(_DistinctionPlacement) _then) = __$DistinctionPlacementCopyWithImpl;
@override @useResult
$Res call({
 String subject, String? since,@JsonKey(name: 'extension_work') String extensionWork
});




}
/// @nodoc
class __$DistinctionPlacementCopyWithImpl<$Res>
    implements _$DistinctionPlacementCopyWith<$Res> {
  __$DistinctionPlacementCopyWithImpl(this._self, this._then);

  final _DistinctionPlacement _self;
  final $Res Function(_DistinctionPlacement) _then;

/// Create a copy of DistinctionPlacement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subject = null,Object? since = freezed,Object? extensionWork = null,}) {
  return _then(_DistinctionPlacement(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,extensionWork: null == extensionWork ? _self.extensionWork : extensionWork // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
