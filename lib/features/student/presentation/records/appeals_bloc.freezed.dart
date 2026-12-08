// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appeals_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppealsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppealsEvent()';
}


}

/// @nodoc
class $AppealsEventCopyWith<$Res>  {
$AppealsEventCopyWith(AppealsEvent _, $Res Function(AppealsEvent) __);
}


/// Adds pattern-matching-related methods to [AppealsEvent].
extension AppealsEventPatterns on AppealsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppealsStarted value)?  started,TResult Function( AppealsRefreshed value)?  refreshed,TResult Function( AppealsFileRequested value)?  fileRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppealsStarted() when started != null:
return started(_that);case AppealsRefreshed() when refreshed != null:
return refreshed(_that);case AppealsFileRequested() when fileRequested != null:
return fileRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppealsStarted value)  started,required TResult Function( AppealsRefreshed value)  refreshed,required TResult Function( AppealsFileRequested value)  fileRequested,}){
final _that = this;
switch (_that) {
case AppealsStarted():
return started(_that);case AppealsRefreshed():
return refreshed(_that);case AppealsFileRequested():
return fileRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppealsStarted value)?  started,TResult? Function( AppealsRefreshed value)?  refreshed,TResult? Function( AppealsFileRequested value)?  fileRequested,}){
final _that = this;
switch (_that) {
case AppealsStarted() when started != null:
return started(_that);case AppealsRefreshed() when refreshed != null:
return refreshed(_that);case AppealsFileRequested() when fileRequested != null:
return fileRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( Appealable item,  String grounds)?  fileRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppealsStarted() when started != null:
return started();case AppealsRefreshed() when refreshed != null:
return refreshed();case AppealsFileRequested() when fileRequested != null:
return fileRequested(_that.item,_that.grounds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( Appealable item,  String grounds)  fileRequested,}) {final _that = this;
switch (_that) {
case AppealsStarted():
return started();case AppealsRefreshed():
return refreshed();case AppealsFileRequested():
return fileRequested(_that.item,_that.grounds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( Appealable item,  String grounds)?  fileRequested,}) {final _that = this;
switch (_that) {
case AppealsStarted() when started != null:
return started();case AppealsRefreshed() when refreshed != null:
return refreshed();case AppealsFileRequested() when fileRequested != null:
return fileRequested(_that.item,_that.grounds);case _:
  return null;

}
}

}

/// @nodoc


class AppealsStarted implements AppealsEvent {
  const AppealsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppealsEvent.started()';
}


}




/// @nodoc


class AppealsRefreshed implements AppealsEvent {
  const AppealsRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppealsEvent.refreshed()';
}


}




/// @nodoc


class AppealsFileRequested implements AppealsEvent {
  const AppealsFileRequested(this.item, this.grounds);
  

 final  Appealable item;
 final  String grounds;

/// Create a copy of AppealsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppealsFileRequestedCopyWith<AppealsFileRequested> get copyWith => _$AppealsFileRequestedCopyWithImpl<AppealsFileRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsFileRequested&&(identical(other.item, item) || other.item == item)&&(identical(other.grounds, grounds) || other.grounds == grounds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,grounds);
}

@override
String toString() {
    return 'AppealsEvent.fileRequested(item: $item, grounds: $grounds)';
}


}

