import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/my_hr.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/payslip.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_card.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_complaint.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_leave.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/complaint_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/leave_draft.dart';

/// A member of staff's own leave (`me/leave-*`, no capability: the
/// boundary is "your own requests, on a campus you are rostered on").
abstract interface class StaffLeaveRepository {
  /// Balances, requests and types as last read here.
  Future<MyLeave?> cachedLeave({required int userId});

  /// Balances, requests and types; cached.
  Future<Result<MyLeave>> fetchLeave({required int userId});

  /// Applies for leave.
  Future<Result<StaffLeaveRequest>> apply(
    LeaveDraft draft, {
    required int userId,
  });

  /// Withdraws pending request [id].
  Future<Result<StaffLeaveRequest>> withdraw(String id);
}

/// Your own released payslips (`payroll/me/payslips/`).
abstract interface class PayslipsRepository {
  /// The list as last read here.
  Future<Payslips?> cachedPayslips({required int userId});

  /// The list, newest first; cached.
  Future<Result<Payslips>> fetchPayslips({required int userId});

  /// One payslip as a printable PDF.
  Future<Result<Uint8List>> pdf(String id);
}

/// Your attendance with HR and your card.
abstract interface class StaffHrRepository {
  /// A month (`YYYY-MM`, `null`: this month) as last read here.
  Future<MyHr?> cachedHr({required int userId, String? month});

  /// A month's gate register, HR meetings and notices; cached.
  Future<Result<MyHr>> fetchHr({required int userId, String? month});

  /// Your card as last read here.
  Future<StaffCardBundle?> cachedCard({required int userId});

  /// Your card with its barcode; cached for the gate.
  Future<Result<StaffCardBundle>> fetchCard({required int userId});
}

/// Staff complaints, for HR (`hr_complaint.view` / `.manage`).
abstract interface class ComplaintsRepository {
  /// The list as last read here.
  Future<ComplaintList?> cachedComplaints({required int userId});

  /// Complaints at the campus; cached.
  Future<Result<ComplaintList>> fetchComplaints({required int userId});

  /// One complaint with its history as last read here.
  Future<StaffComplaint?> cachedComplaint(int id, {required int userId});

  /// One complaint with its history; cached.
  Future<Result<StaffComplaint>> fetchComplaint(int id, {required int userId});

  /// The people and categories the form picks from.
  Future<Result<ComplaintOptions>> options({required int userId});

  /// Files a complaint.
  Future<Result<StaffComplaint>> file(
    ComplaintDraft draft, {
    required int userId,
  });
}
