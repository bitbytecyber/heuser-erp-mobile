// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ticket.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Ticket {

 String get id; String get subject; String get status; String get priority;@JsonKey(name: 'opened_at') String? get openedAt;@JsonKey(name: 'first_responded_at') String? get firstRespondedAt;@JsonKey(name: 'resolved_at') String? get resolvedAt;/// Who raised it: only in the Helpdesk queue (`all-tickets/`).
 TicketRequester? get requester;
/// Create a copy of Ticket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketCopyWith<Ticket> get copyWith => _$TicketCopyWithImpl<Ticket>(this as Ticket, _$identity);

  /// Serializes this Ticket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Ticket;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ticket&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.openedAt, _this.openedAt) || other.openedAt == _this.openedAt)&&(identical(other.firstRespondedAt, _this.firstRespondedAt) || other.firstRespondedAt == _this.firstRespondedAt)&&(identical(other.resolvedAt, _this.resolvedAt) || other.resolvedAt == _this.resolvedAt)&&(identical(other.requester, _this.requester) || other.requester == _this.requester));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Ticket;
  return Object.hash(runtimeType,_this.id,_this.subject,_this.status,_this.priority,_this.openedAt,_this.firstRespondedAt,_this.resolvedAt,_this.requester);
}

@override
String toString() {
  final _this = this as Ticket;
  return 'Ticket(id: ${_this.id}, subject: ${_this.subject}, status: ${_this.status}, priority: ${_this.priority}, openedAt: ${_this.openedAt}, firstRespondedAt: ${_this.firstRespondedAt}, resolvedAt: ${_this.resolvedAt}, requester: ${_this.requester})';
}


}

/// @nodoc
abstract mixin class $TicketCopyWith<$Res>  {
  factory $TicketCopyWith(Ticket value, $Res Function(Ticket) _then) = _$TicketCopyWithImpl;
@useResult
$Res call({
 String id, String subject, String status, String priority,@JsonKey(name: 'opened_at') String? openedAt,@JsonKey(name: 'first_responded_at') String? firstRespondedAt,@JsonKey(name: 'resolved_at') String? resolvedAt, TicketRequester? requester
});


$TicketRequesterCopyWith<$Res>? get requester;

}
/// @nodoc
class _$TicketCopyWithImpl<$Res>
    implements $TicketCopyWith<$Res> {
  _$TicketCopyWithImpl(this._self, this._then);

  final Ticket _self;
  final $Res Function(Ticket) _then;

/// Create a copy of Ticket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? subject = null,Object? status = null,Object? priority = null,Object? openedAt = freezed,Object? firstRespondedAt = freezed,Object? resolvedAt = freezed,Object? requester = freezed,}) {
  return _then(Ticket(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,openedAt: freezed == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as String?,firstRespondedAt: freezed == firstRespondedAt ? _self.firstRespondedAt : firstRespondedAt // ignore: cast_nullable_to_non_nullable
as String?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as String?,requester: freezed == requester ? _self.requester : requester // ignore: cast_nullable_to_non_nullable
as TicketRequester?,
  ));
}
/// Create a copy of Ticket
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TicketRequesterCopyWith<$Res>? get requester {
    if (_self.requester == null) {
    return null;
  }

  return $TicketRequesterCopyWith<$Res>(_self.requester!, (value) {
    return _then(_self.copyWith(requester: value));
  });
}
}


