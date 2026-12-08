// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'announcement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Announcement {

 int get id; String get title; String get body; String get priority; String get status;@JsonKey(name: 'published_at') String? get publishedAt;@JsonKey(name: 'scheduled_publish_at') String? get scheduledPublishAt;@JsonKey(name: 'expires_at') String? get expiresAt;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'campus_id') int? get campusId;@JsonKey(name: 'created_by') AnnouncementAuthor? get createdBy;@JsonKey(name: 'audience_filter') Map<String, dynamic> get audienceFilter;@JsonKey(name: 'audience_summary') AudienceSummary? get audienceSummary; List<AnnouncementAttachment> get attachments;
/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementCopyWith<Announcement> get copyWith => _$AnnouncementCopyWithImpl<Announcement>(this as Announcement, _$identity);

  /// Serializes this Announcement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Announcement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Announcement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.scheduledPublishAt, _this.scheduledPublishAt) || other.scheduledPublishAt == _this.scheduledPublishAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.campusId, _this.campusId) || other.campusId == _this.campusId)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&const DeepCollectionEquality().equals(other.audienceFilter, _this.audienceFilter)&&(identical(other.audienceSummary, _this.audienceSummary) || other.audienceSummary == _this.audienceSummary)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Announcement;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,_this.priority,_this.status,_this.publishedAt,_this.scheduledPublishAt,_this.expiresAt,_this.createdAt,_this.campusId,_this.createdBy,const DeepCollectionEquality().hash(_this.audienceFilter),_this.audienceSummary,const DeepCollectionEquality().hash(_this.attachments));
}

@override
String toString() {
  final _this = this as Announcement;
  return 'Announcement(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, priority: ${_this.priority}, status: ${_this.status}, publishedAt: ${_this.publishedAt}, scheduledPublishAt: ${_this.scheduledPublishAt}, expiresAt: ${_this.expiresAt}, createdAt: ${_this.createdAt}, campusId: ${_this.campusId}, createdBy: ${_this.createdBy}, audienceFilter: ${_this.audienceFilter}, audienceSummary: ${_this.audienceSummary}, attachments: ${_this.attachments})';
}


}

/// @nodoc
abstract mixin class $AnnouncementCopyWith<$Res>  {
  factory $AnnouncementCopyWith(Announcement value, $Res Function(Announcement) _then) = _$AnnouncementCopyWithImpl;
@useResult
$Res call({
 int id, String title, String body, String priority, String status,@JsonKey(name: 'published_at') String? publishedAt,@JsonKey(name: 'scheduled_publish_at') String? scheduledPublishAt,@JsonKey(name: 'expires_at') String? expiresAt,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'campus_id') int? campusId,@JsonKey(name: 'created_by') AnnouncementAuthor? createdBy,@JsonKey(name: 'audience_filter') Map<String, dynamic> audienceFilter,@JsonKey(name: 'audience_summary') AudienceSummary? audienceSummary, List<AnnouncementAttachment> attachments
});


$AnnouncementAuthorCopyWith<$Res>? get createdBy;$AudienceSummaryCopyWith<$Res>? get audienceSummary;

}
/// @nodoc
class _$AnnouncementCopyWithImpl<$Res>
    implements $AnnouncementCopyWith<$Res> {
  _$AnnouncementCopyWithImpl(this._self, this._then);

  final Announcement _self;
  final $Res Function(Announcement) _then;

/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? priority = null,Object? status = null,Object? publishedAt = freezed,Object? scheduledPublishAt = freezed,Object? expiresAt = freezed,Object? createdAt = freezed,Object? campusId = freezed,Object? createdBy = freezed,Object? audienceFilter = null,Object? audienceSummary = freezed,Object? attachments = null,}) {
  return _then(Announcement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,scheduledPublishAt: freezed == scheduledPublishAt ? _self.scheduledPublishAt : scheduledPublishAt // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,campusId: freezed == campusId ? _self.campusId : campusId // ignore: cast_nullable_to_non_nullable
as int?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as AnnouncementAuthor?,audienceFilter: null == audienceFilter ? _self.audienceFilter : audienceFilter // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,audienceSummary: freezed == audienceSummary ? _self.audienceSummary : audienceSummary // ignore: cast_nullable_to_non_nullable
as AudienceSummary?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<AnnouncementAttachment>,
  ));
}
/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnouncementAuthorCopyWith<$Res>? get createdBy {
    if (_self.createdBy == null) {
    return null;
  }

  return $AnnouncementAuthorCopyWith<$Res>(_self.createdBy!, (value) {
    return _then(_self.copyWith(createdBy: value));
  });
}/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudienceSummaryCopyWith<$Res>? get audienceSummary {
    if (_self.audienceSummary == null) {
    return null;
  }

  return $AudienceSummaryCopyWith<$Res>(_self.audienceSummary!, (value) {
    return _then(_self.copyWith(audienceSummary: value));
  });
}
}


