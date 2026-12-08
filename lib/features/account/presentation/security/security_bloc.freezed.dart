// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'security_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SecurityEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SecurityEvent()';
}


}

/// @nodoc
class $SecurityEventCopyWith<$Res>  {
$SecurityEventCopyWith(SecurityEvent _, $Res Function(SecurityEvent) __);
}


/// Adds pattern-matching-related methods to [SecurityEvent].
extension SecurityEventPatterns on SecurityEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SecurityStarted value)?  started,TResult Function( SecurityRefreshed value)?  refreshed,TResult Function( SecurityEndSession value)?  endSession,TResult Function( SecurityEndOthers value)?  endOthers,TResult Function( SecurityDisableTotp value)?  disableTotp,TResult Function( SecurityReauthenticated value)?  reauthenticated,TResult Function( SecurityReauthCancelled value)?  reauthCancelled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SecurityStarted() when started != null:
return started(_that);case SecurityRefreshed() when refreshed != null:
return refreshed(_that);case SecurityEndSession() when endSession != null:
return endSession(_that);case SecurityEndOthers() when endOthers != null:
return endOthers(_that);case SecurityDisableTotp() when disableTotp != null:
return disableTotp(_that);case SecurityReauthenticated() when reauthenticated != null:
return reauthenticated(_that);case SecurityReauthCancelled() when reauthCancelled != null:
return reauthCancelled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SecurityStarted value)  started,required TResult Function( SecurityRefreshed value)  refreshed,required TResult Function( SecurityEndSession value)  endSession,required TResult Function( SecurityEndOthers value)  endOthers,required TResult Function( SecurityDisableTotp value)  disableTotp,required TResult Function( SecurityReauthenticated value)  reauthenticated,required TResult Function( SecurityReauthCancelled value)  reauthCancelled,}){
final _that = this;
switch (_that) {
case SecurityStarted():
return started(_that);case SecurityRefreshed():
return refreshed(_that);case SecurityEndSession():
return endSession(_that);case SecurityEndOthers():
return endOthers(_that);case SecurityDisableTotp():
return disableTotp(_that);case SecurityReauthenticated():
return reauthenticated(_that);case SecurityReauthCancelled():
return reauthCancelled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SecurityStarted value)?  started,TResult? Function( SecurityRefreshed value)?  refreshed,TResult? Function( SecurityEndSession value)?  endSession,TResult? Function( SecurityEndOthers value)?  endOthers,TResult? Function( SecurityDisableTotp value)?  disableTotp,TResult? Function( SecurityReauthenticated value)?  reauthenticated,TResult? Function( SecurityReauthCancelled value)?  reauthCancelled,}){
final _that = this;
switch (_that) {
case SecurityStarted() when started != null:
return started(_that);case SecurityRefreshed() when refreshed != null:
return refreshed(_that);case SecurityEndSession() when endSession != null:
return endSession(_that);case SecurityEndOthers() when endOthers != null:
return endOthers(_that);case SecurityDisableTotp() when disableTotp != null:
return disableTotp(_that);case SecurityReauthenticated() when reauthenticated != null:
return reauthenticated(_that);case SecurityReauthCancelled() when reauthCancelled != null:
return reauthCancelled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( int id)?  endSession,TResult Function()?  endOthers,TResult Function()?  disableTotp,TResult Function( ReauthAnswer answer)?  reauthenticated,TResult Function()?  reauthCancelled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SecurityStarted() when started != null:
return started();case SecurityRefreshed() when refreshed != null:
return refreshed();case SecurityEndSession() when endSession != null:
return endSession(_that.id);case SecurityEndOthers() when endOthers != null:
return endOthers();case SecurityDisableTotp() when disableTotp != null:
return disableTotp();case SecurityReauthenticated() when reauthenticated != null:
return reauthenticated(_that.answer);case SecurityReauthCancelled() when reauthCancelled != null:
return reauthCancelled();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( int id)  endSession,required TResult Function()  endOthers,required TResult Function()  disableTotp,required TResult Function( ReauthAnswer answer)  reauthenticated,required TResult Function()  reauthCancelled,}) {final _that = this;
switch (_that) {
case SecurityStarted():
return started();case SecurityRefreshed():
return refreshed();case SecurityEndSession():
return endSession(_that.id);case SecurityEndOthers():
return endOthers();case SecurityDisableTotp():
return disableTotp();case SecurityReauthenticated():
return reauthenticated(_that.answer);case SecurityReauthCancelled():
return reauthCancelled();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( int id)?  endSession,TResult? Function()?  endOthers,TResult? Function()?  disableTotp,TResult? Function( ReauthAnswer answer)?  reauthenticated,TResult? Function()?  reauthCancelled,}) {final _that = this;
switch (_that) {
case SecurityStarted() when started != null:
return started();case SecurityRefreshed() when refreshed != null:
return refreshed();case SecurityEndSession() when endSession != null:
return endSession(_that.id);case SecurityEndOthers() when endOthers != null:
return endOthers();case SecurityDisableTotp() when disableTotp != null:
return disableTotp();case SecurityReauthenticated() when reauthenticated != null:
return reauthenticated(_that.answer);case SecurityReauthCancelled() when reauthCancelled != null:
return reauthCancelled();case _:
  return null;

}
}

}

