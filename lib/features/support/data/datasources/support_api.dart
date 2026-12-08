import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';

/// Helpdesk tickets (`/api/v1/support/…`), read live from Frappe Helpdesk:
/// the caller's own, and for the Admin group the whole queue. Raw JSON (no
/// envelope). Gated by the `support` switch: off, the module gate hides it
/// (`404`, `hidden_when_off`). A Helpdesk outage, or Frappe not set up, is
/// `503 {code: support_unavailable}`.
class SupportApi {
  /// Creates the api.
  SupportApi(this._dio);

  final Dio _dio;

  /// `support/my-tickets/`
  static const myTickets = 'api/v1/support/my-tickets/';

  /// `support/all-tickets/`: every ticket, newest first, at most 200
  /// (`IsAdminOnly`: the Admin group or a superuser).
  static const allTickets = 'api/v1/support/all-tickets/';

  /// `support/my-tickets/{name}/thread/`
  static String thread(String name) =>
      '$myTickets${Uri.encodeComponent(name)}/thread/';

  /// `GET my-tickets/`
  Future<Result<MyTickets>> fetchTickets() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(myTickets);
    return MyTickets.fromJson(r.data!);
  });

  /// `GET all-tickets/`
  Future<Result<MyTickets>> fetchQueue() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(allTickets);
    return MyTickets.fromJson(r.data!);
  });

  /// `POST my-tickets/`: throttled to 20 an hour (`429`).
  Future<Result<TicketCreated>> createTicket(NewTicket t) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      myTickets,
      data: {
        'subject': t.subject,
        'description': t.description,
        'phone': t.phone,
        if (t.email != null && t.email!.isNotEmpty) 'email': t.email,
        if (t.admissionNo != null && t.admissionNo!.isNotEmpty)
          'admission_no': t.admissionNo,
        'campus': ?t.campus,
      },
    );
    return TicketCreated.fromJson(r.data!);
  });

  /// `GET my-tickets/{name}/thread/`
  Future<Result<TicketThread>> fetchThread(String name) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(thread(name));
    return TicketThread.fromJson(r.data!);
  });
}
