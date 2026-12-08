// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Notice _$NoticeFromJson(Map<String, dynamic> json) => _Notice(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String? ?? '',
  body: json['body'] as String? ?? '',
  priority: json['priority'] as String? ?? 'normal',
  publishedAt: json['published_at'] as String?,
  expiresAt: json['expires_at'] as String?,
);

Map<String, dynamic> _$NoticeToJson(_Notice instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'body': instance.body,
  'priority': instance.priority,
  'published_at': instance.publishedAt,
  'expires_at': instance.expiresAt,
};

_NoticePage _$NoticePageFromJson(Map<String, dynamic> json) => _NoticePage(
  count: (json['count'] as num?)?.toInt() ?? 0,
  next: json['next'] as String?,
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => Notice.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Notice>[],
);

Map<String, dynamic> _$NoticePageToJson(_NoticePage instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };
