// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leave_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LeaveFormState {

 DateTime? get start; DateTime? get end; String get reason; PickedFile? get document; bool get sending;/// The form's own checks, by backend field name.
 Map<String, LeaveFormProblem> get problems;/// The server's refusal, by backend field name (`''` for no field).
 Map<String, String> get serverErrors;/// A failure with no field (connection, server…).
 Failure? get failure;/// The request as created; the page closes with it.
 LeaveRow? get sent;
/// Create a copy of LeaveFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveFormStateCopyWith<LeaveFormState> get copyWith => _$LeaveFormStateCopyWithImpl<LeaveFormState>(this as LeaveFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LeaveFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveFormState&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.document, _this.document) || other.document == _this.document)&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&const DeepCollectionEquality().equals(other.problems, _this.problems)&&const DeepCollectionEquality().equals(other.serverErrors, _this.serverErrors)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.sent, _this.sent) || other.sent == _this.sent));
}


@override
int get hashCode {
  final _this = this as LeaveFormState;
  return Object.hash(runtimeType,_this.start,_this.end,_this.reason,_this.document,_this.sending,const DeepCollectionEquality().hash(_this.problems),const DeepCollectionEquality().hash(_this.serverErrors),_this.failure,_this.sent);
}

@override
String toString() {
  final _this = this as LeaveFormState;
  return 'LeaveFormState(start: ${_this.start}, end: ${_this.end}, reason: ${_this.reason}, document: ${_this.document}, sending: ${_this.sending}, problems: ${_this.problems}, serverErrors: ${_this.serverErrors}, failure: ${_this.failure}, sent: ${_this.sent})';
}


}

/// @nodoc
abstract mixin class $LeaveFormStateCopyWith<$Res>  {
  factory $LeaveFormStateCopyWith(LeaveFormState value, $Res Function(LeaveFormState) _then) = _$LeaveFormStateCopyWithImpl;
@useResult
$Res call({
 DateTime? start, DateTime? end, String reason, PickedFile? document, bool sending, Map<String, LeaveFormProblem> problems, Map<String, String> serverErrors, Failure? failure, LeaveRow? sent
});


$FailureCopyWith<$Res>? get failure;$LeaveRowCopyWith<$Res>? get sent;

}
/// @nodoc
class _$LeaveFormStateCopyWithImpl<$Res>
    implements $LeaveFormStateCopyWith<$Res> {
  _$LeaveFormStateCopyWithImpl(this._self, this._then);

  final LeaveFormState _self;
  final $Res Function(LeaveFormState) _then;

/// Create a copy of LeaveFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = freezed,Object? end = freezed,Object? reason = null,Object? document = freezed,Object? sending = null,Object? problems = null,Object? serverErrors = null,Object? failure = freezed,Object? sent = freezed,}) {
  return _then(LeaveFormState(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as PickedFile?,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as Map<String, LeaveFormProblem>,serverErrors: null == serverErrors ? _self.serverErrors : serverErrors // ignore: cast_nullable_to_non_nullable
as Map<String, String>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as LeaveRow?,
  ));
}
/// Create a copy of LeaveFormState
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
}/// Create a copy of LeaveFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveRowCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $LeaveRowCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}


/// Adds pattern-matching-related methods to [LeaveFormState].
extension LeaveFormStatePatterns on LeaveFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveFormState value)  $default,){
final _that = this;
switch (_that) {
case _LeaveFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveFormState value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? start,  DateTime? end,  String reason,  PickedFile? document,  bool sending,  Map<String, LeaveFormProblem> problems,  Map<String, String> serverErrors,  Failure? failure,  LeaveRow? sent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveFormState() when $default != null:
return $default(_that.start,_that.end,_that.reason,_that.document,_that.sending,_that.problems,_that.serverErrors,_that.failure,_that.sent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? start,  DateTime? end,  String reason,  PickedFile? document,  bool sending,  Map<String, LeaveFormProblem> problems,  Map<String, String> serverErrors,  Failure? failure,  LeaveRow? sent)  $default,) {final _that = this;
switch (_that) {
case _LeaveFormState():
return $default(_that.start,_that.end,_that.reason,_that.document,_that.sending,_that.problems,_that.serverErrors,_that.failure,_that.sent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? start,  DateTime? end,  String reason,  PickedFile? document,  bool sending,  Map<String, LeaveFormProblem> problems,  Map<String, String> serverErrors,  Failure? failure,  LeaveRow? sent)?  $default,) {final _that = this;
switch (_that) {
case _LeaveFormState() when $default != null:
return $default(_that.start,_that.end,_that.reason,_that.document,_that.sending,_that.problems,_that.serverErrors,_that.failure,_that.sent);case _:
  return null;

}
}

}

/// @nodoc


class _LeaveFormState implements LeaveFormState {
  const _LeaveFormState({this.start, this.end, this.reason = '', this.document, this.sending = false,  Map<String, LeaveFormProblem> problems = const <String, LeaveFormProblem>{},  Map<String, String> serverErrors = const <String, String>{}, this.failure, this.sent}): _problems = problems,_serverErrors = serverErrors;
  

@override final  DateTime? start;
@override final  DateTime? end;
@override@JsonKey() final  String reason;
@override final  PickedFile? document;
@override@JsonKey() final  bool sending;
/// The form's own checks, by backend field name.
 final  Map<String, LeaveFormProblem> _problems;
/// The form's own checks, by backend field name.
@override@JsonKey() Map<String, LeaveFormProblem> get problems {
  if (_problems is EqualUnmodifiableMapView) return _problems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_problems);
}

/// The server's refusal, by backend field name (`''` for no field).
 final  Map<String, String> _serverErrors;
/// The server's refusal, by backend field name (`''` for no field).
@override@JsonKey() Map<String, String> get serverErrors {
  if (_serverErrors is EqualUnmodifiableMapView) return _serverErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_serverErrors);
}

/// A failure with no field (connection, server…).
@override final  Failure? failure;
/// The request as created; the page closes with it.
@override final  LeaveRow? sent;

/// Create a copy of LeaveFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveFormStateCopyWith<_LeaveFormState> get copyWith => __$LeaveFormStateCopyWithImpl<_LeaveFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveFormState&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.document, document) || other.document == document)&&(identical(other.sending, sending) || other.sending == sending)&&const DeepCollectionEquality().equals(other.problems, _problems)&&const DeepCollectionEquality().equals(other.serverErrors, _serverErrors)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.sent, sent) || other.sent == sent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,start,end,reason,document,sending,const DeepCollectionEquality().hash(_problems),const DeepCollectionEquality().hash(_serverErrors),failure,sent);
}

@override
String toString() {
    return 'LeaveFormState(start: $start, end: $end, reason: $reason, document: $document, sending: $sending, problems: $problems, serverErrors: $serverErrors, failure: $failure, sent: $sent)';
}


}

/// @nodoc
abstract mixin class _$LeaveFormStateCopyWith<$Res> implements $LeaveFormStateCopyWith<$Res> {
  factory _$LeaveFormStateCopyWith(_LeaveFormState value, $Res Function(_LeaveFormState) _then) = __$LeaveFormStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime? start, DateTime? end, String reason, PickedFile? document, bool sending, Map<String, LeaveFormProblem> problems, Map<String, String> serverErrors, Failure? failure, LeaveRow? sent
});


@override $FailureCopyWith<$Res>? get failure;@override $LeaveRowCopyWith<$Res>? get sent;

}
/// @nodoc
class __$LeaveFormStateCopyWithImpl<$Res>
    implements _$LeaveFormStateCopyWith<$Res> {
  __$LeaveFormStateCopyWithImpl(this._self, this._then);

  final _LeaveFormState _self;
  final $Res Function(_LeaveFormState) _then;

/// Create a copy of LeaveFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = freezed,Object? end = freezed,Object? reason = null,Object? document = freezed,Object? sending = null,Object? problems = null,Object? serverErrors = null,Object? failure = freezed,Object? sent = freezed,}) {
  return _then(_LeaveFormState(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as PickedFile?,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,problems: null == problems ? _self._problems : problems // ignore: cast_nullable_to_non_nullable
as Map<String, LeaveFormProblem>,serverErrors: null == serverErrors ? _self._serverErrors : serverErrors // ignore: cast_nullable_to_non_nullable
as Map<String, String>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as LeaveRow?,
  ));
}

/// Create a copy of LeaveFormState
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
}/// Create a copy of LeaveFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveRowCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $LeaveRowCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}

// dart format on