/// Adds pattern-matching-related methods to [Ticket].
extension TicketPatterns on Ticket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Ticket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ticket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Ticket value)  $default,){
final _that = this;
switch (_that) {
case _Ticket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Ticket value)?  $default,){
final _that = this;
switch (_that) {
case _Ticket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String subject,  String status,  String priority, @JsonKey(name: 'opened_at')  String? openedAt, @JsonKey(name: 'first_responded_at')  String? firstRespondedAt, @JsonKey(name: 'resolved_at')  String? resolvedAt,  TicketRequester? requester)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ticket() when $default != null:
return $default(_that.id,_that.subject,_that.status,_that.priority,_that.openedAt,_that.firstRespondedAt,_that.resolvedAt,_that.requester);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String subject,  String status,  String priority, @JsonKey(name: 'opened_at')  String? openedAt, @JsonKey(name: 'first_responded_at')  String? firstRespondedAt, @JsonKey(name: 'resolved_at')  String? resolvedAt,  TicketRequester? requester)  $default,) {final _that = this;
switch (_that) {
case _Ticket():
return $default(_that.id,_that.subject,_that.status,_that.priority,_that.openedAt,_that.firstRespondedAt,_that.resolvedAt,_that.requester);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String subject,  String status,  String priority, @JsonKey(name: 'opened_at')  String? openedAt, @JsonKey(name: 'first_responded_at')  String? firstRespondedAt, @JsonKey(name: 'resolved_at')  String? resolvedAt,  TicketRequester? requester)?  $default,) {final _that = this;
switch (_that) {
case _Ticket() when $default != null:
return $default(_that.id,_that.subject,_that.status,_that.priority,_that.openedAt,_that.firstRespondedAt,_that.resolvedAt,_that.requester);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Ticket implements Ticket {
  const _Ticket({required this.id, this.subject = '', this.status = '', this.priority = '', @JsonKey(name: 'opened_at') this.openedAt, @JsonKey(name: 'first_responded_at') this.firstRespondedAt, @JsonKey(name: 'resolved_at') this.resolvedAt, this.requester});
  factory _Ticket.fromJson(Map<String, dynamic> json) => _$TicketFromJson(json);

@override final  String id;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String status;
@override@JsonKey() final  String priority;
@override@JsonKey(name: 'opened_at') final  String? openedAt;
@override@JsonKey(name: 'first_responded_at') final  String? firstRespondedAt;
@override@JsonKey(name: 'resolved_at') final  String? resolvedAt;
/// Who raised it: only in the Helpdesk queue (`all-tickets/`).
@override final  TicketRequester? requester;

/// Create a copy of Ticket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TicketCopyWith<_Ticket> get copyWith => __$TicketCopyWithImpl<_Ticket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TicketToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ticket&&(identical(other.id, id) || other.id == id)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.openedAt, openedAt) || other.openedAt == openedAt)&&(identical(other.firstRespondedAt, firstRespondedAt) || other.firstRespondedAt == firstRespondedAt)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.requester, requester) || other.requester == requester));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,subject,status,priority,openedAt,firstRespondedAt,resolvedAt,requester);
}

@override
String toString() {
    return 'Ticket(id: $id, subject: $subject, status: $status, priority: $priority, openedAt: $openedAt, firstRespondedAt: $firstRespondedAt, resolvedAt: $resolvedAt, requester: $requester)';
}


}

/// @nodoc
abstract mixin class _$TicketCopyWith<$Res> implements $TicketCopyWith<$Res> {
  factory _$TicketCopyWith(_Ticket value, $Res Function(_Ticket) _then) = __$TicketCopyWithImpl;
@override @useResult
$Res call({
 String id, String subject, String status, String priority,@JsonKey(name: 'opened_at') String? openedAt,@JsonKey(name: 'first_responded_at') String? firstRespondedAt,@JsonKey(name: 'resolved_at') String? resolvedAt, TicketRequester? requester
});


@override $TicketRequesterCopyWith<$Res>? get requester;

}
/// @nodoc
class __$TicketCopyWithImpl<$Res>
    implements _$TicketCopyWith<$Res> {
  __$TicketCopyWithImpl(this._self, this._then);

  final _Ticket _self;
  final $Res Function(_Ticket) _then;

/// Create a copy of Ticket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? subject = null,Object? status = null,Object? priority = null,Object? openedAt = freezed,Object? firstRespondedAt = freezed,Object? resolvedAt = freezed,Object? requester = freezed,}) {
  return _then(_Ticket(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,openedAt: freezed == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as String?,firstRespondedAt: freezed == firstRespondedAt ? _self.firstRespondedAt : firstRespondedAt // ignore: cast_nullable_to_non_nullable
as String?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as String?,requester: freezed == requester ? _self.requester : requester // ignore: cast_nullable_to_non_nullable
as TicketRequester?,
  ));
}

/// Create a copy of Ticket
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TicketRequesterCopyWith<$Res>? get requester {
    if (_self.requester == null) {
    return null;
  }

  return $TicketRequesterCopyWith<$Res>(_self.requester!, (value) {
    return _then(_self.copyWith(requester: value));
  });
}
}


