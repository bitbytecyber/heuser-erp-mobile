// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leave_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LeaveEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LeaveEvent()';
}


}

/// @nodoc
class $LeaveEventCopyWith<$Res>  {
$LeaveEventCopyWith(LeaveEvent _, $Res Function(LeaveEvent) __);
}


/// Adds pattern-matching-related methods to [LeaveEvent].
extension LeaveEventPatterns on LeaveEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LeaveStarted value)?  started,TResult Function( LeaveRefreshed value)?  refreshed,TResult Function( LeaveWithdrawRequested value)?  withdrawRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LeaveStarted() when started != null:
return started(_that);case LeaveRefreshed() when refreshed != null:
return refreshed(_that);case LeaveWithdrawRequested() when withdrawRequested != null:
return withdrawRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LeaveStarted value)  started,required TResult Function( LeaveRefreshed value)  refreshed,required TResult Function( LeaveWithdrawRequested value)  withdrawRequested,}){
final _that = this;
switch (_that) {
case LeaveStarted():
return started(_that);case LeaveRefreshed():
return refreshed(_that);case LeaveWithdrawRequested():
return withdrawRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LeaveStarted value)?  started,TResult? Function( LeaveRefreshed value)?  refreshed,TResult? Function( LeaveWithdrawRequested value)?  withdrawRequested,}){
final _that = this;
switch (_that) {
case LeaveStarted() when started != null:
return started(_that);case LeaveRefreshed() when refreshed != null:
return refreshed(_that);case LeaveWithdrawRequested() when withdrawRequested != null:
return withdrawRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( int id)?  withdrawRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LeaveStarted() when started != null:
return started();case LeaveRefreshed() when refreshed != null:
return refreshed();case LeaveWithdrawRequested() when withdrawRequested != null:
return withdrawRequested(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( int id)  withdrawRequested,}) {final _that = this;
switch (_that) {
case LeaveStarted():
return started();case LeaveRefreshed():
return refreshed();case LeaveWithdrawRequested():
return withdrawRequested(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( int id)?  withdrawRequested,}) {final _that = this;
switch (_that) {
case LeaveStarted() when started != null:
return started();case LeaveRefreshed() when refreshed != null:
return refreshed();case LeaveWithdrawRequested() when withdrawRequested != null:
return withdrawRequested(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class LeaveStarted implements LeaveEvent {
  const LeaveStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LeaveEvent.started()';
}


}




/// @nodoc


class LeaveRefreshed implements LeaveEvent {
  const LeaveRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LeaveEvent.refreshed()';
}


}




/// @nodoc


class LeaveWithdrawRequested implements LeaveEvent {
  const LeaveWithdrawRequested(this.id);
  

 final  int id;

/// Create a copy of LeaveEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveWithdrawRequestedCopyWith<LeaveWithdrawRequested> get copyWith => _$LeaveWithdrawRequestedCopyWithImpl<LeaveWithdrawRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveWithdrawRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'LeaveEvent.withdrawRequested(id: $id)';
}


}

/// @nodoc
abstract mixin class $LeaveWithdrawRequestedCopyWith<$Res> implements $LeaveEventCopyWith<$Res> {
  factory $LeaveWithdrawRequestedCopyWith(LeaveWithdrawRequested value, $Res Function(LeaveWithdrawRequested) _then) = _$LeaveWithdrawRequestedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$LeaveWithdrawRequestedCopyWithImpl<$Res>
    implements $LeaveWithdrawRequestedCopyWith<$Res> {
  _$LeaveWithdrawRequestedCopyWithImpl(this._self, this._then);

  final LeaveWithdrawRequested _self;
  final $Res Function(LeaveWithdrawRequested) _then;

/// Create a copy of LeaveEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(LeaveWithdrawRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LeaveNotice {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveNotice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LeaveNotice()';
}


}

/// @nodoc
class $LeaveNoticeCopyWith<$Res>  {
$LeaveNoticeCopyWith(LeaveNotice _, $Res Function(LeaveNotice) __);
}


/// Adds pattern-matching-related methods to [LeaveNotice].
extension LeaveNoticePatterns on LeaveNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LeaveNoticeWithdrawn value)?  withdrawn,TResult Function( LeaveNoticeFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LeaveNoticeWithdrawn() when withdrawn != null:
return withdrawn(_that);case LeaveNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LeaveNoticeWithdrawn value)  withdrawn,required TResult Function( LeaveNoticeFailed value)  failed,}){
final _that = this;
switch (_that) {
case LeaveNoticeWithdrawn():
return withdrawn(_that);case LeaveNoticeFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LeaveNoticeWithdrawn value)?  withdrawn,TResult? Function( LeaveNoticeFailed value)?  failed,}){
final _that = this;
switch (_that) {
case LeaveNoticeWithdrawn() when withdrawn != null:
return withdrawn(_that);case LeaveNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  withdrawn,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LeaveNoticeWithdrawn() when withdrawn != null:
return withdrawn();case LeaveNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  withdrawn,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case LeaveNoticeWithdrawn():
return withdrawn();case LeaveNoticeFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  withdrawn,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case LeaveNoticeWithdrawn() when withdrawn != null:
return withdrawn();case LeaveNoticeFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class LeaveNoticeWithdrawn implements LeaveNotice {
  const LeaveNoticeWithdrawn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveNoticeWithdrawn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LeaveNotice.withdrawn()';
}


}




/// @nodoc


class LeaveNoticeFailed implements LeaveNotice {
  const LeaveNoticeFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of LeaveNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveNoticeFailedCopyWith<LeaveNoticeFailed> get copyWith => _$LeaveNoticeFailedCopyWithImpl<LeaveNoticeFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveNoticeFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'LeaveNotice.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $LeaveNoticeFailedCopyWith<$Res> implements $LeaveNoticeCopyWith<$Res> {
  factory $LeaveNoticeFailedCopyWith(LeaveNoticeFailed value, $Res Function(LeaveNoticeFailed) _then) = _$LeaveNoticeFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$LeaveNoticeFailedCopyWithImpl<$Res>
    implements $LeaveNoticeFailedCopyWith<$Res> {
  _$LeaveNoticeFailedCopyWithImpl(this._self, this._then);

  final LeaveNoticeFailed _self;
  final $Res Function(LeaveNoticeFailed) _then;

/// Create a copy of LeaveNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(LeaveNoticeFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of LeaveNotice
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
mixin _$LeaveState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LeaveState()';
}


}

/// @nodoc
class $LeaveStateCopyWith<$Res>  {
$LeaveStateCopyWith(LeaveState _, $Res Function(LeaveState) __);
}


/// Adds pattern-matching-related methods to [LeaveState].
extension LeaveStatePatterns on LeaveState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LeaveLoading value)?  loading,TResult Function( LeaveReady value)?  ready,TResult Function( LeaveFailed value)?  failure,TResult Function( LeaveRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LeaveLoading() when loading != null:
return loading(_that);case LeaveReady() when ready != null:
return ready(_that);case LeaveFailed() when failure != null:
return failure(_that);case LeaveRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LeaveLoading value)  loading,required TResult Function( LeaveReady value)  ready,required TResult Function( LeaveFailed value)  failure,required TResult Function( LeaveRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case LeaveLoading():
return loading(_that);case LeaveReady():
return ready(_that);case LeaveFailed():
return failure(_that);case LeaveRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LeaveLoading value)?  loading,TResult? Function( LeaveReady value)?  ready,TResult? Function( LeaveFailed value)?  failure,TResult? Function( LeaveRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case LeaveLoading() when loading != null:
return loading(_that);case LeaveReady() when ready != null:
return ready(_that);case LeaveFailed() when failure != null:
return failure(_that);case LeaveRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( StudentLeave leave,  bool refreshing,  Failure? failure,  int? busyId,  LeaveNotice? notice,  int noticeSeq)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LeaveLoading() when loading != null:
return loading();case LeaveReady() when ready != null:
return ready(_that.leave,_that.refreshing,_that.failure,_that.busyId,_that.notice,_that.noticeSeq);case LeaveFailed() when failure != null:
return failure(_that.failure);case LeaveRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( StudentLeave leave,  bool refreshing,  Failure? failure,  int? busyId,  LeaveNotice? notice,  int noticeSeq)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case LeaveLoading():
return loading();case LeaveReady():
return ready(_that.leave,_that.refreshing,_that.failure,_that.busyId,_that.notice,_that.noticeSeq);case LeaveFailed():
return failure(_that.failure);case LeaveRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( StudentLeave leave,  bool refreshing,  Failure? failure,  int? busyId,  LeaveNotice? notice,  int noticeSeq)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case LeaveLoading() when loading != null:
return loading();case LeaveReady() when ready != null:
return ready(_that.leave,_that.refreshing,_that.failure,_that.busyId,_that.notice,_that.noticeSeq);case LeaveFailed() when failure != null:
return failure(_that.failure);case LeaveRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class LeaveLoading implements LeaveState {
  const LeaveLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LeaveState.loading()';
}


}




