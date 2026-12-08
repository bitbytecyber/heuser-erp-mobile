import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';

/// What a subject teacher does in Peer Learning: decide an application,
/// withdraw an offer, revoke a tutor, cancel a class or record that the
/// tutor didn't come. Each success re-reads the overview (the page's
/// listener).
class PeerActions extends ActionCubit<bool> {
  /// Creates the cubit.
  PeerActions(this._repo);

  final PeerDecisionsRepository _repo;

  Future<bool> _go(Future<Result<void>> Function() job) =>
      run(() async => (await job()).map((_) => true));

  /// Approves (or, with [approve] false, rejects) application [id].
  Future<bool> decide(int id, {required bool approve, String note = ''}) =>
      _go(() => _repo.decide(id, approve: approve, note: note));

  /// Withdraws offer [id].
  Future<bool> withdraw(int id) => _go(() => _repo.withdrawOffer(id));

  /// Revokes tutor [id].
  Future<bool> revoke(int id, String reason) =>
      _go(() => _repo.revoke(id, reason));

  /// Cancels class [id].
  Future<bool> cancelClass(int id, String reason) =>
      _go(() => _repo.cancelClass(id, reason));

  /// The tutor didn't come to session [id].
  Future<bool> noShow(int id) => _go(() => _repo.noShow(id));
}
