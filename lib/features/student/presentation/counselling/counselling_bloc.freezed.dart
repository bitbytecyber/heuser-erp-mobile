// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'counselling_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CounsellingEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounsellingEvent()';
}


}

/// @nodoc
class $CounsellingEventCopyWith<$Res>  {
$CounsellingEventCopyWith(CounsellingEvent _, $Res Function(CounsellingEvent) __);
}


/// Adds pattern-matching-related methods to [CounsellingEvent].
extension CounsellingEventPatterns on CounsellingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CounsellingStarted value)?  started,TResult Function( CounsellingRefreshed value)?  refreshed,TResult Function( CounsellingAnswered value)?  answered,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CounsellingStarted() when started != null:
return started(_that);case CounsellingRefreshed() when refreshed != null:
return refreshed(_that);case CounsellingAnswered() when answered != null:
return answered(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CounsellingStarted value)  started,required TResult Function( CounsellingRefreshed value)  refreshed,required TResult Function( CounsellingAnswered value)  answered,}){
final _that = this;
switch (_that) {
case CounsellingStarted():
return started(_that);case CounsellingRefreshed():
return refreshed(_that);case CounsellingAnswered():
return answered(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CounsellingStarted value)?  started,TResult? Function( CounsellingRefreshed value)?  refreshed,TResult? Function( CounsellingAnswered value)?  answered,}){
final _that = this;
switch (_that) {
case CounsellingStarted() when started != null:
return started(_that);case CounsellingRefreshed() when refreshed != null:
return refreshed(_that);case CounsellingAnswered() when answered != null:
return answered(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( int id,  bool accept,  String reason)?  answered,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CounsellingStarted() when started != null:
return started();case CounsellingRefreshed() when refreshed != null:
return refreshed();case CounsellingAnswered() when answered != null:
return answered(_that.id,_that.accept,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( int id,  bool accept,  String reason)  answered,}) {final _that = this;
switch (_that) {
case CounsellingStarted():
return started();case CounsellingRefreshed():
return refreshed();case CounsellingAnswered():
return answered(_that.id,_that.accept,_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( int id,  bool accept,  String reason)?  answered,}) {final _that = this;
switch (_that) {
case CounsellingStarted() when started != null:
return started();case CounsellingRefreshed() when refreshed != null:
return refreshed();case CounsellingAnswered() when answered != null:
return answered(_that.id,_that.accept,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class CounsellingStarted implements CounsellingEvent {
  const CounsellingStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounsellingEvent.started()';
}


}




/// @nodoc


class CounsellingRefreshed implements CounsellingEvent {
  const CounsellingRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounsellingEvent.refreshed()';
}


}




/// @nodoc


class CounsellingAnswered implements CounsellingEvent {
  const CounsellingAnswered(this.id, {required this.accept, this.reason = ''});
  

 final  int id;
 final  bool accept;
@JsonKey() final  String reason;

/// Create a copy of CounsellingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounsellingAnsweredCopyWith<CounsellingAnswered> get copyWith => _$CounsellingAnsweredCopyWithImpl<CounsellingAnswered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingAnswered&&(identical(other.id, id) || other.id == id)&&(identical(other.accept, accept) || other.accept == accept)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,accept,reason);
}

@override
String toString() {
    return 'CounsellingEvent.answered(id: $id, accept: $accept, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $CounsellingAnsweredCopyWith<$Res> implements $CounsellingEventCopyWith<$Res> {
  factory $CounsellingAnsweredCopyWith(CounsellingAnswered value, $Res Function(CounsellingAnswered) _then) = _$CounsellingAnsweredCopyWithImpl;
@useResult
$Res call({
 int id, bool accept, String reason
});




}
/// @nodoc
class _$CounsellingAnsweredCopyWithImpl<$Res>
    implements $CounsellingAnsweredCopyWith<$Res> {
  _$CounsellingAnsweredCopyWithImpl(this._self, this._then);

  final CounsellingAnswered _self;
  final $Res Function(CounsellingAnswered) _then;

/// Create a copy of CounsellingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? accept = null,Object? reason = null,}) {
  return _then(CounsellingAnswered(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,accept: null == accept ? _self.accept : accept // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CounsellingNotice {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingNotice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounsellingNotice()';
}


}

/// @nodoc
class $CounsellingNoticeCopyWith<$Res>  {
$CounsellingNoticeCopyWith(CounsellingNotice _, $Res Function(CounsellingNotice) __);
}


/// Adds pattern-matching-related methods to [CounsellingNotice].
extension CounsellingNoticePatterns on CounsellingNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CounsellingNoticeAnswered value)?  answered,TResult Function( CounsellingNoticeFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CounsellingNoticeAnswered() when answered != null:
return answered(_that);case CounsellingNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CounsellingNoticeAnswered value)  answered,required TResult Function( CounsellingNoticeFailed value)  failed,}){
final _that = this;
switch (_that) {
case CounsellingNoticeAnswered():
return answered(_that);case CounsellingNoticeFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CounsellingNoticeAnswered value)?  answered,TResult? Function( CounsellingNoticeFailed value)?  failed,}){
final _that = this;
switch (_that) {
case CounsellingNoticeAnswered() when answered != null:
return answered(_that);case CounsellingNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool accepted)?  answered,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CounsellingNoticeAnswered() when answered != null:
return answered(_that.accepted);case CounsellingNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool accepted)  answered,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case CounsellingNoticeAnswered():
return answered(_that.accepted);case CounsellingNoticeFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool accepted)?  answered,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case CounsellingNoticeAnswered() when answered != null:
return answered(_that.accepted);case CounsellingNoticeFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class CounsellingNoticeAnswered implements CounsellingNotice {
  const CounsellingNoticeAnswered({required this.accepted});
  

 final  bool accepted;

/// Create a copy of CounsellingNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounsellingNoticeAnsweredCopyWith<CounsellingNoticeAnswered> get copyWith => _$CounsellingNoticeAnsweredCopyWithImpl<CounsellingNoticeAnswered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingNoticeAnswered&&(identical(other.accepted, accepted) || other.accepted == accepted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,accepted);
}