/// @nodoc


class SecurityStarted implements SecurityEvent {
  const SecurityStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SecurityEvent.started()';
}


}




/// @nodoc


class SecurityRefreshed implements SecurityEvent {
  const SecurityRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SecurityEvent.refreshed()';
}


}




/// @nodoc


class SecurityEndSession implements SecurityEvent {
  const SecurityEndSession(this.id);
  

 final  int id;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityEndSessionCopyWith<SecurityEndSession> get copyWith => _$SecurityEndSessionCopyWithImpl<SecurityEndSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityEndSession&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'SecurityEvent.endSession(id: $id)';
}


}

/// @nodoc
abstract mixin class $SecurityEndSessionCopyWith<$Res> implements $SecurityEventCopyWith<$Res> {
  factory $SecurityEndSessionCopyWith(SecurityEndSession value, $Res Function(SecurityEndSession) _then) = _$SecurityEndSessionCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$SecurityEndSessionCopyWithImpl<$Res>
    implements $SecurityEndSessionCopyWith<$Res> {
  _$SecurityEndSessionCopyWithImpl(this._self, this._then);

  final SecurityEndSession _self;
  final $Res Function(SecurityEndSession) _then;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(SecurityEndSession(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SecurityEndOthers implements SecurityEvent {
  const SecurityEndOthers();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityEndOthers);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SecurityEvent.endOthers()';
}


}




/// @nodoc


class SecurityDisableTotp implements SecurityEvent {
  const SecurityDisableTotp();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityDisableTotp);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SecurityEvent.disableTotp()';
}


}




/// @nodoc


class SecurityReauthenticated implements SecurityEvent {
  const SecurityReauthenticated(this.answer);
  

 final  ReauthAnswer answer;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityReauthenticatedCopyWith<SecurityReauthenticated> get copyWith => _$SecurityReauthenticatedCopyWithImpl<SecurityReauthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityReauthenticated&&(identical(other.answer, answer) || other.answer == answer));
}


@override
int get hashCode {
    return Object.hash(runtimeType,answer);
}

@override
String toString() {
    return 'SecurityEvent.reauthenticated(answer: $answer)';
}


}

