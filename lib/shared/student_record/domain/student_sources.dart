import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';

// The narrow reads a screen needs, so the same bloc serves the student's own
// portal ([StudentRepository]) and a Guardian looking at one Ward (the
// parent portal's ward repository). `userId` scopes the device cache.

/// A week of classes, cache first.
abstract interface class WeekSource {
  /// The cached week starting [monday], or `null`.
  Future<TimetableWeek?> cachedWeek({
    required int userId,
    required DateTime monday,
  });

  /// Fetches the week starting [monday]; a success is cached.
  Future<Result<TimetableWeek>> fetchWeek({
    required int userId,
    required DateTime monday,
  });
}

/// Results, issued reports and the download lock, cache first.
abstract interface class RecordsSource {
  /// The cached bundle, or `null`.
  Future<StudentRecords?> cachedRecords({required int userId});

  /// Fetches the bundle; a success is cached.
  Future<Result<StudentRecords>> fetchRecords({required int userId});
}

/// PDFs a Results or Fees screen opens.
abstract interface class PdfSource {
  /// One issued report (`403` with the finance lock's text while not cleared).
  Future<Result<Uint8List>> reportPdf(int id);

  /// The transcript (the student's own portal only).
  Future<Result<Uint8List>> transcriptPdf();

  /// A probation letter (the student's own portal only).
  Future<Result<Uint8List>> probationLetterPdf(int id);

  /// A bill's bank voucher.
  Future<Result<Uint8List>> challanPdf(int invoiceId);
}

/// Fee bills and payments, cache first.
abstract interface class FeesSource {
  /// The cached fee payload, or `null`.
  Future<StudentFees?> cachedFees({required int userId});

  /// Fetches the fee payload; a success is cached.
  Future<Result<StudentFees>> fetchFees({required int userId});
}

/// Leave requests and uninformed absences, cache first; ask and withdraw.
abstract interface class LeaveSource {
  /// The cached requests and absences, or `null`.
  Future<StudentLeave?> cachedLeave({required int userId});

  /// Fetches requests and absences; a success is cached.
  Future<Result<StudentLeave>> fetchLeave({required int userId});

  /// Asks for leave (dates, reason, an optional document).
  Future<Result<LeaveRow>> submitLeave({
    required DateTime start,
    required DateTime end,
    required String reason,
    String? filePath,
    String? fileName,
  });

  /// Withdraws a pending request.
  Future<Result<LeaveRow>> withdrawLeave(int id);
}

/// Whether a failure hides a Restriction (the student portal answers one
/// with a 403); `null` when none is in force or the failure is anything else.
typedef RestrictionLookup = Future<Restriction?> Function(Failure failure);
