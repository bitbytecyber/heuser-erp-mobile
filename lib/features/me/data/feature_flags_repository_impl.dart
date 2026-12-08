import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/me/data/me_api.dart';
import 'package:heuser_erp_mobile/features/me/domain/feature_flags_repository.dart';

/// [FeatureFlagsRepository] over [MeApi], cached per user.
class FeatureFlagsRepositoryImpl implements FeatureFlagsRepository {
  /// Creates the repository.
  FeatureFlagsRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final MeApi _api;
  final CachedReads _cached;

  static Map<String, bool> _parse(Map<String, dynamic> json) => {
    for (final e in json.entries) e.key: e.value == true,
  };

  @override
  Future<Map<String, bool>?> cached({required int userId}) =>
      _cached.read('flags_$userId', _parse);

  @override
  Future<Result<Map<String, bool>>> fetch({required int userId}) =>
      _cached.fetch('flags_$userId', _api.fetchFeatureFlags, (f) => f);
}
