// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crp_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrpEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CrpEvent()';
}


}

/// @nodoc
class $CrpEventCopyWith<$Res>  {
$CrpEventCopyWith(CrpEvent _, $Res Function(CrpEvent) __);
}


/// Adds pattern-matching-related methods to [CrpEvent].
extension CrpEventPatterns on CrpEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CrpStarted value)?  started,TResult Function( CrpRefreshed value)?  refreshed,TResult Function( CrpLeaveRequested value)?  leaveRequested,TResult Function( CrpAppealRequested value)?  appealRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CrpStarted() when started != null:
return started(_that);case CrpRefreshed() when refreshed != null:
return refreshed(_that);case CrpLeaveRequested() when leaveRequested != null:
return leaveRequested(_that);case CrpAppealRequested() when appealRequested != null:
return appealRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CrpStarted value)  started,required TResult Function( CrpRefreshed value)  refreshed,required TResult Function( CrpLeaveRequested value)  leaveRequested,required TResult Function( CrpAppealRequested value)  appealRequested,}){
final _that = this;
switch (_that) {
case CrpStarted():
return started(_that);case CrpRefreshed():
return refreshed(_that);case CrpLeaveRequested():
return leaveRequested(_that);case CrpAppealRequested():
return appealRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CrpStarted value)?  started,TResult? Function( CrpRefreshed value)?  refreshed,TResult? Function( CrpLeaveRequested value)?  leaveRequested,TResult? Function( CrpAppealRequested value)?  appealRequested,}){
final _that = this;
switch (_that) {
case CrpStarted() when started != null:
return started(_that);case CrpRefreshed() when refreshed != null:
return refreshed(_that);case CrpLeaveRequested() when leaveRequested != null:
return leaveRequested(_that);case CrpAppealRequested() when appealRequested != null:
return appealRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( int membership)?  leaveRequested,TResult Function( int withdrawal,  String grounds)?  appealRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CrpStarted() when started != null:
return started();case CrpRefreshed() when refreshed != null:
return refreshed();case CrpLeaveRequested() when leaveRequested != null:
return leaveRequested(_that.membership);case CrpAppealRequested() when appealRequested != null:
return appealRequested(_that.withdrawal,_that.grounds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( int membership)  leaveRequested,required TResult Function( int withdrawal,  String grounds)  appealRequested,}) {final _that = this;
switch (_that) {
case CrpStarted():
return started();case CrpRefreshed():
return refreshed();case CrpLeaveRequested():
return leaveRequested(_that.membership);case CrpAppealRequested():
return appealRequested(_that.withdrawal,_that.grounds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( int membership)?  leaveRequested,TResult? Function( int withdrawal,  String grounds)?  appealRequested,}) {final _that = this;
switch (_that) {
case CrpStarted() when started != null:
return started();case CrpRefreshed() when refreshed != null:
return refreshed();case CrpLeaveRequested() when leaveRequested != null:
return leaveRequested(_that.membership);case CrpAppealRequested() when appealRequested != null:
return appealRequested(_that.withdrawal,_that.grounds);case _:
  return null;

}
}

}

/// @nodoc


class CrpStarted implements CrpEvent {
  const CrpStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CrpEvent.started()';
}


}




/// @nodoc


class CrpRefreshed implements CrpEvent {
  const CrpRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CrpEvent.refreshed()';
}


}




/// @nodoc


class CrpLeaveRequested implements CrpEvent {
  const CrpLeaveRequested(this.membership);
  

 final  int membership;

/// Create a copy of CrpEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpLeaveRequestedCopyWith<CrpLeaveRequested> get copyWith => _$CrpLeaveRequestedCopyWithImpl<CrpLeaveRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpLeaveRequested&&(identical(other.membership, membership) || other.membership == membership));
}


@override
int get hashCode {
    return Object.hash(runtimeType,membership);
}

@override
String toString() {
    return 'CrpEvent.leaveRequested(membership: $membership)';
}


}

/// @nodoc
abstract mixin class $CrpLeaveRequestedCopyWith<$Res> implements $CrpEventCopyWith<$Res> {
  factory $CrpLeaveRequestedCopyWith(CrpLeaveRequested value, $Res Function(CrpLeaveRequested) _then) = _$CrpLeaveRequestedCopyWithImpl;
@useResult
$Res call({
 int membership
});




}
/// @nodoc
class _$CrpLeaveRequestedCopyWithImpl<$Res>
    implements $CrpLeaveRequestedCopyWith<$Res> {
  _$CrpLeaveRequestedCopyWithImpl(this._self, this._then);

  final CrpLeaveRequested _self;
  final $Res Function(CrpLeaveRequested) _then;

/// Create a copy of CrpEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? membership = null,}) {
  return _then(CrpLeaveRequested(
null == membership ? _self.membership : membership // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CrpAppealRequested implements CrpEvent {
  const CrpAppealRequested(this.withdrawal, this.grounds);
  

 final  int withdrawal;
 final  String grounds;

/// Create a copy of CrpEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpAppealRequestedCopyWith<CrpAppealRequested> get copyWith => _$CrpAppealRequestedCopyWithImpl<CrpAppealRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpAppealRequested&&(identical(other.withdrawal, withdrawal) || other.withdrawal == withdrawal)&&(identical(other.grounds, grounds) || other.grounds == grounds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,withdrawal,grounds);
}

@override
String toString() {
    return 'CrpEvent.appealRequested(withdrawal: $withdrawal, grounds: $grounds)';
}


}

/// @nodoc
abstract mixin class $CrpAppealRequestedCopyWith<$Res> implements $CrpEventCopyWith<$Res> {
  factory $CrpAppealRequestedCopyWith(CrpAppealRequested value, $Res Function(CrpAppealRequested) _then) = _$CrpAppealRequestedCopyWithImpl;
@useResult
$Res call({
 int withdrawal, String grounds
});




}
/// @nodoc
class _$CrpAppealRequestedCopyWithImpl<$Res>
    implements $CrpAppealRequestedCopyWith<$Res> {
  _$CrpAppealRequestedCopyWithImpl(this._self, this._then);

  final CrpAppealRequested _self;
  final $Res Function(CrpAppealRequested) _then;

/// Create a copy of CrpEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? withdrawal = null,Object? grounds = null,}) {
  return _then(CrpAppealRequested(
null == withdrawal ? _self.withdrawal : withdrawal // ignore: cast_nullable_to_non_nullable
as int,null == grounds ? _self.grounds : grounds // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CrpNotice {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpNotice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CrpNotice()';
}


}

/// @nodoc
class $CrpNoticeCopyWith<$Res>  {
$CrpNoticeCopyWith(CrpNotice _, $Res Function(CrpNotice) __);
}


/// Adds pattern-matching-related methods to [CrpNotice].
extension CrpNoticePatterns on CrpNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CrpNoticeLeft value)?  left,TResult Function( CrpNoticeAppealed value)?  appealed,TResult Function( CrpNoticeFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CrpNoticeLeft() when left != null:
return left(_that);case CrpNoticeAppealed() when appealed != null:
return appealed(_that);case CrpNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CrpNoticeLeft value)  left,required TResult Function( CrpNoticeAppealed value)  appealed,required TResult Function( CrpNoticeFailed value)  failed,}){
final _that = this;
switch (_that) {
case CrpNoticeLeft():
return left(_that);case CrpNoticeAppealed():
return appealed(_that);case CrpNoticeFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CrpNoticeLeft value)?  left,TResult? Function( CrpNoticeAppealed value)?  appealed,TResult? Function( CrpNoticeFailed value)?  failed,}){
final _that = this;
switch (_that) {
case CrpNoticeLeft() when left != null:
return left(_that);case CrpNoticeAppealed() when appealed != null:
return appealed(_that);case CrpNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String crp)?  left,TResult Function()?  appealed,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CrpNoticeLeft() when left != null:
return left(_that.crp);case CrpNoticeAppealed() when appealed != null:
return appealed();case CrpNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String crp)  left,required TResult Function()  appealed,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case CrpNoticeLeft():
return left(_that.crp);case CrpNoticeAppealed():
return appealed();case CrpNoticeFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String crp)?  left,TResult? Function()?  appealed,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case CrpNoticeLeft() when left != null:
return left(_that.crp);case CrpNoticeAppealed() when appealed != null:
return appealed();case CrpNoticeFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class CrpNoticeLeft implements CrpNotice {
  const CrpNoticeLeft(this.crp);
  

 final  String crp;

/// Create a copy of CrpNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpNoticeLeftCopyWith<CrpNoticeLeft> get copyWith => _$CrpNoticeLeftCopyWithImpl<CrpNoticeLeft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpNoticeLeft&&(identical(other.crp, crp) || other.crp == crp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,crp);
}

@override
String toString() {
    return 'CrpNotice.left(crp: $crp)';
}


}

