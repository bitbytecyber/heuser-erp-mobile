import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';

/// The statuses the list filters by, in pipeline order (the server's
/// `Status` values; drafts are never listed).
const applicationStatuses = [
  'received',
  'under_review',
  'interview_scheduled',
  'interviewed',
  'sports_trial',
  'offer_in_progress',
  'offered',
  'financial_verification',
  'ready_to_enroll',
  'enrolled',
  'not_offered',
  'closed',
  'withdrawn',
];

/// A quick change to an interview the office makes on the day
/// (`interviews/{id}/state/`, `adm_slot.book`).
enum InterviewMove {
  /// The family came: `held`.
  held('held'),

  /// The family did not come: `no_show`.
  noShow('no_show'),

  /// Undo a held or no-show mark: back to `upcoming`.
  undo('upcoming');

  InterviewMove(this.state);

  /// The server's state.
  final String state;
}

/// The moves that make sense for [i]: none once completed (locked) or
/// cancelled; attended or no-show while booked; undo once marked and
/// before the interviewer has written anything up (an outcome).
List<InterviewMove> interviewMoves(ApplicationInterview i) {
  if (i.locked) return const [];
  return switch (i.state) {
    'upcoming' || 'delayed' => const [InterviewMove.held, InterviewMove.noShow],
    'no_show' => const [InterviewMove.undo],
    'held' when i.outcome.isEmpty => const [InterviewMove.undo],
    _ => const [],
  };
}

/// [interviewMoves] for a session row, from what the calendar says.
List<InterviewMove> sessionMoves(OfficeSession s) =>
    s.kind != 'interview' || s.id == null
    ? const []
    : interviewMoves(
        ApplicationInterview(
          id: s.id!,
          state: s.state,
          outcome: s.outcome,
          locked: s.locked,
        ),
      );

/// Documents by state: how many approved, waiting review, missing or
/// rejected, and put off till later.
typedef DocTally = ({
  int approved,
  int pending,
  int missing,
  int rejected,
  int later,
});

/// Counts [docs] by state.
DocTally docTally(List<ApplicationDocumentRow> docs) {
  int n(String s) => docs.where((d) => d.state == s).length;
  return (
    approved: n('approved'),
    pending: n('pending'),
    missing: n('missing'),
    rejected: n('rejected'),
    later: n('later'),
  );
}

/// Sessions in time order (unscheduled last).
List<OfficeSession> inTimeOrder(List<OfficeSession> all) =>
    [...all]..sort((a, b) => (a.at ?? '9').compareTo(b.at ?? '9'));

/// [d] as the server's day, `YYYY-MM-DD`.
String isoDay(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