/// @nodoc
abstract mixin class $AppealsFileRequestedCopyWith<$Res> implements $AppealsEventCopyWith<$Res> {
  factory $AppealsFileRequestedCopyWith(AppealsFileRequested value, $Res Function(AppealsFileRequested) _then) = _$AppealsFileRequestedCopyWithImpl;
@useResult
$Res call({
 Appealable item, String grounds
});


$AppealableCopyWith<$Res> get item;

}
/// @nodoc
class _$AppealsFileRequestedCopyWithImpl<$Res>
    implements $AppealsFileRequestedCopyWith<$Res> {
  _$AppealsFileRequestedCopyWithImpl(this._self, this._then);

  final AppealsFileRequested _self;
  final $Res Function(AppealsFileRequested) _then;

/// Create a copy of AppealsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,Object? grounds = null,}) {
  return _then(AppealsFileRequested(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Appealable,null == grounds ? _self.grounds : grounds // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of AppealsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppealableCopyWith<$Res> get item {
  
  return $AppealableCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc
mixin _$AppealsNotice {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsNotice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppealsNotice()';
}


}

/// @nodoc
class $AppealsNoticeCopyWith<$Res>  {
$AppealsNoticeCopyWith(AppealsNotice _, $Res Function(AppealsNotice) __);
}


/// Adds pattern-matching-related methods to [AppealsNotice].
extension AppealsNoticePatterns on AppealsNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppealsNoticeFiled value)?  filed,TResult Function( AppealsNoticeFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppealsNoticeFiled() when filed != null:
return filed(_that);case AppealsNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppealsNoticeFiled value)  filed,required TResult Function( AppealsNoticeFailed value)  failed,}){
final _that = this;
switch (_that) {
case AppealsNoticeFiled():
return filed(_that);case AppealsNoticeFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppealsNoticeFiled value)?  filed,TResult? Function( AppealsNoticeFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AppealsNoticeFiled() when filed != null:
return filed(_that);case AppealsNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AppealRow appeal)?  filed,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppealsNoticeFiled() when filed != null:
return filed(_that.appeal);case AppealsNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AppealRow appeal)  filed,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case AppealsNoticeFiled():
return filed(_that.appeal);case AppealsNoticeFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AppealRow appeal)?  filed,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case AppealsNoticeFiled() when filed != null:
return filed(_that.appeal);case AppealsNoticeFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AppealsNoticeFiled implements AppealsNotice {
  const AppealsNoticeFiled(this.appeal);
  

 final  AppealRow appeal;

/// Create a copy of AppealsNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppealsNoticeFiledCopyWith<AppealsNoticeFiled> get copyWith => _$AppealsNoticeFiledCopyWithImpl<AppealsNoticeFiled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsNoticeFiled&&(identical(other.appeal, appeal) || other.appeal == appeal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appeal);
}

@override
String toString() {
    return 'AppealsNotice.filed(appeal: $appeal)';
}


}

/// @nodoc
abstract mixin class $AppealsNoticeFiledCopyWith<$Res> implements $AppealsNoticeCopyWith<$Res> {
  factory $AppealsNoticeFiledCopyWith(AppealsNoticeFiled value, $Res Function(AppealsNoticeFiled) _then) = _$AppealsNoticeFiledCopyWithImpl;
@useResult
$Res call({
 AppealRow appeal
});


$AppealRowCopyWith<$Res> get appeal;

}
/// @nodoc
class _$AppealsNoticeFiledCopyWithImpl<$Res>
    implements $AppealsNoticeFiledCopyWith<$Res> {
  _$AppealsNoticeFiledCopyWithImpl(this._self, this._then);

  final AppealsNoticeFiled _self;
  final $Res Function(AppealsNoticeFiled) _then;

/// Create a copy of AppealsNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? appeal = null,}) {
  return _then(AppealsNoticeFiled(
null == appeal ? _self.appeal : appeal // ignore: cast_nullable_to_non_nullable
as AppealRow,
  ));
}

/// Create a copy of AppealsNotice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppealRowCopyWith<$Res> get appeal {
  
  return $AppealRowCopyWith<$Res>(_self.appeal, (value) {
    return _then(_self.copyWith(appeal: value));
  });
}
}

/// @nodoc


