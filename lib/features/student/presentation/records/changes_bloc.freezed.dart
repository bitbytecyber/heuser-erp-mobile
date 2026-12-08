// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'changes_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChangesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ChangesEvent()';
}


}

/// @nodoc
class $ChangesEventCopyWith<$Res>  {
$ChangesEventCopyWith(ChangesEvent _, $Res Function(ChangesEvent) __);
}


/// Adds pattern-matching-related methods to [ChangesEvent].
extension ChangesEventPatterns on ChangesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChangesStarted value)?  started,TResult Function( ChangesRefreshed value)?  refreshed,TResult Function( ChangesWithdrawRequested value)?  withdrawRequested,TResult Function( ChangesAppealRequested value)?  appealRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChangesStarted() when started != null:
return started(_that);case ChangesRefreshed() when refreshed != null:
return refreshed(_that);case ChangesWithdrawRequested() when withdrawRequested != null:
return withdrawRequested(_that);case ChangesAppealRequested() when appealRequested != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChangesStarted value)  started,required TResult Function( ChangesRefreshed value)  refreshed,required TResult Function( ChangesWithdrawRequested value)  withdrawRequested,required TResult Function( ChangesAppealRequested value)  appealRequested,}){
final _that = this;
switch (_that) {
case ChangesStarted():
return started(_that);case ChangesRefreshed():
return refreshed(_that);case ChangesWithdrawRequested():
return withdrawRequested(_that);case ChangesAppealRequested():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChangesStarted value)?  started,TResult? Function( ChangesRefreshed value)?  refreshed,TResult? Function( ChangesWithdrawRequested value)?  withdrawRequested,TResult? Function( ChangesAppealRequested value)?  appealRequested,}){
final _that = this;
switch (_that) {
case ChangesStarted() when started != null:
return started(_that);case ChangesRefreshed() when refreshed != null:
return refreshed(_that);case ChangesWithdrawRequested() when withdrawRequested != null:
return withdrawRequested(_that);case ChangesAppealRequested() when appealRequested != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( int id)?  withdrawRequested,TResult Function( int id,  String text)?  appealRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChangesStarted() when started != null:
return started();case ChangesRefreshed() when refreshed != null:
return refreshed();case ChangesWithdrawRequested() when withdrawRequested != null:
return withdrawRequested(_that.id);case ChangesAppealRequested() when appealRequested != null:
return appealRequested(_that.id,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( int id)  withdrawRequested,required TResult Function( int id,  String text)  appealRequested,}) {final _that = this;
switch (_that) {
case ChangesStarted():
return started();case ChangesRefreshed():
return refreshed();case ChangesWithdrawRequested():
return withdrawRequested(_that.id);case ChangesAppealRequested():
return appealRequested(_that.id,_that.text);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( int id)?  withdrawRequested,TResult? Function( int id,  String text)?  appealRequested,}) {final _that = this;
switch (_that) {
case ChangesStarted() when started != null:
return started();case ChangesRefreshed() when refreshed != null:
return refreshed();case ChangesWithdrawRequested() when withdrawRequested != null:
return withdrawRequested(_that.id);case ChangesAppealRequested() when appealRequested != null:
return appealRequested(_that.id,_that.text);case _:
  return null;

}
}

}

/// @nodoc


class ChangesStarted implements ChangesEvent {
  const ChangesStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ChangesEvent.started()';
}


}




/// @nodoc


class ChangesRefreshed implements ChangesEvent {
  const ChangesRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ChangesEvent.refreshed()';
}


}




/// @nodoc


class ChangesWithdrawRequested implements ChangesEvent {
  const ChangesWithdrawRequested(this.id);
  

 final  int id;

/// Create a copy of ChangesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangesWithdrawRequestedCopyWith<ChangesWithdrawRequested> get copyWith => _$ChangesWithdrawRequestedCopyWithImpl<ChangesWithdrawRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesWithdrawRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'ChangesEvent.withdrawRequested(id: $id)';
}


}

