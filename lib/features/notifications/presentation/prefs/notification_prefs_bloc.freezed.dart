// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_prefs_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationPrefsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationPrefsEvent()';
}


}

/// @nodoc
class $NotificationPrefsEventCopyWith<$Res>  {
$NotificationPrefsEventCopyWith(NotificationPrefsEvent _, $Res Function(NotificationPrefsEvent) __);
}


/// Adds pattern-matching-related methods to [NotificationPrefsEvent].
extension NotificationPrefsEventPatterns on NotificationPrefsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NotificationPrefsStarted value)?  started,TResult Function( NotificationPrefsRefreshed value)?  refreshed,TResult Function( NotificationPrefsToggled value)?  toggled,TResult Function( NotificationPrefsSettingsChanged value)?  settingsChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NotificationPrefsStarted() when started != null:
return started(_that);case NotificationPrefsRefreshed() when refreshed != null:
return refreshed(_that);case NotificationPrefsToggled() when toggled != null:
return toggled(_that);case NotificationPrefsSettingsChanged() when settingsChanged != null:
return settingsChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NotificationPrefsStarted value)  started,required TResult Function( NotificationPrefsRefreshed value)  refreshed,required TResult Function( NotificationPrefsToggled value)  toggled,required TResult Function( NotificationPrefsSettingsChanged value)  settingsChanged,}){
final _that = this;
switch (_that) {
case NotificationPrefsStarted():
return started(_that);case NotificationPrefsRefreshed():
return refreshed(_that);case NotificationPrefsToggled():
return toggled(_that);case NotificationPrefsSettingsChanged():
return settingsChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NotificationPrefsStarted value)?  started,TResult? Function( NotificationPrefsRefreshed value)?  refreshed,TResult? Function( NotificationPrefsToggled value)?  toggled,TResult? Function( NotificationPrefsSettingsChanged value)?  settingsChanged,}){
final _that = this;
switch (_that) {
case NotificationPrefsStarted() when started != null:
return started(_that);case NotificationPrefsRefreshed() when refreshed != null:
return refreshed(_that);case NotificationPrefsToggled() when toggled != null:
return toggled(_that);case NotificationPrefsSettingsChanged() when settingsChanged != null:
return settingsChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( String categoryKey,  PrefTransport transport,  bool enabled)?  toggled,TResult Function( NotificationSettings settings)?  settingsChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NotificationPrefsStarted() when started != null:
return started();case NotificationPrefsRefreshed() when refreshed != null:
return refreshed();case NotificationPrefsToggled() when toggled != null:
return toggled(_that.categoryKey,_that.transport,_that.enabled);case NotificationPrefsSettingsChanged() when settingsChanged != null:
return settingsChanged(_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( String categoryKey,  PrefTransport transport,  bool enabled)  toggled,required TResult Function( NotificationSettings settings)  settingsChanged,}) {final _that = this;
switch (_that) {
case NotificationPrefsStarted():
return started();case NotificationPrefsRefreshed():
return refreshed();case NotificationPrefsToggled():
return toggled(_that.categoryKey,_that.transport,_that.enabled);case NotificationPrefsSettingsChanged():
return settingsChanged(_that.settings);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( String categoryKey,  PrefTransport transport,  bool enabled)?  toggled,TResult? Function( NotificationSettings settings)?  settingsChanged,}) {final _that = this;
switch (_that) {
case NotificationPrefsStarted() when started != null:
return started();case NotificationPrefsRefreshed() when refreshed != null:
return refreshed();case NotificationPrefsToggled() when toggled != null:
return toggled(_that.categoryKey,_that.transport,_that.enabled);case NotificationPrefsSettingsChanged() when settingsChanged != null:
return settingsChanged(_that.settings);case _:
  return null;

}
}

}

/// @nodoc


class NotificationPrefsStarted implements NotificationPrefsEvent {
  const NotificationPrefsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationPrefsEvent.started()';
}


}




/// @nodoc


class NotificationPrefsRefreshed implements NotificationPrefsEvent {
  const NotificationPrefsRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationPrefsEvent.refreshed()';
}


}




/// @nodoc


class NotificationPrefsToggled implements NotificationPrefsEvent {
  const NotificationPrefsToggled({required this.categoryKey, required this.transport, required this.enabled});
  

 final  String categoryKey;
 final  PrefTransport transport;
 final  bool enabled;

/// Create a copy of NotificationPrefsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPrefsToggledCopyWith<NotificationPrefsToggled> get copyWith => _$NotificationPrefsToggledCopyWithImpl<NotificationPrefsToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefsToggled&&(identical(other.categoryKey, categoryKey) || other.categoryKey == categoryKey)&&(identical(other.transport, transport) || other.transport == transport)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryKey,transport,enabled);
}

