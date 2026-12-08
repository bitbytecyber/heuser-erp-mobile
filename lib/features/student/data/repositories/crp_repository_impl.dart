import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/crp_api.dart';
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';

/// [CrpRepository] over [CrpApi]; the page is cached per user.
class CrpRepositoryImpl implements CrpRepository {
  /// Creates the repository.
  CrpRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final CrpApi _api;
  final CachedReads _cached;

  @override
  Future<StudentCrp?> cached({required int userId}) =>
      _cached.read('crp_$userId', StudentCrp.fromJson);

  @override
  Future<Result<StudentCrp>> fetch({required int userId}) =>
      _cached.fetch('crp_$userId', _api.fetch, (c) => c.toJson());

  @override
  Future<Result<CrpCheck>> check(int group) => _api.checkGroup(group);

  @override
  Future<Result<CrpPlace>> join(int group) => _api.joinGroup(group);

  @override
  Future<Result<CrpPlace>> leave(int membership) => _api.leavePlace(membership);

  @override
  Future<Result<int>> appeal(int withdrawal, String grounds) =>
      _api.appealWithdrawal(withdrawal, grounds);
}
