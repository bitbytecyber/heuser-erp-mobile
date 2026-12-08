import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/announcements/data/datasources/announcements_api.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/audience_options.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcements_repository.dart';

String _key(int userId, String what) => 'ann_${userId}_$what';

/// [AnnouncementsRepository] over [AnnouncementsApi]: the first page of
/// each list and every announcement opened are cached per user; writes
/// and lookups are live.
class AnnouncementsRepositoryImpl implements AnnouncementsRepository {
  /// Creates the repository.
  AnnouncementsRepositoryImpl(this._api, this._cached);

  final AnnouncementsApi _api;
  final CachedReads _cached;

  @override
  Future<AnnouncementsPage?> cachedList(
    String? status, {
    required int userId,
  }) => _cached.read(
    _key(userId, 'list_${status ?? 'all'}'),
    AnnouncementsPage.fromJson,
  );

  @override
  Future<Result<AnnouncementsPage>> fetchList(
    String? status, {
    required int userId,
    int offset = 0,
  }) => offset > 0
      ? _api.fetchList(status, offset)
      : _cached.fetch(
          _key(userId, 'list_${status ?? 'all'}'),
          () => _api.fetchList(status, 0),
          (v) => v.toJson(),
        );

  @override
  Future<Announcement?> cachedOne(int id, {required int userId}) =>
      _cached.read(_key(userId, 'one_$id'), Announcement.fromJson);

  @override
  Future<Result<Announcement>> fetchOne(int id, {required int userId}) =>
      _cached.fetch(
        _key(userId, 'one_$id'),
        () => _api.fetchOne(id),
        (v) => v.toJson(),
      );

  @override
  Future<Result<Announcement>> save(Map<String, dynamic> body, {int? id}) =>
      _api.save(body, id: id);

  @override
  Future<Result<Announcement>> publish(int id) => _api.publish(id);

  @override
  Future<Result<AudiencePreview>> preview(Map<String, dynamic> filter) =>
      _api.preview(filter);

  @override
  Future<Result<List<RoleOption>>> roles() => _api.roles();

  @override
  Future<Result<List<PersonOption>>> people(String query) => _api.people(query);
}
