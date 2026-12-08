import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_rules.dart';
import 'package:intl/intl.dart';

/// Words and tones for the admissions office's states.
abstract final class AdmissionsLabels {
  /// A session's bucket.
  static ({String label, HTone tone}) bucket(String b, Translations t) {
    final a = t.admissionsOffice;
    return switch (b) {
      'upcoming' => (label: a.bucketUpcoming, tone: HTone.brand),
      'unassigned' => (label: a.bucketUnassigned, tone: HTone.warning),
      'eval' => (label: a.bucketEval, tone: HTone.warning),
      'done' => (label: a.bucketDone, tone: HTone.success),
      'noshow' => (label: a.bucketNoShow, tone: HTone.danger),
      'cancelled' => (label: a.bucketCancelled, tone: HTone.neutral),
      _ => (label: b, tone: HTone.neutral),
    };
  }

  /// An interview's state.
  static ({String label, HTone tone}) interview(String s, Translations t) {
    final a = t.admissionsOffice;
    return switch (s) {
      'upcoming' => (label: a.stateUpcoming, tone: HTone.brand),
      'delayed' => (label: a.stateDelayed, tone: HTone.warning),
      'held' => (label: a.stateHeld, tone: HTone.success),
      'no_show' => (label: a.stateNoShow, tone: HTone.danger),
      'cancelled' => (label: a.stateCancelled, tone: HTone.neutral),
      'completed' => (label: a.stateCompleted, tone: HTone.success),
      _ => (label: s, tone: HTone.neutral),
    };
  }

  /// The interviewer's recommendation.
  static String? outcome(String o, Translations t) {
    final a = t.admissionsOffice;
    return switch (o) {
      'recommend' => a.outcomeRecommend,
      'conditional' => a.outcomeConditional,
      'waitlist' => a.outcomeWaitlist,
      'not_recommend' => a.outcomeNotRecommend,
      _ => null,
    };
  }

  /// A document's state.
  static ({String label, HTone tone}) document(String s, Translations t) {
    final a = t.admissionsOffice;
    return switch (s) {
      'approved' => (label: a.docApproved, tone: HTone.success),
      'pending' => (label: a.docPending, tone: HTone.warning),
      'rejected' => (label: a.docRejected, tone: HTone.danger),
      'later' => (label: a.docLater, tone: HTone.neutral),
      _ => (label: a.docMissing, tone: HTone.neutral),
    };
  }

  /// A status filter chip.
  static String status(String s, Translations t) {
    final a = t.admissionsOffice;
    return switch (s) {
      'received' => a.statusReceived,
      'under_review' => a.statusUnderReview,
      'interview_scheduled' => a.statusInterviewScheduled,
      'interviewed' => a.statusInterviewed,
      'sports_trial' => a.statusSportsTrial,
      'offer_in_progress' => a.statusOfferInProgress,
      'offered' => a.statusOffered,
      'financial_verification' => a.statusFinancial,
      'ready_to_enroll' => a.statusReadyToEnrol,
      'enrolled' => a.statusEnrolled,
      'not_offered' => a.statusNotOffered,
      'closed' => a.statusClosed,
      'withdrawn' => a.statusWithdrawn,
      _ => s,
    };
  }

  /// The button for a move.
  static String move(InterviewMove m, Translations t) => switch (m) {
    InterviewMove.held => t.admissionsOffice.markHeld,
    InterviewMove.noShow => t.admissionsOffice.markNoShow,
    InterviewMove.undo => t.admissionsOffice.markUndo,
  };

  /// What a move does, asked before it is made.
  static ({String title, String message}) moveConfirm(
    InterviewMove m,
    String name,
    Translations t,
  ) {
    final a = t.admissionsOffice;
    return switch (m) {
      InterviewMove.held => (
        title: a.heldTitle(name: name),
        message: a.heldBody,
      ),
      InterviewMove.noShow => (
        title: a.noShowTitle(name: name),
        message: a.noShowBody,
      ),
      InterviewMove.undo => (
        title: a.undoTitle(name: name),
        message: a.undoBody,
      ),
    };
  }

  /// `10:30 am`.
  static String? time(String? iso) {
    final d = iso == null ? null : DateTime.tryParse(iso);
    return d == null ? null : DateFormat('h:mm a').format(d.toLocal());
  }

  /// `3 Dec 2026`.
  static String? date(String? iso) {
    final d = iso == null ? null : DateTime.tryParse(iso);
    return d == null ? null : DateFormat('d MMM yyyy').format(d.toLocal());
  }

  /// `Thu 3 Dec, 10:30 am`.
  static String? when(String? iso) {
    final d = iso == null ? null : DateTime.tryParse(iso);
    return d == null
        ? null
        : DateFormat('EEE d MMM, h:mm a').format(d.toLocal());
  }
}