/// @nodoc
abstract mixin class $ChangesWithdrawRequestedCopyWith<$Res> implements $ChangesEventCopyWith<$Res> {
  factory $ChangesWithdrawRequestedCopyWith(ChangesWithdrawRequested value, $Res Function(ChangesWithdrawRequested) _then) = _$ChangesWithdrawRequestedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$ChangesWithdrawRequestedCopyWithImpl<$Res>
    implements $ChangesWithdrawRequestedCopyWith<$Res> {
  _$ChangesWithdrawRequestedCopyWithImpl(this._self, this._then);

  final ChangesWithdrawRequested _self;
  final $Res Function(ChangesWithdrawRequested) _then;

/// Create a copy of ChangesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(ChangesWithdrawRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ChangesAppealRequested implements ChangesEvent {
  const ChangesAppealRequested(this.id, this.text);
  

 final  int id;
 final  String text;

/// Create a copy of ChangesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangesAppealRequestedCopyWith<ChangesAppealRequested> get copyWith => _$ChangesAppealRequestedCopyWithImpl<ChangesAppealRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesAppealRequested&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,text);
}

@override
String toString() {
    return 'ChangesEvent.appealRequested(id: $id, text: $text)';
}


}

/// @nodoc
abstract mixin class $ChangesAppealRequestedCopyWith<$Res> implements $ChangesEventCopyWith<$Res> {
  factory $ChangesAppealRequestedCopyWith(ChangesAppealRequested value, $Res Function(ChangesAppealRequested) _then) = _$ChangesAppealRequestedCopyWithImpl;
@useResult
$Res call({
 int id, String text
});




}
/// @nodoc
class _$ChangesAppealRequestedCopyWithImpl<$Res>
    implements $ChangesAppealRequestedCopyWith<$Res> {
  _$ChangesAppealRequestedCopyWithImpl(this._self, this._then);

  final ChangesAppealRequested _self;
  final $Res Function(ChangesAppealRequested) _then;

/// Create a copy of ChangesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,}) {
  return _then(ChangesAppealRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ChangesNotice {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesNotice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ChangesNotice()';
}


}

/// @nodoc
class $ChangesNoticeCopyWith<$Res>  {
$ChangesNoticeCopyWith(ChangesNotice _, $Res Function(ChangesNotice) __);
}


/// Adds pattern-matching-related methods to [ChangesNotice].
extension ChangesNoticePatterns on ChangesNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChangesNoticeWithdrawn value)?  withdrawn,TResult Function( ChangesNoticeAppealed value)?  appealed,TResult Function( ChangesNoticeFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChangesNoticeWithdrawn() when withdrawn != null:
return withdrawn(_that);case ChangesNoticeAppealed() when appealed != null:
return appealed(_that);case ChangesNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChangesNoticeWithdrawn value)  withdrawn,required TResult Function( ChangesNoticeAppealed value)  appealed,required TResult Function( ChangesNoticeFailed value)  failed,}){
final _that = this;
switch (_that) {
case ChangesNoticeWithdrawn():
return withdrawn(_that);case ChangesNoticeAppealed():
return appealed(_that);case ChangesNoticeFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChangesNoticeWithdrawn value)?  withdrawn,TResult? Function( ChangesNoticeAppealed value)?  appealed,TResult? Function( ChangesNoticeFailed value)?  failed,}){
final _that = this;
switch (_that) {
case ChangesNoticeWithdrawn() when withdrawn != null:
return withdrawn(_that);case ChangesNoticeAppealed() when appealed != null:
return appealed(_that);case ChangesNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  withdrawn,TResult Function()?  appealed,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChangesNoticeWithdrawn() when withdrawn != null:
return withdrawn();case ChangesNoticeAppealed() when appealed != null:
return appealed();case ChangesNoticeFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  withdrawn,required TResult Function()  appealed,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case ChangesNoticeWithdrawn():
return withdrawn();case ChangesNoticeAppealed():
return appealed();case ChangesNoticeFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  withdrawn,TResult? Function()?  appealed,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case ChangesNoticeWithdrawn() when withdrawn != null:
return withdrawn();case ChangesNoticeAppealed() when appealed != null:
return appealed();case ChangesNoticeFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class ChangesNoticeWithdrawn implements ChangesNotice {
  const ChangesNoticeWithdrawn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesNoticeWithdrawn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ChangesNotice.withdrawn()';
}


}




/// @nodoc


class ChangesNoticeAppealed implements ChangesNotice {
  const ChangesNoticeAppealed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesNoticeAppealed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ChangesNotice.appealed()';
}


}




