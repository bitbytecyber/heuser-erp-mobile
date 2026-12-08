// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'announcement_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnnouncementDraft {

 int? get id; String get title; String get body; String get priority; Audience get audience; bool get email;
/// Create a copy of AnnouncementDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementDraftCopyWith<AnnouncementDraft> get copyWith => _$AnnouncementDraftCopyWithImpl<AnnouncementDraft>(this as AnnouncementDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AnnouncementDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnnouncementDraft&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.email, _this.email) || other.email == _this.email));
}


@override
int get hashCode {
  final _this = this as AnnouncementDraft;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,_this.priority,_this.audience,_this.email);
}

@override
String toString() {
  final _this = this as AnnouncementDraft;
  return 'AnnouncementDraft(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, priority: ${_this.priority}, audience: ${_this.audience}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $AnnouncementDraftCopyWith<$Res>  {
  factory $AnnouncementDraftCopyWith(AnnouncementDraft value, $Res Function(AnnouncementDraft) _then) = _$AnnouncementDraftCopyWithImpl;
@useResult
$Res call({
 int? id, String title, String body, String priority, Audience audience, bool email
});


$AudienceCopyWith<$Res> get audience;

}
/// @nodoc
class _$AnnouncementDraftCopyWithImpl<$Res>
    implements $AnnouncementDraftCopyWith<$Res> {
  _$AnnouncementDraftCopyWithImpl(this._self, this._then);

  final AnnouncementDraft _self;
  final $Res Function(AnnouncementDraft) _then;

/// Create a copy of AnnouncementDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = null,Object? body = null,Object? priority = null,Object? audience = null,Object? email = null,}) {
  return _then(AnnouncementDraft(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as Audience,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AnnouncementDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudienceCopyWith<$Res> get audience {
  
  return $AudienceCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}


/// Adds pattern-matching-related methods to [AnnouncementDraft].
extension AnnouncementDraftPatterns on AnnouncementDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnnouncementDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnnouncementDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnnouncementDraft value)  $default,){
final _that = this;
switch (_that) {
case _AnnouncementDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnnouncementDraft value)?  $default,){
final _that = this;
switch (_that) {
case _AnnouncementDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String title,  String body,  String priority,  Audience audience,  bool email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnnouncementDraft() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.priority,_that.audience,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String title,  String body,  String priority,  Audience audience,  bool email)  $default,) {final _that = this;
switch (_that) {
case _AnnouncementDraft():
return $default(_that.id,_that.title,_that.body,_that.priority,_that.audience,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String title,  String body,  String priority,  Audience audience,  bool email)?  $default,) {final _that = this;
switch (_that) {
case _AnnouncementDraft() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.priority,_that.audience,_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _AnnouncementDraft implements AnnouncementDraft {
  const _AnnouncementDraft({this.id, this.title = '', this.body = '', this.priority = 'normal', this.audience = const Audience(), this.email = false});
  

@override final  int? id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String body;
@override@JsonKey() final  String priority;
@override@JsonKey() final  Audience audience;
@override@JsonKey() final  bool email;

/// Create a copy of AnnouncementDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementDraftCopyWith<_AnnouncementDraft> get copyWith => __$AnnouncementDraftCopyWithImpl<_AnnouncementDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnnouncementDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,priority,audience,email);
}

@override
String toString() {
    return 'AnnouncementDraft(id: $id, title: $title, body: $body, priority: $priority, audience: $audience, email: $email)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementDraftCopyWith<$Res> implements $AnnouncementDraftCopyWith<$Res> {
  factory _$AnnouncementDraftCopyWith(_AnnouncementDraft value, $Res Function(_AnnouncementDraft) _then) = __$AnnouncementDraftCopyWithImpl;
@override @useResult
$Res call({
 int? id, String title, String body, String priority, Audience audience, bool email
});


@override $AudienceCopyWith<$Res> get audience;

}
/// @nodoc
class __$AnnouncementDraftCopyWithImpl<$Res>
    implements _$AnnouncementDraftCopyWith<$Res> {
  __$AnnouncementDraftCopyWithImpl(this._self, this._then);

  final _AnnouncementDraft _self;
  final $Res Function(_AnnouncementDraft) _then;

/// Create a copy of AnnouncementDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = null,Object? body = null,Object? priority = null,Object? audience = null,Object? email = null,}) {
  return _then(_AnnouncementDraft(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as Audience,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AnnouncementDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudienceCopyWith<$Res> get audience {
  
  return $AudienceCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}

// dart format on