/// @nodoc


class LeaveReady implements LeaveState {
  const LeaveReady({required this.leave, this.refreshing = false, this.failure, this.busyId, this.notice, this.noticeSeq = 0});
  

 final  StudentLeave leave;
@JsonKey() final  bool refreshing;
 final  Failure? failure;
 final  int? busyId;
 final  LeaveNotice? notice;
@JsonKey() final  int noticeSeq;

/// Create a copy of LeaveState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveReadyCopyWith<LeaveReady> get copyWith => _$LeaveReadyCopyWithImpl<LeaveReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveReady&&(identical(other.leave, leave) || other.leave == leave)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.busyId, busyId) || other.busyId == busyId)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.noticeSeq, noticeSeq) || other.noticeSeq == noticeSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,leave,refreshing,failure,busyId,notice,noticeSeq);
}

@override
String toString() {
    return 'LeaveState.ready(leave: $leave, refreshing: $refreshing, failure: $failure, busyId: $busyId, notice: $notice, noticeSeq: $noticeSeq)';
}


}

/// @nodoc
abstract mixin class $LeaveReadyCopyWith<$Res> implements $LeaveStateCopyWith<$Res> {
  factory $LeaveReadyCopyWith(LeaveReady value, $Res Function(LeaveReady) _then) = _$LeaveReadyCopyWithImpl;
@useResult
$Res call({
 StudentLeave leave, bool refreshing, Failure? failure, int? busyId, LeaveNotice? notice, int noticeSeq
});


$StudentLeaveCopyWith<$Res> get leave;$FailureCopyWith<$Res>? get failure;$LeaveNoticeCopyWith<$Res>? get notice;

}
/// @nodoc
class _$LeaveReadyCopyWithImpl<$Res>
    implements $LeaveReadyCopyWith<$Res> {
  _$LeaveReadyCopyWithImpl(this._self, this._then);

  final LeaveReady _self;
  final $Res Function(LeaveReady) _then;

/// Create a copy of LeaveState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? leave = null,Object? refreshing = null,Object? failure = freezed,Object? busyId = freezed,Object? notice = freezed,Object? noticeSeq = null,}) {
  return _then(LeaveReady(
leave: null == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as StudentLeave,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as int?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as LeaveNotice?,noticeSeq: null == noticeSeq ? _self.noticeSeq : noticeSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of LeaveState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentLeaveCopyWith<$Res> get leave {
  
  return $StudentLeaveCopyWith<$Res>(_self.leave, (value) {
    return _then(_self.copyWith(leave: value));
  });
}/// Create a copy of LeaveState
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
}/// Create a copy of LeaveState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveNoticeCopyWith<$Res>? get notice {
    if (_self.notice == null) {
    return null;
  }

  return $LeaveNoticeCopyWith<$Res>(_self.notice!, (value) {
    return _then(_self.copyWith(notice: value));
  });
}
}

