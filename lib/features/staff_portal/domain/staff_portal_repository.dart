import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';

/// Today, the live board and the approvals of a member of office staff.
abstract interface class StaffPortalRepository {
  /// Today as last read, or `null`.
  Future<StaffHome?> cachedHome({required int userId});

  /// Reads today; cached.
  Future<Result<StaffHome>> fetchHome({required int userId});

  /// The students behind one board figure ([bucket] `in`, `out`, `late`,
  /// `absent` or `leave`), optionally of one [group].
  Future<Result<List<BoardStudent>>> fetchBoard({
    required int? campus,
    required String bucket,
    String? group,
  });

  /// The approvals as last read, or `null`.
  Future<ApprovalsInbox?> cachedApprovals({required int userId});

  /// Reads the approvals; cached.
  Future<Result<ApprovalsInbox>> fetchApprovals({required int userId});

  /// The facts beside a Peer Learning application.
  Future<Result<TutorFacts>> fetchTutorFacts(String id);

  /// Sends [decision] on [item] to the kind's own endpoint.
  Future<Result<void>> decide(ApprovalItem item, ApprovalDecision decision);
}

/// Finding a student and their record as office staff may see it.
abstract interface class StudentFinderRepository {
  /// Students whose name or ID matches [query] (the first 25).
  Future<Result<List<FoundStudent>>> search(String query);

  /// The student as last read, or `null`.
  Future<StudentBrief?> cachedStudent(int id, {required int userId});

  /// Reads the student: the record with contact, guardians, discipline and
  /// fees as far as the viewer may see, and the attendance standing when
  /// they may read it; cached.
  Future<Result<StudentBrief>> fetchStudent(int id, {required int userId});
}
