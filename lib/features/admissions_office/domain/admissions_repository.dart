import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';

/// The admissions office, lite: today's sessions, the decisions waiting,
/// the applications and one application, and the quick actions.
abstract interface class AdmissionsRepository {
  /// Today's cached sessions and decisions, or `null`.
  Future<AdmissionsDay?> cachedDay({required int userId});

  /// Today's sessions (`?day=`) and the decisions waiting on the
  /// approver ([withApprovals]); cached.
  Future<Result<AdmissionsDay>> fetchDay({
    required int userId,
    required String day,
    required bool withApprovals,
  });

  /// One page of applications, newest first.
  Future<Result<ApplicationRowsPage>> fetchApplications({
    String query = '',
    String? status,
    int offset = 0,
  });

  /// The cached application, or `null`.
  Future<StaffApplication?> cachedApplication(int id, {required int userId});

  /// One application; cached.
  Future<Result<StaffApplication>> fetchApplication(
    int id, {
    required int userId,
  });

  /// Marks an interview `held`, `no_show` or back to `upcoming`.
  Future<Result<void>> setInterviewState(int interviewId, String state);

  /// Confirms ([confirm]) or overturns a proposed rejection.
  Future<Result<StaffApplication>> decideRejection(
    int applicationId, {
    required bool confirm,
    required String note,
  });
}

/// What the admissions office page reads in one go.
typedef AdmissionsDay = ({
  List<OfficeSession> sessions,
  AdmissionsApprovals? approvals,
});
