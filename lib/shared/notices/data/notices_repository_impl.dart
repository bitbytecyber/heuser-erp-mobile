import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notice.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notices_api.dart';
import 'package:heuser_erp_mobile/shared/notices/domain/notices_repository.dart';

/// [NoticesRepository] over [NoticesApi], the first page cached per user.
class NoticesRepositoryImpl implements NoticesRepository {
  /// Creates the repository.
  NoticesRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final NoticesApi _api;
  final CachedReads _cached;

  // Same key the parent portal used, so a Guardian's cached board survives.
  String _key(int userId) => 'pp_${userId}_notices';

  @override
  Future<NoticePage?> cachedNotices({required int userId}) =>
      _cached.read(_key(userId), NoticePage.fromJson);

  @override
  Future<Result<NoticePage>> fetchNotices({
    required int userId,
    int offset = 0,
  }) => offset == 0
      ? _cached.fetch(_key(userId), _api.fetchNotices, (p) => p.toJson())
      : _api.fetchNotices(offset: offset);
}