/// @nodoc
abstract mixin class $CrpNoticeLeftCopyWith<$Res> implements $CrpNoticeCopyWith<$Res> {
  factory $CrpNoticeLeftCopyWith(CrpNoticeLeft value, $Res Function(CrpNoticeLeft) _then) = _$CrpNoticeLeftCopyWithImpl;
@useResult
$Res call({
 String crp
});




}
/// @nodoc
class _$CrpNoticeLeftCopyWithImpl<$Res>
    implements $CrpNoticeLeftCopyWith<$Res> {
  _$CrpNoticeLeftCopyWithImpl(this._self, this._then);

  final CrpNoticeLeft _self;
  final $Res Function(CrpNoticeLeft) _then;

/// Create a copy of CrpNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? crp = null,}) {
  return _then(CrpNoticeLeft(
null == crp ? _self.crp : crp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CrpNoticeAppealed implements CrpNotice {
  const CrpNoticeAppealed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpNoticeAppealed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CrpNotice.appealed()';
}


}




/// @nodoc


class CrpNoticeFailed implements CrpNotice {
  const CrpNoticeFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of CrpNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpNoticeFailedCopyWith<CrpNoticeFailed> get copyWith => _$CrpNoticeFailedCopyWithImpl<CrpNoticeFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpNoticeFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CrpNotice.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CrpNoticeFailedCopyWith<$Res> implements $CrpNoticeCopyWith<$Res> {
  factory $CrpNoticeFailedCopyWith(CrpNoticeFailed value, $Res Function(CrpNoticeFailed) _then) = _$CrpNoticeFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CrpNoticeFailedCopyWithImpl<$Res>
    implements $CrpNoticeFailedCopyWith<$Res> {
  _$CrpNoticeFailedCopyWithImpl(this._self, this._then);

  final CrpNoticeFailed _self;
  final $Res Function(CrpNoticeFailed) _then;

/// Create a copy of CrpNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CrpNoticeFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CrpNotice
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
mixin _$CrpState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CrpState()';
}


}

/// @nodoc
class $CrpStateCopyWith<$Res>  {
$CrpStateCopyWith(CrpState _, $Res Function(CrpState) __);
}


/// Adds pattern-matching-related methods to [CrpState].
extension CrpStatePatterns on CrpState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CrpLoading value)?  loading,TResult Function( CrpReady value)?  ready,TResult Function( CrpFailed value)?  failure,TResult Function( CrpRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CrpLoading() when loading != null:
return loading(_that);case CrpReady() when ready != null:
return ready(_that);case CrpFailed() when failure != null:
return failure(_that);case CrpRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CrpLoading value)  loading,required TResult Function( CrpReady value)  ready,required TResult Function( CrpFailed value)  failure,required TResult Function( CrpRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case CrpLoading():
return loading(_that);case CrpReady():
return ready(_that);case CrpFailed():
return failure(_that);case CrpRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CrpLoading value)?  loading,TResult? Function( CrpReady value)?  ready,TResult? Function( CrpFailed value)?  failure,TResult? Function( CrpRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case CrpLoading() when loading != null:
return loading(_that);case CrpReady() when ready != null:
return ready(_that);case CrpFailed() when failure != null:
return failure(_that);case CrpRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( StudentCrp crp,  bool refreshing,  Failure? failure,  String? busyKey,  CrpNotice? notice,  int noticeSeq)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CrpLoading() when loading != null:
return loading();case CrpReady() when ready != null:
return ready(_that.crp,_that.refreshing,_that.failure,_that.busyKey,_that.notice,_that.noticeSeq);case CrpFailed() when failure != null:
return failure(_that.failure);case CrpRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( StudentCrp crp,  bool refreshing,  Failure? failure,  String? busyKey,  CrpNotice? notice,  int noticeSeq)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case CrpLoading():
return loading();case CrpReady():
return ready(_that.crp,_that.refreshing,_that.failure,_that.busyKey,_that.notice,_that.noticeSeq);case CrpFailed():
return failure(_that.failure);case CrpRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( StudentCrp crp,  bool refreshing,  Failure? failure,  String? busyKey,  CrpNotice? notice,  int noticeSeq)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case CrpLoading() when loading != null:
return loading();case CrpReady() when ready != null:
return ready(_that.crp,_that.refreshing,_that.failure,_that.busyKey,_that.notice,_that.noticeSeq);case CrpFailed() when failure != null:
return failure(_that.failure);case CrpRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class CrpLoading implements CrpState {
  const CrpLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CrpState.loading()';
}


}




/// @nodoc


class CrpReady implements CrpState {
  const CrpReady({required this.crp, this.refreshing = false, this.failure, this.busyKey, this.notice, this.noticeSeq = 0});
  

 final  StudentCrp crp;
@JsonKey() final  bool refreshing;
 final  Failure? failure;
 final  String? busyKey;
 final  CrpNotice? notice;
@JsonKey() final  int noticeSeq;

/// Create a copy of CrpState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpReadyCopyWith<CrpReady> get copyWith => _$CrpReadyCopyWithImpl<CrpReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpReady&&(identical(other.crp, crp) || other.crp == crp)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.busyKey, busyKey) || other.busyKey == busyKey)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.noticeSeq, noticeSeq) || other.noticeSeq == noticeSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,crp,refreshing,failure,busyKey,notice,noticeSeq);
}

@override
String toString() {
    return 'CrpState.ready(crp: $crp, refreshing: $refreshing, failure: $failure, busyKey: $busyKey, notice: $notice, noticeSeq: $noticeSeq)';
}


}

/// @nodoc
abstract mixin class $CrpReadyCopyWith<$Res> implements $CrpStateCopyWith<$Res> {
  factory $CrpReadyCopyWith(CrpReady value, $Res Function(CrpReady) _then) = _$CrpReadyCopyWithImpl;
@useResult
$Res call({
 StudentCrp crp, bool refreshing, Failure? failure, String? busyKey, CrpNotice? notice, int noticeSeq
});


$StudentCrpCopyWith<$Res> get crp;$FailureCopyWith<$Res>? get failure;$CrpNoticeCopyWith<$Res>? get notice;

}
/// @nodoc
class _$CrpReadyCopyWithImpl<$Res>
    implements $CrpReadyCopyWith<$Res> {
  _$CrpReadyCopyWithImpl(this._self, this._then);

  final CrpReady _self;
  final $Res Function(CrpReady) _then;

/// Create a copy of CrpState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? crp = null,Object? refreshing = null,Object? failure = freezed,Object? busyKey = freezed,Object? notice = freezed,Object? noticeSeq = null,}) {
  return _then(CrpReady(
crp: null == crp ? _self.crp : crp // ignore: cast_nullable_to_non_nullable
as StudentCrp,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,busyKey: freezed == busyKey ? _self.busyKey : busyKey // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as CrpNotice?,noticeSeq: null == noticeSeq ? _self.noticeSeq : noticeSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CrpState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentCrpCopyWith<$Res> get crp {
  
  return $StudentCrpCopyWith<$Res>(_self.crp, (value) {
    return _then(_self.copyWith(crp: value));
  });
}/// Create a copy of CrpState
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
}/// Create a copy of CrpState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrpNoticeCopyWith<$Res>? get notice {
    if (_self.notice == null) {
    return null;
  }

  return $CrpNoticeCopyWith<$Res>(_self.notice!, (value) {
    return _then(_self.copyWith(notice: value));
  });
}
}

