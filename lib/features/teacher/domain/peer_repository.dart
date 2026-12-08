import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/peer_overview.dart';

/// Peer Learning in the subjects the teacher teaches.
abstract interface class PeerDecisionsRepository {
  /// The overview as last read here.
  Future<PeerOverview?> cachedOverview({required int userId});

  /// The overview; cached.
  Future<Result<PeerOverview>> fetchOverview({required int userId});

  /// Approves or rejects application [id] ([note] on a rejection).
  Future<Result<void>> decide(
    int id, {
    required bool approve,
    String note = '',
  });

  /// Withdraws offer [id].
  Future<Result<void>> withdrawOffer(int id);

  /// Revokes tutor [id] for [reason].
  Future<Result<void>> revoke(int id, String reason);

  /// Cancels peer class [id] for [reason].
  Future<Result<void>> cancelClass(int id, String reason);

  /// Records that the tutor did not come to session [id].
  Future<Result<void>> noShow(int id);
}
