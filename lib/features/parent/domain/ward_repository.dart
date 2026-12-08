import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_meeting.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_overview.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_records.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_step.dart';
import 'package:heuser_erp_mobile/features/parent/domain/parent_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

/// One Ward's data as their Guardian may see it. It satisfies the student
/// screens' own sources (attendance, the week, results, leave, PDFs), so the
/// same blocs and widgets draw a Ward's records; the rest is parent-only.
/// `userId` (the Guardian) scopes the device cache alongside [wardId].
abstract class WardRepository
    implements
        AttendanceRepository,
        WeekSource,
        RecordsSource,
        LeaveSource,
        PdfSource {
  /// The Ward's student id.
  int get wardId;

  /// The cached Today bundle, or `null`.
  Future<ParentHome?> cachedHome({required int userId});

  /// Reads Today's sections together; only `today/` failing fails it.
  Future<Result<ParentHome>> fetchHome({required int userId});

  /// The cached profile (`overview/`: who, programme, subjects), or `null`.
  Future<WardOverview?> cachedProfile({required int userId});

  /// Fetches the profile; a success is cached.
  Future<Result<WardOverview>> fetchProfile({required int userId});

  /// The cached meetings, or `null`.
  Future<WardMeetings?> cachedMeetings({required int userId});

  /// Fetches the meetings; a success is cached.
  Future<Result<WardMeetings>> fetchMeetings({required int userId});

  /// The cached parent-level steps, or `null`.
  Future<WardSteps?> cachedSteps({required int userId});

  /// Fetches the steps; a success is cached.
  Future<Result<WardSteps>> fetchSteps({required int userId});

  /// The cached appeals, or `null`.
  Future<WardAppeals?> cachedAppeals({required int userId});

  /// Fetches the appeals (read-only); a success is cached.
  Future<Result<WardAppeals>> fetchAppeals({required int userId});

  /// The cached subject changes, or `null`.
  Future<WardSubjectChanges?> cachedChanges({required int userId});

  /// Fetches the subject changes (read-only); a success is cached.
  Future<Result<WardSubjectChanges>> fetchChanges({required int userId});

  /// The cached homework, or `null`.
  Future<WardHomework?> cachedHomework({required int userId});

  /// Fetches the homework; a success is cached.
  Future<Result<WardHomework>> fetchHomework({required int userId});

  /// The cached exam timetables, or `null`.
  Future<WardExams?> cachedExams({required int userId});

  /// Fetches the exam timetables; a success is cached.
  Future<Result<WardExams>> fetchExams({required int userId});

  /// The cached printed challans, or `null`.
  Future<WardChallans?> cachedChallans({required int userId});

  /// Fetches the printed challans; a success is cached.
  Future<Result<WardChallans>> fetchChallans({required int userId});

  /// A printed challan's PDF.
  Future<Result<Uint8List>> printedChallanPdf(int id);

  /// The cached Career Readiness places, or `null`.
  Future<WardCrp?> cachedCrp({required int userId});

  /// Fetches the Career Readiness places; a success is cached.
  Future<Result<WardCrp>> fetchCrp({required int userId});

  /// Appeals a CRP withdrawal for the Ward; the appeal's id.
  Future<Result<int>> appealCrp(int withdrawal, String grounds);

  /// Sends a document for an uninformed absence (within 2 working days);
  /// the absence as it now stands.
  Future<Result<AbsenceRow>> sendAbsenceDocument(
    int absence, {
    required String filePath,
    required String fileName,
  });
}