class AppealsNoticeFailed implements AppealsNotice {
  const AppealsNoticeFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of AppealsNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppealsNoticeFailedCopyWith<AppealsNoticeFailed> get copyWith => _$AppealsNoticeFailedCopyWithImpl<AppealsNoticeFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsNoticeFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AppealsNotice.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AppealsNoticeFailedCopyWith<$Res> implements $AppealsNoticeCopyWith<$Res> {
  factory $AppealsNoticeFailedCopyWith(AppealsNoticeFailed value, $Res Function(AppealsNoticeFailed) _then) = _$AppealsNoticeFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AppealsNoticeFailedCopyWithImpl<$Res>
    implements $AppealsNoticeFailedCopyWith<$Res> {
  _$AppealsNoticeFailedCopyWithImpl(this._self, this._then);

  final AppealsNoticeFailed _self;
  final $Res Function(AppealsNoticeFailed) _then;

/// Create a copy of AppealsNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AppealsNoticeFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AppealsNotice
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
mixin _$AppealsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppealsState()';
}


}

/// @nodoc
class $AppealsStateCopyWith<$Res>  {
$AppealsStateCopyWith(AppealsState _, $Res Function(AppealsState) __);
}


/// Adds pattern-matching-related methods to [AppealsState].
extension AppealsStatePatterns on AppealsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppealsLoading value)?  loading,TResult Function( AppealsReady value)?  ready,TResult Function( AppealsFailed value)?  failure,TResult Function( AppealsRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppealsLoading() when loading != null:
return loading(_that);case AppealsReady() when ready != null:
return ready(_that);case AppealsFailed() when failure != null:
return failure(_that);case AppealsRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppealsLoading value)  loading,required TResult Function( AppealsReady value)  ready,required TResult Function( AppealsFailed value)  failure,required TResult Function( AppealsRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case AppealsLoading():
return loading(_that);case AppealsReady():
return ready(_that);case AppealsFailed():
return failure(_that);case AppealsRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppealsLoading value)?  loading,TResult? Function( AppealsReady value)?  ready,TResult? Function( AppealsFailed value)?  failure,TResult? Function( AppealsRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case AppealsLoading() when loading != null:
return loading(_that);case AppealsReady() when ready != null:
return ready(_that);case AppealsFailed() when failure != null:
return failure(_that);case AppealsRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( StudentAppeals appeals,  bool refreshing,  Failure? failure,  String? busyKey,  AppealsNotice? notice,  int noticeSeq)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppealsLoading() when loading != null:
return loading();case AppealsReady() when ready != null:
return ready(_that.appeals,_that.refreshing,_that.failure,_that.busyKey,_that.notice,_that.noticeSeq);case AppealsFailed() when failure != null:
return failure(_that.failure);case AppealsRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( StudentAppeals appeals,  bool refreshing,  Failure? failure,  String? busyKey,  AppealsNotice? notice,  int noticeSeq)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case AppealsLoading():
return loading();case AppealsReady():
return ready(_that.appeals,_that.refreshing,_that.failure,_that.busyKey,_that.notice,_that.noticeSeq);case AppealsFailed():
return failure(_that.failure);case AppealsRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( StudentAppeals appeals,  bool refreshing,  Failure? failure,  String? busyKey,  AppealsNotice? notice,  int noticeSeq)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case AppealsLoading() when loading != null:
return loading();case AppealsReady() when ready != null:
return ready(_that.appeals,_that.refreshing,_that.failure,_that.busyKey,_that.notice,_that.noticeSeq);case AppealsFailed() when failure != null:
return failure(_that.failure);case AppealsRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class AppealsLoading implements AppealsState {
  const AppealsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppealsState.loading()';
}


}




/// @nodoc


class AppealsReady implements AppealsState {
  const AppealsReady({required this.appeals, this.refreshing = false, this.failure, this.busyKey, this.notice, this.noticeSeq = 0});
  

 final  StudentAppeals appeals;
@JsonKey() final  bool refreshing;
 final  Failure? failure;
 final  String? busyKey;
 final  AppealsNotice? notice;
@JsonKey() final  int noticeSeq;

/// Create a copy of AppealsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppealsReadyCopyWith<AppealsReady> get copyWith => _$AppealsReadyCopyWithImpl<AppealsReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsReady&&(identical(other.appeals, appeals) || other.appeals == appeals)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.busyKey, busyKey) || other.busyKey == busyKey)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.noticeSeq, noticeSeq) || other.noticeSeq == noticeSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appeals,refreshing,failure,busyKey,notice,noticeSeq);
}