/// @nodoc


class ChangesNoticeFailed implements ChangesNotice {
  const ChangesNoticeFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of ChangesNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangesNoticeFailedCopyWith<ChangesNoticeFailed> get copyWith => _$ChangesNoticeFailedCopyWithImpl<ChangesNoticeFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesNoticeFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ChangesNotice.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ChangesNoticeFailedCopyWith<$Res> implements $ChangesNoticeCopyWith<$Res> {
  factory $ChangesNoticeFailedCopyWith(ChangesNoticeFailed value, $Res Function(ChangesNoticeFailed) _then) = _$ChangesNoticeFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ChangesNoticeFailedCopyWithImpl<$Res>
    implements $ChangesNoticeFailedCopyWith<$Res> {
  _$ChangesNoticeFailedCopyWithImpl(this._self, this._then);

  final ChangesNoticeFailed _self;
  final $Res Function(ChangesNoticeFailed) _then;

/// Create a copy of ChangesNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ChangesNoticeFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ChangesNotice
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
mixin _$ChangesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ChangesState()';
}


}

/// @nodoc
class $ChangesStateCopyWith<$Res>  {
$ChangesStateCopyWith(ChangesState _, $Res Function(ChangesState) __);
}


/// Adds pattern-matching-related methods to [ChangesState].
extension ChangesStatePatterns on ChangesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChangesLoading value)?  loading,TResult Function( ChangesReady value)?  ready,TResult Function( ChangesFailed value)?  failure,TResult Function( ChangesRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChangesLoading() when loading != null:
return loading(_that);case ChangesReady() when ready != null:
return ready(_that);case ChangesFailed() when failure != null:
return failure(_that);case ChangesRestricted() when restricted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChangesLoading value)  loading,required TResult Function( ChangesReady value)  ready,required TResult Function( ChangesFailed value)  failure,required TResult Function( ChangesRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case ChangesLoading():
return loading(_that);case ChangesReady():
return ready(_that);case ChangesFailed():
return failure(_that);case ChangesRestricted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChangesLoading value)?  loading,TResult? Function( ChangesReady value)?  ready,TResult? Function( ChangesFailed value)?  failure,TResult? Function( ChangesRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case ChangesLoading() when loading != null:
return loading(_that);case ChangesReady() when ready != null:
return ready(_that);case ChangesFailed() when failure != null:
return failure(_that);case ChangesRestricted() when restricted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( SubjectChanges changes,  bool refreshing,  Failure? failure,  int? busyId,  ChangesNotice? notice,  int noticeSeq)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChangesLoading() when loading != null:
return loading();case ChangesReady() when ready != null:
return ready(_that.changes,_that.refreshing,_that.failure,_that.busyId,_that.notice,_that.noticeSeq);case ChangesFailed() when failure != null:
return failure(_that.failure);case ChangesRestricted() when restricted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( SubjectChanges changes,  bool refreshing,  Failure? failure,  int? busyId,  ChangesNotice? notice,  int noticeSeq)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case ChangesLoading():
return loading();case ChangesReady():
return ready(_that.changes,_that.refreshing,_that.failure,_that.busyId,_that.notice,_that.noticeSeq);case ChangesFailed():
return failure(_that.failure);case ChangesRestricted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( SubjectChanges changes,  bool refreshing,  Failure? failure,  int? busyId,  ChangesNotice? notice,  int noticeSeq)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case ChangesLoading() when loading != null:
return loading();case ChangesReady() when ready != null:
return ready(_that.changes,_that.refreshing,_that.failure,_that.busyId,_that.notice,_that.noticeSeq);case ChangesFailed() when failure != null:
return failure(_that.failure);case ChangesRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class ChangesLoading implements ChangesState {
  const ChangesLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ChangesState.loading()';
}


}




/// @nodoc


class ChangesReady implements ChangesState {
  const ChangesReady({required this.changes, this.refreshing = false, this.failure, this.busyId, this.notice, this.noticeSeq = 0});
  

