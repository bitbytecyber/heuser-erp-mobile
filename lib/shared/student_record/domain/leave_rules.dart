import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';

/// The longest reason the backend accepts (`absence.LEAVE_REASON_MAX`).
const leaveReasonMax = 255;

/// The largest document the backend accepts (5 MB).
const int leaveDocumentMaxBytes = 5 * 1024 * 1024;

/// Leave is asked for before the day: tomorrow at the earliest.
DateTime earliestLeaveDay(DateTime now) =>
    DateTime(now.year, now.month, now.day + 1);

/// The form's own checks before sending (the server checks again).
/// Keys are the backend's field names.
Map<String, LeaveFormProblem> checkLeaveForm({
  required DateTime? start,
  required DateTime? end,
  required String reason,
  required DateTime now,
  int? documentBytes,
}) => {
  if (start == null)
    'start_date': LeaveFormProblem.pickDates
  else if (start.isBefore(earliestLeaveDay(now)))
    'start_date': LeaveFormProblem.tooSoon,
  if (start != null && end != null && end.isBefore(start))
    'end_date': LeaveFormProblem.endBeforeStart,
  if (reason.trim().isEmpty)
    'reason': LeaveFormProblem.reasonRequired
  else if (reason.trim().length > leaveReasonMax)
    'reason': LeaveFormProblem.reasonTooLong,
  if (documentBytes != null && documentBytes > leaveDocumentMaxBytes)
    'document': LeaveFormProblem.documentTooLarge,
};

/// What the form says before sending.
enum LeaveFormProblem {
  /// No start date.
  pickDates,

  /// Before tomorrow.
  tooSoon,

  /// Ends before it starts.
  endBeforeStart,

  /// No reason.
  reasonRequired,

  /// Over [leaveReasonMax] characters.
  reasonTooLong,

  /// Over 5 MB.
  documentTooLarge,
}

/// The server's refusal of a leave request as field errors, keyed by the
/// backend's field names, with its own wording. An `OpsError` names its
/// field in `details.field`; a DRF error is keyed by field already. A
/// refusal with no field (e.g. `overlap`) comes back under `''`.
Map<String, String> leaveFieldErrors(Failure f) {
  if (f is! Validation) return const {};
  final out = <String, String>{...f.fieldErrors};
  final field = f.details?['field'];
  final message = f.message;
  if (message != null && message.isNotEmpty) {
    out.putIfAbsent(
      field is String && field.isNotEmpty ? field : '',
      () => message,
    );
  }
  return out;
}

/// Commitments waiting for the student's answer, soonest deadline first.
List<Commitment> awaitingAnswer(List<Commitment> all) =>
    all.where((c) => c.status == CommitmentStatus.awaiting).toList()
      ..sort((a, b) => (a.answerBy ?? '').compareTo(b.answerBy ?? ''));

/// Every other commitment, in the server's order (newest first).
List<Commitment> answeredCommitments(List<Commitment> all) =>
    all.where((c) => c.status != CommitmentStatus.awaiting).toList();

/// Pending requests first (soonest first), then decided ones newest first.
List<LeaveRow> leaveInOrder(List<LeaveRow> all) {
  final pending = all.where((r) => r.status == LeaveStatus.pending).toList()
    ..sort((a, b) => a.startDate.compareTo(b.startDate));
  final rest = all.where((r) => r.status != LeaveStatus.pending).toList()
    ..sort((a, b) => b.startDate.compareTo(a.startDate));
  return [...pending, ...rest];
}

/// Whether [answerBy] (an ISO date) is over at [now]: the server takes an
/// answer up to and including that day.
bool answerPassed(String? answerBy, DateTime now) {
  final day = DateTime.tryParse(answerBy ?? '');
  return day != null && DateTime(now.year, now.month, now.day).isAfter(day);
}
