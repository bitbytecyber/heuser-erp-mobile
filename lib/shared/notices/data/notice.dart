import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';
part 'notice.g.dart';

/// One published notice on the notice board (`announcements/`), scoped to
/// the account by the server.
@freezed
abstract class Notice with _$Notice {
  /// Creates a notice.
  const factory Notice({
    required int id,
    @Default('') String title,
    @Default('') String body,

    /// `low`, `normal`, `high`, `urgent`.
    @Default('normal') String priority,
    @JsonKey(name: 'published_at') String? publishedAt,
    @JsonKey(name: 'expires_at') String? expiresAt,
  }) = _Notice;

  /// From JSON.
  factory Notice.fromJson(Map<String, dynamic> json) => _$NoticeFromJson(json);
}

/// A page of notices.
@freezed
abstract class NoticePage with _$NoticePage {
  /// Creates the page.
  const factory NoticePage({
    @Default(0) int count,
    String? next,
    @Default(<Notice>[]) List<Notice> results,
  }) = _NoticePage;

  /// From JSON (the envelope's `data`).
  factory NoticePage.fromJson(Map<String, dynamic> json) =>
      _$NoticePageFromJson(json);
}