/// @nodoc
mixin _$TicketRequester {

@JsonKey(name: 'user_id') String? get userId; String get name; String get email; String get phone;@JsonKey(name: 'admission_no') String get admissionNo;
/// Create a copy of TicketRequester
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketRequesterCopyWith<TicketRequester> get copyWith => _$TicketRequesterCopyWithImpl<TicketRequester>(this as TicketRequester, _$identity);

  /// Serializes this TicketRequester to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TicketRequester;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketRequester&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.admissionNo, _this.admissionNo) || other.admissionNo == _this.admissionNo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TicketRequester;
  return Object.hash(runtimeType,_this.userId,_this.name,_this.email,_this.phone,_this.admissionNo);
}

@override
String toString() {
  final _this = this as TicketRequester;
  return 'TicketRequester(userId: ${_this.userId}, name: ${_this.name}, email: ${_this.email}, phone: ${_this.phone}, admissionNo: ${_this.admissionNo})';
}


}

/// @nodoc
abstract mixin class $TicketRequesterCopyWith<$Res>  {
  factory $TicketRequesterCopyWith(TicketRequester value, $Res Function(TicketRequester) _then) = _$TicketRequesterCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'user_id') String? userId, String name, String email, String phone,@JsonKey(name: 'admission_no') String admissionNo
});




}
/// @nodoc
class _$TicketRequesterCopyWithImpl<$Res>
    implements $TicketRequesterCopyWith<$Res> {
  _$TicketRequesterCopyWithImpl(this._self, this._then);

  final TicketRequester _self;
  final $Res Function(TicketRequester) _then;

/// Create a copy of TicketRequester
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = freezed,Object? name = null,Object? email = null,Object? phone = null,Object? admissionNo = null,}) {
  return _then(TicketRequester(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,admissionNo: null == admissionNo ? _self.admissionNo : admissionNo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TicketRequester].
extension TicketRequesterPatterns on TicketRequester {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TicketRequester value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TicketRequester() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TicketRequester value)  $default,){
final _that = this;
switch (_that) {
case _TicketRequester():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TicketRequester value)?  $default,){
final _that = this;
switch (_that) {
case _TicketRequester() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  String? userId,  String name,  String email,  String phone, @JsonKey(name: 'admission_no')  String admissionNo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TicketRequester() when $default != null:
return $default(_that.userId,_that.name,_that.email,_that.phone,_that.admissionNo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  String? userId,  String name,  String email,  String phone, @JsonKey(name: 'admission_no')  String admissionNo)  $default,) {final _that = this;
switch (_that) {
case _TicketRequester():
return $default(_that.userId,_that.name,_that.email,_that.phone,_that.admissionNo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'user_id')  String? userId,  String name,  String email,  String phone, @JsonKey(name: 'admission_no')  String admissionNo)?  $default,) {final _that = this;
switch (_that) {
case _TicketRequester() when $default != null:
return $default(_that.userId,_that.name,_that.email,_that.phone,_that.admissionNo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TicketRequester implements TicketRequester {
  const _TicketRequester({@JsonKey(name: 'user_id') this.userId, this.name = '', this.email = '', this.phone = '', @JsonKey(name: 'admission_no') this.admissionNo = ''});
  factory _TicketRequester.fromJson(Map<String, dynamic> json) => _$TicketRequesterFromJson(json);

@override@JsonKey(name: 'user_id') final  String? userId;
@override@JsonKey() final  String name;
@override@JsonKey() final  String email;
@override@JsonKey() final  String phone;
@override@JsonKey(name: 'admission_no') final  String admissionNo;

/// Create a copy of TicketRequester
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TicketRequesterCopyWith<_TicketRequester> get copyWith => __$TicketRequesterCopyWithImpl<_TicketRequester>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TicketRequesterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TicketRequester&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.admissionNo, admissionNo) || other.admissionNo == admissionNo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,name,email,phone,admissionNo);
}

@override
String toString() {
    return 'TicketRequester(userId: $userId, name: $name, email: $email, phone: $phone, admissionNo: $admissionNo)';
}


}

/// @nodoc
abstract mixin class _$TicketRequesterCopyWith<$Res> implements $TicketRequesterCopyWith<$Res> {
  factory _$TicketRequesterCopyWith(_TicketRequester value, $Res Function(_TicketRequester) _then) = __$TicketRequesterCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'user_id') String? userId, String name, String email, String phone,@JsonKey(name: 'admission_no') String admissionNo
});




}
/// @nodoc
class __$TicketRequesterCopyWithImpl<$Res>
    implements _$TicketRequesterCopyWith<$Res> {
  __$TicketRequesterCopyWithImpl(this._self, this._then);

  final _TicketRequester _self;
  final $Res Function(_TicketRequester) _then;

/// Create a copy of TicketRequester
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = freezed,Object? name = null,Object? email = null,Object? phone = null,Object? admissionNo = null,}) {
  return _then(_TicketRequester(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,admissionNo: null == admissionNo ? _self.admissionNo : admissionNo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MyTickets {

 List<Ticket> get results;
/// Create a copy of MyTickets
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyTicketsCopyWith<MyTickets> get copyWith => _$MyTicketsCopyWithImpl<MyTickets>(this as MyTickets, _$identity);

  /// Serializes this MyTickets to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyTickets;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyTickets&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyTickets;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as MyTickets;
  return 'MyTickets(results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $MyTicketsCopyWith<$Res>  {
  factory $MyTicketsCopyWith(MyTickets value, $Res Function(MyTickets) _then) = _$MyTicketsCopyWithImpl;
@useResult
$Res call({
 List<Ticket> results
});




}
/// @nodoc
class _$MyTicketsCopyWithImpl<$Res>
    implements $MyTicketsCopyWith<$Res> {
  _$MyTicketsCopyWithImpl(this._self, this._then);

  final MyTickets _self;
  final $Res Function(MyTickets) _then;

/// Create a copy of MyTickets
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,}) {
  return _then(MyTickets(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<Ticket>,
  ));
}

}


/// Adds pattern-matching-related methods to [MyTickets].
extension MyTicketsPatterns on MyTickets {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyTickets value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyTickets() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyTickets value)  $default,){
final _that = this;
switch (_that) {
case _MyTickets():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyTickets value)?  $default,){
final _that = this;
switch (_that) {
case _MyTickets() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Ticket> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyTickets() when $default != null:
return $default(_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Ticket> results)  $default,) {final _that = this;
switch (_that) {
case _MyTickets():
return $default(_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Ticket> results)?  $default,) {final _that = this;
switch (_that) {
case _MyTickets() when $default != null:
return $default(_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyTickets implements MyTickets {
  const _MyTickets({ List<Ticket> results = const <Ticket>[]}): _results = results;
  factory _MyTickets.fromJson(Map<String, dynamic> json) => _$MyTicketsFromJson(json);

 final  List<Ticket> _results;
@override@JsonKey() List<Ticket> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of MyTickets
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyTicketsCopyWith<_MyTickets> get copyWith => __$MyTicketsCopyWithImpl<_MyTickets>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyTicketsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyTickets&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'MyTickets(results: $results)';
}


}

/// @nodoc
abstract mixin class _$MyTicketsCopyWith<$Res> implements $MyTicketsCopyWith<$Res> {
  factory _$MyTicketsCopyWith(_MyTickets value, $Res Function(_MyTickets) _then) = __$MyTicketsCopyWithImpl;
@override @useResult
$Res call({
 List<Ticket> results
});




}
/// @nodoc
class __$MyTicketsCopyWithImpl<$Res>
    implements _$MyTicketsCopyWith<$Res> {
  __$MyTicketsCopyWithImpl(this._self, this._then);

  final _MyTickets _self;
  final $Res Function(_MyTickets) _then;

/// Create a copy of MyTickets
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,}) {
  return _then(_MyTickets(
results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<Ticket>,
  ));
}


}


/// @nodoc
mixin _$TicketMessage {

 String get id;@JsonKey(name: 'from_support') bool get fromSupport; String get content;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of TicketMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketMessageCopyWith<TicketMessage> get copyWith => _$TicketMessageCopyWithImpl<TicketMessage>(this as TicketMessage, _$identity);

  /// Serializes this TicketMessage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TicketMessage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketMessage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fromSupport, _this.fromSupport) || other.fromSupport == _this.fromSupport)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TicketMessage;
  return Object.hash(runtimeType,_this.id,_this.fromSupport,_this.content,_this.createdAt);
}

@override
String toString() {
  final _this = this as TicketMessage;
  return 'TicketMessage(id: ${_this.id}, fromSupport: ${_this.fromSupport}, content: ${_this.content}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $TicketMessageCopyWith<$Res>  {
  factory $TicketMessageCopyWith(TicketMessage value, $Res Function(TicketMessage) _then) = _$TicketMessageCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'from_support') bool fromSupport, String content,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class _$TicketMessageCopyWithImpl<$Res>
    implements $TicketMessageCopyWith<$Res> {
  _$TicketMessageCopyWithImpl(this._self, this._then);

  final TicketMessage _self;
  final $Res Function(TicketMessage) _then;

/// Create a copy of TicketMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fromSupport = null,Object? content = null,Object? createdAt = freezed,}) {
  return _then(TicketMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromSupport: null == fromSupport ? _self.fromSupport : fromSupport // ignore: cast_nullable_to_non_nullable
as bool,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TicketMessage].
extension TicketMessagePatterns on TicketMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TicketMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TicketMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TicketMessage value)  $default,){
final _that = this;
switch (_that) {
case _TicketMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TicketMessage value)?  $default,){
final _that = this;
switch (_that) {
case _TicketMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'from_support')  bool fromSupport,  String content, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TicketMessage() when $default != null:
return $default(_that.id,_that.fromSupport,_that.content,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'from_support')  bool fromSupport,  String content, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _TicketMessage():
return $default(_that.id,_that.fromSupport,_that.content,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'from_support')  bool fromSupport,  String content, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TicketMessage() when $default != null:
return $default(_that.id,_that.fromSupport,_that.content,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TicketMessage implements TicketMessage {
  const _TicketMessage({required this.id, @JsonKey(name: 'from_support') this.fromSupport = false, this.content = '', @JsonKey(name: 'created_at') this.createdAt});
  factory _TicketMessage.fromJson(Map<String, dynamic> json) => _$TicketMessageFromJson(json);

@override final  String id;
@override@JsonKey(name: 'from_support') final  bool fromSupport;
@override@JsonKey() final  String content;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of TicketMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TicketMessageCopyWith<_TicketMessage> get copyWith => __$TicketMessageCopyWithImpl<_TicketMessage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TicketMessageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TicketMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.fromSupport, fromSupport) || other.fromSupport == fromSupport)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fromSupport,content,createdAt);
}

