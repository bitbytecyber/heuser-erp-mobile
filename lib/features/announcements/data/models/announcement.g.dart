// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Announcement _$AnnouncementFromJson(Map<String, dynamic> json) =>
    _Announcement(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      priority: json['priority'] as String? ?? 'normal',
      status: json['status'] as String? ?? 'draft',
      publishedAt: json['published_at'] as String?,
      scheduledPublishAt: json['scheduled_publish_at'] as String?,
      expiresAt: json['expires_at'] as String?,
      createdAt: json['created_at'] as String?,
      campusId: (json['campus_id'] as num?)?.toInt(),
      createdBy: json['created_by'] == null
          ? null
          : AnnouncementAuthor.fromJson(
              json['created_by'] as Map<String, dynamic>,
            ),
      audienceFilter:
          json['audience_filter'] as Map<String, dynamic>? ??
          const <String, dynamic>{},
      audienceSummary: json['audience_summary'] == null
          ? null
          : AudienceSummary.fromJson(
              json['audience_summary'] as Map<String, dynamic>,
            ),
      attachments:
          (json['attachments'] as List<dynamic>?)
              ?.map(
                (e) =>
                    AnnouncementAttachment.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <AnnouncementAttachment>[],
    );

Map<String, dynamic> _$AnnouncementToJson(_Announcement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'priority': instance.priority,
      'status': instance.status,
      'published_at': instance.publishedAt,
      'scheduled_publish_at': instance.scheduledPublishAt,
      'expires_at': instance.expiresAt,
      'created_at': instance.createdAt,
      'campus_id': instance.campusId,
      'created_by': instance.createdBy?.toJson(),
      'audience_filter': instance.audienceFilter,
      'audience_summary': instance.audienceSummary?.toJson(),
      'attachments': instance.attachments.map((e) => e.toJson()).toList(),
    };

_AnnouncementAuthor _$AnnouncementAuthorFromJson(Map<String, dynamic> json) =>
    _AnnouncementAuthor(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$AnnouncementAuthorToJson(_AnnouncementAuthor instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_AudienceSummary _$AudienceSummaryFromJson(Map<String, dynamic> json) =>
    _AudienceSummary(
      combinator: json['combinator'] as String? ?? 'OR',
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) => AudienceSummaryItem.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <AudienceSummaryItem>[],
    );

Map<String, dynamic> _$AudienceSummaryToJson(_AudienceSummary instance) =>
    <String, dynamic>{
      'combinator': instance.combinator,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_AudienceSummaryItem _$AudienceSummaryItemFromJson(Map<String, dynamic> json) =>
    _AudienceSummaryItem(
      type: json['type'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );

Map<String, dynamic> _$AudienceSummaryItemToJson(
  _AudienceSummaryItem instance,
) => <String, dynamic>{'type': instance.type, 'label': instance.label};

_AnnouncementAttachment _$AnnouncementAttachmentFromJson(
  Map<String, dynamic> json,
) => _AnnouncementAttachment(
  id: (json['id'] as num).toInt(),
  url: json['url'] as String? ?? '',
  originalFilename: json['original_filename'] as String? ?? '',
  source: json['source'] as String? ?? 'upload',
);

Map<String, dynamic> _$AnnouncementAttachmentToJson(
  _AnnouncementAttachment instance,
) => <String, dynamic>{
  'id': instance.id,
  'url': instance.url,
  'original_filename': instance.originalFilename,
  'source': instance.source,
};

_AnnouncementsPage _$AnnouncementsPageFromJson(Map<String, dynamic> json) =>
    _AnnouncementsPage(
      count: (json['count'] as num?)?.toInt() ?? 0,
      next: json['next'] as String?,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => Announcement.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Announcement>[],
    );

Map<String, dynamic> _$AnnouncementsPageToJson(_AnnouncementsPage instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };
