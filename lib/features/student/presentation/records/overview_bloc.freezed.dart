// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'overview_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OverviewEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OverviewEvent()';
}


}

/// @nodoc
class $OverviewEventCopyWith<$Res>  {
$OverviewEventCopyWith(OverviewEvent _, $Res Function(OverviewEvent) __);
}


/// Adds pattern-matching-related methods to [OverviewEvent].
extension OverviewEventPatterns on OverviewEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OverviewStarted value)?  started,TResult Function( OverviewRefreshed value)?  refreshed,TResult Function( OverviewContactChanged value)?  contactChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OverviewStarted() when started != null:
return started(_that);case OverviewRefreshed() when refreshed != null:
return refreshed(_that);case OverviewContactChanged() when contactChanged != null:
return contactChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OverviewStarted value)  started,required TResult Function( OverviewRefreshed value)  refreshed,required TResult Function( OverviewContactChanged value)  contactChanged,}){
final _that = this;
switch (_that) {
case OverviewStarted():
return started(_that);case OverviewRefreshed():
return refreshed(_that);case OverviewContactChanged():
return contactChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OverviewStarted value)?  started,TResult? Function( OverviewRefreshed value)?  refreshed,TResult? Function( OverviewContactChanged value)?  contactChanged,}){
final _that = this;
switch (_that) {
case OverviewStarted() when started != null:
return started(_that);case OverviewRefreshed() when refreshed != null:
return refreshed(_that);case OverviewContactChanged() when contactChanged != null:
return contactChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( ProfileContact contact)?  contactChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OverviewStarted() when started != null:
return started();case OverviewRefreshed() when refreshed != null:
return refreshed();case OverviewContactChanged() when contactChanged != null:
return contactChanged(_that.contact);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( ProfileContact contact)  contactChanged,}) {final _that = this;
switch (_that) {
case OverviewStarted():
return started();case OverviewRefreshed():
return refreshed();case OverviewContactChanged():
return contactChanged(_that.contact);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( ProfileContact contact)?  contactChanged,}) {final _that = this;
switch (_that) {
case OverviewStarted() when started != null:
return started();case OverviewRefreshed() when refreshed != null:
return refreshed();case OverviewContactChanged() when contactChanged != null:
return contactChanged(_that.contact);case _:
  return null;

}
}

}

/// @nodoc


class OverviewStarted implements OverviewEvent {
  const OverviewStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OverviewEvent.started()';
}


}




/// @nodoc


class OverviewRefreshed implements OverviewEvent {
  const OverviewRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OverviewEvent.refreshed()';
}


}




/// @nodoc


class OverviewContactChanged implements OverviewEvent {
  const OverviewContactChanged(this.contact);
  

 final  ProfileContact contact;

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewContactChangedCopyWith<OverviewContactChanged> get copyWith => _$OverviewContactChangedCopyWithImpl<OverviewContactChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewContactChanged&&(identical(other.contact, contact) || other.contact == contact));
}


@override
int get hashCode {
    return Object.hash(runtimeType,contact);
}

@override
String toString() {
    return 'OverviewEvent.contactChanged(contact: $contact)';
}


}

/// @nodoc
abstract mixin class $OverviewContactChangedCopyWith<$Res> implements $OverviewEventCopyWith<$Res> {
  factory $OverviewContactChangedCopyWith(OverviewContactChanged value, $Res Function(OverviewContactChanged) _then) = _$OverviewContactChangedCopyWithImpl;
@useResult
$Res call({
 ProfileContact contact
});


$ProfileContactCopyWith<$Res> get contact;

}
/// @nodoc
class _$OverviewContactChangedCopyWithImpl<$Res>
    implements $OverviewContactChangedCopyWith<$Res> {
  _$OverviewContactChangedCopyWithImpl(this._self, this._then);

  final OverviewContactChanged _self;
  final $Res Function(OverviewContactChanged) _then;

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? contact = null,}) {
  return _then(OverviewContactChanged(
null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as ProfileContact,
  ));
}

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileContactCopyWith<$Res> get contact {
  
  return $ProfileContactCopyWith<$Res>(_self.contact, (value) {
    return _then(_self.copyWith(contact: value));
  });
}
}

