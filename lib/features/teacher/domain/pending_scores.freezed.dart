// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_scores.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PendingScore {

 int get student; String get state; double? get marks;
/// Create a copy of PendingScore
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingScoreCopyWith<PendingScore> get copyWith => _$PendingScoreCopyWithImpl<PendingScore>(this as PendingScore, _$identity);

  /// Serializes this PendingScore to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingScore;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingScore&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.marks, _this.marks) || other.marks == _this.marks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingScore;
  return Object.hash(runtimeType,_this.student,_this.state,_this.marks);
}

@override
String toString() {
  final _this = this as PendingScore;
  return 'PendingScore(student: ${_this.student}, state: ${_this.state}, marks: ${_this.marks})';
}


}

/// @nodoc
abstract mixin class $PendingScoreCopyWith<$Res>  {
  factory $PendingScoreCopyWith(PendingScore value, $Res Function(PendingScore) _then) = _$PendingScoreCopyWithImpl;
@useResult
$Res call({
 int student, String state, double? marks
});




}
/// @nodoc
class _$PendingScoreCopyWithImpl<$Res>
    implements $PendingScoreCopyWith<$Res> {
  _$PendingScoreCopyWithImpl(this._self, this._then);

  final PendingScore _self;
  final $Res Function(PendingScore) _then;

/// Create a copy of PendingScore
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? state = null,Object? marks = freezed,}) {
  return _then(PendingScore(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,marks: freezed == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingScore].
extension PendingScorePatterns on PendingScore {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingScore value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingScore() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingScore value)  $default,){
final _that = this;
switch (_that) {
case _PendingScore():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingScore value)?  $default,){
final _that = this;
switch (_that) {
case _PendingScore() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int student,  String state,  double? marks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingScore() when $default != null:
return $default(_that.student,_that.state,_that.marks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int student,  String state,  double? marks)  $default,) {final _that = this;
switch (_that) {
case _PendingScore():
return $default(_that.student,_that.state,_that.marks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int student,  String state,  double? marks)?  $default,) {final _that = this;
switch (_that) {
case _PendingScore() when $default != null:
return $default(_that.student,_that.state,_that.marks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingScore implements PendingScore {
  const _PendingScore({required this.student, required this.state, this.marks});
  factory _PendingScore.fromJson(Map<String, dynamic> json) => _$PendingScoreFromJson(json);

@override final  int student;
@override final  String state;
@override final  double? marks;

/// Create a copy of PendingScore
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingScoreCopyWith<_PendingScore> get copyWith => __$PendingScoreCopyWithImpl<_PendingScore>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingScoreToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingScore&&(identical(other.student, student) || other.student == student)&&(identical(other.state, state) || other.state == state)&&(identical(other.marks, marks) || other.marks == marks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,state,marks);
}

@override
String toString() {
    return 'PendingScore(student: $student, state: $state, marks: $marks)';
}


}

/// @nodoc
abstract mixin class _$PendingScoreCopyWith<$Res> implements $PendingScoreCopyWith<$Res> {
  factory _$PendingScoreCopyWith(_PendingScore value, $Res Function(_PendingScore) _then) = __$PendingScoreCopyWithImpl;
@override @useResult
$Res call({
 int student, String state, double? marks
});




}
/// @nodoc
class __$PendingScoreCopyWithImpl<$Res>
    implements _$PendingScoreCopyWith<$Res> {
  __$PendingScoreCopyWithImpl(this._self, this._then);

  final _PendingScore _self;
  final $Res Function(_PendingScore) _then;

/// Create a copy of PendingScore
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? state = null,Object? marks = freezed,}) {
  return _then(_PendingScore(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,marks: freezed == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$PendingScores {

 int get assessment;/// The sitting's title, for Today and the sign-out warning.
 String get label; List<PendingScore> get rows;@JsonKey(name: 'queued_at') String? get queuedAt;/// The server's reason when the shell's sync was refused; it waits for
/// the sitting to open again.
 String? get refused;
/// Create a copy of PendingScores
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingScoresCopyWith<PendingScores> get copyWith => _$PendingScoresCopyWithImpl<PendingScores>(this as PendingScores, _$identity);

  /// Serializes this PendingScores to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingScores;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingScores&&(identical(other.assessment, _this.assessment) || other.assessment == _this.assessment)&&(identical(other.label, _this.label) || other.label == _this.label)&&const DeepCollectionEquality().equals(other.rows, _this.rows)&&(identical(other.queuedAt, _this.queuedAt) || other.queuedAt == _this.queuedAt)&&(identical(other.refused, _this.refused) || other.refused == _this.refused));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingScores;
  return Object.hash(runtimeType,_this.assessment,_this.label,const DeepCollectionEquality().hash(_this.rows),_this.queuedAt,_this.refused);
}

@override
String toString() {
  final _this = this as PendingScores;
  return 'PendingScores(assessment: ${_this.assessment}, label: ${_this.label}, rows: ${_this.rows}, queuedAt: ${_this.queuedAt}, refused: ${_this.refused})';
}


}

/// @nodoc
abstract mixin class $PendingScoresCopyWith<$Res>  {
  factory $PendingScoresCopyWith(PendingScores value, $Res Function(PendingScores) _then) = _$PendingScoresCopyWithImpl;
@useResult
$Res call({
 int assessment, String label, List<PendingScore> rows,@JsonKey(name: 'queued_at') String? queuedAt, String? refused
});




}
/// @nodoc
class _$PendingScoresCopyWithImpl<$Res>
    implements $PendingScoresCopyWith<$Res> {
  _$PendingScoresCopyWithImpl(this._self, this._then);

  final PendingScores _self;
  final $Res Function(PendingScores) _then;

/// Create a copy of PendingScores
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? assessment = null,Object? label = null,Object? rows = null,Object? queuedAt = freezed,Object? refused = freezed,}) {
  return _then(PendingScores(
assessment: null == assessment ? _self.assessment : assessment // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<PendingScore>,queuedAt: freezed == queuedAt ? _self.queuedAt : queuedAt // ignore: cast_nullable_to_non_nullable
as String?,refused: freezed == refused ? _self.refused : refused // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingScores].
extension PendingScoresPatterns on PendingScores {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingScores value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingScores() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingScores value)  $default,){
final _that = this;
switch (_that) {
case _PendingScores():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingScores value)?  $default,){
final _that = this;
switch (_that) {
case _PendingScores() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int assessment,  String label,  List<PendingScore> rows, @JsonKey(name: 'queued_at')  String? queuedAt,  String? refused)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingScores() when $default != null:
return $default(_that.assessment,_that.label,_that.rows,_that.queuedAt,_that.refused);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int assessment,  String label,  List<PendingScore> rows, @JsonKey(name: 'queued_at')  String? queuedAt,  String? refused)  $default,) {final _that = this;
switch (_that) {
case _PendingScores():
return $default(_that.assessment,_that.label,_that.rows,_that.queuedAt,_that.refused);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int assessment,  String label,  List<PendingScore> rows, @JsonKey(name: 'queued_at')  String? queuedAt,  String? refused)?  $default,) {final _that = this;
switch (_that) {
case _PendingScores() when $default != null:
return $default(_that.assessment,_that.label,_that.rows,_that.queuedAt,_that.refused);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingScores extends PendingScores {
  const _PendingScores({required this.assessment, this.label = '',  List<PendingScore> rows = const <PendingScore>[], @JsonKey(name: 'queued_at') this.queuedAt, this.refused}): _rows = rows,super._();
  factory _PendingScores.fromJson(Map<String, dynamic> json) => _$PendingScoresFromJson(json);

@override final  int assessment;
/// The sitting's title, for Today and the sign-out warning.
@override@JsonKey() final  String label;
 final  List<PendingScore> _rows;
@override@JsonKey() List<PendingScore> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

@override@JsonKey(name: 'queued_at') final  String? queuedAt;
/// The server's reason when the shell's sync was refused; it waits for
/// the sitting to open again.
@override final  String? refused;

/// Create a copy of PendingScores
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingScoresCopyWith<_PendingScores> get copyWith => __$PendingScoresCopyWithImpl<_PendingScores>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingScoresToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingScores&&(identical(other.assessment, assessment) || other.assessment == assessment)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.rows, _rows)&&(identical(other.queuedAt, queuedAt) || other.queuedAt == queuedAt)&&(identical(other.refused, refused) || other.refused == refused));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,assessment,label,const DeepCollectionEquality().hash(_rows),queuedAt,refused);
}

@override
String toString() {
    return 'PendingScores(assessment: $assessment, label: $label, rows: $rows, queuedAt: $queuedAt, refused: $refused)';
}


}

/// @nodoc
abstract mixin class _$PendingScoresCopyWith<$Res> implements $PendingScoresCopyWith<$Res> {
  factory _$PendingScoresCopyWith(_PendingScores value, $Res Function(_PendingScores) _then) = __$PendingScoresCopyWithImpl;
@override @useResult
$Res call({
 int assessment, String label, List<PendingScore> rows,@JsonKey(name: 'queued_at') String? queuedAt, String? refused
});




}
/// @nodoc
class __$PendingScoresCopyWithImpl<$Res>
    implements _$PendingScoresCopyWith<$Res> {
  __$PendingScoresCopyWithImpl(this._self, this._then);

  final _PendingScores _self;
  final $Res Function(_PendingScores) _then;

/// Create a copy of PendingScores
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assessment = null,Object? label = null,Object? rows = null,Object? queuedAt = freezed,Object? refused = freezed,}) {
  return _then(_PendingScores(
assessment: null == assessment ? _self.assessment : assessment // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<PendingScore>,queuedAt: freezed == queuedAt ? _self.queuedAt : queuedAt // ignore: cast_nullable_to_non_nullable
as String?,refused: freezed == refused ? _self.refused : refused // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