 final  SubjectChanges changes;
@JsonKey() final  bool refreshing;
 final  Failure? failure;
 final  int? busyId;
 final  ChangesNotice? notice;
@JsonKey() final  int noticeSeq;

/// Create a copy of ChangesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangesReadyCopyWith<ChangesReady> get copyWith => _$ChangesReadyCopyWithImpl<ChangesReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesReady&&(identical(other.changes, changes) || other.changes == changes)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.busyId, busyId) || other.busyId == busyId)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.noticeSeq, noticeSeq) || other.noticeSeq == noticeSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,changes,refreshing,failure,busyId,notice,noticeSeq);
}

@override
String toString() {
    return 'ChangesState.ready(changes: $changes, refreshing: $refreshing, failure: $failure, busyId: $busyId, notice: $notice, noticeSeq: $noticeSeq)';
}


}

/// @nodoc
abstract mixin class $ChangesReadyCopyWith<$Res> implements $ChangesStateCopyWith<$Res> {
  factory $ChangesReadyCopyWith(ChangesReady value, $Res Function(ChangesReady) _then) = _$ChangesReadyCopyWithImpl;
@useResult
$Res call({
 SubjectChanges changes, bool refreshing, Failure? failure, int? busyId, ChangesNotice? notice, int noticeSeq
});


$SubjectChangesCopyWith<$Res> get changes;$FailureCopyWith<$Res>? get failure;$ChangesNoticeCopyWith<$Res>? get notice;

}
/// @nodoc
class _$ChangesReadyCopyWithImpl<$Res>
    implements $ChangesReadyCopyWith<$Res> {
  _$ChangesReadyCopyWithImpl(this._self, this._then);

  final ChangesReady _self;
  final $Res Function(ChangesReady) _then;

/// Create a copy of ChangesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? changes = null,Object? refreshing = null,Object? failure = freezed,Object? busyId = freezed,Object? notice = freezed,Object? noticeSeq = null,}) {
  return _then(ChangesReady(
changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as SubjectChanges,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,busyId: freezed == busyId ? _self.busyId : busyId // ignore: cast_nullable_to_non_nullable
as int?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as ChangesNotice?,noticeSeq: null == noticeSeq ? _self.noticeSeq : noticeSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ChangesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubjectChangesCopyWith<$Res> get changes {
  
  return $SubjectChangesCopyWith<$Res>(_self.changes, (value) {
    return _then(_self.copyWith(changes: value));
  });
}/// Create a copy of ChangesState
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
}/// Create a copy of ChangesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChangesNoticeCopyWith<$Res>? get notice {
    if (_self.notice == null) {
    return null;
  }

  return $ChangesNoticeCopyWith<$Res>(_self.notice!, (value) {
    return _then(_self.copyWith(notice: value));
  });
}
}

/// @nodoc


class ChangesFailed implements ChangesState {
  const ChangesFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of ChangesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangesFailedCopyWith<ChangesFailed> get copyWith => _$ChangesFailedCopyWithImpl<ChangesFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ChangesState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ChangesFailedCopyWith<$Res> implements $ChangesStateCopyWith<$Res> {
  factory $ChangesFailedCopyWith(ChangesFailed value, $Res Function(ChangesFailed) _then) = _$ChangesFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ChangesFailedCopyWithImpl<$Res>
    implements $ChangesFailedCopyWith<$Res> {
  _$ChangesFailedCopyWithImpl(this._self, this._then);

  final ChangesFailed _self;
  final $Res Function(ChangesFailed) _then;

/// Create a copy of ChangesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ChangesFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ChangesState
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


class ChangesRestricted implements ChangesState {
  const ChangesRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of ChangesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangesRestrictedCopyWith<ChangesRestricted> get copyWith => _$ChangesRestrictedCopyWithImpl<ChangesRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'ChangesState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $ChangesRestrictedCopyWith<$Res> implements $ChangesStateCopyWith<$Res> {
  factory $ChangesRestrictedCopyWith(ChangesRestricted value, $Res Function(ChangesRestricted) _then) = _$ChangesRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$ChangesRestrictedCopyWithImpl<$Res>
    implements $ChangesRestrictedCopyWith<$Res> {
  _$ChangesRestrictedCopyWithImpl(this._self, this._then);

  final ChangesRestricted _self;
  final $Res Function(ChangesRestricted) _then;

/// Create a copy of ChangesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(ChangesRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of ChangesState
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