/// @nodoc
mixin _$OverviewState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OverviewState()';
}


}

/// @nodoc
class $OverviewStateCopyWith<$Res>  {
$OverviewStateCopyWith(OverviewState _, $Res Function(OverviewState) __);
}


/// Adds pattern-matching-related methods to [OverviewState].
extension OverviewStatePatterns on OverviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OverviewLoading value)?  loading,TResult Function( OverviewReady value)?  ready,TResult Function( OverviewFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OverviewLoading() when loading != null:
return loading(_that);case OverviewReady() when ready != null:
return ready(_that);case OverviewFailed() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OverviewLoading value)  loading,required TResult Function( OverviewReady value)  ready,required TResult Function( OverviewFailed value)  failure,}){
final _that = this;
switch (_that) {
case OverviewLoading():
return loading(_that);case OverviewReady():
return ready(_that);case OverviewFailed():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OverviewLoading value)?  loading,TResult? Function( OverviewReady value)?  ready,TResult? Function( OverviewFailed value)?  failure,}){
final _that = this;
switch (_that) {
case OverviewLoading() when loading != null:
return loading(_that);case OverviewReady() when ready != null:
return ready(_that);case OverviewFailed() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( OverviewBundle bundle,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OverviewLoading() when loading != null:
return loading();case OverviewReady() when ready != null:
return ready(_that.bundle,_that.refreshing,_that.failure);case OverviewFailed() when failure != null:
return failure(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( OverviewBundle bundle,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case OverviewLoading():
return loading();case OverviewReady():
return ready(_that.bundle,_that.refreshing,_that.failure);case OverviewFailed():
return failure(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( OverviewBundle bundle,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case OverviewLoading() when loading != null:
return loading();case OverviewReady() when ready != null:
return ready(_that.bundle,_that.refreshing,_that.failure);case OverviewFailed() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class OverviewLoading implements OverviewState {
  const OverviewLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OverviewState.loading()';
}


}




/// @nodoc


class OverviewReady implements OverviewState {
  const OverviewReady({required this.bundle, this.refreshing = false, this.failure});
  

 final  OverviewBundle bundle;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of OverviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewReadyCopyWith<OverviewReady> get copyWith => _$OverviewReadyCopyWithImpl<OverviewReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewReady&&(identical(other.bundle, bundle) || other.bundle == bundle)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bundle,refreshing,failure);
}

@override
String toString() {
    return 'OverviewState.ready(bundle: $bundle, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OverviewReadyCopyWith<$Res> implements $OverviewStateCopyWith<$Res> {
  factory $OverviewReadyCopyWith(OverviewReady value, $Res Function(OverviewReady) _then) = _$OverviewReadyCopyWithImpl;
@useResult
$Res call({
 OverviewBundle bundle, bool refreshing, Failure? failure
});


$OverviewBundleCopyWith<$Res> get bundle;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$OverviewReadyCopyWithImpl<$Res>
    implements $OverviewReadyCopyWith<$Res> {
  _$OverviewReadyCopyWithImpl(this._self, this._then);

  final OverviewReady _self;
  final $Res Function(OverviewReady) _then;

/// Create a copy of OverviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bundle = null,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(OverviewReady(
bundle: null == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as OverviewBundle,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of OverviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewBundleCopyWith<$Res> get bundle {
  
  return $OverviewBundleCopyWith<$Res>(_self.bundle, (value) {
    return _then(_self.copyWith(bundle: value));
  });
}/// Create a copy of OverviewState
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


class OverviewFailed implements OverviewState {
  const OverviewFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of OverviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewFailedCopyWith<OverviewFailed> get copyWith => _$OverviewFailedCopyWithImpl<OverviewFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'OverviewState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OverviewFailedCopyWith<$Res> implements $OverviewStateCopyWith<$Res> {
  factory $OverviewFailedCopyWith(OverviewFailed value, $Res Function(OverviewFailed) _then) = _$OverviewFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$OverviewFailedCopyWithImpl<$Res>
    implements $OverviewFailedCopyWith<$Res> {
  _$OverviewFailedCopyWithImpl(this._self, this._then);

  final OverviewFailed _self;
  final $Res Function(OverviewFailed) _then;

/// Create a copy of OverviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(OverviewFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of OverviewState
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
