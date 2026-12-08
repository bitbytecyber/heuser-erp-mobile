// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_ticket_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewTicketState {

 NewTicket get draft; Map<String, TicketProblem> get problems; bool get sending; Failure? get failure; TicketCreated? get sent;
/// Create a copy of NewTicketState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewTicketStateCopyWith<NewTicketState> get copyWith => _$NewTicketStateCopyWithImpl<NewTicketState>(this as NewTicketState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NewTicketState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewTicketState&&(identical(other.draft, _this.draft) || other.draft == _this.draft)&&const DeepCollectionEquality().equals(other.problems, _this.problems)&&(identical(other.sending, _this.sending) || other.sending == _this.sending)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.sent, _this.sent) || other.sent == _this.sent));
}


@override
int get hashCode {
  final _this = this as NewTicketState;
  return Object.hash(runtimeType,_this.draft,const DeepCollectionEquality().hash(_this.problems),_this.sending,_this.failure,_this.sent);
}

@override
String toString() {
  final _this = this as NewTicketState;
  return 'NewTicketState(draft: ${_this.draft}, problems: ${_this.problems}, sending: ${_this.sending}, failure: ${_this.failure}, sent: ${_this.sent})';
}


}

/// @nodoc
abstract mixin class $NewTicketStateCopyWith<$Res>  {
  factory $NewTicketStateCopyWith(NewTicketState value, $Res Function(NewTicketState) _then) = _$NewTicketStateCopyWithImpl;
@useResult
$Res call({
 NewTicket draft, Map<String, TicketProblem> problems, bool sending, Failure? failure, TicketCreated? sent
});


$NewTicketCopyWith<$Res> get draft;$FailureCopyWith<$Res>? get failure;$TicketCreatedCopyWith<$Res>? get sent;

}
/// @nodoc
class _$NewTicketStateCopyWithImpl<$Res>
    implements $NewTicketStateCopyWith<$Res> {
  _$NewTicketStateCopyWithImpl(this._self, this._then);

  final NewTicketState _self;
  final $Res Function(NewTicketState) _then;

/// Create a copy of NewTicketState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? problems = null,Object? sending = null,Object? failure = freezed,Object? sent = freezed,}) {
  return _then(NewTicketState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as NewTicket,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as Map<String, TicketProblem>,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as TicketCreated?,
  ));
}
/// Create a copy of NewTicketState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewTicketCopyWith<$Res> get draft {
  
  return $NewTicketCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of NewTicketState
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
}/// Create a copy of NewTicketState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TicketCreatedCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $TicketCreatedCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NewTicketState].
extension NewTicketStatePatterns on NewTicketState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewTicketState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewTicketState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewTicketState value)  $default,){
final _that = this;
switch (_that) {
case _NewTicketState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewTicketState value)?  $default,){
final _that = this;
switch (_that) {
case _NewTicketState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NewTicket draft,  Map<String, TicketProblem> problems,  bool sending,  Failure? failure,  TicketCreated? sent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewTicketState() when $default != null:
return $default(_that.draft,_that.problems,_that.sending,_that.failure,_that.sent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NewTicket draft,  Map<String, TicketProblem> problems,  bool sending,  Failure? failure,  TicketCreated? sent)  $default,) {final _that = this;
switch (_that) {
case _NewTicketState():
return $default(_that.draft,_that.problems,_that.sending,_that.failure,_that.sent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NewTicket draft,  Map<String, TicketProblem> problems,  bool sending,  Failure? failure,  TicketCreated? sent)?  $default,) {final _that = this;
switch (_that) {
case _NewTicketState() when $default != null:
return $default(_that.draft,_that.problems,_that.sending,_that.failure,_that.sent);case _:
  return null;

}
}

}

/// @nodoc


class _NewTicketState implements NewTicketState {
  const _NewTicketState({required this.draft,  Map<String, TicketProblem> problems = const <String, TicketProblem>{}, this.sending = false, this.failure, this.sent}): _problems = problems;
  

@override final  NewTicket draft;
 final  Map<String, TicketProblem> _problems;
@override@JsonKey() Map<String, TicketProblem> get problems {
  if (_problems is EqualUnmodifiableMapView) return _problems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_problems);
}

@override@JsonKey() final  bool sending;
@override final  Failure? failure;
@override final  TicketCreated? sent;

/// Create a copy of NewTicketState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewTicketStateCopyWith<_NewTicketState> get copyWith => __$NewTicketStateCopyWithImpl<_NewTicketState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewTicketState&&(identical(other.draft, draft) || other.draft == draft)&&const DeepCollectionEquality().equals(other.problems, _problems)&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.sent, sent) || other.sent == sent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft,const DeepCollectionEquality().hash(_problems),sending,failure,sent);
}

@override
String toString() {
    return 'NewTicketState(draft: $draft, problems: $problems, sending: $sending, failure: $failure, sent: $sent)';
}


}

/// @nodoc
abstract mixin class _$NewTicketStateCopyWith<$Res> implements $NewTicketStateCopyWith<$Res> {
  factory _$NewTicketStateCopyWith(_NewTicketState value, $Res Function(_NewTicketState) _then) = __$NewTicketStateCopyWithImpl;
@override @useResult
$Res call({
 NewTicket draft, Map<String, TicketProblem> problems, bool sending, Failure? failure, TicketCreated? sent
});


@override $NewTicketCopyWith<$Res> get draft;@override $FailureCopyWith<$Res>? get failure;@override $TicketCreatedCopyWith<$Res>? get sent;

}
/// @nodoc
class __$NewTicketStateCopyWithImpl<$Res>
    implements _$NewTicketStateCopyWith<$Res> {
  __$NewTicketStateCopyWithImpl(this._self, this._then);

  final _NewTicketState _self;
  final $Res Function(_NewTicketState) _then;

/// Create a copy of NewTicketState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? problems = null,Object? sending = null,Object? failure = freezed,Object? sent = freezed,}) {
  return _then(_NewTicketState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as NewTicket,problems: null == problems ? _self._problems : problems // ignore: cast_nullable_to_non_nullable
as Map<String, TicketProblem>,sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as TicketCreated?,
  ));
}

/// Create a copy of NewTicketState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewTicketCopyWith<$Res> get draft {
  
  return $NewTicketCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of NewTicketState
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
}/// Create a copy of NewTicketState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TicketCreatedCopyWith<$Res>? get sent {
    if (_self.sent == null) {
    return null;
  }

  return $TicketCreatedCopyWith<$Res>(_self.sent!, (value) {
    return _then(_self.copyWith(sent: value));
  });
}
}

// dart format on
