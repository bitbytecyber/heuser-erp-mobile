// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ward_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WardState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WardState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WardState()';
}


}

/// @nodoc
class $WardStateCopyWith<$Res>  {
$WardStateCopyWith(WardState _, $Res Function(WardState) __);
}


/// Adds pattern-matching-related methods to [WardState].
extension WardStatePatterns on WardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WardLoading value)?  loading,TResult Function( WardReady value)?  ready,TResult Function( WardNone value)?  none,TResult Function( WardFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WardLoading() when loading != null:
return loading(_that);case WardReady() when ready != null:
return ready(_that);case WardNone() when none != null:
return none(_that);case WardFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WardLoading value)  loading,required TResult Function( WardReady value)  ready,required TResult Function( WardNone value)  none,required TResult Function( WardFailed value)  failed,}){
final _that = this;
switch (_that) {
case WardLoading():
return loading(_that);case WardReady():
return ready(_that);case WardNone():
return none(_that);case WardFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WardLoading value)?  loading,TResult? Function( WardReady value)?  ready,TResult? Function( WardNone value)?  none,TResult? Function( WardFailed value)?  failed,}){
final _that = this;
switch (_that) {
case WardLoading() when loading != null:
return loading(_that);case WardReady() when ready != null:
return ready(_that);case WardNone() when none != null:
return none(_that);case WardFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Ward> wards,  Ward selected,  Failure? failure)?  ready,TResult Function()?  none,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WardLoading() when loading != null:
return loading();case WardReady() when ready != null:
return ready(_that.wards,_that.selected,_that.failure);case WardNone() when none != null:
return none();case WardFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Ward> wards,  Ward selected,  Failure? failure)  ready,required TResult Function()  none,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case WardLoading():
return loading();case WardReady():
return ready(_that.wards,_that.selected,_that.failure);case WardNone():
return none();case WardFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Ward> wards,  Ward selected,  Failure? failure)?  ready,TResult? Function()?  none,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case WardLoading() when loading != null:
return loading();case WardReady() when ready != null:
return ready(_that.wards,_that.selected,_that.failure);case WardNone() when none != null:
return none();case WardFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class WardLoading implements WardState {
  const WardLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WardLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WardState.loading()';
}


}




/// @nodoc


class WardReady implements WardState {
  const WardReady({required  List<Ward> wards, required this.selected, this.failure}): _wards = wards;
  

 final  List<Ward> _wards;
 List<Ward> get wards {
  if (_wards is EqualUnmodifiableListView) return _wards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_wards);
}

 final  Ward selected;
 final  Failure? failure;

/// Create a copy of WardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardReadyCopyWith<WardReady> get copyWith => _$WardReadyCopyWithImpl<WardReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WardReady&&const DeepCollectionEquality().equals(other.wards, _wards)&&(identical(other.selected, selected) || other.selected == selected)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_wards),selected,failure);
}

@override
String toString() {
    return 'WardState.ready(wards: $wards, selected: $selected, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $WardReadyCopyWith<$Res> implements $WardStateCopyWith<$Res> {
  factory $WardReadyCopyWith(WardReady value, $Res Function(WardReady) _then) = _$WardReadyCopyWithImpl;
@useResult
$Res call({
 List<Ward> wards, Ward selected, Failure? failure
});


$WardCopyWith<$Res> get selected;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$WardReadyCopyWithImpl<$Res>
    implements $WardReadyCopyWith<$Res> {
  _$WardReadyCopyWithImpl(this._self, this._then);

  final WardReady _self;
  final $Res Function(WardReady) _then;

/// Create a copy of WardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? wards = null,Object? selected = null,Object? failure = freezed,}) {
  return _then(WardReady(
wards: null == wards ? _self._wards : wards // ignore: cast_nullable_to_non_nullable
as List<Ward>,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Ward,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of WardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardCopyWith<$Res> get selected {
  
  return $WardCopyWith<$Res>(_self.selected, (value) {
    return _then(_self.copyWith(selected: value));
  });
}/// Create a copy of WardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class WardNone implements WardState {
  const WardNone();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WardNone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WardState.none()';
}


}




/// @nodoc


class WardFailed implements WardState {
  const WardFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of WardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardFailedCopyWith<WardFailed> get copyWith => _$WardFailedCopyWithImpl<WardFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WardFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'WardState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $WardFailedCopyWith<$Res> implements $WardStateCopyWith<$Res> {
  factory $WardFailedCopyWith(WardFailed value, $Res Function(WardFailed) _then) = _$WardFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$WardFailedCopyWithImpl<$Res>
    implements $WardFailedCopyWith<$Res> {
  _$WardFailedCopyWithImpl(this._self, this._then);

  final WardFailed _self;
  final $Res Function(WardFailed) _then;

/// Create a copy of WardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(WardFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of WardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
