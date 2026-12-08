import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/audience_options.dart';

/// Announcements as the office reads and writes them.
abstract interface class AnnouncementsRepository {
  /// The cached first page for [status] (`null`: all), or `null`.
  Future<AnnouncementsPage?> cachedList(String? status, {required int userId});

  /// One page, newest first; the first page is cached.
  Future<Result<AnnouncementsPage>> fetchList(
    String? status, {
    required int userId,
    int offset = 0,
  });

  /// The cached announcement, or `null`.
  Future<Announcement?> cachedOne(int id, {required int userId});

  /// One announcement with its attachments; cached.
  Future<Result<Announcement>> fetchOne(int id, {required int userId});

  /// Saves a new draft (`POST`) or changes one (`PATCH`).
  Future<Result<Announcement>> save(Map<String, dynamic> body, {int? id});

  /// Sends a saved draft now.
  Future<Result<Announcement>> publish(int id);

  /// Who an audience reaches (writes nothing).
  Future<Result<AudiencePreview>> preview(Map<String, dynamic> filter);

  /// The roles an announcement can go to.
  Future<Result<List<RoleOption>>> roles();

  /// People found by name.
  Future<Result<List<PersonOption>>> people(String query);
}
