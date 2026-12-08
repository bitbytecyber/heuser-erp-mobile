import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';

/// Longest subject the backend takes.
const ticketSubjectMax = 255;

/// Longest description the backend takes.
const ticketDescriptionMax = 20000;

/// Longest phone number the backend takes.
const ticketPhoneMax = 64;

/// Frappe's status is free text; `resolved` and `closed` mean done.
bool isTicketDone(Ticket t) {
  final s = t.status.trim().toLowerCase();
  return s == 'resolved' || s == 'closed';
}

/// The status as a label: `"paused"` → `"Paused"`, blank → `null`.
String? ticketStatusLabel(Ticket t) {
  final s = t.status.trim().replaceAll('_', ' ');
  if (s.isEmpty) return null;
  return s[0].toUpperCase() + s.substring(1).toLowerCase();
}

/// Open tickets first (newest first), then done ones (newest first), as
/// the server's order already is newest first.
List<Ticket> ticketsInOrder(List<Ticket> all) => [
  ...all.where((t) => !isTicketDone(t)),
  ...all.where(isTicketDone),
];

/// The Helpdesk is switched off, Frappe is down or not configured: the page
/// says "unavailable right now" instead of a generic error.
bool isHelpdeskUnavailable(Failure f) => switch (f) {
  ModuleDisabled() => true,
  Server(:final status) => status == 503,
  NotFound() => true,
  _ => false,
};

/// An email worth prefilling: present, and not a placeholder `@nomail.com`.
String? usableEmail(String? email) {
  final e = email?.trim() ?? '';
  if (e.isEmpty || e.toLowerCase().endsWith('@nomail.com')) return null;
  return e;
}

/// What is wrong with a draft, by field (`subject`, `description`,
/// `phone`); empty when it can be sent.
Map<String, TicketProblem> ticketProblems(NewTicket t) => {
  if (t.subject.trim().isEmpty) 'subject': TicketProblem.required,
  if (t.subject.trim().length > ticketSubjectMax)
    'subject': TicketProblem.tooLong,
  if (t.description.trim().isEmpty) 'description': TicketProblem.required,
  if (t.description.trim().length > ticketDescriptionMax)
    'description': TicketProblem.tooLong,
  if (t.phone.trim().isEmpty) 'phone': TicketProblem.required,
  if (t.phone.trim().length > ticketPhoneMax) 'phone': TicketProblem.tooLong,
};

/// Why a ticket field is refused.
enum TicketProblem {
  /// Empty.
  required,

  /// Over the backend's limit.
  tooLong,
}
