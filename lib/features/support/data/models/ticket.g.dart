// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Ticket _$TicketFromJson(Map<String, dynamic> json) => _Ticket(
  id: json['id'] as String,
  subject: json['subject'] as String? ?? '',
  status: json['status'] as String? ?? '',
  priority: json['priority'] as String? ?? '',
  openedAt: json['opened_at'] as String?,
  firstRespondedAt: json['first_responded_at'] as String?,
  resolvedAt: json['resolved_at'] as String?,
  requester: json['requester'] == null
      ? null
      : TicketRequester.fromJson(json['requester'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TicketToJson(_Ticket instance) => <String, dynamic>{
  'id': instance.id,
  'subject': instance.subject,
  'status': instance.status,
  'priority': instance.priority,
  'opened_at': instance.openedAt,
  'first_responded_at': instance.firstRespondedAt,
  'resolved_at': instance.resolvedAt,
  'requester': instance.requester?.toJson(),
};

_TicketRequester _$TicketRequesterFromJson(Map<String, dynamic> json) =>
    _TicketRequester(
      userId: json['user_id'] as String?,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      admissionNo: json['admission_no'] as String? ?? '',
    );

Map<String, dynamic> _$TicketRequesterToJson(_TicketRequester instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'admission_no': instance.admissionNo,
    };

_MyTickets _$MyTicketsFromJson(Map<String, dynamic> json) => _MyTickets(
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => Ticket.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Ticket>[],
);

Map<String, dynamic> _$MyTicketsToJson(_MyTickets instance) =>
    <String, dynamic>{
      'results': instance.results.map((e) => e.toJson()).toList(),
    };

_TicketMessage _$TicketMessageFromJson(Map<String, dynamic> json) =>
    _TicketMessage(
      id: json['id'] as String,
      fromSupport: json['from_support'] as bool? ?? false,
      content: json['content'] as String? ?? '',
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$TicketMessageToJson(_TicketMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from_support': instance.fromSupport,
      'content': instance.content,
      'created_at': instance.createdAt,
    };

_TicketThread _$TicketThreadFromJson(Map<String, dynamic> json) =>
    _TicketThread(
      ticket: Ticket.fromJson(json['ticket'] as Map<String, dynamic>),
      description: json['description'] as String? ?? '',
      messages:
          (json['messages'] as List<dynamic>?)
              ?.map((e) => TicketMessage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TicketMessage>[],
    );

Map<String, dynamic> _$TicketThreadToJson(_TicketThread instance) =>
    <String, dynamic>{
      'ticket': instance.ticket.toJson(),
      'description': instance.description,
      'messages': instance.messages.map((e) => e.toJson()).toList(),
    };

_NewTicket _$NewTicketFromJson(Map<String, dynamic> json) => _NewTicket(
  subject: json['subject'] as String,
  description: json['description'] as String,
  phone: json['phone'] as String,
  email: json['email'] as String?,
  admissionNo: json['admission_no'] as String?,
  campus: (json['campus'] as num?)?.toInt(),
);

Map<String, dynamic> _$NewTicketToJson(_NewTicket instance) =>
    <String, dynamic>{
      'subject': instance.subject,
      'description': instance.description,
      'phone': instance.phone,
      'email': instance.email,
      'admission_no': instance.admissionNo,
      'campus': instance.campus,
    };

_TicketCreated _$TicketCreatedFromJson(Map<String, dynamic> json) =>
    _TicketCreated(
      reference: json['reference'] as String,
      subject: json['subject'] as String? ?? '',
    );

Map<String, dynamic> _$TicketCreatedToJson(_TicketCreated instance) =>
    <String, dynamic>{
      'reference': instance.reference,
      'subject': instance.subject,
    };
