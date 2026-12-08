import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/peer_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/peer_overview.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/peer_repository.dart';

/// [PeerDecisionsRepository] over [PeerApi], cached per user.
class PeerDecisionsRepositoryImpl implements PeerDecisionsRepository {
  /// Creates the repository.
  PeerDecisionsRepositoryImpl(this._api, this._context, this._cached);

  final PeerApi _api;
  final TeachingContextStore _context;
  final CachedReads _cached;

  String _key(int userId) => 'tp_${userId}_peer';

  @override
  Future<PeerOverview?> cachedOverview({required int userId}) =>
      _cached.read(_key(userId), PeerOverview.fromJson);

  @override
  Future<Result<PeerOverview>> fetchOverview({required int userId}) =>
      _cached.fetch(
        _key(userId),
        () => _context.onCampus(userId, _api.fetchOverview),
        (r) => r.toJson(),
      );

  @override
  Future<Result<void>> decide(
    int id, {
    required bool approve,
    String note = '',
  }) => _api.act(PeerApi.approval(id, 'decide'), {
    'approve': approve,
    if (note.trim().isNotEmpty) 'note': note.trim(),
  });

  @override
  Future<Result<void>> withdrawOffer(int id) =>
      _api.act(PeerApi.approval(id, 'withdraw'), const {});

  @override
  Future<Result<void>> revoke(int id, String reason) =>
      _api.act(PeerApi.approval(id, 'revoke'), {'reason': reason});

  @override
  Future<Result<void>> cancelClass(int id, String reason) =>
      _api.act(PeerApi.cancelClass(id), {'reason': reason});

  @override
  Future<Result<void>> noShow(int id) => _api.act(PeerApi.noShow(id), const {});
}
