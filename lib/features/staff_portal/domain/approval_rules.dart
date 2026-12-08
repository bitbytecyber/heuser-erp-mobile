import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';

/// The server's word for each kind (the inbox's `kinds`).
const Map<ApprovalKind, String> kindCodes = {
  ApprovalKind.leave: 'leave',
  ApprovalKind.tutor: 'tutor',
  ApprovalKind.crpAppeal: 'crp_appeal',
  ApprovalKind.staffLeave: 'staff_leave',
  ApprovalKind.admOffer: 'adm_offer',
  ApprovalKind.admPlan: 'adm_plan',
  ApprovalKind.admRejection: 'adm_rejection',
  ApprovalKind.admInterviewer: 'adm_interviewer',
};

/// The admissions kinds (the web's Admissions → Approvals page); they
/// vanish from the inbox while the `admissions` module is off.
const Set<ApprovalKind> admissionsKinds = {
  ApprovalKind.admOffer,
  ApprovalKind.admPlan,
  ApprovalKind.admRejection,
  ApprovalKind.admInterviewer,
};

/// Whether the app can send a decision on [item] (a kind this version does
/// not know is shown, and decided on the web).
bool canDecide(ApprovalItem item) => item.kind != ApprovalKind.unknown;

/// Whether [item] can be turned down from the app. A held admissions offer
/// can only be approved (the web offers no second hold); every other kind
/// has its two answers.
bool canDecline(ApprovalItem item) =>
    canDecide(item) && !(item.kind == ApprovalKind.admOffer && item.held);

/// Whether the answer ([approve] or not) needs its note written: a CRP
/// appeal's decision is written for the family whichever way it goes
/// (`crp/services/actions.py`: `needs_decision`), and holding an admissions
/// offer needs the reason the Admission Manager is told
/// (`intake/services/offers.py`: `hold`). Every other note is optional.
bool noteRequired(ApprovalKind kind, {required bool approve}) =>
    kind == ApprovalKind.crpAppeal ||
    (kind == ApprovalKind.admOffer && !approve);

/// Whether [decision] may go on [item]: an answer the item takes, with the
/// note where one is required.
bool decisionReady(ApprovalItem item, ApprovalDecision decision) =>
    canDecide(item) &&
    (decision.approve || canDecline(item)) &&
    (!noteRequired(item.kind, approve: decision.approve) ||
        decision.note.trim().isNotEmpty);

/// An offer's scholarship percent ("25.00") as people say it ("25%",
/// "12.5%"); empty when there is none.
String percentLabel(String? value) {
  final v = double.tryParse((value ?? '').trim());
  if (v == null) return '';
  final s = v == v.roundToDouble()
      ? v.round().toString()
      : v.toStringAsFixed(2).replaceFirst(RegExp(r'0+$'), '');
  return '$s%';
}

/// [items] of one [kind] (`null`: all), oldest first as the server sent.
List<ApprovalItem> ofKind(List<ApprovalItem> items, ApprovalKind? kind) =>
    kind == null ? items : [...items.where((i) => i.kind == kind)];

/// The kinds present in [items], in the inbox's order.
List<ApprovalKind> kindsIn(List<ApprovalItem> items) => [
  for (final k in kindCodes.keys)
    if (items.any((i) => i.kind == k)) k,
];

/// [inbox] without [item] (after it was decided), kept until the next read.
ApprovalsInbox without(ApprovalsInbox inbox, ApprovalItem item) =>
    inbox.copyWith(
      items: [
        for (final i in inbox.items)
          if (!(i.kind == item.kind && i.id == item.id)) i,
      ],
    );
