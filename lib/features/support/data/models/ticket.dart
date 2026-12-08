import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket.freezed.dart';
part 'ticket.g.dart';

/// One Helpdesk ticket as its requester sees it (`support.serializers
/// .project_ticket`). [id] is Frappe's name, a string (`0000123`); [status]
/// is Frappe's free text (`Open`, `Replied`, `Resolved`, `Closed`…).
@freezed
abstract class Ticket with _$Ticket {
  /// Creates a ticket.
  const factory Ticket({
    required String id,
    @Default('') String subject,
    @Default('') String status,
    @Default('') String priority,
    @JsonKey(name: 'opened_at') String? openedAt,
    @JsonKey(name: 'first_responded_at') String? firstRespondedAt,
    @JsonKey(name: 'resolved_at') String? resolvedAt,

    /// Who raised it: only in the Helpdesk queue (`all-tickets/`).
    TicketRequester? requester,
  }) = _Ticket;

  /// From JSON.
  factory Ticket.fromJson(Map<String, dynamic> json) => _$TicketFromJson(json);
}

/// Who raised a ticket, as the queue shows it (`project_ticket_for_admin`).
@freezed
abstract class TicketRequester with _$TicketRequester {
  /// Creates the requester.
  const factory TicketRequester({
    @JsonKey(name: 'user_id') String? userId,
    @Default('') String name,
    @Default('') String email,
    @Default('') String phone,
    @JsonKey(name: 'admission_no') @Default('') String admissionNo,
  }) = _TicketRequester;

  /// From JSON.
  factory TicketRequester.fromJson(Map<String, dynamic> json) =>
      _$TicketRequesterFromJson(json);
}

/// `GET support/my-tickets/` (the caller's) or `support/all-tickets/` (the
/// whole queue, Admin group only), newest first.
@freezed
abstract class MyTickets with _$MyTickets {
  /// Creates the list.
  const factory MyTickets({@Default(<Ticket>[]) List<Ticket> results}) =
      _MyTickets;

  /// From JSON.
  factory MyTickets.fromJson(Map<String, dynamic> json) =>
      _$MyTicketsFromJson(json);
}

/// One message on a ticket: [content] is sanitized HTML.
@freezed
abstract class TicketMessage with _$TicketMessage {
  /// Creates a message.
  const factory TicketMessage({
    required String id,
    @JsonKey(name: 'from_support') @Default(false) bool fromSupport,
    @Default('') String content,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _TicketMessage;

  /// From JSON.
  factory TicketMessage.fromJson(Map<String, dynamic> json) =>
      _$TicketMessageFromJson(json);
}

/// `GET support/my-tickets/<name>/thread/`: read only.
@freezed
abstract class TicketThread with _$TicketThread {
  /// Creates the thread.
  const factory TicketThread({
    required Ticket ticket,
    @Default('') String description,
    @Default(<TicketMessage>[]) List<TicketMessage> messages,
  }) = _TicketThread;

  /// From JSON.
  factory TicketThread.fromJson(Map<String, dynamic> json) =>
      _$TicketThreadFromJson(json);
}

/// What the student fills in to raise a ticket.
@freezed
abstract class NewTicket with _$NewTicket {
  /// Creates the draft.
  const factory NewTicket({
    required String subject,
    required String description,
    required String phone,
    String? email,
    @JsonKey(name: 'admission_no') String? admissionNo,
    int? campus,
  }) = _NewTicket;

  /// From JSON.
  factory NewTicket.fromJson(Map<String, dynamic> json) =>
      _$NewTicketFromJson(json);
}

/// `201 {reference, subject}`.
@freezed
abstract class TicketCreated with _$TicketCreated {
  /// Creates the answer.
  const factory TicketCreated({
    required String reference,
    @Default('') String subject,
  }) = _TicketCreated;

  /// From JSON.
  factory TicketCreated.fromJson(Map<String, dynamic> json) =>
      _$TicketCreatedFromJson(json);
}