@override
String toString() {
    return 'CounsellingNotice.answered(accepted: $accepted)';
}


}

/// @nodoc
abstract mixin class $CounsellingNoticeAnsweredCopyWith<$Res> implements $CounsellingNoticeCopyWith<$Res> {
  factory $CounsellingNoticeAnsweredCopyWith(CounsellingNoticeAnswered value, $Res Function(CounsellingNoticeAnswered) _then) = _$CounsellingNoticeAnsweredCopyWithImpl;
@useResult
$Res call({
 bool accepted
});




}
/// @nodoc
class _$CounsellingNoticeAnsweredCopyWithImpl<$Res>
    implements $CounsellingNoticeAnsweredCopyWith<$Res> {
  _$CounsellingNoticeAnsweredCopyWithImpl(this._self, this._then);

  final CounsellingNoticeAnswered _self;
  final $Res Function(CounsellingNoticeAnswered) _then;

/// Create a copy of CounsellingNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accepted = null,}) {
  return _then(CounsellingNoticeAnswered(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CounsellingNoticeFailed implements CounsellingNotice {
  const CounsellingNoticeFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of CounsellingNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounsellingNoticeFailedCopyWith<CounsellingNoticeFailed> get copyWith => _$CounsellingNoticeFailedCopyWithImpl<CounsellingNoticeFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingNoticeFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CounsellingNotice.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CounsellingNoticeFailedCopyWith<$Res> implements $CounsellingNoticeCopyWith<$Res> {
  factory $CounsellingNoticeFailedCopyWith(CounsellingNoticeFailed value, $Res Function(CounsellingNoticeFailed) _then) = _$CounsellingNoticeFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CounsellingNoticeFailedCopyWithImpl<$Res>
    implements $CounsellingNoticeFailedCopyWith<$Res> {
  _$CounsellingNoticeFailedCopyWithImpl(this._self, this._then);

  final CounsellingNoticeFailed _self;
  final $Res Function(CounsellingNoticeFailed) _then;

/// Create a copy of CounsellingNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CounsellingNoticeFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CounsellingNotice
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
mixin _$CounsellingState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounsellingState()';
}


}

/// @nodoc
class $CounsellingStateCopyWith<$Res>  {
$CounsellingStateCopyWith(CounsellingState _, $Res Function(CounsellingState) __);
}


/// Adds pattern-matching-related methods to [CounsellingState].
extension CounsellingStatePatterns on CounsellingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CounsellingLoading value)?  loading,TResult Function( CounsellingReady value)?  ready,TResult Function( CounsellingFailed value)?  failure,TResult Function( CounsellingRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CounsellingLoading() when loading != null:
return loading(_that);case CounsellingReady() when ready != null:
return ready(_that);case CounsellingFailed() when failure != null:
return failure(_that);case CounsellingRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CounsellingLoading value)  loading,required TResult Function( CounsellingReady value)  ready,required TResult Function( CounsellingFailed value)  failure,required TResult Function( CounsellingRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case CounsellingLoading():
return loading(_that);case CounsellingReady():
return ready(_that);case CounsellingFailed():
return failure(_that);case CounsellingRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CounsellingLoading value)?  loading,TResult? Function( CounsellingReady value)?  ready,TResult? Function( CounsellingFailed value)?  failure,TResult? Function( CounsellingRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case CounsellingLoading() when loading != null:
return loading(_that);case CounsellingReady() when ready != null:
return ready(_that);case CounsellingFailed() when failure != null:
return failure(_that);case CounsellingRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( StudentCounselling counselling,  bool refreshing,  Failure? failure,  int? busyId,  CounsellingNotice? notice,  int noticeSeq)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CounsellingLoading() when loading != null:
return loading();case CounsellingReady() when ready != null:
return ready(_that.counselling,_that.refreshing,_that.failure,_that.busyId,_that.notice,_that.noticeSeq);case CounsellingFailed() when failure != null:
return failure(_that.failure);case CounsellingRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( StudentCounselling counselling,  bool refreshing,  Failure? failure,  int? busyId,  CounsellingNotice? notice,  int noticeSeq)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case CounsellingLoading():
return loading();case CounsellingReady():
return ready(_that.counselling,_that.refreshing,_that.failure,_that.busyId,_that.notice,_that.noticeSeq);case CounsellingFailed():
return failure(_that.failure);case CounsellingRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( StudentCounselling counselling,  bool refreshing,  Failure? failure,  int? busyId,  CounsellingNotice? notice,  int noticeSeq)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case CounsellingLoading() when loading != null:
return loading();case CounsellingReady() when ready != null:
return ready(_that.counselling,_that.refreshing,_that.failure,_that.busyId,_that.notice,_that.noticeSeq);case CounsellingFailed() when failure != null:
return failure(_that.failure);case CounsellingRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class CounsellingLoading implements CounsellingState {
  const CounsellingLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounsellingState.loading()';
}


}




/// @nodoc


class CounsellingReady implements CounsellingState {
  const CounsellingReady({required this.counselling, this.refreshing = false, this.failure, this.busyId, this.notice, this.noticeSeq = 0});
  

 final  StudentCounselling counselling;
@JsonKey() final  bool refreshing;
 final  Failure? failure;
 final  int? busyId;
 final  CounsellingNotice? notice;
@JsonKey() final  int noticeSeq;

/// Create a copy of CounsellingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounsellingReadyCopyWith<CounsellingReady> get copyWith => _$CounsellingReadyCopyWithImpl<CounsellingReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingReady&&(identical(other.counselling, counselling) || other.counselling == counselling)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.busyId, busyId) || other.busyId == busyId)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.noticeSeq, noticeSeq) || other.noticeSeq == noticeSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,counselling,refreshing,failure,busyId,notice,noticeSeq);
}

@override
String toString() {
    return 'CounsellingState.ready(counselling: $counselling, refreshing: $refreshing, failure: $failure, busyId: $busyId, notice: $notice, noticeSeq: $noticeSeq)';
}


}

/// @nodoc
abstract mixin class $CounsellingReadyCopyWith<$Res> implements $CounsellingStateCopyWith<$Res> {
  factory $CounsellingReadyCopyWith(CounsellingReady value, $Res Function(CounsellingReady) _then) = _$CounsellingReadyCopyWithImpl;
@useResult
$Res call({
 StudentCounselling counselling, bool refreshing, Failure? failure, int? busyId, CounsellingNotice? notice, int noticeSeq
});


$StudentCounsellingCopyWith<$Res> get counselling;$FailureCopyWith<$Res>? get failure;$CounsellingNoticeCopyWith<$Res>? get notice;

}
/// @nodoc
class _$CounsellingReadyCopyWithImpl<$Res>
    implements $CounsellingReadyCopyWith<$Res> {
  _$CounsellingReadyCopyWithImpl(this._self, this._then);

  final CounsellingReady _self;
  final $Res Function(CounsellingReady) _then;

/// Create a copy of CounsellingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? counselling = null,Object? refreshing = null,Object? failure = freezed,Object? busyId = freezed,Object? notice = freezed,Object? noticeSeq = null,}) {
  return _then(CounsellingReady(
counselling: null == counselling ? _self.counselling : counselling // ignore: cast_nullable_to_non_nullable
as StudentCounselling,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as int?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as CounsellingNotice?,noticeSeq: null == noticeSeq ? _self.noticeSeq : noticeSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CounsellingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentCounsellingCopyWith<$Res> get counselling {
  
  return $StudentCounsellingCopyWith<$Res>(_self.counselling, (value) {
    return _then(_self.copyWith(counselling: value));
  });
}/// Create a copy of CounsellingState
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
}/// Create a copy of CounsellingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CounsellingNoticeCopyWith<$Res>? get notice {
    if (_self.notice == null) {
    return null;
  }

  return $CounsellingNoticeCopyWith<$Res>(_self.notice!, (value) {
    return _then(_self.copyWith(notice: value));
  });
}
}

/// @nodoc


class CounsellingFailed implements CounsellingState {
  const CounsellingFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of CounsellingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounsellingFailedCopyWith<CounsellingFailed> get copyWith => _$CounsellingFailedCopyWithImpl<CounsellingFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CounsellingState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CounsellingFailedCopyWith<$Res> implements $CounsellingStateCopyWith<$Res> {
  factory $CounsellingFailedCopyWith(CounsellingFailed value, $Res Function(CounsellingFailed) _then) = _$CounsellingFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CounsellingFailedCopyWithImpl<$Res>
    implements $CounsellingFailedCopyWith<$Res> {
  _$CounsellingFailedCopyWithImpl(this._self, this._then);

  final CounsellingFailed _self;
  final $Res Function(CounsellingFailed) _then;

/// Create a copy of CounsellingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CounsellingFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CounsellingState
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


class CounsellingRestricted implements CounsellingState {
  const CounsellingRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of CounsellingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounsellingRestrictedCopyWith<CounsellingRestricted> get copyWith => _$CounsellingRestrictedCopyWithImpl<CounsellingRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounsellingRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'CounsellingState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $CounsellingRestrictedCopyWith<$Res> implements $CounsellingStateCopyWith<$Res> {
  factory $CounsellingRestrictedCopyWith(CounsellingRestricted value, $Res Function(CounsellingRestricted) _then) = _$CounsellingRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$CounsellingRestrictedCopyWithImpl<$Res>
    implements $CounsellingRestrictedCopyWith<$Res> {
  _$CounsellingRestrictedCopyWithImpl(this._self, this._then);

  final CounsellingRestricted _self;
  final $Res Function(CounsellingRestricted) _then;

/// Create a copy of CounsellingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(CounsellingRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of CounsellingState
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
