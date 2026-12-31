import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/datasources/staff_portal_api.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/staff_portal_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';

String _key(int userId, String what) => 'sp_${userId}_$what';

/// [StaffPortalRepository] over [StaffPortalApi]: today and the approvals
/// cached per user (the board's lists are live, never cached).
class StaffPortalRepositoryImpl implements StaffPortalRepository {
  /// Creates the repository.
  StaffPortalRepositoryImpl(this._api, this._cached);

  final StaffPortalApi _api;
  final CachedReads _cached;

  @override
  Future<StaffHome?> cachedHome({required int userId}) =>
      _cached.read(_key(userId, 'home'), StaffHome.fromJson);

  @override
  Future<Result<StaffHome>> fetchHome({required int userId}) =>
      _cached.fetch(_key(userId, 'home'), _api.fetchHome, (v) => v.toJson());

  @override
  Future<Result<List<BoardStudent>>> fetchBoard({
    required int? campus,
    required String bucket,
    String? group,
  }) => _api.fetchBoard(campus: campus, bucket: bucket, group: group);

  @override
  Future<ApprovalsInbox?> cachedApprovals({required int userId}) =>
      _cached.read(_key(userId, 'approvals'), ApprovalsInbox.fromJson);

  @override
  Future<Result<ApprovalsInbox>> fetchApprovals({required int userId}) =>
      _cached.fetch(
        _key(userId, 'approvals'),
        _api.fetchApprovals,
        (v) => v.toJson(),
      );

  @override
  Future<Result<TutorFacts>> fetchTutorFacts(String id) =>
      _api.fetchTutorFacts(id);

  @override
  Future<Result<void>> decide(ApprovalItem item, ApprovalDecision decision) =>
      _api.decide(item, decision);
}

/// [StudentFinderRepository] over [StaffPortalApi]: the record and the
/// standing read together; a standing the viewer may not read is left out
/// rather than failing the page.
class StudentFinderRepositoryImpl implements StudentFinderRepository {
  /// Creates the repository.
  StudentFinderRepositoryImpl(this._api, this._cached);

  final StaffPortalApi _api;
  final CachedReads _cached;

  @override
  Future<Result<List<FoundStudent>>> search(String query) async {
    final found = await _api.searchStudents(query);
    final rows = found.valueOrNull;
    if (rows == null || rows.isEmpty) return found;
    // The tags are extra: refused or failed, the matches show without them.
    final marks = (await _api.fetchMarks([for (final s in rows) s.id]))
        .valueOrNull;
    if (marks == null || marks.isEmpty) return found;
    return found.map(
      (all) => [
        for (final s in all)
          if (marks[s.id] case final m?)
            s.copyWith(frozen: m.frozen, flagged: m.flagged)
          else
            s,
      ],
    );
  }

  @override
  Future<StudentBrief?> cachedStudent(int id, {required int userId}) =>
      _cached.read(_key(userId, 'student_$id'), StudentBrief.fromJson);

  @override
  Future<Result<StudentBrief>> fetchStudent(int id, {required int userId}) =>
      _cached.fetch(_key(userId, 'student_$id'), () async {
        final (brief, standing, marks) = await (
          _api.fetchStudent(id),
          _api.fetchStanding(id),
          _api.fetchMarks([id]),
        ).wait;
        final mark = marks.valueOrNull?[id];
        return brief.map(
          (b) => b.copyWith(
            attendance: standing.valueOrNull,
            frozen: mark?.frozen ?? false,
            flagged: mark?.flagged ?? false,
          ),
        );
      }, (v) => v.toJson());
}