@override
String toString() {
    return 'TicketMessage(id: $id, fromSupport: $fromSupport, content: $content, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TicketMessageCopyWith<$Res> implements $TicketMessageCopyWith<$Res> {
  factory _$TicketMessageCopyWith(_TicketMessage value, $Res Function(_TicketMessage) _then) = __$TicketMessageCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'from_support') bool fromSupport, String content,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class __$TicketMessageCopyWithImpl<$Res>
    implements _$TicketMessageCopyWith<$Res> {
  __$TicketMessageCopyWithImpl(this._self, this._then);

  final _TicketMessage _self;
  final $Res Function(_TicketMessage) _then;

/// Create a copy of TicketMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fromSupport = null,Object? content = null,Object? createdAt = freezed,}) {
  return _then(_TicketMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromSupport: null == fromSupport ? _self.fromSupport : fromSupport // ignore: cast_nullable_to_non_nullable
as bool,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TicketThread {

 Ticket get ticket; String get description; List<TicketMessage> get messages;
/// Create a copy of TicketThread
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketThreadCopyWith<TicketThread> get copyWith => _$TicketThreadCopyWithImpl<TicketThread>(this as TicketThread, _$identity);

  /// Serializes this TicketThread to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TicketThread;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketThread&&(identical(other.ticket, _this.ticket) || other.ticket == _this.ticket)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.messages, _this.messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TicketThread;
  return Object.hash(runtimeType,_this.ticket,_this.description,const DeepCollectionEquality().hash(_this.messages));
}

@override
String toString() {
  final _this = this as TicketThread;
  return 'TicketThread(ticket: ${_this.ticket}, description: ${_this.description}, messages: ${_this.messages})';
}


}

/// @nodoc
abstract mixin class $TicketThreadCopyWith<$Res>  {
  factory $TicketThreadCopyWith(TicketThread value, $Res Function(TicketThread) _then) = _$TicketThreadCopyWithImpl;
@useResult
$Res call({
 Ticket ticket, String description, List<TicketMessage> messages
});


$TicketCopyWith<$Res> get ticket;

}
/// @nodoc
class _$TicketThreadCopyWithImpl<$Res>
    implements $TicketThreadCopyWith<$Res> {
  _$TicketThreadCopyWithImpl(this._self, this._then);

  final TicketThread _self;
  final $Res Function(TicketThread) _then;

/// Create a copy of TicketThread
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ticket = null,Object? description = null,Object? messages = null,}) {
  return _then(TicketThread(
ticket: null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as Ticket,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<TicketMessage>,
  ));
}
/// Create a copy of TicketThread
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TicketCopyWith<$Res> get ticket {
  
  return $TicketCopyWith<$Res>(_self.ticket, (value) {
    return _then(_self.copyWith(ticket: value));
  });
}
}


