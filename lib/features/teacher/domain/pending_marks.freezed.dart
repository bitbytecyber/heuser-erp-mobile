// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_marks.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PendingMark {

 int get student; MarkState get state;
/// Create a copy of PendingMark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingMarkCopyWith<PendingMark> get copyWith => _$PendingMarkCopyWithImpl<PendingMark>(this as PendingMark, _$identity);

  /// Serializes this PendingMark to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingMark;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingMark&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.state, _this.state) || other.state == _this.state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingMark;
  return Object.hash(runtimeType,_this.student,_this.state);
}

@override
String toString() {
  final _this = this as PendingMark;
  return 'PendingMark(student: ${_this.student}, state: ${_this.state})';
}


}

/// @nodoc
abstract mixin class $PendingMarkCopyWith<$Res>  {
  factory $PendingMarkCopyWith(PendingMark value, $Res Function(PendingMark) _then) = _$PendingMarkCopyWithImpl;
@useResult
$Res call({
 int student, MarkState state
});




}
/// @nodoc
class _$PendingMarkCopyWithImpl<$Res>
    implements $PendingMarkCopyWith<$Res> {
  _$PendingMarkCopyWithImpl(this._self, this._then);

  final PendingMark _self;
  final $Res Function(PendingMark) _then;

/// Create a copy of PendingMark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? state = null,}) {
  return _then(PendingMark(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MarkState,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingMark].
extension PendingMarkPatterns on PendingMark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingMark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingMark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingMark value)  $default,){
final _that = this;
switch (_that) {
case _PendingMark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingMark value)?  $default,){
final _that = this;
switch (_that) {
case _PendingMark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int student,  MarkState state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingMark() when $default != null:
return $default(_that.student,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int student,  MarkState state)  $default,) {final _that = this;
switch (_that) {
case _PendingMark():
return $default(_that.student,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int student,  MarkState state)?  $default,) {final _that = this;
switch (_that) {
case _PendingMark() when $default != null:
return $default(_that.student,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingMark implements PendingMark {
  const _PendingMark({required this.student, required this.state});
  factory _PendingMark.fromJson(Map<String, dynamic> json) => _$PendingMarkFromJson(json);

@override final  int student;
@override final  MarkState state;

/// Create a copy of PendingMark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingMarkCopyWith<_PendingMark> get copyWith => __$PendingMarkCopyWithImpl<_PendingMark>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingMarkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingMark&&(identical(other.student, student) || other.student == student)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,state);
}

@override
String toString() {
    return 'PendingMark(student: $student, state: $state)';
}


}

/// @nodoc
abstract mixin class _$PendingMarkCopyWith<$Res> implements $PendingMarkCopyWith<$Res> {
  factory _$PendingMarkCopyWith(_PendingMark value, $Res Function(_PendingMark) _then) = __$PendingMarkCopyWithImpl;
@override @useResult
$Res call({
 int student, MarkState state
});




}
/// @nodoc
class __$PendingMarkCopyWithImpl<$Res>
    implements _$PendingMarkCopyWith<$Res> {
  __$PendingMarkCopyWithImpl(this._self, this._then);

  final _PendingMark _self;
  final $Res Function(_PendingMark) _then;

/// Create a copy of PendingMark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? state = null,}) {
  return _then(_PendingMark(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MarkState,
  ));
}


}


/// @nodoc
mixin _$PendingMarks {

 int get session;/// The class's name and date, for Today's "not sent yet" line.
 String get label; String get date; List<PendingMark> get marks;/// `HH:MM`, or `null` to leave as is.
@JsonKey(name: 'actual_start') String? get actualStart;@JsonKey(name: 'actual_end') String? get actualEnd;@JsonKey(name: 'queued_at') String? get queuedAt;/// The server's reason when the shell's sync was refused: the
/// submission waits for the register to open (and fix it) rather than
/// being sent again in the background.
 String? get refused;
/// Create a copy of PendingMarks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingMarksCopyWith<PendingMarks> get copyWith => _$PendingMarksCopyWithImpl<PendingMarks>(this as PendingMarks, _$identity);

  /// Serializes this PendingMarks to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingMarks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingMarks&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.marks, _this.marks)&&(identical(other.actualStart, _this.actualStart) || other.actualStart == _this.actualStart)&&(identical(other.actualEnd, _this.actualEnd) || other.actualEnd == _this.actualEnd)&&(identical(other.queuedAt, _this.queuedAt) || other.queuedAt == _this.queuedAt)&&(identical(other.refused, _this.refused) || other.refused == _this.refused));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingMarks;
  return Object.hash(runtimeType,_this.session,_this.label,_this.date,const DeepCollectionEquality().hash(_this.marks),_this.actualStart,_this.actualEnd,_this.queuedAt,_this.refused);
}

@override
String toString() {
  final _this = this as PendingMarks;
  return 'PendingMarks(session: ${_this.session}, label: ${_this.label}, date: ${_this.date}, marks: ${_this.marks}, actualStart: ${_this.actualStart}, actualEnd: ${_this.actualEnd}, queuedAt: ${_this.queuedAt}, refused: ${_this.refused})';
}


}

/// @nodoc
abstract mixin class $PendingMarksCopyWith<$Res>  {
  factory $PendingMarksCopyWith(PendingMarks value, $Res Function(PendingMarks) _then) = _$PendingMarksCopyWithImpl;
@useResult
$Res call({
 int session, String label, String date, List<PendingMark> marks,@JsonKey(name: 'actual_start') String? actualStart,@JsonKey(name: 'actual_end') String? actualEnd,@JsonKey(name: 'queued_at') String? queuedAt, String? refused
});




}
/// @nodoc
class _$PendingMarksCopyWithImpl<$Res>
    implements $PendingMarksCopyWith<$Res> {
  _$PendingMarksCopyWithImpl(this._self, this._then);

  final PendingMarks _self;
  final $Res Function(PendingMarks) _then;

/// Create a copy of PendingMarks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = null,Object? label = null,Object? date = null,Object? marks = null,Object? actualStart = freezed,Object? actualEnd = freezed,Object? queuedAt = freezed,Object? refused = freezed,}) {
  return _then(PendingMarks(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as List<PendingMark>,actualStart: freezed == actualStart ? _self.actualStart : actualStart // ignore: cast_nullable_to_non_nullable
as String?,actualEnd: freezed == actualEnd ? _self.actualEnd : actualEnd // ignore: cast_nullable_to_non_nullable
as String?,queuedAt: freezed == queuedAt ? _self.queuedAt : queuedAt // ignore: cast_nullable_to_non_nullable
as String?,refused: freezed == refused ? _self.refused : refused // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingMarks].
extension PendingMarksPatterns on PendingMarks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingMarks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingMarks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingMarks value)  $default,){
final _that = this;
switch (_that) {
case _PendingMarks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingMarks value)?  $default,){
final _that = this;
switch (_that) {
case _PendingMarks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int session,  String label,  String date,  List<PendingMark> marks, @JsonKey(name: 'actual_start')  String? actualStart, @JsonKey(name: 'actual_end')  String? actualEnd, @JsonKey(name: 'queued_at')  String? queuedAt,  String? refused)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingMarks() when $default != null:
return $default(_that.session,_that.label,_that.date,_that.marks,_that.actualStart,_that.actualEnd,_that.queuedAt,_that.refused);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int session,  String label,  String date,  List<PendingMark> marks, @JsonKey(name: 'actual_start')  String? actualStart, @JsonKey(name: 'actual_end')  String? actualEnd, @JsonKey(name: 'queued_at')  String? queuedAt,  String? refused)  $default,) {final _that = this;
switch (_that) {
case _PendingMarks():
return $default(_that.session,_that.label,_that.date,_that.marks,_that.actualStart,_that.actualEnd,_that.queuedAt,_that.refused);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int session,  String label,  String date,  List<PendingMark> marks, @JsonKey(name: 'actual_start')  String? actualStart, @JsonKey(name: 'actual_end')  String? actualEnd, @JsonKey(name: 'queued_at')  String? queuedAt,  String? refused)?  $default,) {final _that = this;
switch (_that) {
case _PendingMarks() when $default != null:
return $default(_that.session,_that.label,_that.date,_that.marks,_that.actualStart,_that.actualEnd,_that.queuedAt,_that.refused);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingMarks extends PendingMarks {
  const _PendingMarks({required this.session, this.label = '', this.date = '',  List<PendingMark> marks = const <PendingMark>[], @JsonKey(name: 'actual_start') this.actualStart, @JsonKey(name: 'actual_end') this.actualEnd, @JsonKey(name: 'queued_at') this.queuedAt, this.refused}): _marks = marks,super._();
  factory _PendingMarks.fromJson(Map<String, dynamic> json) => _$PendingMarksFromJson(json);

@override final  int session;
/// The class's name and date, for Today's "not sent yet" line.
@override@JsonKey() final  String label;
@override@JsonKey() final  String date;
 final  List<PendingMark> _marks;
@override@JsonKey() List<PendingMark> get marks {
  if (_marks is EqualUnmodifiableListView) return _marks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_marks);
}

/// `HH:MM`, or `null` to leave as is.
@override@JsonKey(name: 'actual_start') final  String? actualStart;
@override@JsonKey(name: 'actual_end') final  String? actualEnd;
@override@JsonKey(name: 'queued_at') final  String? queuedAt;
/// The server's reason when the shell's sync was refused: the
/// submission waits for the register to open (and fix it) rather than
/// being sent again in the background.
@override final  String? refused;

/// Create a copy of PendingMarks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingMarksCopyWith<_PendingMarks> get copyWith => __$PendingMarksCopyWithImpl<_PendingMarks>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingMarksToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingMarks&&(identical(other.session, session) || other.session == session)&&(identical(other.label, label) || other.label == label)&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.marks, _marks)&&(identical(other.actualStart, actualStart) || other.actualStart == actualStart)&&(identical(other.actualEnd, actualEnd) || other.actualEnd == actualEnd)&&(identical(other.queuedAt, queuedAt) || other.queuedAt == queuedAt)&&(identical(other.refused, refused) || other.refused == refused));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,session,label,date,const DeepCollectionEquality().hash(_marks),actualStart,actualEnd,queuedAt,refused);
}

@override
String toString() {
    return 'PendingMarks(session: $session, label: $label, date: $date, marks: $marks, actualStart: $actualStart, actualEnd: $actualEnd, queuedAt: $queuedAt, refused: $refused)';
}


}

/// @nodoc
abstract mixin class _$PendingMarksCopyWith<$Res> implements $PendingMarksCopyWith<$Res> {
  factory _$PendingMarksCopyWith(_PendingMarks value, $Res Function(_PendingMarks) _then) = __$PendingMarksCopyWithImpl;
@override @useResult
$Res call({
 int session, String label, String date, List<PendingMark> marks,@JsonKey(name: 'actual_start') String? actualStart,@JsonKey(name: 'actual_end') String? actualEnd,@JsonKey(name: 'queued_at') String? queuedAt, String? refused
});




}
/// @nodoc
class __$PendingMarksCopyWithImpl<$Res>
    implements _$PendingMarksCopyWith<$Res> {
  __$PendingMarksCopyWithImpl(this._self, this._then);

  final _PendingMarks _self;
  final $Res Function(_PendingMarks) _then;

/// Create a copy of PendingMarks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? session = null,Object? label = null,Object? date = null,Object? marks = null,Object? actualStart = freezed,Object? actualEnd = freezed,Object? queuedAt = freezed,Object? refused = freezed,}) {
  return _then(_PendingMarks(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,marks: null == marks ? _self._marks : marks // ignore: cast_nullable_to_non_nullable
as List<PendingMark>,actualStart: freezed == actualStart ? _self.actualStart : actualStart // ignore: cast_nullable_to_non_nullable
as String?,actualEnd: freezed == actualEnd ? _self.actualEnd : actualEnd // ignore: cast_nullable_to_non_nullable
as String?,queuedAt: freezed == queuedAt ? _self.queuedAt : queuedAt // ignore: cast_nullable_to_non_nullable
as String?,refused: freezed == refused ? _self.refused : refused // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