/// @nodoc
abstract mixin class $SecurityReauthenticatedCopyWith<$Res> implements $SecurityEventCopyWith<$Res> {
  factory $SecurityReauthenticatedCopyWith(SecurityReauthenticated value, $Res Function(SecurityReauthenticated) _then) = _$SecurityReauthenticatedCopyWithImpl;
@useResult
$Res call({
 ReauthAnswer answer
});


$ReauthAnswerCopyWith<$Res> get answer;

}
/// @nodoc
class _$SecurityReauthenticatedCopyWithImpl<$Res>
    implements $SecurityReauthenticatedCopyWith<$Res> {
  _$SecurityReauthenticatedCopyWithImpl(this._self, this._then);

  final SecurityReauthenticated _self;
  final $Res Function(SecurityReauthenticated) _then;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? answer = null,}) {
  return _then(SecurityReauthenticated(
null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as ReauthAnswer,
  ));
}

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReauthAnswerCopyWith<$Res> get answer {
  
  return $ReauthAnswerCopyWith<$Res>(_self.answer, (value) {
    return _then(_self.copyWith(answer: value));
  });
}
}

/// @nodoc


class SecurityReauthCancelled implements SecurityEvent {
  const SecurityReauthCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityReauthCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SecurityEvent.reauthCancelled()';
}


}




/// @nodoc
mixin _$SecurityState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SecurityState()';
}


}

/// @nodoc
class $SecurityStateCopyWith<$Res>  {
$SecurityStateCopyWith(SecurityState _, $Res Function(SecurityState) __);
}


/// Adds pattern-matching-related methods to [SecurityState].
extension SecurityStatePatterns on SecurityState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SecurityLoading value)?  loading,TResult Function( SecurityReady value)?  ready,TResult Function( SecurityFailed value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SecurityLoading() when loading != null:
return loading(_that);case SecurityReady() when ready != null:
return ready(_that);case SecurityFailed() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SecurityLoading value)  loading,required TResult Function( SecurityReady value)  ready,required TResult Function( SecurityFailed value)  failure,}){
final _that = this;
switch (_that) {
case SecurityLoading():
return loading(_that);case SecurityReady():
return ready(_that);case SecurityFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SecurityLoading value)?  loading,TResult? Function( SecurityReady value)?  ready,TResult? Function( SecurityFailed value)?  failure,}){
final _that = this;
switch (_that) {
case SecurityLoading() when loading != null:
return loading(_that);case SecurityReady() when ready != null:
return ready(_that);case SecurityFailed() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( SecurityOverview overview,  bool refreshing,  Failure? failure,  String? busy,  ReauthPrompt? reauth,  SecurityNotice? notice,  Failure? actionFailure,  int noticeSeq)?  ready,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SecurityLoading() when loading != null:
return loading();case SecurityReady() when ready != null:
return ready(_that.overview,_that.refreshing,_that.failure,_that.busy,_that.reauth,_that.notice,_that.actionFailure,_that.noticeSeq);case SecurityFailed() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( SecurityOverview overview,  bool refreshing,  Failure? failure,  String? busy,  ReauthPrompt? reauth,  SecurityNotice? notice,  Failure? actionFailure,  int noticeSeq)  ready,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case SecurityLoading():
return loading();case SecurityReady():
return ready(_that.overview,_that.refreshing,_that.failure,_that.busy,_that.reauth,_that.notice,_that.actionFailure,_that.noticeSeq);case SecurityFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( SecurityOverview overview,  bool refreshing,  Failure? failure,  String? busy,  ReauthPrompt? reauth,  SecurityNotice? notice,  Failure? actionFailure,  int noticeSeq)?  ready,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case SecurityLoading() when loading != null:
return loading();case SecurityReady() when ready != null:
return ready(_that.overview,_that.refreshing,_that.failure,_that.busy,_that.reauth,_that.notice,_that.actionFailure,_that.noticeSeq);case SecurityFailed() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class SecurityLoading implements SecurityState {
  const SecurityLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SecurityState.loading()';
}


}




/// @nodoc


class SecurityReady implements SecurityState {
  const SecurityReady({required this.overview, this.refreshing = false, this.failure, this.busy, this.reauth, this.notice, this.actionFailure, this.noticeSeq = 0});
  

 final  SecurityOverview overview;
@JsonKey() final  bool refreshing;
 final  Failure? failure;
 final  String? busy;
 final  ReauthPrompt? reauth;
 final  SecurityNotice? notice;
 final  Failure? actionFailure;
@JsonKey() final  int noticeSeq;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityReadyCopyWith<SecurityReady> get copyWith => _$SecurityReadyCopyWithImpl<SecurityReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityReady&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.reauth, reauth) || other.reauth == reauth)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.noticeSeq, noticeSeq) || other.noticeSeq == noticeSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,overview,refreshing,failure,busy,reauth,notice,actionFailure,noticeSeq);
}

