// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'peer_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PeerNotice {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerNotice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeerNotice()';
}


}

/// @nodoc
class $PeerNoticeCopyWith<$Res>  {
$PeerNoticeCopyWith(PeerNotice _, $Res Function(PeerNotice) __);
}


/// Adds pattern-matching-related methods to [PeerNotice].
extension PeerNoticePatterns on PeerNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PeerNoticeDone value)?  done,TResult Function( PeerNoticeFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PeerNoticeDone() when done != null:
return done(_that);case PeerNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PeerNoticeDone value)  done,required TResult Function( PeerNoticeFailed value)  failed,}){
final _that = this;
switch (_that) {
case PeerNoticeDone():
return done(_that);case PeerNoticeFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PeerNoticeDone value)?  done,TResult? Function( PeerNoticeFailed value)?  failed,}){
final _that = this;
switch (_that) {
case PeerNoticeDone() when done != null:
return done(_that);case PeerNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( PeerDone what)?  done,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PeerNoticeDone() when done != null:
return done(_that.what);case PeerNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( PeerDone what)  done,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case PeerNoticeDone():
return done(_that.what);case PeerNoticeFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( PeerDone what)?  done,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case PeerNoticeDone() when done != null:
return done(_that.what);case PeerNoticeFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PeerNoticeDone implements PeerNotice {
  const PeerNoticeDone(this.what);
  

 final  PeerDone what;

/// Create a copy of PeerNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerNoticeDoneCopyWith<PeerNoticeDone> get copyWith => _$PeerNoticeDoneCopyWithImpl<PeerNoticeDone>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerNoticeDone&&(identical(other.what, what) || other.what == what));
}


@override
int get hashCode {
    return Object.hash(runtimeType,what);
}

@override
String toString() {
    return 'PeerNotice.done(what: $what)';
}


}

/// @nodoc
abstract mixin class $PeerNoticeDoneCopyWith<$Res> implements $PeerNoticeCopyWith<$Res> {
  factory $PeerNoticeDoneCopyWith(PeerNoticeDone value, $Res Function(PeerNoticeDone) _then) = _$PeerNoticeDoneCopyWithImpl;
@useResult
$Res call({
 PeerDone what
});




}
/// @nodoc
class _$PeerNoticeDoneCopyWithImpl<$Res>
    implements $PeerNoticeDoneCopyWith<$Res> {
  _$PeerNoticeDoneCopyWithImpl(this._self, this._then);

  final PeerNoticeDone _self;
  final $Res Function(PeerNoticeDone) _then;

/// Create a copy of PeerNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? what = null,}) {
  return _then(PeerNoticeDone(
null == what ? _self.what : what // ignore: cast_nullable_to_non_nullable
as PeerDone,
  ));
}


}

/// @nodoc