/// @nodoc


class LeaveFailed implements LeaveState {
  const LeaveFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of LeaveState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveFailedCopyWith<LeaveFailed> get copyWith => _$LeaveFailedCopyWithImpl<LeaveFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'LeaveState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $LeaveFailedCopyWith<$Res> implements $LeaveStateCopyWith<$Res> {
  factory $LeaveFailedCopyWith(LeaveFailed value, $Res Function(LeaveFailed) _then) = _$LeaveFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$LeaveFailedCopyWithImpl<$Res>
    implements $LeaveFailedCopyWith<$Res> {
  _$LeaveFailedCopyWithImpl(this._self, this._then);

  final LeaveFailed _self;
  final $Res Function(LeaveFailed) _then;

/// Create a copy of LeaveState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(LeaveFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of LeaveState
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


class LeaveRestricted implements LeaveState {
  const LeaveRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of LeaveState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveRestrictedCopyWith<LeaveRestricted> get copyWith => _$LeaveRestrictedCopyWithImpl<LeaveRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'LeaveState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $LeaveRestrictedCopyWith<$Res> implements $LeaveStateCopyWith<$Res> {
  factory $LeaveRestrictedCopyWith(LeaveRestricted value, $Res Function(LeaveRestricted) _then) = _$LeaveRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$LeaveRestrictedCopyWithImpl<$Res>
    implements $LeaveRestrictedCopyWith<$Res> {
  _$LeaveRestrictedCopyWithImpl(this._self, this._then);

  final LeaveRestricted _self;
  final $Res Function(LeaveRestricted) _then;

/// Create a copy of LeaveState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(LeaveRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of LeaveState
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