/// Adds pattern-matching-related methods to [Announcement].
extension AnnouncementPatterns on Announcement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Announcement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Announcement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Announcement value)  $default,){
final _that = this;
switch (_that) {
case _Announcement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Announcement value)?  $default,){
final _that = this;
switch (_that) {
case _Announcement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String body,  String priority,  String status, @JsonKey(name: 'published_at')  String? publishedAt, @JsonKey(name: 'scheduled_publish_at')  String? scheduledPublishAt, @JsonKey(name: 'expires_at')  String? expiresAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'campus_id')  int? campusId, @JsonKey(name: 'created_by')  AnnouncementAuthor? createdBy, @JsonKey(name: 'audience_filter')  Map<String, dynamic> audienceFilter, @JsonKey(name: 'audience_summary')  AudienceSummary? audienceSummary,  List<AnnouncementAttachment> attachments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Announcement() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.priority,_that.status,_that.publishedAt,_that.scheduledPublishAt,_that.expiresAt,_that.createdAt,_that.campusId,_that.createdBy,_that.audienceFilter,_that.audienceSummary,_that.attachments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String body,  String priority,  String status, @JsonKey(name: 'published_at')  String? publishedAt, @JsonKey(name: 'scheduled_publish_at')  String? scheduledPublishAt, @JsonKey(name: 'expires_at')  String? expiresAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'campus_id')  int? campusId, @JsonKey(name: 'created_by')  AnnouncementAuthor? createdBy, @JsonKey(name: 'audience_filter')  Map<String, dynamic> audienceFilter, @JsonKey(name: 'audience_summary')  AudienceSummary? audienceSummary,  List<AnnouncementAttachment> attachments)  $default,) {final _that = this;
switch (_that) {
case _Announcement():
return $default(_that.id,_that.title,_that.body,_that.priority,_that.status,_that.publishedAt,_that.scheduledPublishAt,_that.expiresAt,_that.createdAt,_that.campusId,_that.createdBy,_that.audienceFilter,_that.audienceSummary,_that.attachments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String body,  String priority,  String status, @JsonKey(name: 'published_at')  String? publishedAt, @JsonKey(name: 'scheduled_publish_at')  String? scheduledPublishAt, @JsonKey(name: 'expires_at')  String? expiresAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'campus_id')  int? campusId, @JsonKey(name: 'created_by')  AnnouncementAuthor? createdBy, @JsonKey(name: 'audience_filter')  Map<String, dynamic> audienceFilter, @JsonKey(name: 'audience_summary')  AudienceSummary? audienceSummary,  List<AnnouncementAttachment> attachments)?  $default,) {final _that = this;
switch (_that) {
case _Announcement() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.priority,_that.status,_that.publishedAt,_that.scheduledPublishAt,_that.expiresAt,_that.createdAt,_that.campusId,_that.createdBy,_that.audienceFilter,_that.audienceSummary,_that.attachments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Announcement implements Announcement {
  const _Announcement({required this.id, this.title = '', this.body = '', this.priority = 'normal', this.status = 'draft', @JsonKey(name: 'published_at') this.publishedAt, @JsonKey(name: 'scheduled_publish_at') this.scheduledPublishAt, @JsonKey(name: 'expires_at') this.expiresAt, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'campus_id') this.campusId, @JsonKey(name: 'created_by') this.createdBy, @JsonKey(name: 'audience_filter')  Map<String, dynamic> audienceFilter = const <String, dynamic>{}, @JsonKey(name: 'audience_summary') this.audienceSummary,  List<AnnouncementAttachment> attachments = const <AnnouncementAttachment>[]}): _audienceFilter = audienceFilter,_attachments = attachments;
  factory _Announcement.fromJson(Map<String, dynamic> json) => _$AnnouncementFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String body;
@override@JsonKey() final  String priority;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'published_at') final  String? publishedAt;
@override@JsonKey(name: 'scheduled_publish_at') final  String? scheduledPublishAt;
@override@JsonKey(name: 'expires_at') final  String? expiresAt;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'campus_id') final  int? campusId;
@override@JsonKey(name: 'created_by') final  AnnouncementAuthor? createdBy;
 final  Map<String, dynamic> _audienceFilter;
@override@JsonKey(name: 'audience_filter') Map<String, dynamic> get audienceFilter {
  if (_audienceFilter is EqualUnmodifiableMapView) return _audienceFilter;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_audienceFilter);
}

@override@JsonKey(name: 'audience_summary') final  AudienceSummary? audienceSummary;
 final  List<AnnouncementAttachment> _attachments;
@override@JsonKey() List<AnnouncementAttachment> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}


/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementCopyWith<_Announcement> get copyWith => __$AnnouncementCopyWithImpl<_Announcement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnnouncementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Announcement&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.status, status) || other.status == status)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.scheduledPublishAt, scheduledPublishAt) || other.scheduledPublishAt == scheduledPublishAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.campusId, campusId) || other.campusId == campusId)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&const DeepCollectionEquality().equals(other.audienceFilter, _audienceFilter)&&(identical(other.audienceSummary, audienceSummary) || other.audienceSummary == audienceSummary)&&const DeepCollectionEquality().equals(other.attachments, _attachments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,priority,status,publishedAt,scheduledPublishAt,expiresAt,createdAt,campusId,createdBy,const DeepCollectionEquality().hash(_audienceFilter),audienceSummary,const DeepCollectionEquality().hash(_attachments));
}

@override
String toString() {
    return 'Announcement(id: $id, title: $title, body: $body, priority: $priority, status: $status, publishedAt: $publishedAt, scheduledPublishAt: $scheduledPublishAt, expiresAt: $expiresAt, createdAt: $createdAt, campusId: $campusId, createdBy: $createdBy, audienceFilter: $audienceFilter, audienceSummary: $audienceSummary, attachments: $attachments)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementCopyWith<$Res> implements $AnnouncementCopyWith<$Res> {
  factory _$AnnouncementCopyWith(_Announcement value, $Res Function(_Announcement) _then) = __$AnnouncementCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String body, String priority, String status,@JsonKey(name: 'published_at') String? publishedAt,@JsonKey(name: 'scheduled_publish_at') String? scheduledPublishAt,@JsonKey(name: 'expires_at') String? expiresAt,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'campus_id') int? campusId,@JsonKey(name: 'created_by') AnnouncementAuthor? createdBy,@JsonKey(name: 'audience_filter') Map<String, dynamic> audienceFilter,@JsonKey(name: 'audience_summary') AudienceSummary? audienceSummary, List<AnnouncementAttachment> attachments
});


@override $AnnouncementAuthorCopyWith<$Res>? get createdBy;@override $AudienceSummaryCopyWith<$Res>? get audienceSummary;

}
/// @nodoc
class __$AnnouncementCopyWithImpl<$Res>
    implements _$AnnouncementCopyWith<$Res> {
  __$AnnouncementCopyWithImpl(this._self, this._then);

  final _Announcement _self;
  final $Res Function(_Announcement) _then;

/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? priority = null,Object? status = null,Object? publishedAt = freezed,Object? scheduledPublishAt = freezed,Object? expiresAt = freezed,Object? createdAt = freezed,Object? campusId = freezed,Object? createdBy = freezed,Object? audienceFilter = null,Object? audienceSummary = freezed,Object? attachments = null,}) {
  return _then(_Announcement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,scheduledPublishAt: freezed == scheduledPublishAt ? _self.scheduledPublishAt : scheduledPublishAt // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,campusId: freezed == campusId ? _self.campusId : campusId // ignore: cast_nullable_to_non_nullable
as int?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as AnnouncementAuthor?,audienceFilter: null == audienceFilter ? _self._audienceFilter : audienceFilter // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,audienceSummary: freezed == audienceSummary ? _self.audienceSummary : audienceSummary // ignore: cast_nullable_to_non_nullable
as AudienceSummary?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<AnnouncementAttachment>,
  ));
}

