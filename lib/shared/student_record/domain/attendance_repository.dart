import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';

/// The student's attendance, cache first: `cached*` returns the copy saved
/// on this device for the user (or `null`), `fetch*` goes to the server and
/// replaces it on success.
abstract class AttendanceRepository {
  /// The cached standing and counters, or `null`.
  Future<AttendanceOverview?> cachedOverview({required int userId});

  /// Fetches the standing and the counters together; a success is cached.
  Future<Result<AttendanceOverview>> fetchOverview({required int userId});

  /// The cached calendar of the month containing [month], or `null`.
  Future<AttendanceMonth?> cachedMonth({
    required int userId,
    required DateTime month,
  });

  /// Fetches the month containing [month]; a success is cached.
  Future<Result<AttendanceMonth>> fetchMonth({
    required int userId,
    required DateTime month,
  });

  /// The cached year of [course], or `null`.
  Future<SubjectHistory?> cachedSubject({
    required int userId,
    required int course,
  });

  /// Fetches the year of [course]; a success is cached.
  Future<Result<SubjectHistory>> fetchSubject({
    required int userId,
    required int course,
  });
}
