// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outbox_sync_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Unsent {

 List<PendingMarks> get registers; List<PendingScores> get marks; bool get syncing;
/// Create a copy of Unsent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnsentCopyWith<Unsent> get copyWith => _$UnsentCopyWithImpl<Unsent>(this as Unsent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Unsent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Unsent&&const DeepCollectionEquality().equals(other.registers, _this.registers)&&const DeepCollectionEquality().equals(other.marks, _this.marks)&&(identical(other.syncing, _this.syncing) || other.syncing == _this.syncing));
}


@override
int get hashCode {
  final _this = this as Unsent;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.registers),const DeepCollectionEquality().hash(_this.marks),_this.syncing);
}

@override
String toString() {
  final _this = this as Unsent;
  return 'Unsent(registers: ${_this.registers}, marks: ${_this.marks}, syncing: ${_this.syncing})';
}


}

/// @nodoc
abstract mixin class $UnsentCopyWith<$Res>  {
  factory $UnsentCopyWith(Unsent value, $Res Function(Unsent) _then) = _$UnsentCopyWithImpl;
@useResult
$Res call({
 List<PendingMarks> registers, List<PendingScores> marks, bool syncing
});




}
/// @nodoc
class _$UnsentCopyWithImpl<$Res>
    implements $UnsentCopyWith<$Res> {
  _$UnsentCopyWithImpl(this._self, this._then);

  final Unsent _self;
  final $Res Function(Unsent) _then;

/// Create a copy of Unsent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? registers = null,Object? marks = null,Object? syncing = null,}) {
  return _then(Unsent(
registers: null == registers ? _self.registers : registers // ignore: cast_nullable_to_non_nullable
as List<PendingMarks>,marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as List<PendingScores>,syncing: null == syncing ? _self.syncing : syncing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Unsent].
extension UnsentPatterns on Unsent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Unsent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Unsent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Unsent value)  $default,){
final _that = this;
switch (_that) {
case _Unsent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Unsent value)?  $default,){
final _that = this;
switch (_that) {
case _Unsent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PendingMarks> registers,  List<PendingScores> marks,  bool syncing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Unsent() when $default != null:
return $default(_that.registers,_that.marks,_that.syncing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PendingMarks> registers,  List<PendingScores> marks,  bool syncing)  $default,) {final _that = this;
switch (_that) {
case _Unsent():
return $default(_that.registers,_that.marks,_that.syncing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PendingMarks> registers,  List<PendingScores> marks,  bool syncing)?  $default,) {final _that = this;
switch (_that) {
case _Unsent() when $default != null:
return $default(_that.registers,_that.marks,_that.syncing);case _:
  return null;

}
}

}

/// @nodoc


class _Unsent extends Unsent {
  const _Unsent({ List<PendingMarks> registers = const <PendingMarks>[],  List<PendingScores> marks = const <PendingScores>[], this.syncing = false}): _registers = registers,_marks = marks,super._();
  

 final  List<PendingMarks> _registers;
@override@JsonKey() List<PendingMarks> get registers {
  if (_registers is EqualUnmodifiableListView) return _registers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_registers);
}

 final  List<PendingScores> _marks;
@override@JsonKey() List<PendingScores> get marks {
  if (_marks is EqualUnmodifiableListView) return _marks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_marks);
}

@override@JsonKey() final  bool syncing;

/// Create a copy of Unsent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnsentCopyWith<_Unsent> get copyWith => __$UnsentCopyWithImpl<_Unsent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unsent&&const DeepCollectionEquality().equals(other.registers, _registers)&&const DeepCollectionEquality().equals(other.marks, _marks)&&(identical(other.syncing, syncing) || other.syncing == syncing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_registers),const DeepCollectionEquality().hash(_marks),syncing);
}

@override
String toString() {
    return 'Unsent(registers: $registers, marks: $marks, syncing: $syncing)';
}


}

/// @nodoc
abstract mixin class _$UnsentCopyWith<$Res> implements $UnsentCopyWith<$Res> {
  factory _$UnsentCopyWith(_Unsent value, $Res Function(_Unsent) _then) = __$UnsentCopyWithImpl;
@override @useResult
$Res call({
 List<PendingMarks> registers, List<PendingScores> marks, bool syncing
});




}
/// @nodoc
class __$UnsentCopyWithImpl<$Res>
    implements _$UnsentCopyWith<$Res> {
  __$UnsentCopyWithImpl(this._self, this._then);

  final _Unsent _self;
  final $Res Function(_Unsent) _then;

/// Create a copy of Unsent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? registers = null,Object? marks = null,Object? syncing = null,}) {
  return _then(_Unsent(
registers: null == registers ? _self._registers : registers // ignore: cast_nullable_to_non_nullable
as List<PendingMarks>,marks: null == marks ? _self._marks : marks // ignore: cast_nullable_to_non_nullable
as List<PendingScores>,syncing: null == syncing ? _self.syncing : syncing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