@override
String toString() {
    return 'NotificationPrefsEvent.toggled(categoryKey: $categoryKey, transport: $transport, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $NotificationPrefsToggledCopyWith<$Res> implements $NotificationPrefsEventCopyWith<$Res> {
  factory $NotificationPrefsToggledCopyWith(NotificationPrefsToggled value, $Res Function(NotificationPrefsToggled) _then) = _$NotificationPrefsToggledCopyWithImpl;
@useResult
$Res call({
 String categoryKey, PrefTransport transport, bool enabled
});




}
/// @nodoc
class _$NotificationPrefsToggledCopyWithImpl<$Res>
    implements $NotificationPrefsToggledCopyWith<$Res> {
  _$NotificationPrefsToggledCopyWithImpl(this._self, this._then);

  final NotificationPrefsToggled _self;
  final $Res Function(NotificationPrefsToggled) _then;

/// Create a copy of NotificationPrefsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryKey = null,Object? transport = null,Object? enabled = null,}) {
  return _then(NotificationPrefsToggled(
categoryKey: null == categoryKey ? _self.categoryKey : categoryKey // ignore: cast_nullable_to_non_nullable
as String,transport: null == transport ? _self.transport : transport // ignore: cast_nullable_to_non_nullable
as PrefTransport,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class NotificationPrefsSettingsChanged implements NotificationPrefsEvent {
  const NotificationPrefsSettingsChanged(this.settings);
  

 final  NotificationSettings settings;

/// Create a copy of NotificationPrefsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPrefsSettingsChangedCopyWith<NotificationPrefsSettingsChanged> get copyWith => _$NotificationPrefsSettingsChangedCopyWithImpl<NotificationPrefsSettingsChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefsSettingsChanged&&(identical(other.settings, settings) || other.settings == settings));
}


@override
int get hashCode {
    return Object.hash(runtimeType,settings);
}

@override
String toString() {
    return 'NotificationPrefsEvent.settingsChanged(settings: $settings)';
}


}

/// @nodoc
abstract mixin class $NotificationPrefsSettingsChangedCopyWith<$Res> implements $NotificationPrefsEventCopyWith<$Res> {
  factory $NotificationPrefsSettingsChangedCopyWith(NotificationPrefsSettingsChanged value, $Res Function(NotificationPrefsSettingsChanged) _then) = _$NotificationPrefsSettingsChangedCopyWithImpl;
@useResult
$Res call({
 NotificationSettings settings
});


$NotificationSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$NotificationPrefsSettingsChangedCopyWithImpl<$Res>
    implements $NotificationPrefsSettingsChangedCopyWith<$Res> {
  _$NotificationPrefsSettingsChangedCopyWithImpl(this._self, this._then);

  final NotificationPrefsSettingsChanged _self;
  final $Res Function(NotificationPrefsSettingsChanged) _then;

/// Create a copy of NotificationPrefsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? settings = null,}) {
  return _then(NotificationPrefsSettingsChanged(
null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as NotificationSettings,
  ));
}

/// Create a copy of NotificationPrefsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationSettingsCopyWith<$Res> get settings {
  
  return $NotificationSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc
mixin _$NotificationPrefsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationPrefsState()';
}


}

/// @nodoc
class $NotificationPrefsStateCopyWith<$Res>  {
$NotificationPrefsStateCopyWith(NotificationPrefsState _, $Res Function(NotificationPrefsState) __);
}


/// Adds pattern-matching-related methods to [NotificationPrefsState].
extension NotificationPrefsStatePatterns on NotificationPrefsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NotificationPrefsLoading value)?  loading,TResult Function( NotificationPrefsReady value)?  ready,TResult Function( NotificationPrefsFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NotificationPrefsLoading() when loading != null:
return loading(_that);case NotificationPrefsReady() when ready != null:
return ready(_that);case NotificationPrefsFailed() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NotificationPrefsLoading value)  loading,required TResult Function( NotificationPrefsReady value)  ready,required TResult Function( NotificationPrefsFailed value)  failure,}){
final _that = this;
switch (_that) {
case NotificationPrefsLoading():
return loading(_that);case NotificationPrefsReady():
return ready(_that);case NotificationPrefsFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NotificationPrefsLoading value)?  loading,TResult? Function( NotificationPrefsReady value)?  ready,TResult? Function( NotificationPrefsFailed value)?  failure,}){
final _that = this;
switch (_that) {
case NotificationPrefsLoading() when loading != null:
return loading(_that);case NotificationPrefsReady() when ready != null:
return ready(_that);case NotificationPrefsFailed() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( NotificationPrefs prefs,  bool refreshing,  Failure? failure,  Failure? saveFailure,  int saveFailureSeq)?  ready,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NotificationPrefsLoading() when loading != null:
return loading();case NotificationPrefsReady() when ready != null:
return ready(_that.prefs,_that.refreshing,_that.failure,_that.saveFailure,_that.saveFailureSeq);case NotificationPrefsFailed() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( NotificationPrefs prefs,  bool refreshing,  Failure? failure,  Failure? saveFailure,  int saveFailureSeq)  ready,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case NotificationPrefsLoading():
return loading();case NotificationPrefsReady():
return ready(_that.prefs,_that.refreshing,_that.failure,_that.saveFailure,_that.saveFailureSeq);case NotificationPrefsFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( NotificationPrefs prefs,  bool refreshing,  Failure? failure,  Failure? saveFailure,  int saveFailureSeq)?  ready,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case NotificationPrefsLoading() when loading != null:
return loading();case NotificationPrefsReady() when ready != null:
return ready(_that.prefs,_that.refreshing,_that.failure,_that.saveFailure,_that.saveFailureSeq);case NotificationPrefsFailed() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class NotificationPrefsLoading implements NotificationPrefsState {
  const NotificationPrefsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationPrefsState.loading()';
}


}




/// @nodoc


class NotificationPrefsReady implements NotificationPrefsState {
  const NotificationPrefsReady({required this.prefs, this.refreshing = false, this.failure, this.saveFailure, this.saveFailureSeq = 0});
  

 final  NotificationPrefs prefs;
@JsonKey() final  bool refreshing;
 final  Failure? failure;
 final  Failure? saveFailure;
@JsonKey() final  int saveFailureSeq;

/// Create a copy of NotificationPrefsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPrefsReadyCopyWith<NotificationPrefsReady> get copyWith => _$NotificationPrefsReadyCopyWithImpl<NotificationPrefsReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefsReady&&(identical(other.prefs, prefs) || other.prefs == prefs)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.saveFailure, saveFailure) || other.saveFailure == saveFailure)&&(identical(other.saveFailureSeq, saveFailureSeq) || other.saveFailureSeq == saveFailureSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,prefs,refreshing,failure,saveFailure,saveFailureSeq);
}

@override
String toString() {
    return 'NotificationPrefsState.ready(prefs: $prefs, refreshing: $refreshing, failure: $failure, saveFailure: $saveFailure, saveFailureSeq: $saveFailureSeq)';
}


}

