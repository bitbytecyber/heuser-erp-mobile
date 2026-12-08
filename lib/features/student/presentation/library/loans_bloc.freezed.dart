// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loans_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoansEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoansEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoansEvent()';
}


}

/// @nodoc
class $LoansEventCopyWith<$Res>  {
$LoansEventCopyWith(LoansEvent _, $Res Function(LoansEvent) __);
}


/// Adds pattern-matching-related methods to [LoansEvent].
extension LoansEventPatterns on LoansEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoansStarted value)?  started,TResult Function( LoansRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoansStarted() when started != null:
return started(_that);case LoansRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoansStarted value)  started,required TResult Function( LoansRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case LoansStarted():
return started(_that);case LoansRefreshed():
return refreshed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoansStarted value)?  started,TResult? Function( LoansRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case LoansStarted() when started != null:
return started(_that);case LoansRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoansStarted() when started != null:
return started();case LoansRefreshed() when refreshed != null:
return refreshed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case LoansStarted():
return started();case LoansRefreshed():
return refreshed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case LoansStarted() when started != null:
return started();case LoansRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class LoansStarted implements LoansEvent {
  const LoansStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoansStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoansEvent.started()';
}


}




/// @nodoc


class LoansRefreshed implements LoansEvent {
  const LoansRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoansRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoansEvent.refreshed()';
}


}




/// @nodoc
mixin _$LoansState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoansState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoansState()';
}


}

/// @nodoc
class $LoansStateCopyWith<$Res>  {
$LoansStateCopyWith(LoansState _, $Res Function(LoansState) __);
}


/// Adds pattern-matching-related methods to [LoansState].
extension LoansStatePatterns on LoansState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoansLoading value)?  loading,TResult Function( LoansReady value)?  ready,TResult Function( LoansFailed value)?  failure,TResult Function( LoansRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoansLoading() when loading != null:
return loading(_that);case LoansReady() when ready != null:
return ready(_that);case LoansFailed() when failure != null:
return failure(_that);case LoansRestricted() when restricted != null:
return restricted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoansLoading value)  loading,required TResult Function( LoansReady value)  ready,required TResult Function( LoansFailed value)  failure,required TResult Function( LoansRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case LoansLoading():
return loading(_that);case LoansReady():
return ready(_that);case LoansFailed():
return failure(_that);case LoansRestricted():
return restricted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoansLoading value)?  loading,TResult? Function( LoansReady value)?  ready,TResult? Function( LoansFailed value)?  failure,TResult? Function( LoansRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case LoansLoading() when loading != null:
return loading(_that);case LoansReady() when ready != null:
return ready(_that);case LoansFailed() when failure != null:
return failure(_that);case LoansRestricted() when restricted != null:
return restricted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( LibraryLoans loans,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoansLoading() when loading != null:
return loading();case LoansReady() when ready != null:
return ready(_that.loans,_that.refreshing,_that.failure);case LoansFailed() when failure != null:
return failure(_that.failure);case LoansRestricted() when restricted != null:
return restricted(_that.restriction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( LibraryLoans loans,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case LoansLoading():
return loading();case LoansReady():
return ready(_that.loans,_that.refreshing,_that.failure);case LoansFailed():
return failure(_that.failure);case LoansRestricted():
return restricted(_that.restriction);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( LibraryLoans loans,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case LoansLoading() when loading != null:
return loading();case LoansReady() when ready != null:
return ready(_that.loans,_that.refreshing,_that.failure);case LoansFailed() when failure != null:
return failure(_that.failure);case LoansRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class LoansLoading implements LoansState {
  const LoansLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoansLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoansState.loading()';
}


}




/// @nodoc


class LoansReady implements LoansState {
  const LoansReady({required this.loans, this.refreshing = false, this.failure});
  

 final  LibraryLoans loans;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of LoansState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoansReadyCopyWith<LoansReady> get copyWith => _$LoansReadyCopyWithImpl<LoansReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoansReady&&(identical(other.loans, loans) || other.loans == loans)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loans,refreshing,failure);
}

@override
String toString() {
    return 'LoansState.ready(loans: $loans, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $LoansReadyCopyWith<$Res> implements $LoansStateCopyWith<$Res> {
  factory $LoansReadyCopyWith(LoansReady value, $Res Function(LoansReady) _then) = _$LoansReadyCopyWithImpl;
@useResult
$Res call({
 LibraryLoans loans, bool refreshing, Failure? failure
});


$LibraryLoansCopyWith<$Res> get loans;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$LoansReadyCopyWithImpl<$Res>
    implements $LoansReadyCopyWith<$Res> {
  _$LoansReadyCopyWithImpl(this._self, this._then);

  final LoansReady _self;
  final $Res Function(LoansReady) _then;

/// Create a copy of LoansState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? loans = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(LoansReady(
loans: null == loans ? _self.loans : loans // ignore: cast_nullable_to_non_nullable
as LibraryLoans,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of LoansState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryLoansCopyWith<$Res> get loans {
  
  return $LibraryLoansCopyWith<$Res>(_self.loans, (value) {
    return _then(_self.copyWith(loans: value));
  });
}/// Create a copy of LoansState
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


class LoansFailed implements LoansState {
  const LoansFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of LoansState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoansFailedCopyWith<LoansFailed> get copyWith => _$LoansFailedCopyWithImpl<LoansFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoansFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'LoansState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $LoansFailedCopyWith<$Res> implements $LoansStateCopyWith<$Res> {
  factory $LoansFailedCopyWith(LoansFailed value, $Res Function(LoansFailed) _then) = _$LoansFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$LoansFailedCopyWithImpl<$Res>
    implements $LoansFailedCopyWith<$Res> {
  _$LoansFailedCopyWithImpl(this._self, this._then);

  final LoansFailed _self;
  final $Res Function(LoansFailed) _then;

/// Create a copy of LoansState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(LoansFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of LoansState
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


class LoansRestricted implements LoansState {
  const LoansRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of LoansState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoansRestrictedCopyWith<LoansRestricted> get copyWith => _$LoansRestrictedCopyWithImpl<LoansRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoansRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'LoansState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $LoansRestrictedCopyWith<$Res> implements $LoansStateCopyWith<$Res> {
  factory $LoansRestrictedCopyWith(LoansRestricted value, $Res Function(LoansRestricted) _then) = _$LoansRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$LoansRestrictedCopyWithImpl<$Res>
    implements $LoansRestrictedCopyWith<$Res> {
  _$LoansRestrictedCopyWithImpl(this._self, this._then);

  final LoansRestricted _self;
  final $Res Function(LoansRestricted) _then;

/// Create a copy of LoansState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(LoansRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of LoansState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RestrictionCopyWith<$Res> get restriction {
  
  return $RestrictionCopyWith<$Res>(_self.restriction, (value) {
    return _then(_self.copyWith(restriction: value));
  });
}
}

// dart format on
