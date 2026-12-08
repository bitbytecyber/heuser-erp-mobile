// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_results.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentResults {

 List<MarkRow> get marks; List<UpcomingAssessment> get upcoming;/// The AS result once issued; not shown yet.
 Map<String, dynamic>? get promotion;
/// Create a copy of StudentResults
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentResultsCopyWith<StudentResults> get copyWith => _$StudentResultsCopyWithImpl<StudentResults>(this as StudentResults, _$identity);

  /// Serializes this StudentResults to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentResults;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentResults&&const DeepCollectionEquality().equals(other.marks, _this.marks)&&const DeepCollectionEquality().equals(other.upcoming, _this.upcoming)&&const DeepCollectionEquality().equals(other.promotion, _this.promotion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentResults;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.marks),const DeepCollectionEquality().hash(_this.upcoming),const DeepCollectionEquality().hash(_this.promotion));
}

@override
String toString() {
  final _this = this as StudentResults;
  return 'StudentResults(marks: ${_this.marks}, upcoming: ${_this.upcoming}, promotion: ${_this.promotion})';
}


}

/// @nodoc
abstract mixin class $StudentResultsCopyWith<$Res>  {
  factory $StudentResultsCopyWith(StudentResults value, $Res Function(StudentResults) _then) = _$StudentResultsCopyWithImpl;
@useResult
$Res call({
 List<MarkRow> marks, List<UpcomingAssessment> upcoming, Map<String, dynamic>? promotion
});




}
/// @nodoc
class _$StudentResultsCopyWithImpl<$Res>
    implements $StudentResultsCopyWith<$Res> {
  _$StudentResultsCopyWithImpl(this._self, this._then);

  final StudentResults _self;
  final $Res Function(StudentResults) _then;

/// Create a copy of StudentResults
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? marks = null,Object? upcoming = null,Object? promotion = freezed,}) {
  return _then(StudentResults(
marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as List<MarkRow>,upcoming: null == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<UpcomingAssessment>,promotion: freezed == promotion ? _self.promotion : promotion // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentResults].
extension StudentResultsPatterns on StudentResults {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentResults value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentResults() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentResults value)  $default,){
final _that = this;
switch (_that) {
case _StudentResults():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentResults value)?  $default,){
final _that = this;
switch (_that) {
case _StudentResults() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MarkRow> marks,  List<UpcomingAssessment> upcoming,  Map<String, dynamic>? promotion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentResults() when $default != null:
return $default(_that.marks,_that.upcoming,_that.promotion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MarkRow> marks,  List<UpcomingAssessment> upcoming,  Map<String, dynamic>? promotion)  $default,) {final _that = this;
switch (_that) {
case _StudentResults():
return $default(_that.marks,_that.upcoming,_that.promotion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MarkRow> marks,  List<UpcomingAssessment> upcoming,  Map<String, dynamic>? promotion)?  $default,) {final _that = this;
switch (_that) {
case _StudentResults() when $default != null:
return $default(_that.marks,_that.upcoming,_that.promotion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentResults implements StudentResults {
  const _StudentResults({ List<MarkRow> marks = const <MarkRow>[],  List<UpcomingAssessment> upcoming = const <UpcomingAssessment>[],  Map<String, dynamic>? promotion}): _marks = marks,_upcoming = upcoming,_promotion = promotion;
  factory _StudentResults.fromJson(Map<String, dynamic> json) => _$StudentResultsFromJson(json);

 final  List<MarkRow> _marks;
@override@JsonKey() List<MarkRow> get marks {
  if (_marks is EqualUnmodifiableListView) return _marks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_marks);
}

 final  List<UpcomingAssessment> _upcoming;
@override@JsonKey() List<UpcomingAssessment> get upcoming {
  if (_upcoming is EqualUnmodifiableListView) return _upcoming;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upcoming);
}

/// The AS result once issued; not shown yet.
 final  Map<String, dynamic>? _promotion;
/// The AS result once issued; not shown yet.
@override Map<String, dynamic>? get promotion {
  final value = _promotion;
  if (value == null) return null;
  if (_promotion is EqualUnmodifiableMapView) return _promotion;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of StudentResults
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentResultsCopyWith<_StudentResults> get copyWith => __$StudentResultsCopyWithImpl<_StudentResults>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentResultsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentResults&&const DeepCollectionEquality().equals(other.marks, _marks)&&const DeepCollectionEquality().equals(other.upcoming, _upcoming)&&const DeepCollectionEquality().equals(other.promotion, _promotion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_marks),const DeepCollectionEquality().hash(_upcoming),const DeepCollectionEquality().hash(_promotion));
}

@override
String toString() {
    return 'StudentResults(marks: $marks, upcoming: $upcoming, promotion: $promotion)';
}


}

/// @nodoc
abstract mixin class _$StudentResultsCopyWith<$Res> implements $StudentResultsCopyWith<$Res> {
  factory _$StudentResultsCopyWith(_StudentResults value, $Res Function(_StudentResults) _then) = __$StudentResultsCopyWithImpl;
@override @useResult
$Res call({
 List<MarkRow> marks, List<UpcomingAssessment> upcoming, Map<String, dynamic>? promotion
});




}
/// @nodoc
class __$StudentResultsCopyWithImpl<$Res>
    implements _$StudentResultsCopyWith<$Res> {
  __$StudentResultsCopyWithImpl(this._self, this._then);

  final _StudentResults _self;
  final $Res Function(_StudentResults) _then;

/// Create a copy of StudentResults
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? marks = null,Object? upcoming = null,Object? promotion = freezed,}) {
  return _then(_StudentResults(
marks: null == marks ? _self._marks : marks // ignore: cast_nullable_to_non_nullable
as List<MarkRow>,upcoming: null == upcoming ? _self._upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<UpcomingAssessment>,promotion: freezed == promotion ? _self._promotion : promotion // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$MarkRow {

 String get title; String get subject; String get date; String get kind; String? get cycle;@JsonKey(unknownEnumValue: MarkState.unknown) MarkState get state; double? get marks;@JsonKey(name: 'max_marks') double? get maxMarks; double? get percent;/// Raised after a mark query (a re-mark, signed by the teacher).
 bool get raised;
/// Create a copy of MarkRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkRowCopyWith<MarkRow> get copyWith => _$MarkRowCopyWithImpl<MarkRow>(this as MarkRow, _$identity);

  /// Serializes this MarkRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkRow&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.marks, _this.marks) || other.marks == _this.marks)&&(identical(other.maxMarks, _this.maxMarks) || other.maxMarks == _this.maxMarks)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.raised, _this.raised) || other.raised == _this.raised));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkRow;
  return Object.hash(runtimeType,_this.title,_this.subject,_this.date,_this.kind,_this.cycle,_this.state,_this.marks,_this.maxMarks,_this.percent,_this.raised);
}

@override
String toString() {
  final _this = this as MarkRow;
  return 'MarkRow(title: ${_this.title}, subject: ${_this.subject}, date: ${_this.date}, kind: ${_this.kind}, cycle: ${_this.cycle}, state: ${_this.state}, marks: ${_this.marks}, maxMarks: ${_this.maxMarks}, percent: ${_this.percent}, raised: ${_this.raised})';
}


}

/// @nodoc
abstract mixin class $MarkRowCopyWith<$Res>  {
  factory $MarkRowCopyWith(MarkRow value, $Res Function(MarkRow) _then) = _$MarkRowCopyWithImpl;
@useResult
$Res call({
 String title, String subject, String date, String kind, String? cycle,@JsonKey(unknownEnumValue: MarkState.unknown) MarkState state, double? marks,@JsonKey(name: 'max_marks') double? maxMarks, double? percent, bool raised
});




}
/// @nodoc
class _$MarkRowCopyWithImpl<$Res>
    implements $MarkRowCopyWith<$Res> {
  _$MarkRowCopyWithImpl(this._self, this._then);

  final MarkRow _self;
  final $Res Function(MarkRow) _then;

/// Create a copy of MarkRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? subject = null,Object? date = null,Object? kind = null,Object? cycle = freezed,Object? state = null,Object? marks = freezed,Object? maxMarks = freezed,Object? percent = freezed,Object? raised = null,}) {
  return _then(MarkRow(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MarkState,marks: freezed == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as double?,maxMarks: freezed == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as double?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,raised: null == raised ? _self.raised : raised // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkRow].
extension MarkRowPatterns on MarkRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkRow value)  $default,){
final _that = this;
switch (_that) {
case _MarkRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkRow value)?  $default,){
final _that = this;
switch (_that) {
case _MarkRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String subject,  String date,  String kind,  String? cycle, @JsonKey(unknownEnumValue: MarkState.unknown)  MarkState state,  double? marks, @JsonKey(name: 'max_marks')  double? maxMarks,  double? percent,  bool raised)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkRow() when $default != null:
return $default(_that.title,_that.subject,_that.date,_that.kind,_that.cycle,_that.state,_that.marks,_that.maxMarks,_that.percent,_that.raised);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String subject,  String date,  String kind,  String? cycle, @JsonKey(unknownEnumValue: MarkState.unknown)  MarkState state,  double? marks, @JsonKey(name: 'max_marks')  double? maxMarks,  double? percent,  bool raised)  $default,) {final _that = this;
switch (_that) {
case _MarkRow():
return $default(_that.title,_that.subject,_that.date,_that.kind,_that.cycle,_that.state,_that.marks,_that.maxMarks,_that.percent,_that.raised);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String subject,  String date,  String kind,  String? cycle, @JsonKey(unknownEnumValue: MarkState.unknown)  MarkState state,  double? marks, @JsonKey(name: 'max_marks')  double? maxMarks,  double? percent,  bool raised)?  $default,) {final _that = this;
switch (_that) {
case _MarkRow() when $default != null:
return $default(_that.title,_that.subject,_that.date,_that.kind,_that.cycle,_that.state,_that.marks,_that.maxMarks,_that.percent,_that.raised);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkRow implements MarkRow {
  const _MarkRow({this.title = '', this.subject = '', this.date = '', this.kind = '', this.cycle, @JsonKey(unknownEnumValue: MarkState.unknown) this.state = MarkState.sat, this.marks, @JsonKey(name: 'max_marks') this.maxMarks, this.percent, this.raised = false});
  factory _MarkRow.fromJson(Map<String, dynamic> json) => _$MarkRowFromJson(json);

@override@JsonKey() final  String title;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String date;
@override@JsonKey() final  String kind;
@override final  String? cycle;
@override@JsonKey(unknownEnumValue: MarkState.unknown) final  MarkState state;
@override final  double? marks;
@override@JsonKey(name: 'max_marks') final  double? maxMarks;
@override final  double? percent;
/// Raised after a mark query (a re-mark, signed by the teacher).
@override@JsonKey() final  bool raised;

/// Create a copy of MarkRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkRowCopyWith<_MarkRow> get copyWith => __$MarkRowCopyWithImpl<_MarkRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkRow&&(identical(other.title, title) || other.title == title)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.date, date) || other.date == date)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.state, state) || other.state == state)&&(identical(other.marks, marks) || other.marks == marks)&&(identical(other.maxMarks, maxMarks) || other.maxMarks == maxMarks)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.raised, raised) || other.raised == raised));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,subject,date,kind,cycle,state,marks,maxMarks,percent,raised);
}

@override
String toString() {
    return 'MarkRow(title: $title, subject: $subject, date: $date, kind: $kind, cycle: $cycle, state: $state, marks: $marks, maxMarks: $maxMarks, percent: $percent, raised: $raised)';
}


}

/// @nodoc
abstract mixin class _$MarkRowCopyWith<$Res> implements $MarkRowCopyWith<$Res> {
  factory _$MarkRowCopyWith(_MarkRow value, $Res Function(_MarkRow) _then) = __$MarkRowCopyWithImpl;
@override @useResult
$Res call({
 String title, String subject, String date, String kind, String? cycle,@JsonKey(unknownEnumValue: MarkState.unknown) MarkState state, double? marks,@JsonKey(name: 'max_marks') double? maxMarks, double? percent, bool raised
});




}
/// @nodoc
class __$MarkRowCopyWithImpl<$Res>
    implements _$MarkRowCopyWith<$Res> {
  __$MarkRowCopyWithImpl(this._self, this._then);

  final _MarkRow _self;
  final $Res Function(_MarkRow) _then;

/// Create a copy of MarkRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? subject = null,Object? date = null,Object? kind = null,Object? cycle = freezed,Object? state = null,Object? marks = freezed,Object? maxMarks = freezed,Object? percent = freezed,Object? raised = null,}) {
  return _then(_MarkRow(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MarkState,marks: freezed == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as double?,maxMarks: freezed == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as double?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double?,raised: null == raised ? _self.raised : raised // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$UpcomingAssessment {

 String get title; String get subject; String get date;@JsonKey(name: 'starts_at') String? get startsAt;@JsonKey(name: 'ends_at') String? get endsAt; String get kind;/// `{room, seat}` once the seating plan is fixed.
 Map<String, dynamic>? get seat;
/// Create a copy of UpcomingAssessment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpcomingAssessmentCopyWith<UpcomingAssessment> get copyWith => _$UpcomingAssessmentCopyWithImpl<UpcomingAssessment>(this as UpcomingAssessment, _$identity);

  /// Serializes this UpcomingAssessment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpcomingAssessment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpcomingAssessment&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.seat, _this.seat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpcomingAssessment;
  return Object.hash(runtimeType,_this.title,_this.subject,_this.date,_this.startsAt,_this.endsAt,_this.kind,const DeepCollectionEquality().hash(_this.seat));
}

@override
String toString() {
  final _this = this as UpcomingAssessment;
  return 'UpcomingAssessment(title: ${_this.title}, subject: ${_this.subject}, date: ${_this.date}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, kind: ${_this.kind}, seat: ${_this.seat})';
}


}

/// @nodoc
abstract mixin class $UpcomingAssessmentCopyWith<$Res>  {
  factory $UpcomingAssessmentCopyWith(UpcomingAssessment value, $Res Function(UpcomingAssessment) _then) = _$UpcomingAssessmentCopyWithImpl;
@useResult
$Res call({
 String title, String subject, String date,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'ends_at') String? endsAt, String kind, Map<String, dynamic>? seat
});




}
/// @nodoc
class _$UpcomingAssessmentCopyWithImpl<$Res>
    implements $UpcomingAssessmentCopyWith<$Res> {
  _$UpcomingAssessmentCopyWithImpl(this._self, this._then);

  final UpcomingAssessment _self;
  final $Res Function(UpcomingAssessment) _then;

/// Create a copy of UpcomingAssessment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? subject = null,Object? date = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? kind = null,Object? seat = freezed,}) {
  return _then(UpcomingAssessment(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,seat: freezed == seat ? _self.seat : seat // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpcomingAssessment].
extension UpcomingAssessmentPatterns on UpcomingAssessment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpcomingAssessment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpcomingAssessment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpcomingAssessment value)  $default,){
final _that = this;
switch (_that) {
case _UpcomingAssessment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpcomingAssessment value)?  $default,){
final _that = this;
switch (_that) {
case _UpcomingAssessment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String subject,  String date, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String kind,  Map<String, dynamic>? seat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpcomingAssessment() when $default != null:
return $default(_that.title,_that.subject,_that.date,_that.startsAt,_that.endsAt,_that.kind,_that.seat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String subject,  String date, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String kind,  Map<String, dynamic>? seat)  $default,) {final _that = this;
switch (_that) {
case _UpcomingAssessment():
return $default(_that.title,_that.subject,_that.date,_that.startsAt,_that.endsAt,_that.kind,_that.seat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String subject,  String date, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'ends_at')  String? endsAt,  String kind,  Map<String, dynamic>? seat)?  $default,) {final _that = this;
switch (_that) {
case _UpcomingAssessment() when $default != null:
return $default(_that.title,_that.subject,_that.date,_that.startsAt,_that.endsAt,_that.kind,_that.seat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpcomingAssessment extends UpcomingAssessment {
  const _UpcomingAssessment({this.title = '', this.subject = '', this.date = '', @JsonKey(name: 'starts_at') this.startsAt, @JsonKey(name: 'ends_at') this.endsAt, this.kind = '',  Map<String, dynamic>? seat}): _seat = seat,super._();
  factory _UpcomingAssessment.fromJson(Map<String, dynamic> json) => _$UpcomingAssessmentFromJson(json);

@override@JsonKey() final  String title;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String date;
@override@JsonKey(name: 'starts_at') final  String? startsAt;
@override@JsonKey(name: 'ends_at') final  String? endsAt;
@override@JsonKey() final  String kind;
/// `{room, seat}` once the seating plan is fixed.
 final  Map<String, dynamic>? _seat;
/// `{room, seat}` once the seating plan is fixed.
@override Map<String, dynamic>? get seat {
  final value = _seat;
  if (value == null) return null;
  if (_seat is EqualUnmodifiableMapView) return _seat;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of UpcomingAssessment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpcomingAssessmentCopyWith<_UpcomingAssessment> get copyWith => __$UpcomingAssessmentCopyWithImpl<_UpcomingAssessment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpcomingAssessmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpcomingAssessment&&(identical(other.title, title) || other.title == title)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.date, date) || other.date == date)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.seat, _seat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,subject,date,startsAt,endsAt,kind,const DeepCollectionEquality().hash(_seat));
}

@override
String toString() {
    return 'UpcomingAssessment(title: $title, subject: $subject, date: $date, startsAt: $startsAt, endsAt: $endsAt, kind: $kind, seat: $seat)';
}


}

/// @nodoc
abstract mixin class _$UpcomingAssessmentCopyWith<$Res> implements $UpcomingAssessmentCopyWith<$Res> {
  factory _$UpcomingAssessmentCopyWith(_UpcomingAssessment value, $Res Function(_UpcomingAssessment) _then) = __$UpcomingAssessmentCopyWithImpl;
@override @useResult
$Res call({
 String title, String subject, String date,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'ends_at') String? endsAt, String kind, Map<String, dynamic>? seat
});




}
/// @nodoc
class __$UpcomingAssessmentCopyWithImpl<$Res>
    implements _$UpcomingAssessmentCopyWith<$Res> {
  __$UpcomingAssessmentCopyWithImpl(this._self, this._then);

  final _UpcomingAssessment _self;
  final $Res Function(_UpcomingAssessment) _then;

/// Create a copy of UpcomingAssessment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? subject = null,Object? date = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? kind = null,Object? seat = freezed,}) {
  return _then(_UpcomingAssessment(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,seat: freezed == seat ? _self._seat : seat // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