class PeerNoticeFailed implements PeerNotice {
  const PeerNoticeFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of PeerNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerNoticeFailedCopyWith<PeerNoticeFailed> get copyWith => _$PeerNoticeFailedCopyWithImpl<PeerNoticeFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerNoticeFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PeerNotice.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PeerNoticeFailedCopyWith<$Res> implements $PeerNoticeCopyWith<$Res> {
  factory $PeerNoticeFailedCopyWith(PeerNoticeFailed value, $Res Function(PeerNoticeFailed) _then) = _$PeerNoticeFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PeerNoticeFailedCopyWithImpl<$Res>
    implements $PeerNoticeFailedCopyWith<$Res> {
  _$PeerNoticeFailedCopyWithImpl(this._self, this._then);

  final PeerNoticeFailed _self;
  final $Res Function(PeerNoticeFailed) _then;

/// Create a copy of PeerNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PeerNoticeFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of PeerNotice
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
mixin _$PeerState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeerState()';
}


}

/// @nodoc
class $PeerStateCopyWith<$Res>  {
$PeerStateCopyWith(PeerState _, $Res Function(PeerState) __);
}


/// Adds pattern-matching-related methods to [PeerState].
extension PeerStatePatterns on PeerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PeerLoading value)?  loading,TResult Function( PeerReady value)?  ready,TResult Function( PeerFailed value)?  failure,TResult Function( PeerRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PeerLoading() when loading != null:
return loading(_that);case PeerReady() when ready != null:
return ready(_that);case PeerFailed() when failure != null:
return failure(_that);case PeerRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PeerLoading value)  loading,required TResult Function( PeerReady value)  ready,required TResult Function( PeerFailed value)  failure,required TResult Function( PeerRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case PeerLoading():
return loading(_that);case PeerReady():
return ready(_that);case PeerFailed():
return failure(_that);case PeerRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PeerLoading value)?  loading,TResult? Function( PeerReady value)?  ready,TResult? Function( PeerFailed value)?  failure,TResult? Function( PeerRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case PeerLoading() when loading != null:
return loading(_that);case PeerReady() when ready != null:
return ready(_that);case PeerFailed() when failure != null:
return failure(_that);case PeerRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( StudentPeer peer,  bool refreshing,  Failure? failure,  String? busyKey,  PeerNotice? notice,  int noticeSeq)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PeerLoading() when loading != null:
return loading();case PeerReady() when ready != null:
return ready(_that.peer,_that.refreshing,_that.failure,_that.busyKey,_that.notice,_that.noticeSeq);case PeerFailed() when failure != null:
return failure(_that.failure);case PeerRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( StudentPeer peer,  bool refreshing,  Failure? failure,  String? busyKey,  PeerNotice? notice,  int noticeSeq)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case PeerLoading():
return loading();case PeerReady():
return ready(_that.peer,_that.refreshing,_that.failure,_that.busyKey,_that.notice,_that.noticeSeq);case PeerFailed():
return failure(_that.failure);case PeerRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( StudentPeer peer,  bool refreshing,  Failure? failure,  String? busyKey,  PeerNotice? notice,  int noticeSeq)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case PeerLoading() when loading != null:
return loading();case PeerReady() when ready != null:
return ready(_that.peer,_that.refreshing,_that.failure,_that.busyKey,_that.notice,_that.noticeSeq);case PeerFailed() when failure != null:
return failure(_that.failure);case PeerRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class PeerLoading implements PeerState {
  const PeerLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeerState.loading()';
}


}




/// @nodoc


class PeerReady implements PeerState {
  const PeerReady({required this.peer, this.refreshing = false, this.failure, this.busyKey, this.notice, this.noticeSeq = 0});
  

 final  StudentPeer peer;
@JsonKey() final  bool refreshing;
 final  Failure? failure;
 final  String? busyKey;
 final  PeerNotice? notice;
@JsonKey() final  int noticeSeq;

/// Create a copy of PeerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerReadyCopyWith<PeerReady> get copyWith => _$PeerReadyCopyWithImpl<PeerReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerReady&&(identical(other.peer, peer) || other.peer == peer)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.busyKey, busyKey) || other.busyKey == busyKey)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.noticeSeq, noticeSeq) || other.noticeSeq == noticeSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peer,refreshing,failure,busyKey,notice,noticeSeq);
}

@override
String toString() {
    return 'PeerState.ready(peer: $peer, refreshing: $refreshing, failure: $failure, busyKey: $busyKey, notice: $notice, noticeSeq: $noticeSeq)';
}


}

