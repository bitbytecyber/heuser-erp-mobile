import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/support/data/datasources/support_api.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/support_repository.dart';

/// [SupportRepository] over [SupportApi]; lists and threads are cached per
/// user (wiped on sign-out).
class SupportRepositoryImpl implements SupportRepository {
  /// Creates the repository.
  SupportRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final SupportApi _api;
  final CachedReads _cached;

  @override
  Future<MyTickets?> cachedTickets({required int userId}) =>
      _cached.read('tickets_$userId', MyTickets.fromJson);

  @override
  Future<Result<MyTickets>> fetchTickets({required int userId}) =>
      _cached.fetch('tickets_$userId', _api.fetchTickets, (t) => t.toJson());

  @override
  Future<MyTickets?> cachedQueue({required int userId}) =>
      _cached.read('ticket_queue_$userId', MyTickets.fromJson);

  @override
  Future<Result<MyTickets>> fetchQueue({required int userId}) =>
      _cached.fetch('ticket_queue_$userId', _api.fetchQueue, (t) => t.toJson());

  @override
  Future<TicketThread?> cachedThread(String name, {required int userId}) =>
      _cached.read('ticket_${userId}_$name', TicketThread.fromJson);

  @override
  Future<Result<TicketThread>> fetchThread(
    String name, {
    required int userId,
  }) => _cached.fetch(
    'ticket_${userId}_$name',
    () => _api.fetchThread(name),
    (t) => t.toJson(),
  );

  @override
  Future<Result<TicketCreated>> create(NewTicket ticket) =>
      _api.createTicket(ticket);
}
