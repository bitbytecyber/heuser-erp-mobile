import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:intl/intl.dart';

/// Words and tones for an announcement's status and priority.
abstract final class AnnouncementLabels {
  /// "Sent", "Draft"…
  static String status(String s, Translations t) => switch (s) {
    'draft' => t.announcements.statusDraft,
    'scheduled' => t.announcements.statusScheduled,
    'published' => t.announcements.statusSent,
    'expired' => t.announcements.statusExpired,
    'archived' => t.announcements.statusArchived,
    _ => s,
  };

  /// The pill tone for a status.
  static HTone statusTone(String s) => switch (s) {
    'published' => HTone.success,
    'scheduled' => HTone.brand,
    'draft' => HTone.warning,
    _ => HTone.neutral,
  };

  /// "Important", "Urgent"… (`null` for normal and low: no pill).
  static String? priority(String p, Translations t) => switch (p) {
    'high' => t.announcements.priorityHigh,
    'urgent' => t.announcements.priorityUrgent,
    _ => null,
  };

  /// When it went out (or was written, for a draft): `3 Dec, 2:05 pm`.
  static String? when(Announcement a) {
    final raw = a.publishedAt ?? a.scheduledPublishAt ?? a.createdAt;
    final d = raw == null ? null : DateTime.tryParse(raw);
    return d == null ? null : DateFormat('d MMM, h:mm a').format(d.toLocal());
  }

  /// "To 1 person · Head of Academics".
  static String audience(Announcement a, Translations t) {
    final items = a.audienceSummary?.items ?? const [];
    if (items.isEmpty) return t.announcements.noAudience;
    return t.announcements.to(who: items.map((i) => i.label).join(' · '));
  }
}
