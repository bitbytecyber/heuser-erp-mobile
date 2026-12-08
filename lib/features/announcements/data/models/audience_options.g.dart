// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audience_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudiencePreview _$AudiencePreviewFromJson(Map<String, dynamic> json) =>
    _AudiencePreview(
      count: (json['count'] as num?)?.toInt() ?? 0,
      sampleUsers:
          (json['sample_users'] as List<dynamic>?)
              ?.map((e) => PreviewPerson.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PreviewPerson>[],
    );

Map<String, dynamic> _$AudiencePreviewToJson(_AudiencePreview instance) =>
    <String, dynamic>{
      'count': instance.count,
      'sample_users': instance.sampleUsers.map((e) => e.toJson()).toList(),
    };

_PreviewPerson _$PreviewPersonFromJson(Map<String, dynamic> json) =>
    _PreviewPerson(
      id: (json['id'] as num).toInt(),
      displayName: json['display_name'] as String? ?? '',
      role: json['role'] as String? ?? '',
    );

Map<String, dynamic> _$PreviewPersonToJson(_PreviewPerson instance) =>
    <String, dynamic>{
      'id': instance.id,
      'display_name': instance.displayName,
      'role': instance.role,
    };

_RoleOption _$RoleOptionFromJson(Map<String, dynamic> json) => _RoleOption(
  slug: json['slug'] as String,
  name: json['name'] as String? ?? '',
);

Map<String, dynamic> _$RoleOptionToJson(_RoleOption instance) =>
    <String, dynamic>{'slug': instance.slug, 'name': instance.name};

_PersonOption _$PersonOptionFromJson(Map<String, dynamic> json) =>
    _PersonOption(
      id: (json['id'] as num).toInt(),
      fullname: json['fullname'] as String? ?? '',
      email: json['email'] as String? ?? '',
    );

Map<String, dynamic> _$PersonOptionToJson(_PersonOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullname': instance.fullname,
      'email': instance.email,
    };
