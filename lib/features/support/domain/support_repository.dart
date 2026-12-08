import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';

/// The student's Helpdesk tickets, cache first.
abstract interface class SupportRepository {
  /// The cached list, or `null`.
  Future<MyTickets?> cachedTickets({required int userId});

  /// The tickets; a success is cached.
  Future<Result<MyTickets>> fetchTickets({required int userId});

  /// The cached Helpdesk queue, or `null`.
  Future<MyTickets?> cachedQueue({required int userId});

  /// Every ticket (the Admin group's queue); a success is cached.
  Future<Result<MyTickets>> fetchQueue({required int userId});

  /// The cached thread of [name], or `null`.
  Future<TicketThread?> cachedThread(String name, {required int userId});

  /// One ticket's messages; a success is cached.
  Future<Result<TicketThread>> fetchThread(String name, {required int userId});

  /// Raises a ticket.
  Future<Result<TicketCreated>> create(NewTicket ticket);
}