/// @nodoc
abstract mixin class $NotificationPrefsReadyCopyWith<$Res> implements $NotificationPrefsStateCopyWith<$Res> {
  factory $NotificationPrefsReadyCopyWith(NotificationPrefsReady value, $Res Function(NotificationPrefsReady) _then) = _$NotificationPrefsReadyCopyWithImpl;
@useResult
$Res call({
 NotificationPrefs prefs, bool refreshing, Failure? failure, Failure? saveFailure, int saveFailureSeq
});


$NotificationPrefsCopyWith<$Res> get prefs;$FailureCopyWith<$Res>? get failure;$FailureCopyWith<$Res>? get saveFailure;

}
/// @nodoc
class _$NotificationPrefsReadyCopyWithImpl<$Res>
    implements $NotificationPrefsReadyCopyWith<$Res> {
  _$NotificationPrefsReadyCopyWithImpl(this._self, this._then);

  final NotificationPrefsReady _self;
  final $Res Function(NotificationPrefsReady) _then;

/// Create a copy of NotificationPrefsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? prefs = null,Object? refreshing = null,Object? failure = freezed,Object? saveFailure = freezed,Object? saveFailureSeq = null,}) {
  return _then(NotificationPrefsReady(
prefs: null == prefs ? _self.prefs : prefs // ignore: cast_nullable_to_non_nullable
as NotificationPrefs,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,saveFailure: freezed == saveFailure ? _self.saveFailure : saveFailure // ignore: cast_nullable_to_non_nullable
as Failure?,saveFailureSeq: null == saveFailureSeq ? _self.saveFailureSeq : saveFailureSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of NotificationPrefsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationPrefsCopyWith<$Res> get prefs {
  
  return $NotificationPrefsCopyWith<$Res>(_self.prefs, (value) {
    return _then(_self.copyWith(prefs: value));
  });
}/// Create a copy of NotificationPrefsState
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
}/// Create a copy of NotificationPrefsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get saveFailure {
    if (_self.saveFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.saveFailure!, (value) {
    return _then(_self.copyWith(saveFailure: value));
  });
}
}

/// @nodoc


class NotificationPrefsFailed implements NotificationPrefsState {
  const NotificationPrefsFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of NotificationPrefsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPrefsFailedCopyWith<NotificationPrefsFailed> get copyWith => _$NotificationPrefsFailedCopyWithImpl<NotificationPrefsFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefsFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'NotificationPrefsState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $NotificationPrefsFailedCopyWith<$Res> implements $NotificationPrefsStateCopyWith<$Res> {
  factory $NotificationPrefsFailedCopyWith(NotificationPrefsFailed value, $Res Function(NotificationPrefsFailed) _then) = _$NotificationPrefsFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$NotificationPrefsFailedCopyWithImpl<$Res>
    implements $NotificationPrefsFailedCopyWith<$Res> {
  _$NotificationPrefsFailedCopyWithImpl(this._self, this._then);

  final NotificationPrefsFailed _self;
  final $Res Function(NotificationPrefsFailed) _then;

/// Create a copy of NotificationPrefsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(NotificationPrefsFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of NotificationPrefsState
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