@override
String toString() {
    return 'AppealsState.ready(appeals: $appeals, refreshing: $refreshing, failure: $failure, busyKey: $busyKey, notice: $notice, noticeSeq: $noticeSeq)';
}


}

/// @nodoc
abstract mixin class $AppealsReadyCopyWith<$Res> implements $AppealsStateCopyWith<$Res> {
  factory $AppealsReadyCopyWith(AppealsReady value, $Res Function(AppealsReady) _then) = _$AppealsReadyCopyWithImpl;
@useResult
$Res call({
 StudentAppeals appeals, bool refreshing, Failure? failure, String? busyKey, AppealsNotice? notice, int noticeSeq
});


$StudentAppealsCopyWith<$Res> get appeals;$FailureCopyWith<$Res>? get failure;$AppealsNoticeCopyWith<$Res>? get notice;

}
/// @nodoc
class _$AppealsReadyCopyWithImpl<$Res>
    implements $AppealsReadyCopyWith<$Res> {
  _$AppealsReadyCopyWithImpl(this._self, this._then);

  final AppealsReady _self;
  final $Res Function(AppealsReady) _then;

/// Create a copy of AppealsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? appeals = null,Object? refreshing = null,Object? failure = freezed,Object? busyKey = freezed,Object? notice = freezed,Object? noticeSeq = null,}) {
  return _then(AppealsReady(
appeals: null == appeals ? _self.appeals : appeals // ignore: cast_nullable_to_non_nullable
as StudentAppeals,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,busyKey: freezed == busyKey ? _self.busyKey : busyKey // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as AppealsNotice?,noticeSeq: null == noticeSeq ? _self.noticeSeq : noticeSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AppealsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentAppealsCopyWith<$Res> get appeals {
  
  return $StudentAppealsCopyWith<$Res>(_self.appeals, (value) {
    return _then(_self.copyWith(appeals: value));
  });
}/// Create a copy of AppealsState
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
}/// Create a copy of AppealsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppealsNoticeCopyWith<$Res>? get notice {
    if (_self.notice == null) {
    return null;
  }

  return $AppealsNoticeCopyWith<$Res>(_self.notice!, (value) {
    return _then(_self.copyWith(notice: value));
  });
}
}

/// @nodoc


class AppealsFailed implements AppealsState {
  const AppealsFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of AppealsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppealsFailedCopyWith<AppealsFailed> get copyWith => _$AppealsFailedCopyWithImpl<AppealsFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AppealsState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AppealsFailedCopyWith<$Res> implements $AppealsStateCopyWith<$Res> {
  factory $AppealsFailedCopyWith(AppealsFailed value, $Res Function(AppealsFailed) _then) = _$AppealsFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AppealsFailedCopyWithImpl<$Res>
    implements $AppealsFailedCopyWith<$Res> {
  _$AppealsFailedCopyWithImpl(this._self, this._then);

  final AppealsFailed _self;
  final $Res Function(AppealsFailed) _then;

/// Create a copy of AppealsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AppealsFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AppealsState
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


class AppealsRestricted implements AppealsState {
  const AppealsRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of AppealsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppealsRestrictedCopyWith<AppealsRestricted> get copyWith => _$AppealsRestrictedCopyWithImpl<AppealsRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppealsRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'AppealsState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $AppealsRestrictedCopyWith<$Res> implements $AppealsStateCopyWith<$Res> {
  factory $AppealsRestrictedCopyWith(AppealsRestricted value, $Res Function(AppealsRestricted) _then) = _$AppealsRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$AppealsRestrictedCopyWithImpl<$Res>
    implements $AppealsRestrictedCopyWith<$Res> {
  _$AppealsRestrictedCopyWithImpl(this._self, this._then);

  final AppealsRestricted _self;
  final $Res Function(AppealsRestricted) _then;

/// Create a copy of AppealsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(AppealsRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of AppealsState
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
