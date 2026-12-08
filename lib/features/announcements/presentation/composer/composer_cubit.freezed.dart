// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'composer_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComposerState {

 AnnouncementDraft get draft; bool get checked; ComposerBusy? get busy; Failure? get failure; Announcement? get saved; Announcement? get sent;
/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComposerStateCopyWith<ComposerState> get copyWith => _$ComposerStateCopyWithImpl<ComposerState>(this as ComposerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComposerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComposerState&&(identical(other.draft, _this.draft) || other.draft == _this.draft)&&(identical(other.checked, _this.checked) || other.checked == _this.checked)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.sent, _this.sent) || other.sent == _this.sent));
}


@override
int get hashCode {
  final _this = this as ComposerState;
  return Object.hash(runtimeType,_this.draft,_this.checked,_this.busy,_this.failure,_this.saved,_this.sent);
}

@override
String toString() {
  final _this = this as ComposerState;
  return 'ComposerState(draft: ${_this.draft}, checked: ${_this.checked}, busy: ${_this.busy}, failure: ${_this.failure}, saved: ${_this.saved}, sent: ${_this.sent})';
}


}

/// @nodoc
abstract mixin class $ComposerStateCopyWith<$Res>  {
  factory $ComposerStateCopyWith(ComposerState value, $Res Function(ComposerState) _then) = _$ComposerStateCopyWithImpl;
@useResult
$Res call({
 AnnouncementDraft draft, bool checked, ComposerBusy? busy, Failure? failure, Announcement? saved, Announcement? sent
});


$AnnouncementDraftCopyWith<$Res> get draft;$FailureCopyWith<$Res>? get failure;$AnnouncementCopyWith<$Res>? get saved;$AnnouncementCopyWith<$Res>? get sent;

}
/// @nodoc
class _$ComposerStateCopyWithImpl<$Res>
    implements $ComposerStateCopyWith<$Res> {
  _$ComposerStateCopyWithImpl(this._self, this._then);

  final ComposerState _self;
  final $Res Function(ComposerState) _then;

/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? checked = null,Object? busy = freezed,Object? failure = freezed,Object? saved = freezed,Object? sent = freezed,}) {
  return _then(ComposerState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as AnnouncementDraft,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,busy: freezed == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as ComposerBusy?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as Announcement?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as Announcement?,
  ));
}
/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnouncementDraftCopyWith<$Res> get draft {
  
  return $AnnouncementDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of ComposerState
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
}/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnouncementCopyWith<$Res>? get saved {
    if (_self.saved == null) {
    return null;
  }

  return $AnnouncementCopyWith<$Res>(_self.saved!, (value) {
    return _then(_self.copyWith(saved: value));
  });
}/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnouncementCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $AnnouncementCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}


/// Adds pattern-matching-related methods to [ComposerState].
extension ComposerStatePatterns on ComposerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComposerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComposerState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComposerState value)  $default,){
final _that = this;
switch (_that) {
case _ComposerState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComposerState value)?  $default,){
final _that = this;
switch (_that) {
case _ComposerState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AnnouncementDraft draft,  bool checked,  ComposerBusy? busy,  Failure? failure,  Announcement? saved,  Announcement? sent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComposerState() when $default != null:
return $default(_that.draft,_that.checked,_that.busy,_that.failure,_that.saved,_that.sent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AnnouncementDraft draft,  bool checked,  ComposerBusy? busy,  Failure? failure,  Announcement? saved,  Announcement? sent)  $default,) {final _that = this;
switch (_that) {
case _ComposerState():
return $default(_that.draft,_that.checked,_that.busy,_that.failure,_that.saved,_that.sent);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AnnouncementDraft draft,  bool checked,  ComposerBusy? busy,  Failure? failure,  Announcement? saved,  Announcement? sent)?  $default,) {final _that = this;
switch (_that) {
case _ComposerState() when $default != null:
return $default(_that.draft,_that.checked,_that.busy,_that.failure,_that.saved,_that.sent);case _:
  return null;

}
}

}

/// @nodoc


class _ComposerState implements ComposerState {
  const _ComposerState({required this.draft, this.checked = false, this.busy, this.failure, this.saved, this.sent});
  

@override final  AnnouncementDraft draft;
@override@JsonKey() final  bool checked;
@override final  ComposerBusy? busy;
@override final  Failure? failure;
@override final  Announcement? saved;
@override final  Announcement? sent;

/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComposerStateCopyWith<_ComposerState> get copyWith => __$ComposerStateCopyWithImpl<_ComposerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComposerState&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.checked, checked) || other.checked == checked)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.sent, sent) || other.sent == sent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft,checked,busy,failure,saved,sent);
}

@override
String toString() {
    return 'ComposerState(draft: $draft, checked: $checked, busy: $busy, failure: $failure, saved: $saved, sent: $sent)';
}


}

/// @nodoc
abstract mixin class _$ComposerStateCopyWith<$Res> implements $ComposerStateCopyWith<$Res> {
  factory _$ComposerStateCopyWith(_ComposerState value, $Res Function(_ComposerState) _then) = __$ComposerStateCopyWithImpl;
@override @useResult
$Res call({
 AnnouncementDraft draft, bool checked, ComposerBusy? busy, Failure? failure, Announcement? saved, Announcement? sent
});


@override $AnnouncementDraftCopyWith<$Res> get draft;@override $FailureCopyWith<$Res>? get failure;@override $AnnouncementCopyWith<$Res>? get saved;@override $AnnouncementCopyWith<$Res>? get sent;

}
/// @nodoc
class __$ComposerStateCopyWithImpl<$Res>
    implements _$ComposerStateCopyWith<$Res> {
  __$ComposerStateCopyWithImpl(this._self, this._then);

  final _ComposerState _self;
  final $Res Function(_ComposerState) _then;

/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? checked = null,Object? busy = freezed,Object? failure = freezed,Object? saved = freezed,Object? sent = freezed,}) {
  return _then(_ComposerState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as AnnouncementDraft,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,busy: freezed == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as ComposerBusy?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as Announcement?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as Announcement?,
  ));
}

/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnouncementDraftCopyWith<$Res> get draft {
  
  return $AnnouncementDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of ComposerState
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
}/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnouncementCopyWith<$Res>? get saved {
    if (_self.saved == null) {
    return null;
  }

  return $AnnouncementCopyWith<$Res>(_self.saved!, (value) {
    return _then(_self.copyWith(saved: value));
  });
}/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnouncementCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $AnnouncementCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}

// dart format on
