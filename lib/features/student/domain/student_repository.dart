import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

/// The student portal's data. Reads are cache-first: `cached*` returns the
/// copy saved on this device for the user (or `null`), `fetch*` goes to the
/// server and replaces it on success.
abstract class StudentRepository
    implements WeekSource, RecordsSource, PdfSource, FeesSource, LeaveSource {
  /// The last Today payload saved on this device for [userId], or `null`.
  Future<StudentHome?> cachedHome({required int userId});

  /// Fetches the Today payload; a success replaces the cached copy.
  Future<Result<StudentHome>> fetchHome({required int userId});

  /// The cached week starting [monday], or `null`.
  @override
  Future<TimetableWeek?> cachedWeek({
    required int userId,
    required DateTime monday,
  });

  /// Fetches the week starting [monday]; a success is cached.
  @override
  Future<Result<TimetableWeek>> fetchWeek({
    required int userId,
    required DateTime monday,
  });

  /// The cached Results tab, or `null`.
  @override
  Future<StudentRecords?> cachedRecords({required int userId});

  /// Fetches results, issued reports and the download lock together; a
  /// success is cached.
  @override
  Future<Result<StudentRecords>> fetchRecords({required int userId});

  /// One issued report as a PDF (`403` while finance is not cleared).
  @override
  Future<Result<Uint8List>> reportPdf(int id);

  /// The transcript as a PDF (same lock).
  @override
  Future<Result<Uint8List>> transcriptPdf();

  /// The student's probation letter [id] as a PDF.
  @override
  Future<Result<Uint8List>> probationLetterPdf(int id);

  /// The cached fee payload, or `null`.
  @override
  Future<StudentFees?> cachedFees({required int userId});

  /// Fetches the fee payload; a success is cached.
  @override
  Future<Result<StudentFees>> fetchFees({required int userId});

  /// A bill's bank voucher as a PDF.
  @override
  Future<Result<Uint8List>> challanPdf(int invoiceId);

  /// The cached ID card and barcode, or `null`: shown at the gate offline.
  Future<IdCardBundle?> cachedIdCard({required int userId});

  /// Fetches the card and its barcode; a success is cached. A barcode that
  /// fails to download keeps the cached one for the same code.
  Future<Result<IdCardBundle>> fetchIdCard({required int userId});

  /// The cached leave requests and absences, or `null`.
  @override
  Future<StudentLeave?> cachedLeave({required int userId});

  /// Fetches leave requests and absences; a success is cached.
  @override
  Future<Result<StudentLeave>> fetchLeave({required int userId});

  /// Asks for leave (dates, reason, an optional document).
  @override
  Future<Result<LeaveRow>> submitLeave({
    required DateTime start,
    required DateTime end,
    required String reason,
    String? filePath,
    String? fileName,
  });

  /// Withdraws a pending request.
  @override
  Future<Result<LeaveRow>> withdrawLeave(int id);

  /// The cached counselling payload, or `null`.
  Future<StudentCounselling?> cachedCounselling({required int userId});

  /// Fetches counselling; a success is cached.
  Future<Result<StudentCounselling>> fetchCounselling({required int userId});

  /// Accepts or rejects (with [reason]) a commitment.
  Future<Result<Commitment>> answerCommitment(
    int id, {
    required bool accept,
    String reason = '',
  });
}