/// Adds pattern-matching-related methods to [TicketThread].
extension TicketThreadPatterns on TicketThread {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TicketThread value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TicketThread() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TicketThread value)  $default,){
final _that = this;
switch (_that) {
case _TicketThread():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TicketThread value)?  $default,){
final _that = this;
switch (_that) {
case _TicketThread() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Ticket ticket,  String description,  List<TicketMessage> messages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TicketThread() when $default != null:
return $default(_that.ticket,_that.description,_that.messages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Ticket ticket,  String description,  List<TicketMessage> messages)  $default,) {final _that = this;
switch (_that) {
case _TicketThread():
return $default(_that.ticket,_that.description,_that.messages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Ticket ticket,  String description,  List<TicketMessage> messages)?  $default,) {final _that = this;
switch (_that) {
case _TicketThread() when $default != null:
return $default(_that.ticket,_that.description,_that.messages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TicketThread implements TicketThread {
  const _TicketThread({required this.ticket, this.description = '',  List<TicketMessage> messages = const <TicketMessage>[]}): _messages = messages;
  factory _TicketThread.fromJson(Map<String, dynamic> json) => _$TicketThreadFromJson(json);

@override final  Ticket ticket;
@override@JsonKey() final  String description;
 final  List<TicketMessage> _messages;
@override@JsonKey() List<TicketMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of TicketThread
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TicketThreadCopyWith<_TicketThread> get copyWith => __$TicketThreadCopyWithImpl<_TicketThread>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TicketThreadToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TicketThread&&(identical(other.ticket, ticket) || other.ticket == ticket)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.messages, _messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ticket,description,const DeepCollectionEquality().hash(_messages));
}

@override
String toString() {
    return 'TicketThread(ticket: $ticket, description: $description, messages: $messages)';
}


}

/// @nodoc
abstract mixin class _$TicketThreadCopyWith<$Res> implements $TicketThreadCopyWith<$Res> {
  factory _$TicketThreadCopyWith(_TicketThread value, $Res Function(_TicketThread) _then) = __$TicketThreadCopyWithImpl;
@override @useResult
$Res call({
 Ticket ticket, String description, List<TicketMessage> messages
});


@override $TicketCopyWith<$Res> get ticket;

}
/// @nodoc
class __$TicketThreadCopyWithImpl<$Res>
    implements _$TicketThreadCopyWith<$Res> {
  __$TicketThreadCopyWithImpl(this._self, this._then);

  final _TicketThread _self;
  final $Res Function(_TicketThread) _then;

/// Create a copy of TicketThread
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ticket = null,Object? description = null,Object? messages = null,}) {
  return _then(_TicketThread(
ticket: null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as Ticket,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<TicketMessage>,
  ));
}

/// Create a copy of TicketThread
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TicketCopyWith<$Res> get ticket {
  
  return $TicketCopyWith<$Res>(_self.ticket, (value) {
    return _then(_self.copyWith(ticket: value));
  });
}
}


/// @nodoc
mixin _$NewTicket {

 String get subject; String get description; String get phone; String? get email;@JsonKey(name: 'admission_no') String? get admissionNo; int? get campus;
/// Create a copy of NewTicket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewTicketCopyWith<NewTicket> get copyWith => _$NewTicketCopyWithImpl<NewTicket>(this as NewTicket, _$identity);

  /// Serializes this NewTicket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NewTicket;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewTicket&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.admissionNo, _this.admissionNo) || other.admissionNo == _this.admissionNo)&&(identical(other.campus, _this.campus) || other.campus == _this.campus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NewTicket;
  return Object.hash(runtimeType,_this.subject,_this.description,_this.phone,_this.email,_this.admissionNo,_this.campus);
}

@override
String toString() {
  final _this = this as NewTicket;
  return 'NewTicket(subject: ${_this.subject}, description: ${_this.description}, phone: ${_this.phone}, email: ${_this.email}, admissionNo: ${_this.admissionNo}, campus: ${_this.campus})';
}


}

