import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/audience.dart';

part 'announcement_draft.freezed.dart';

/// Longest title the server takes.
const announcementTitleMax = 255;

/// What the composer edits: [id] once it is saved as a draft on the
/// server; [body] is plain text (paragraphs split by blank lines);
/// [email] also sends it by email (in-app and push always).
@freezed
abstract class AnnouncementDraft with _$AnnouncementDraft {
  /// Creates a draft.
  const factory AnnouncementDraft({
    int? id,
    @Default('') String title,
    @Default('') String body,
    @Default('normal') String priority,
    @Default(Audience()) Audience audience,
    @Default(false) bool email,
  }) = _AnnouncementDraft;
}

/// Why a draft cannot go.
enum DraftProblem {
  /// No title.
  noTitle,

  /// Title over the server's limit.
  titleTooLong,

  /// Nothing written.
  noBody,

  /// Nobody to send it to.
  noAudience,
}

/// What stops [d] from being saved ([forSend]: also from being sent).
Set<DraftProblem> draftProblems(
  AnnouncementDraft d, {
  required bool forSend,
}) => {
  if (d.title.trim().isEmpty) DraftProblem.noTitle,
  if (d.title.trim().length > announcementTitleMax) DraftProblem.titleTooLong,
  if (forSend && d.body.trim().isEmpty) DraftProblem.noBody,
  if (forSend && d.audience.isEmpty) DraftProblem.noAudience,
};

String _escape(String s) => s
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');

/// Plain text → the server's HTML body: a `<p>` per paragraph (blank line),
/// `<br>` for single line breaks, everything escaped.
String bodyHtml(String plain) => plain
    .trim()
    .split(RegExp(r'\n\s*\n'))
    .where((p) => p.trim().isNotEmpty)
    .map((p) => '<p>${_escape(p.trim()).replaceAll('\n', '<br>')}</p>')
    .join();

/// The server's HTML body → plain text for editing a saved draft.
String bodyPlain(String html) => html
    .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
    .replaceAll(RegExp(r'</p>\s*', caseSensitive: false), '\n\n')
    .replaceAll(RegExp('<[^>]+>'), '')
    .replaceAll('&lt;', '<')
    .replaceAll('&gt;', '>')
    .replaceAll('&quot;', '"')
    .replaceAll('&#39;', "'")
    .replaceAll('&nbsp;', ' ')
    .replaceAll('&amp;', '&')
    .trim();

/// The create/update body for [d]: [campusId] is the sender's campus when
/// they publish to one campus, `null` for the whole college.
Map<String, dynamic> draftPayload(
  AnnouncementDraft d, {
  required int? campusId,
}) => {
  'title': d.title.trim(),
  'body': bodyHtml(d.body),
  'priority': d.priority,
  'campus_id': campusId,
  'audience_filter': d.audience.toFilter(),
  'transports_selected': ['in_app', 'push', if (d.email) 'email'],
};

/// Whether [a] and [b] hold the same words and choices (who is picked
/// compared by id, not by the names shown).
bool sameDraft(AnnouncementDraft a, AnnouncementDraft b) =>
    a.title == b.title &&
    a.body == b.body &&
    a.priority == b.priority &&
    a.email == b.email &&
    a.audience.people.keys.toSet().containsAll(b.audience.people.keys) &&
    b.audience.people.keys.toSet().containsAll(a.audience.people.keys) &&
    a.audience.roles.keys.toSet().containsAll(b.audience.roles.keys) &&
    b.audience.roles.keys.toSet().containsAll(a.audience.roles.keys);
