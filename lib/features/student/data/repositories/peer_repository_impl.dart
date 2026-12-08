import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/peer_learning_api.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';

/// [PeerRepository] over [PeerLearningApi]; the page is cached per user.
class PeerRepositoryImpl implements PeerRepository {
  /// Creates the repository.
  PeerRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final PeerLearningApi _api;
  final CachedReads _cached;

  static String _iso(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  @override
  Future<StudentPeer?> cached({required int userId}) =>
      _cached.read('peer_$userId', StudentPeer.fromJson);

  @override
  Future<Result<StudentPeer>> fetch({required int userId}) =>
      _cached.fetch('peer_$userId', _api.fetch, (p) => p.toJson());

  @override
  Future<Result<TutorApprovalRow>> apply(int course, String note) =>
      _api.applyToTutor(course, note);

  @override
  Future<Result<TutorApprovalRow>> actOnApproval(int id, ApprovalAction a) =>
      _api.actOnApproval(id, a);

  @override
  Future<Result<PeerClassRow>> createClass(NewPeerClass c) => _api.createClass(
    approval: c.approval,
    title: c.title,
    period: c.period,
    room: c.room,
    startsOn: _iso(c.startsOn),
    until: c.until == null ? null : _iso(c.until!),
    capacity: c.capacity,
  );

  @override
  Future<Result<PeerClassRow>> editClass(
    int id, {
    String? title,
    int? capacity,
    int? room,
  }) => _api.editClass(id, title: title, capacity: capacity, room: room);

  @override
  Future<Result<PeerCheck>> check(int classId) => _api.checkClass(classId);

  @override
  Future<Result<PeerClassRow>> actOnClass(
    int id,
    ClassAction a, {
    String reason = '',
  }) => _api.actOnClass(id, a, reason: reason);

  @override
  Future<Result<PeerSessionRow>> cancelSession(int id, String reason) =>
      _api.cancelOneSession(id, reason);
}