/// @nodoc
abstract mixin class $NewTicketCopyWith<$Res>  {
  factory $NewTicketCopyWith(NewTicket value, $Res Function(NewTicket) _then) = _$NewTicketCopyWithImpl;
@useResult
$Res call({
 String subject, String description, String phone, String? email,@JsonKey(name: 'admission_no') String? admissionNo, int? campus
});




}
/// @nodoc
class _$NewTicketCopyWithImpl<$Res>
    implements $NewTicketCopyWith<$Res> {
  _$NewTicketCopyWithImpl(this._self, this._then);

  final NewTicket _self;
  final $Res Function(NewTicket) _then;

/// Create a copy of NewTicket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subject = null,Object? description = null,Object? phone = null,Object? email = freezed,Object? admissionNo = freezed,Object? campus = freezed,}) {
  return _then(NewTicket(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,admissionNo: freezed == admissionNo ? _self.admissionNo : admissionNo // ignore: cast_nullable_to_non_nullable
as String?,campus: freezed == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NewTicket].
extension NewTicketPatterns on NewTicket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewTicket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewTicket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewTicket value)  $default,){
final _that = this;
switch (_that) {
case _NewTicket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewTicket value)?  $default,){
final _that = this;
switch (_that) {
case _NewTicket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String subject,  String description,  String phone,  String? email, @JsonKey(name: 'admission_no')  String? admissionNo,  int? campus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewTicket() when $default != null:
return $default(_that.subject,_that.description,_that.phone,_that.email,_that.admissionNo,_that.campus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String subject,  String description,  String phone,  String? email, @JsonKey(name: 'admission_no')  String? admissionNo,  int? campus)  $default,) {final _that = this;
switch (_that) {
case _NewTicket():
return $default(_that.subject,_that.description,_that.phone,_that.email,_that.admissionNo,_that.campus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String subject,  String description,  String phone,  String? email, @JsonKey(name: 'admission_no')  String? admissionNo,  int? campus)?  $default,) {final _that = this;
switch (_that) {
case _NewTicket() when $default != null:
return $default(_that.subject,_that.description,_that.phone,_that.email,_that.admissionNo,_that.campus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NewTicket implements NewTicket {
  const _NewTicket({required this.subject, required this.description, required this.phone, this.email, @JsonKey(name: 'admission_no') this.admissionNo, this.campus});
  factory _NewTicket.fromJson(Map<String, dynamic> json) => _$NewTicketFromJson(json);

@override final  String subject;
@override final  String description;
@override final  String phone;
@override final  String? email;
@override@JsonKey(name: 'admission_no') final  String? admissionNo;
@override final  int? campus;

/// Create a copy of NewTicket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewTicketCopyWith<_NewTicket> get copyWith => __$NewTicketCopyWithImpl<_NewTicket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewTicketToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewTicket&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.description, description) || other.description == description)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.admissionNo, admissionNo) || other.admissionNo == admissionNo)&&(identical(other.campus, campus) || other.campus == campus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subject,description,phone,email,admissionNo,campus);
}

@override
String toString() {
    return 'NewTicket(subject: $subject, description: $description, phone: $phone, email: $email, admissionNo: $admissionNo, campus: $campus)';
}


}

/// @nodoc
abstract mixin class _$NewTicketCopyWith<$Res> implements $NewTicketCopyWith<$Res> {
  factory _$NewTicketCopyWith(_NewTicket value, $Res Function(_NewTicket) _then) = __$NewTicketCopyWithImpl;
@override @useResult
$Res call({
 String subject, String description, String phone, String? email,@JsonKey(name: 'admission_no') String? admissionNo, int? campus
});




}
/// @nodoc
class __$NewTicketCopyWithImpl<$Res>
    implements _$NewTicketCopyWith<$Res> {
  __$NewTicketCopyWithImpl(this._self, this._then);

  final _NewTicket _self;
  final $Res Function(_NewTicket) _then;

/// Create a copy of NewTicket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subject = null,Object? description = null,Object? phone = null,Object? email = freezed,Object? admissionNo = freezed,Object? campus = freezed,}) {
  return _then(_NewTicket(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,admissionNo: freezed == admissionNo ? _self.admissionNo : admissionNo // ignore: cast_nullable_to_non_nullable
as String?,campus: freezed == campus ? _self.campus : campus // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TicketCreated {

 String get reference; String get subject;
/// Create a copy of TicketCreated
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketCreatedCopyWith<TicketCreated> get copyWith => _$TicketCreatedCopyWithImpl<TicketCreated>(this as TicketCreated, _$identity);

  /// Serializes this TicketCreated to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TicketCreated;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketCreated&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.subject, _this.subject) || other.subject == _this.subject));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TicketCreated;
  return Object.hash(runtimeType,_this.reference,_this.subject);
}

@override
String toString() {
  final _this = this as TicketCreated;
  return 'TicketCreated(reference: ${_this.reference}, subject: ${_this.subject})';
}


}

/// @nodoc
abstract mixin class $TicketCreatedCopyWith<$Res>  {
  factory $TicketCreatedCopyWith(TicketCreated value, $Res Function(TicketCreated) _then) = _$TicketCreatedCopyWithImpl;
@useResult
$Res call({
 String reference, String subject
});




}
/// @nodoc
class _$TicketCreatedCopyWithImpl<$Res>
    implements $TicketCreatedCopyWith<$Res> {
  _$TicketCreatedCopyWithImpl(this._self, this._then);

  final TicketCreated _self;
  final $Res Function(TicketCreated) _then;

/// Create a copy of TicketCreated
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reference = null,Object? subject = null,}) {
  return _then(TicketCreated(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TicketCreated].
extension TicketCreatedPatterns on TicketCreated {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TicketCreated value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TicketCreated() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TicketCreated value)  $default,){
final _that = this;
switch (_that) {
case _TicketCreated():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TicketCreated value)?  $default,){
final _that = this;
switch (_that) {
case _TicketCreated() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reference,  String subject)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TicketCreated() when $default != null:
return $default(_that.reference,_that.subject);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reference,  String subject)  $default,) {final _that = this;
switch (_that) {
case _TicketCreated():
return $default(_that.reference,_that.subject);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reference,  String subject)?  $default,) {final _that = this;
switch (_that) {
case _TicketCreated() when $default != null:
return $default(_that.reference,_that.subject);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TicketCreated implements TicketCreated {
  const _TicketCreated({required this.reference, this.subject = ''});
  factory _TicketCreated.fromJson(Map<String, dynamic> json) => _$TicketCreatedFromJson(json);

@override final  String reference;
@override@JsonKey() final  String subject;

/// Create a copy of TicketCreated
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TicketCreatedCopyWith<_TicketCreated> get copyWith => __$TicketCreatedCopyWithImpl<_TicketCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TicketCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TicketCreated&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.subject, subject) || other.subject == subject));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reference,subject);
}

@override
String toString() {
    return 'TicketCreated(reference: $reference, subject: $subject)';
}


}

/// @nodoc
abstract mixin class _$TicketCreatedCopyWith<$Res> implements $TicketCreatedCopyWith<$Res> {
  factory _$TicketCreatedCopyWith(_TicketCreated value, $Res Function(_TicketCreated) _then) = __$TicketCreatedCopyWithImpl;
@override @useResult
$Res call({
 String reference, String subject
});




}
/// @nodoc
class __$TicketCreatedCopyWithImpl<$Res>
    implements _$TicketCreatedCopyWith<$Res> {
  __$TicketCreatedCopyWithImpl(this._self, this._then);

  final _TicketCreated _self;
  final $Res Function(_TicketCreated) _then;

/// Create a copy of TicketCreated
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reference = null,Object? subject = null,}) {
  return _then(_TicketCreated(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
