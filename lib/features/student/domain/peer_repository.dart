import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/peer_learning_api.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';

export 'package:heuser_erp_mobile/features/student/data/datasources/peer_learning_api.dart'
    show ApprovalAction, ClassAction;

/// The student's Peer Learning data, cache first.
abstract class PeerRepository {
  /// The cached page, or `null`.
  Future<StudentPeer?> cached({required int userId});

  /// Fetches the page; a success is cached.
  Future<Result<StudentPeer>> fetch({required int userId});

  /// Applies to tutor [course].
  Future<Result<TutorApprovalRow>> apply(int course, String note);

  /// Accepts, declines or withdraws an approval.
  Future<Result<TutorApprovalRow>> actOnApproval(int id, ApprovalAction a);

  /// Creates a class.
  Future<Result<PeerClassRow>> createClass(NewPeerClass c);

  /// Edits a class's title, capacity or room.
  Future<Result<PeerClassRow>> editClass(
    int id, {
    String? title,
    int? capacity,
    int? room,
  });

  /// What stops a join, and what only warns.
  Future<Result<PeerCheck>> check(int classId);

  /// Joins, leaves or (the tutor) cancels a class.
  Future<Result<PeerClassRow>> actOnClass(
    int id,
    ClassAction a, {
    String reason = '',
  });

  /// Cancels one session (the tutor).
  Future<Result<PeerSessionRow>> cancelSession(int id, String reason);
}

/// A new class, as the form collects it.
typedef NewPeerClass = ({
  int approval,
  String title,
  int period,
  int room,
  DateTime startsOn,
  DateTime? until,
  int capacity,
});
