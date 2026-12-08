import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';

/// The decision sheet's words for each kind: its title, the two answers and
/// what each does, the note's label, and what is said once it is done.
/// The admissions answers are the web's: approve or hold an offer, approve
/// or decline a plan or an interviewer, confirm or overturn a rejection.
extension DecideWords on Translations$staffPortal$decide$en {
  /// The sheet's title.
  String title(ApprovalKind k) => switch (k) {
    ApprovalKind.leave => titleLeave,
    ApprovalKind.tutor => titleTutor,
    ApprovalKind.crpAppeal => titleCrp,
    ApprovalKind.admOffer => titleAdmOffer,
    ApprovalKind.admPlan => titleAdmPlan,
    ApprovalKind.admRejection => titleAdmRejection,
    ApprovalKind.admInterviewer => titleAdmInterviewer,
    ApprovalKind.staffLeave || ApprovalKind.unknown => titleStaffLeave,
  };

  /// The note field's label (an offer already on hold can only be
  /// approved, so its note is the approval's own).
  String noteLabel(ApprovalItem item) => switch (item.kind) {
    ApprovalKind.crpAppeal => noteCrp,
    ApprovalKind.leave => noteLeave,
    ApprovalKind.admOffer when !item.held => noteHold,
    _ => noteOptional,
  };

  /// What the note is for, under the field, where it matters.
  String? noteHelper(ApprovalItem item) => switch (item.kind) {
    ApprovalKind.crpAppeal => noteCrpHint,
    ApprovalKind.leave => noteLeaveHint,
    ApprovalKind.admOffer when !item.held => noteHoldHint,
    _ => null,
  };

  /// Said when an answer that needs the note was tried without it.
  String noteMissing(ApprovalKind k) =>
      k == ApprovalKind.admOffer ? noteHoldRequired : noteCrpRequired;

  /// The first (yes) answer.
  String yes(ApprovalKind k) => switch (k) {
    ApprovalKind.crpAppeal => uphold,
    ApprovalKind.admRejection => confirmRejection,
    _ => approve,
  };

  /// The second (no) answer.
  String no(ApprovalKind k) => switch (k) {
    ApprovalKind.crpAppeal => reject,
    ApprovalKind.admOffer => hold,
    ApprovalKind.admRejection => overturn,
    _ => decline,
  };

  /// The heading over what the yes answer does.
  String ifYes(ApprovalKind k) => switch (k) {
    ApprovalKind.crpAppeal => ifUphold,
    ApprovalKind.admRejection => ifConfirm,
    _ => ifApprove,
  };

  /// The heading over what the no answer does.
  String ifNo(ApprovalKind k) => switch (k) {
    ApprovalKind.crpAppeal => ifReject,
    ApprovalKind.admOffer => ifHold,
    ApprovalKind.admRejection => ifOverturn,
    _ => ifDecline,
  };

  /// The toast once the server took the answer ([approved] or not).
  String done(ApprovalKind k, {required bool approved}) => switch (k) {
    ApprovalKind.crpAppeal => approved ? upheld : rejected,
    ApprovalKind.admOffer => approved ? this.approved : held,
    ApprovalKind.admRejection => approved ? rejectionConfirmed : overturned,
    _ => approved ? this.approved : declined,
  };

  /// What each answer does to [item], in the office's words (yes, no).
  (String, String) effects(ApprovalItem item) => switch (item.kind) {
    ApprovalKind.leave => (
      [
        effectLeave,
        if (item.coversAssessment) effectLeaveAssessment,
      ].join('\n\n'),
      declineLeave,
    ),
    ApprovalKind.tutor => (
      effectTutor(name: item.name, subject: item.subject ?? ''),
      declineTutor,
    ),
    ApprovalKind.crpAppeal => (
      effectCrp(name: item.name, group: item.group ?? ''),
      declineCrp,
    ),
    ApprovalKind.admOffer => (effectAdmOffer(name: item.name), declineAdmOffer),
    ApprovalKind.admPlan => (effectAdmPlan(name: item.name), declineAdmPlan),
    ApprovalKind.admRejection => (
      effectAdmRejection(name: item.name),
      declineAdmRejection,
    ),
    ApprovalKind.admInterviewer => (
      effectAdmInterviewer(name: item.name),
      declineAdmInterviewer,
    ),
    ApprovalKind.staffLeave || ApprovalKind.unknown => (
      effectStaffLeave(name: item.name, type: item.leaveType ?? ''),
      declineStaffLeave,
    ),
  };
}