/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnouncementAuthorCopyWith<$Res>? get createdBy {
    if (_self.createdBy == null) {
    return null;
  }

  return $AnnouncementAuthorCopyWith<$Res>(_self.createdBy!, (value) {
    return _then(_self.copyWith(createdBy: value));
  });
}/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudienceSummaryCopyWith<$Res>? get audienceSummary {
    if (_self.audienceSummary == null) {
    return null;
  }

  return $AudienceSummaryCopyWith<$Res>(_self.audienceSummary!, (value) {
    return _then(_self.copyWith(audienceSummary: value));
  });
}
}


/// @nodoc
mixin _$AnnouncementAuthor {

 int get id; String get name;
/// Create a copy of AnnouncementAuthor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementAuthorCopyWith<AnnouncementAuthor> get copyWith => _$AnnouncementAuthorCopyWithImpl<AnnouncementAuthor>(this as AnnouncementAuthor, _$identity);

  /// Serializes this AnnouncementAuthor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnnouncementAuthor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnnouncementAuthor&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnnouncementAuthor;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as AnnouncementAuthor;
  return 'AnnouncementAuthor(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $AnnouncementAuthorCopyWith<$Res>  {
  factory $AnnouncementAuthorCopyWith(AnnouncementAuthor value, $Res Function(AnnouncementAuthor) _then) = _$AnnouncementAuthorCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$AnnouncementAuthorCopyWithImpl<$Res>
    implements $AnnouncementAuthorCopyWith<$Res> {
  _$AnnouncementAuthorCopyWithImpl(this._self, this._then);

  final AnnouncementAuthor _self;
  final $Res Function(AnnouncementAuthor) _then;

/// Create a copy of AnnouncementAuthor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(AnnouncementAuthor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AnnouncementAuthor].
extension AnnouncementAuthorPatterns on AnnouncementAuthor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnnouncementAuthor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnnouncementAuthor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnnouncementAuthor value)  $default,){
final _that = this;
switch (_that) {
case _AnnouncementAuthor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnnouncementAuthor value)?  $default,){
final _that = this;
switch (_that) {
case _AnnouncementAuthor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnnouncementAuthor() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _AnnouncementAuthor():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _AnnouncementAuthor() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnnouncementAuthor implements AnnouncementAuthor {
  const _AnnouncementAuthor({required this.id, this.name = ''});
  factory _AnnouncementAuthor.fromJson(Map<String, dynamic> json) => _$AnnouncementAuthorFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;

/// Create a copy of AnnouncementAuthor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementAuthorCopyWith<_AnnouncementAuthor> get copyWith => __$AnnouncementAuthorCopyWithImpl<_AnnouncementAuthor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnnouncementAuthorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnnouncementAuthor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'AnnouncementAuthor(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementAuthorCopyWith<$Res> implements $AnnouncementAuthorCopyWith<$Res> {
  factory _$AnnouncementAuthorCopyWith(_AnnouncementAuthor value, $Res Function(_AnnouncementAuthor) _then) = __$AnnouncementAuthorCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$AnnouncementAuthorCopyWithImpl<$Res>
    implements _$AnnouncementAuthorCopyWith<$Res> {
  __$AnnouncementAuthorCopyWithImpl(this._self, this._then);

  final _AnnouncementAuthor _self;
  final $Res Function(_AnnouncementAuthor) _then;

/// Create a copy of AnnouncementAuthor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_AnnouncementAuthor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AudienceSummary {

 String get combinator; List<AudienceSummaryItem> get items;
/// Create a copy of AudienceSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudienceSummaryCopyWith<AudienceSummary> get copyWith => _$AudienceSummaryCopyWithImpl<AudienceSummary>(this as AudienceSummary, _$identity);

  /// Serializes this AudienceSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudienceSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudienceSummary&&(identical(other.combinator, _this.combinator) || other.combinator == _this.combinator)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudienceSummary;
  return Object.hash(runtimeType,_this.combinator,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as AudienceSummary;
  return 'AudienceSummary(combinator: ${_this.combinator}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $AudienceSummaryCopyWith<$Res>  {
  factory $AudienceSummaryCopyWith(AudienceSummary value, $Res Function(AudienceSummary) _then) = _$AudienceSummaryCopyWithImpl;
@useResult
$Res call({
 String combinator, List<AudienceSummaryItem> items
});




}
/// @nodoc
class _$AudienceSummaryCopyWithImpl<$Res>
    implements $AudienceSummaryCopyWith<$Res> {
  _$AudienceSummaryCopyWithImpl(this._self, this._then);

  final AudienceSummary _self;
  final $Res Function(AudienceSummary) _then;

/// Create a copy of AudienceSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? combinator = null,Object? items = null,}) {
  return _then(AudienceSummary(
combinator: null == combinator ? _self.combinator : combinator // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AudienceSummaryItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudienceSummary].
extension AudienceSummaryPatterns on AudienceSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudienceSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudienceSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudienceSummary value)  $default,){
final _that = this;
switch (_that) {
case _AudienceSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudienceSummary value)?  $default,){
final _that = this;
switch (_that) {
case _AudienceSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String combinator,  List<AudienceSummaryItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudienceSummary() when $default != null:
return $default(_that.combinator,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String combinator,  List<AudienceSummaryItem> items)  $default,) {final _that = this;
switch (_that) {
case _AudienceSummary():
return $default(_that.combinator,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String combinator,  List<AudienceSummaryItem> items)?  $default,) {final _that = this;
switch (_that) {
case _AudienceSummary() when $default != null:
return $default(_that.combinator,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudienceSummary implements AudienceSummary {
  const _AudienceSummary({this.combinator = 'OR',  List<AudienceSummaryItem> items = const <AudienceSummaryItem>[]}): _items = items;
  factory _AudienceSummary.fromJson(Map<String, dynamic> json) => _$AudienceSummaryFromJson(json);

@override@JsonKey() final  String combinator;
 final  List<AudienceSummaryItem> _items;
@override@JsonKey() List<AudienceSummaryItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of AudienceSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudienceSummaryCopyWith<_AudienceSummary> get copyWith => __$AudienceSummaryCopyWithImpl<_AudienceSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudienceSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudienceSummary&&(identical(other.combinator, combinator) || other.combinator == combinator)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,combinator,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'AudienceSummary(combinator: $combinator, items: $items)';
}


}

/// @nodoc
abstract mixin class _$AudienceSummaryCopyWith<$Res> implements $AudienceSummaryCopyWith<$Res> {
  factory _$AudienceSummaryCopyWith(_AudienceSummary value, $Res Function(_AudienceSummary) _then) = __$AudienceSummaryCopyWithImpl;
@override @useResult
$Res call({
 String combinator, List<AudienceSummaryItem> items
});




}
/// @nodoc
class __$AudienceSummaryCopyWithImpl<$Res>
    implements _$AudienceSummaryCopyWith<$Res> {
  __$AudienceSummaryCopyWithImpl(this._self, this._then);

  final _AudienceSummary _self;
  final $Res Function(_AudienceSummary) _then;

/// Create a copy of AudienceSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? combinator = null,Object? items = null,}) {
  return _then(_AudienceSummary(
combinator: null == combinator ? _self.combinator : combinator // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AudienceSummaryItem>,
  ));
}


}


/// @nodoc
mixin _$AudienceSummaryItem {

 String get type; String get label;
/// Create a copy of AudienceSummaryItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudienceSummaryItemCopyWith<AudienceSummaryItem> get copyWith => _$AudienceSummaryItemCopyWithImpl<AudienceSummaryItem>(this as AudienceSummaryItem, _$identity);

  /// Serializes this AudienceSummaryItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudienceSummaryItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudienceSummaryItem&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudienceSummaryItem;
  return Object.hash(runtimeType,_this.type,_this.label);
}

@override
String toString() {
  final _this = this as AudienceSummaryItem;
  return 'AudienceSummaryItem(type: ${_this.type}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $AudienceSummaryItemCopyWith<$Res>  {
  factory $AudienceSummaryItemCopyWith(AudienceSummaryItem value, $Res Function(AudienceSummaryItem) _then) = _$AudienceSummaryItemCopyWithImpl;
@useResult
$Res call({
 String type, String label
});




}
/// @nodoc
class _$AudienceSummaryItemCopyWithImpl<$Res>
    implements $AudienceSummaryItemCopyWith<$Res> {
  _$AudienceSummaryItemCopyWithImpl(this._self, this._then);

  final AudienceSummaryItem _self;
  final $Res Function(AudienceSummaryItem) _then;

/// Create a copy of AudienceSummaryItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? label = null,}) {
  return _then(AudienceSummaryItem(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AudienceSummaryItem].
extension AudienceSummaryItemPatterns on AudienceSummaryItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudienceSummaryItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudienceSummaryItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudienceSummaryItem value)  $default,){
final _that = this;
switch (_that) {
case _AudienceSummaryItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudienceSummaryItem value)?  $default,){
final _that = this;
switch (_that) {
case _AudienceSummaryItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudienceSummaryItem() when $default != null:
return $default(_that.type,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String label)  $default,) {final _that = this;
switch (_that) {
case _AudienceSummaryItem():
return $default(_that.type,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String label)?  $default,) {final _that = this;
switch (_that) {
case _AudienceSummaryItem() when $default != null:
return $default(_that.type,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudienceSummaryItem implements AudienceSummaryItem {
  const _AudienceSummaryItem({this.type = '', this.label = ''});
  factory _AudienceSummaryItem.fromJson(Map<String, dynamic> json) => _$AudienceSummaryItemFromJson(json);

@override@JsonKey() final  String type;
@override@JsonKey() final  String label;

/// Create a copy of AudienceSummaryItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudienceSummaryItemCopyWith<_AudienceSummaryItem> get copyWith => __$AudienceSummaryItemCopyWithImpl<_AudienceSummaryItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudienceSummaryItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudienceSummaryItem&&(identical(other.type, type) || other.type == type)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,label);
}

@override
String toString() {
    return 'AudienceSummaryItem(type: $type, label: $label)';
}


}

/// @nodoc
abstract mixin class _$AudienceSummaryItemCopyWith<$Res> implements $AudienceSummaryItemCopyWith<$Res> {
  factory _$AudienceSummaryItemCopyWith(_AudienceSummaryItem value, $Res Function(_AudienceSummaryItem) _then) = __$AudienceSummaryItemCopyWithImpl;
@override @useResult
$Res call({
 String type, String label
});




}
/// @nodoc
class __$AudienceSummaryItemCopyWithImpl<$Res>
    implements _$AudienceSummaryItemCopyWith<$Res> {
  __$AudienceSummaryItemCopyWithImpl(this._self, this._then);

  final _AudienceSummaryItem _self;
  final $Res Function(_AudienceSummaryItem) _then;

/// Create a copy of AudienceSummaryItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? label = null,}) {
  return _then(_AudienceSummaryItem(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AnnouncementAttachment {

 int get id; String get url;@JsonKey(name: 'original_filename') String get originalFilename; String get source;
/// Create a copy of AnnouncementAttachment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementAttachmentCopyWith<AnnouncementAttachment> get copyWith => _$AnnouncementAttachmentCopyWithImpl<AnnouncementAttachment>(this as AnnouncementAttachment, _$identity);

  /// Serializes this AnnouncementAttachment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnnouncementAttachment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnnouncementAttachment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.originalFilename, _this.originalFilename) || other.originalFilename == _this.originalFilename)&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnnouncementAttachment;
  return Object.hash(runtimeType,_this.id,_this.url,_this.originalFilename,_this.source);
}

@override
String toString() {
  final _this = this as AnnouncementAttachment;
  return 'AnnouncementAttachment(id: ${_this.id}, url: ${_this.url}, originalFilename: ${_this.originalFilename}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $AnnouncementAttachmentCopyWith<$Res>  {
  factory $AnnouncementAttachmentCopyWith(AnnouncementAttachment value, $Res Function(AnnouncementAttachment) _then) = _$AnnouncementAttachmentCopyWithImpl;
@useResult
$Res call({
 int id, String url,@JsonKey(name: 'original_filename') String originalFilename, String source
});




}
/// @nodoc
class _$AnnouncementAttachmentCopyWithImpl<$Res>
    implements $AnnouncementAttachmentCopyWith<$Res> {
  _$AnnouncementAttachmentCopyWithImpl(this._self, this._then);

  final AnnouncementAttachment _self;
  final $Res Function(AnnouncementAttachment) _then;

/// Create a copy of AnnouncementAttachment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? url = null,Object? originalFilename = null,Object? source = null,}) {
  return _then(AnnouncementAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,originalFilename: null == originalFilename ? _self.originalFilename : originalFilename // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AnnouncementAttachment].
extension AnnouncementAttachmentPatterns on AnnouncementAttachment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnnouncementAttachment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnnouncementAttachment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnnouncementAttachment value)  $default,){
final _that = this;
switch (_that) {
case _AnnouncementAttachment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnnouncementAttachment value)?  $default,){
final _that = this;
switch (_that) {
case _AnnouncementAttachment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String url, @JsonKey(name: 'original_filename')  String originalFilename,  String source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnnouncementAttachment() when $default != null:
return $default(_that.id,_that.url,_that.originalFilename,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String url, @JsonKey(name: 'original_filename')  String originalFilename,  String source)  $default,) {final _that = this;
switch (_that) {
case _AnnouncementAttachment():
return $default(_that.id,_that.url,_that.originalFilename,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String url, @JsonKey(name: 'original_filename')  String originalFilename,  String source)?  $default,) {final _that = this;
switch (_that) {
case _AnnouncementAttachment() when $default != null:
return $default(_that.id,_that.url,_that.originalFilename,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnnouncementAttachment implements AnnouncementAttachment {
  const _AnnouncementAttachment({required this.id, this.url = '', @JsonKey(name: 'original_filename') this.originalFilename = '', this.source = 'upload'});
  factory _AnnouncementAttachment.fromJson(Map<String, dynamic> json) => _$AnnouncementAttachmentFromJson(json);

@override final  int id;
@override@JsonKey() final  String url;
@override@JsonKey(name: 'original_filename') final  String originalFilename;
@override@JsonKey() final  String source;

/// Create a copy of AnnouncementAttachment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementAttachmentCopyWith<_AnnouncementAttachment> get copyWith => __$AnnouncementAttachmentCopyWithImpl<_AnnouncementAttachment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnnouncementAttachmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnnouncementAttachment&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url)&&(identical(other.originalFilename, originalFilename) || other.originalFilename == originalFilename)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,url,originalFilename,source);
}

@override
String toString() {
    return 'AnnouncementAttachment(id: $id, url: $url, originalFilename: $originalFilename, source: $source)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementAttachmentCopyWith<$Res> implements $AnnouncementAttachmentCopyWith<$Res> {
  factory _$AnnouncementAttachmentCopyWith(_AnnouncementAttachment value, $Res Function(_AnnouncementAttachment) _then) = __$AnnouncementAttachmentCopyWithImpl;
@override @useResult
$Res call({
 int id, String url,@JsonKey(name: 'original_filename') String originalFilename, String source
});




}
/// @nodoc
class __$AnnouncementAttachmentCopyWithImpl<$Res>
    implements _$AnnouncementAttachmentCopyWith<$Res> {
  __$AnnouncementAttachmentCopyWithImpl(this._self, this._then);

  final _AnnouncementAttachment _self;
  final $Res Function(_AnnouncementAttachment) _then;

/// Create a copy of AnnouncementAttachment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? url = null,Object? originalFilename = null,Object? source = null,}) {
  return _then(_AnnouncementAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,originalFilename: null == originalFilename ? _self.originalFilename : originalFilename // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AnnouncementsPage {

 int get count; String? get next; List<Announcement> get results;
/// Create a copy of AnnouncementsPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementsPageCopyWith<AnnouncementsPage> get copyWith => _$AnnouncementsPageCopyWithImpl<AnnouncementsPage>(this as AnnouncementsPage, _$identity);

  /// Serializes this AnnouncementsPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnnouncementsPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnnouncementsPage&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.next, _this.next) || other.next == _this.next)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnnouncementsPage;
  return Object.hash(runtimeType,_this.count,_this.next,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as AnnouncementsPage;
  return 'AnnouncementsPage(count: ${_this.count}, next: ${_this.next}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $AnnouncementsPageCopyWith<$Res>  {
  factory $AnnouncementsPageCopyWith(AnnouncementsPage value, $Res Function(AnnouncementsPage) _then) = _$AnnouncementsPageCopyWithImpl;
@useResult
$Res call({
 int count, String? next, List<Announcement> results
});




}
/// @nodoc
class _$AnnouncementsPageCopyWithImpl<$Res>
    implements $AnnouncementsPageCopyWith<$Res> {
  _$AnnouncementsPageCopyWithImpl(this._self, this._then);

  final AnnouncementsPage _self;
  final $Res Function(AnnouncementsPage) _then;

/// Create a copy of AnnouncementsPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? next = freezed,Object? results = null,}) {
  return _then(AnnouncementsPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<Announcement>,
  ));
}

}


/// Adds pattern-matching-related methods to [AnnouncementsPage].
extension AnnouncementsPagePatterns on AnnouncementsPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnnouncementsPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnnouncementsPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnnouncementsPage value)  $default,){
final _that = this;
switch (_that) {
case _AnnouncementsPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnnouncementsPage value)?  $default,){
final _that = this;
switch (_that) {
case _AnnouncementsPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  String? next,  List<Announcement> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnnouncementsPage() when $default != null:
return $default(_that.count,_that.next,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  String? next,  List<Announcement> results)  $default,) {final _that = this;
switch (_that) {
case _AnnouncementsPage():
return $default(_that.count,_that.next,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  String? next,  List<Announcement> results)?  $default,) {final _that = this;
switch (_that) {
case _AnnouncementsPage() when $default != null:
return $default(_that.count,_that.next,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnnouncementsPage implements AnnouncementsPage {
  const _AnnouncementsPage({this.count = 0, this.next,  List<Announcement> results = const <Announcement>[]}): _results = results;
  factory _AnnouncementsPage.fromJson(Map<String, dynamic> json) => _$AnnouncementsPageFromJson(json);

@override@JsonKey() final  int count;
@override final  String? next;
 final  List<Announcement> _results;
@override@JsonKey() List<Announcement> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of AnnouncementsPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementsPageCopyWith<_AnnouncementsPage> get copyWith => __$AnnouncementsPageCopyWithImpl<_AnnouncementsPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnnouncementsPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnnouncementsPage&&(identical(other.count, count) || other.count == count)&&(identical(other.next, next) || other.next == next)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,next,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'AnnouncementsPage(count: $count, next: $next, results: $results)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementsPageCopyWith<$Res> implements $AnnouncementsPageCopyWith<$Res> {
  factory _$AnnouncementsPageCopyWith(_AnnouncementsPage value, $Res Function(_AnnouncementsPage) _then) = __$AnnouncementsPageCopyWithImpl;
@override @useResult
$Res call({
 int count, String? next, List<Announcement> results
});




}
/// @nodoc
class __$AnnouncementsPageCopyWithImpl<$Res>
    implements _$AnnouncementsPageCopyWith<$Res> {
  __$AnnouncementsPageCopyWithImpl(this._self, this._then);

  final _AnnouncementsPage _self;
  final $Res Function(_AnnouncementsPage) _then;

/// Create a copy of AnnouncementsPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? next = freezed,Object? results = null,}) {
  return _then(_AnnouncementsPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<Announcement>,
  ));
}


}

// dart format on