/// @nodoc
abstract mixin class $PeerReadyCopyWith<$Res> implements $PeerStateCopyWith<$Res> {
  factory $PeerReadyCopyWith(PeerReady value, $Res Function(PeerReady) _then) = _$PeerReadyCopyWithImpl;
@useResult
$Res call({
 StudentPeer peer, bool refreshing, Failure? failure, String? busyKey, PeerNotice? notice, int noticeSeq
});


$StudentPeerCopyWith<$Res> get peer;$FailureCopyWith<$Res>? get failure;$PeerNoticeCopyWith<$Res>? get notice;

}
/// @nodoc
class _$PeerReadyCopyWithImpl<$Res>
    implements $PeerReadyCopyWith<$Res> {
  _$PeerReadyCopyWithImpl(this._self, this._then);

  final PeerReady _self;
  final $Res Function(PeerReady) _then;

/// Create a copy of PeerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peer = null,Object? refreshing = null,Object? failure = freezed,Object? busyKey = freezed,Object? notice = freezed,Object? noticeSeq = null,}) {
  return _then(PeerReady(
peer: null == peer ? _self.peer : peer // ignore: cast_nullable_to_non_nullable
as StudentPeer,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,busyKey: freezed == busyKey ? _self.busyKey : busyKey // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as PeerNotice?,noticeSeq: null == noticeSeq ? _self.noticeSeq : noticeSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of PeerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentPeerCopyWith<$Res> get peer {
  
  return $StudentPeerCopyWith<$Res>(_self.peer, (value) {
    return _then(_self.copyWith(peer: value));
  });
}/// Create a copy of PeerState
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
}/// Create a copy of PeerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeerNoticeCopyWith<$Res>? get notice {
    if (_self.notice == null) {
    return null;
  }

  return $PeerNoticeCopyWith<$Res>(_self.notice!, (value) {
    return _then(_self.copyWith(notice: value));
  });
}
}

/// @nodoc