@override
String toString() {
    return 'SecurityState.ready(overview: $overview, refreshing: $refreshing, failure: $failure, busy: $busy, reauth: $reauth, notice: $notice, actionFailure: $actionFailure, noticeSeq: $noticeSeq)';
}


}

/// @nodoc
abstract mixin class $SecurityReadyCopyWith<$Res> implements $SecurityStateCopyWith<$Res> {
  factory $SecurityReadyCopyWith(SecurityReady value, $Res Function(SecurityReady) _then) = _$SecurityReadyCopyWithImpl;
@useResult
$Res call({
 SecurityOverview overview, bool refreshing, Failure? failure, String? busy, ReauthPrompt? reauth, SecurityNotice? notice, Failure? actionFailure, int noticeSeq
});


$SecurityOverviewCopyWith<$Res> get overview;$FailureCopyWith<$Res>? get failure;$ReauthPromptCopyWith<$Res>? get reauth;$FailureCopyWith<$Res>? get actionFailure;

}
/// @nodoc
class _$SecurityReadyCopyWithImpl<$Res>
    implements $SecurityReadyCopyWith<$Res> {
  _$SecurityReadyCopyWithImpl(this._self, this._then);

  final SecurityReady _self;
  final $Res Function(SecurityReady) _then;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? overview = null,Object? refreshing = null,Object? failure = freezed,Object? busy = freezed,Object? reauth = freezed,Object? notice = freezed,Object? actionFailure = freezed,Object? noticeSeq = null,}) {
  return _then(SecurityReady(
overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as SecurityOverview,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,busy: freezed == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as String?,reauth: freezed == reauth ? _self.reauth : reauth // ignore: cast_nullable_to_non_nullable
as ReauthPrompt?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as SecurityNotice?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,noticeSeq: null == noticeSeq ? _self.noticeSeq : noticeSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOverviewCopyWith<$Res> get overview {
  
  return $SecurityOverviewCopyWith<$Res>(_self.overview, (value) {
    return _then(_self.copyWith(overview: value));
  });
}/// Create a copy of SecurityState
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
}/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReauthPromptCopyWith<$Res>? get reauth {
    if (_self.reauth == null) {
    return null;
  }

  return $ReauthPromptCopyWith<$Res>(_self.reauth!, (value) {
    return _then(_self.copyWith(reauth: value));
  });
}/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get actionFailure {
    if (_self.actionFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.actionFailure!, (value) {
    return _then(_self.copyWith(actionFailure: value));
  });
}
}

/// @nodoc


class SecurityFailed implements SecurityState {
  const SecurityFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityFailedCopyWith<SecurityFailed> get copyWith => _$SecurityFailedCopyWithImpl<SecurityFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'SecurityState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SecurityFailedCopyWith<$Res> implements $SecurityStateCopyWith<$Res> {
  factory $SecurityFailedCopyWith(SecurityFailed value, $Res Function(SecurityFailed) _then) = _$SecurityFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$SecurityFailedCopyWithImpl<$Res>
    implements $SecurityFailedCopyWith<$Res> {
  _$SecurityFailedCopyWithImpl(this._self, this._then);

  final SecurityFailed _self;
  final $Res Function(SecurityFailed) _then;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(SecurityFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of SecurityState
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
