import 'package:freezed_annotation/freezed_annotation.dart';

part 'announcement.freezed.dart';
part 'announcement.g.dart';

/// One announcement as the office sees it (`notifications/api/
/// announcement_serializers.py`, read serializer). [body] is sanitized HTML;
/// [status] is `draft`, `scheduled`, `published`, `expired` or `archived`;
/// [priority] `low`, `normal`, `high` or `urgent`.
@freezed
abstract class Announcement with _$Announcement {
  /// Creates an announcement.
  const factory Announcement({
    required int id,
    @Default('') String title,
    @Default('') String body,
    @Default('normal') String priority,
    @Default('draft') String status,
    @JsonKey(name: 'published_at') String? publishedAt,
    @JsonKey(name: 'scheduled_publish_at') String? scheduledPublishAt,
    @JsonKey(name: 'expires_at') String? expiresAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'campus_id') int? campusId,
    @JsonKey(name: 'created_by') AnnouncementAuthor? createdBy,
    @JsonKey(name: 'audience_filter')
    @Default(<String, dynamic>{})
    Map<String, dynamic> audienceFilter,
    @JsonKey(name: 'audience_summary') AudienceSummary? audienceSummary,
    @Default(<AnnouncementAttachment>[])
    List<AnnouncementAttachment> attachments,
  }) = _Announcement;

  /// From JSON.
  factory Announcement.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementFromJson(json);
}

/// Who wrote it.
@freezed
abstract class AnnouncementAuthor with _$AnnouncementAuthor {
  /// Creates the author.
  const factory AnnouncementAuthor({
    required int id,
    @Default('') String name,
  }) = _AnnouncementAuthor;

  /// From JSON.
  factory AnnouncementAuthor.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementAuthorFromJson(json);
}

/// The server's words for who an announcement is for (`audience_summary`).
@freezed
abstract class AudienceSummary with _$AudienceSummary {
  /// Creates the summary.
  const factory AudienceSummary({
    @Default('OR') String combinator,
    @Default(<AudienceSummaryItem>[]) List<AudienceSummaryItem> items,
  }) = _AudienceSummary;

  /// From JSON.
  factory AudienceSummary.fromJson(Map<String, dynamic> json) =>
      _$AudienceSummaryFromJson(json);
}

/// One line of the summary ("1 person", "Head of Academics").
@freezed
abstract class AudienceSummaryItem with _$AudienceSummaryItem {
  /// Creates the line.
  const factory AudienceSummaryItem({
    @Default('') String type,
    @Default('') String label,
  }) = _AudienceSummaryItem;

  /// From JSON.
  factory AudienceSummaryItem.fromJson(Map<String, dynamic> json) =>
      _$AudienceSummaryItemFromJson(json);
}

/// A file attached to an announcement (an upload or a gallery photo).
@freezed
abstract class AnnouncementAttachment with _$AnnouncementAttachment {
  /// Creates the attachment.
  const factory AnnouncementAttachment({
    required int id,
    @Default('') String url,
    @JsonKey(name: 'original_filename') @Default('') String originalFilename,
    @Default('upload') String source,
  }) = _AnnouncementAttachment;

  /// From JSON.
  factory AnnouncementAttachment.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementAttachmentFromJson(json);
}

/// One page of `GET announcements/` (limit/offset).
@freezed
abstract class AnnouncementsPage with _$AnnouncementsPage {
  /// Creates the page.
  const factory AnnouncementsPage({
    @Default(0) int count,
    String? next,
    @Default(<Announcement>[]) List<Announcement> results,
  }) = _AnnouncementsPage;

  /// From JSON.
  factory AnnouncementsPage.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementsPageFromJson(json);
}