class PeerFailed implements PeerState {
  const PeerFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of PeerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerFailedCopyWith<PeerFailed> get copyWith => _$PeerFailedCopyWithImpl<PeerFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PeerState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PeerFailedCopyWith<$Res> implements $PeerStateCopyWith<$Res> {
  factory $PeerFailedCopyWith(PeerFailed value, $Res Function(PeerFailed) _then) = _$PeerFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PeerFailedCopyWithImpl<$Res>
    implements $PeerFailedCopyWith<$Res> {
  _$PeerFailedCopyWithImpl(this._self, this._then);

  final PeerFailed _self;
  final $Res Function(PeerFailed) _then;

/// Create a copy of PeerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PeerFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of PeerState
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


class PeerRestricted implements PeerState {
  const PeerRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of PeerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerRestrictedCopyWith<PeerRestricted> get copyWith => _$PeerRestrictedCopyWithImpl<PeerRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'PeerState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $PeerRestrictedCopyWith<$Res> implements $PeerStateCopyWith<$Res> {
  factory $PeerRestrictedCopyWith(PeerRestricted value, $Res Function(PeerRestricted) _then) = _$PeerRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$PeerRestrictedCopyWithImpl<$Res>
    implements $PeerRestrictedCopyWith<$Res> {
  _$PeerRestrictedCopyWithImpl(this._self, this._then);

  final PeerRestricted _self;
  final $Res Function(PeerRestricted) _then;

/// Create a copy of PeerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(PeerRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of PeerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RestrictionCopyWith<$Res> get restriction {
  
  return $RestrictionCopyWith<$Res>(_self.restriction, (value) {
    return _then(_self.copyWith(restriction: value));
  });
}
}

/// @nodoc
mixin _$PeerEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeerEvent()';
}


}

/// @nodoc
class $PeerEventCopyWith<$Res>  {
$PeerEventCopyWith(PeerEvent _, $Res Function(PeerEvent) __);
}


/// Adds pattern-matching-related methods to [PeerEvent].
extension PeerEventPatterns on PeerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PeerStarted value)?  started,TResult Function( PeerRefreshed value)?  refreshed,TResult Function( PeerLeaveClass value)?  leaveClass,TResult Function( PeerApply value)?  apply,TResult Function( PeerApprovalAction value)?  approvalAction,TResult Function( PeerEditClass value)?  editClass,TResult Function( PeerCancelClass value)?  cancelClass,TResult Function( PeerCancelSession value)?  cancelSession,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PeerStarted() when started != null:
return started(_that);case PeerRefreshed() when refreshed != null:
return refreshed(_that);case PeerLeaveClass() when leaveClass != null:
return leaveClass(_that);case PeerApply() when apply != null:
return apply(_that);case PeerApprovalAction() when approvalAction != null:
return approvalAction(_that);case PeerEditClass() when editClass != null:
return editClass(_that);case PeerCancelClass() when cancelClass != null:
return cancelClass(_that);case PeerCancelSession() when cancelSession != null:
return cancelSession(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PeerStarted value)  started,required TResult Function( PeerRefreshed value)  refreshed,required TResult Function( PeerLeaveClass value)  leaveClass,required TResult Function( PeerApply value)  apply,required TResult Function( PeerApprovalAction value)  approvalAction,required TResult Function( PeerEditClass value)  editClass,required TResult Function( PeerCancelClass value)  cancelClass,required TResult Function( PeerCancelSession value)  cancelSession,}){
final _that = this;
switch (_that) {
case PeerStarted():
return started(_that);case PeerRefreshed():
return refreshed(_that);case PeerLeaveClass():
return leaveClass(_that);case PeerApply():
return apply(_that);case PeerApprovalAction():
return approvalAction(_that);case PeerEditClass():
return editClass(_that);case PeerCancelClass():
return cancelClass(_that);case PeerCancelSession():
return cancelSession(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PeerStarted value)?  started,TResult? Function( PeerRefreshed value)?  refreshed,TResult? Function( PeerLeaveClass value)?  leaveClass,TResult? Function( PeerApply value)?  apply,TResult? Function( PeerApprovalAction value)?  approvalAction,TResult? Function( PeerEditClass value)?  editClass,TResult? Function( PeerCancelClass value)?  cancelClass,TResult? Function( PeerCancelSession value)?  cancelSession,}){
final _that = this;
switch (_that) {
case PeerStarted() when started != null:
return started(_that);case PeerRefreshed() when refreshed != null:
return refreshed(_that);case PeerLeaveClass() when leaveClass != null:
return leaveClass(_that);case PeerApply() when apply != null:
return apply(_that);case PeerApprovalAction() when approvalAction != null:
return approvalAction(_that);case PeerEditClass() when editClass != null:
return editClass(_that);case PeerCancelClass() when cancelClass != null:
return cancelClass(_that);case PeerCancelSession() when cancelSession != null:
return cancelSession(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( int id)?  leaveClass,TResult Function( int course,  String note)?  apply,TResult Function( int id,  ApprovalAction action)?  approvalAction,TResult Function( int id,  String? title,  int? capacity,  int? room)?  editClass,TResult Function( int id,  String reason)?  cancelClass,TResult Function( int id,  String reason)?  cancelSession,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PeerStarted() when started != null:
return started();case PeerRefreshed() when refreshed != null:
return refreshed();case PeerLeaveClass() when leaveClass != null:
return leaveClass(_that.id);case PeerApply() when apply != null:
return apply(_that.course,_that.note);case PeerApprovalAction() when approvalAction != null:
return approvalAction(_that.id,_that.action);case PeerEditClass() when editClass != null:
return editClass(_that.id,_that.title,_that.capacity,_that.room);case PeerCancelClass() when cancelClass != null:
return cancelClass(_that.id,_that.reason);case PeerCancelSession() when cancelSession != null:
return cancelSession(_that.id,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( int id)  leaveClass,required TResult Function( int course,  String note)  apply,required TResult Function( int id,  ApprovalAction action)  approvalAction,required TResult Function( int id,  String? title,  int? capacity,  int? room)  editClass,required TResult Function( int id,  String reason)  cancelClass,required TResult Function( int id,  String reason)  cancelSession,}) {final _that = this;
switch (_that) {
case PeerStarted():
return started();case PeerRefreshed():
return refreshed();case PeerLeaveClass():
return leaveClass(_that.id);case PeerApply():
return apply(_that.course,_that.note);case PeerApprovalAction():
return approvalAction(_that.id,_that.action);case PeerEditClass():
return editClass(_that.id,_that.title,_that.capacity,_that.room);case PeerCancelClass():
return cancelClass(_that.id,_that.reason);case PeerCancelSession():
return cancelSession(_that.id,_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( int id)?  leaveClass,TResult? Function( int course,  String note)?  apply,TResult? Function( int id,  ApprovalAction action)?  approvalAction,TResult? Function( int id,  String? title,  int? capacity,  int? room)?  editClass,TResult? Function( int id,  String reason)?  cancelClass,TResult? Function( int id,  String reason)?  cancelSession,}) {final _that = this;
switch (_that) {
case PeerStarted() when started != null:
return started();case PeerRefreshed() when refreshed != null:
return refreshed();case PeerLeaveClass() when leaveClass != null:
return leaveClass(_that.id);case PeerApply() when apply != null:
return apply(_that.course,_that.note);case PeerApprovalAction() when approvalAction != null:
return approvalAction(_that.id,_that.action);case PeerEditClass() when editClass != null:
return editClass(_that.id,_that.title,_that.capacity,_that.room);case PeerCancelClass() when cancelClass != null:
return cancelClass(_that.id,_that.reason);case PeerCancelSession() when cancelSession != null:
return cancelSession(_that.id,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class PeerStarted implements PeerEvent {
  const PeerStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeerEvent.started()';
}


}




/// @nodoc


class PeerRefreshed implements PeerEvent {
  const PeerRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeerEvent.refreshed()';
}


}




/// @nodoc


class PeerLeaveClass implements PeerEvent {
  const PeerLeaveClass(this.id);
  

 final  int id;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerLeaveClassCopyWith<PeerLeaveClass> get copyWith => _$PeerLeaveClassCopyWithImpl<PeerLeaveClass>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerLeaveClass&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'PeerEvent.leaveClass(id: $id)';
}


}

/// @nodoc
abstract mixin class $PeerLeaveClassCopyWith<$Res> implements $PeerEventCopyWith<$Res> {
  factory $PeerLeaveClassCopyWith(PeerLeaveClass value, $Res Function(PeerLeaveClass) _then) = _$PeerLeaveClassCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$PeerLeaveClassCopyWithImpl<$Res>
    implements $PeerLeaveClassCopyWith<$Res> {
  _$PeerLeaveClassCopyWithImpl(this._self, this._then);

  final PeerLeaveClass _self;
  final $Res Function(PeerLeaveClass) _then;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(PeerLeaveClass(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class PeerApply implements PeerEvent {
  const PeerApply(this.course, this.note);
  

 final  int course;
 final  String note;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerApplyCopyWith<PeerApply> get copyWith => _$PeerApplyCopyWithImpl<PeerApply>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerApply&&(identical(other.course, course) || other.course == course)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,course,note);
}

@override
String toString() {
    return 'PeerEvent.apply(course: $course, note: $note)';
}


}

/// @nodoc
abstract mixin class $PeerApplyCopyWith<$Res> implements $PeerEventCopyWith<$Res> {
  factory $PeerApplyCopyWith(PeerApply value, $Res Function(PeerApply) _then) = _$PeerApplyCopyWithImpl;
@useResult
$Res call({
 int course, String note
});




}
/// @nodoc
class _$PeerApplyCopyWithImpl<$Res>
    implements $PeerApplyCopyWith<$Res> {
  _$PeerApplyCopyWithImpl(this._self, this._then);

  final PeerApply _self;
  final $Res Function(PeerApply) _then;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? course = null,Object? note = null,}) {
  return _then(PeerApply(
null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class PeerApprovalAction implements PeerEvent {
  const PeerApprovalAction(this.id, this.action);
  

 final  int id;
 final  ApprovalAction action;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerApprovalActionCopyWith<PeerApprovalAction> get copyWith => _$PeerApprovalActionCopyWithImpl<PeerApprovalAction>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerApprovalAction&&(identical(other.id, id) || other.id == id)&&(identical(other.action, action) || other.action == action));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,action);
}

@override
String toString() {
    return 'PeerEvent.approvalAction(id: $id, action: $action)';
}


}

/// @nodoc
abstract mixin class $PeerApprovalActionCopyWith<$Res> implements $PeerEventCopyWith<$Res> {
  factory $PeerApprovalActionCopyWith(PeerApprovalAction value, $Res Function(PeerApprovalAction) _then) = _$PeerApprovalActionCopyWithImpl;
@useResult
$Res call({
 int id, ApprovalAction action
});




}
/// @nodoc
class _$PeerApprovalActionCopyWithImpl<$Res>
    implements $PeerApprovalActionCopyWith<$Res> {
  _$PeerApprovalActionCopyWithImpl(this._self, this._then);

  final PeerApprovalAction _self;
  final $Res Function(PeerApprovalAction) _then;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? action = null,}) {
  return _then(PeerApprovalAction(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ApprovalAction,
  ));
}


}

/// @nodoc


class PeerEditClass implements PeerEvent {
  const PeerEditClass(this.id, {this.title, this.capacity, this.room});
  

 final  int id;
 final  String? title;
 final  int? capacity;
 final  int? room;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerEditClassCopyWith<PeerEditClass> get copyWith => _$PeerEditClassCopyWithImpl<PeerEditClass>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerEditClass&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.room, room) || other.room == room));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,capacity,room);
}

@override
String toString() {
    return 'PeerEvent.editClass(id: $id, title: $title, capacity: $capacity, room: $room)';
}


}

/// @nodoc
abstract mixin class $PeerEditClassCopyWith<$Res> implements $PeerEventCopyWith<$Res> {
  factory $PeerEditClassCopyWith(PeerEditClass value, $Res Function(PeerEditClass) _then) = _$PeerEditClassCopyWithImpl;
@useResult
$Res call({
 int id, String? title, int? capacity, int? room
});




}
/// @nodoc
class _$PeerEditClassCopyWithImpl<$Res>
    implements $PeerEditClassCopyWith<$Res> {
  _$PeerEditClassCopyWithImpl(this._self, this._then);

  final PeerEditClass _self;
  final $Res Function(PeerEditClass) _then;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? capacity = freezed,Object? room = freezed,}) {
  return _then(PeerEditClass(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class PeerCancelClass implements PeerEvent {
  const PeerCancelClass(this.id, this.reason);
  

 final  int id;
 final  String reason;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerCancelClassCopyWith<PeerCancelClass> get copyWith => _$PeerCancelClassCopyWithImpl<PeerCancelClass>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerCancelClass&&(identical(other.id, id) || other.id == id)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,reason);
}

@override
String toString() {
    return 'PeerEvent.cancelClass(id: $id, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $PeerCancelClassCopyWith<$Res> implements $PeerEventCopyWith<$Res> {
  factory $PeerCancelClassCopyWith(PeerCancelClass value, $Res Function(PeerCancelClass) _then) = _$PeerCancelClassCopyWithImpl;
@useResult
$Res call({
 int id, String reason
});




}
/// @nodoc
class _$PeerCancelClassCopyWithImpl<$Res>
    implements $PeerCancelClassCopyWith<$Res> {
  _$PeerCancelClassCopyWithImpl(this._self, this._then);

  final PeerCancelClass _self;
  final $Res Function(PeerCancelClass) _then;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reason = null,}) {
  return _then(PeerCancelClass(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class PeerCancelSession implements PeerEvent {
  const PeerCancelSession(this.id, this.reason);
  

 final  int id;
 final  String reason;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeerCancelSessionCopyWith<PeerCancelSession> get copyWith => _$PeerCancelSessionCopyWithImpl<PeerCancelSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeerCancelSession&&(identical(other.id, id) || other.id == id)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,reason);
}

@override
String toString() {
    return 'PeerEvent.cancelSession(id: $id, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $PeerCancelSessionCopyWith<$Res> implements $PeerEventCopyWith<$Res> {
  factory $PeerCancelSessionCopyWith(PeerCancelSession value, $Res Function(PeerCancelSession) _then) = _$PeerCancelSessionCopyWithImpl;
@useResult
$Res call({
 int id, String reason
});




}
/// @nodoc
class _$PeerCancelSessionCopyWithImpl<$Res>
    implements $PeerCancelSessionCopyWith<$Res> {
  _$PeerCancelSessionCopyWithImpl(this._self, this._then);

  final PeerCancelSession _self;
  final $Res Function(PeerCancelSession) _then;

/// Create a copy of PeerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reason = null,}) {
  return _then(PeerCancelSession(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
