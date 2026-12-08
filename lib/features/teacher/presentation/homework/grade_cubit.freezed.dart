// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grade_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GradeState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GradeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GradeState()';
}


}

/// @nodoc
class $GradeStateCopyWith<$Res>  {
$GradeStateCopyWith(GradeState _, $Res Function(GradeState) __);
}


/// Adds pattern-matching-related methods to [GradeState].
extension GradeStatePatterns on GradeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GradeIdle value)?  idle,TResult Function( GradeSaving value)?  saving,TResult Function( GradeFailed value)?  failed,TResult Function( GradeDone value)?  done,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GradeIdle() when idle != null:
return idle(_that);case GradeSaving() when saving != null:
return saving(_that);case GradeFailed() when failed != null:
return failed(_that);case GradeDone() when done != null:
return done(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GradeIdle value)  idle,required TResult Function( GradeSaving value)  saving,required TResult Function( GradeFailed value)  failed,required TResult Function( GradeDone value)  done,}){
final _that = this;
switch (_that) {
case GradeIdle():
return idle(_that);case GradeSaving():
return saving(_that);case GradeFailed():
return failed(_that);case GradeDone():
return done(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GradeIdle value)?  idle,TResult? Function( GradeSaving value)?  saving,TResult? Function( GradeFailed value)?  failed,TResult? Function( GradeDone value)?  done,}){
final _that = this;
switch (_that) {
case GradeIdle() when idle != null:
return idle(_that);case GradeSaving() when saving != null:
return saving(_that);case GradeFailed() when failed != null:
return failed(_that);case GradeDone() when done != null:
return done(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  saving,TResult Function( Failure failure)?  failed,TResult Function( GradeResult result)?  done,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GradeIdle() when idle != null:
return idle();case GradeSaving() when saving != null:
return saving();case GradeFailed() when failed != null:
return failed(_that.failure);case GradeDone() when done != null:
return done(_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  saving,required TResult Function( Failure failure)  failed,required TResult Function( GradeResult result)  done,}) {final _that = this;
switch (_that) {
case GradeIdle():
return idle();case GradeSaving():
return saving();case GradeFailed():
return failed(_that.failure);case GradeDone():
return done(_that.result);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  saving,TResult? Function( Failure failure)?  failed,TResult? Function( GradeResult result)?  done,}) {final _that = this;
switch (_that) {
case GradeIdle() when idle != null:
return idle();case GradeSaving() when saving != null:
return saving();case GradeFailed() when failed != null:
return failed(_that.failure);case GradeDone() when done != null:
return done(_that.result);case _:
  return null;

}
}

}

/// @nodoc


class GradeIdle implements GradeState {
  const GradeIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GradeIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GradeState.idle()';
}


}




/// @nodoc


class GradeSaving implements GradeState {
  const GradeSaving();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GradeSaving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GradeState.saving()';
}


}




/// @nodoc


class GradeFailed implements GradeState {
  const GradeFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of GradeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GradeFailedCopyWith<GradeFailed> get copyWith => _$GradeFailedCopyWithImpl<GradeFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GradeFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'GradeState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $GradeFailedCopyWith<$Res> implements $GradeStateCopyWith<$Res> {
  factory $GradeFailedCopyWith(GradeFailed value, $Res Function(GradeFailed) _then) = _$GradeFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$GradeFailedCopyWithImpl<$Res>
    implements $GradeFailedCopyWith<$Res> {
  _$GradeFailedCopyWithImpl(this._self, this._then);

  final GradeFailed _self;
  final $Res Function(GradeFailed) _then;

/// Create a copy of GradeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(GradeFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of GradeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class GradeDone implements GradeState {
  const GradeDone(this.result);
  

 final  GradeResult result;

/// Create a copy of GradeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GradeDoneCopyWith<GradeDone> get copyWith => _$GradeDoneCopyWithImpl<GradeDone>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GradeDone&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode {
    return Object.hash(runtimeType,result);
}

@override
String toString() {
    return 'GradeState.done(result: $result)';
}


}

/// @nodoc
abstract mixin class $GradeDoneCopyWith<$Res> implements $GradeStateCopyWith<$Res> {
  factory $GradeDoneCopyWith(GradeDone value, $Res Function(GradeDone) _then) = _$GradeDoneCopyWithImpl;
@useResult
$Res call({
 GradeResult result
});


$GradeResultCopyWith<$Res> get result;

}
/// @nodoc
class _$GradeDoneCopyWithImpl<$Res>
    implements $GradeDoneCopyWith<$Res> {
  _$GradeDoneCopyWithImpl(this._self, this._then);

  final GradeDone _self;
  final $Res Function(GradeDone) _then;

/// Create a copy of GradeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(GradeDone(
null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as GradeResult,
  ));
}

/// Create a copy of GradeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GradeResultCopyWith<$Res> get result {
  
  return $GradeResultCopyWith<$Res>(_self.result, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