/// @nodoc


class CrpFailed implements CrpState {
  const CrpFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of CrpState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpFailedCopyWith<CrpFailed> get copyWith => _$CrpFailedCopyWithImpl<CrpFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CrpState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CrpFailedCopyWith<$Res> implements $CrpStateCopyWith<$Res> {
  factory $CrpFailedCopyWith(CrpFailed value, $Res Function(CrpFailed) _then) = _$CrpFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CrpFailedCopyWithImpl<$Res>
    implements $CrpFailedCopyWith<$Res> {
  _$CrpFailedCopyWithImpl(this._self, this._then);

  final CrpFailed _self;
  final $Res Function(CrpFailed) _then;

/// Create a copy of CrpState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CrpFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CrpState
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


class CrpRestricted implements CrpState {
  const CrpRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of CrpState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrpRestrictedCopyWith<CrpRestricted> get copyWith => _$CrpRestrictedCopyWithImpl<CrpRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CrpRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'CrpState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $CrpRestrictedCopyWith<$Res> implements $CrpStateCopyWith<$Res> {
  factory $CrpRestrictedCopyWith(CrpRestricted value, $Res Function(CrpRestricted) _then) = _$CrpRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$CrpRestrictedCopyWithImpl<$Res>
    implements $CrpRestrictedCopyWith<$Res> {
  _$CrpRestrictedCopyWithImpl(this._self, this._then);

  final CrpRestricted _self;
  final $Res Function(CrpRestricted) _then;

/// Create a copy of CrpState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(CrpRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of CrpState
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
