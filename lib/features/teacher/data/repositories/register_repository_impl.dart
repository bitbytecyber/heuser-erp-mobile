import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/core/storage/json_outbox.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/register_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/outbox_flush.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_repository.dart';

/// [RegisterRepository]: registers cached per user (read-only offline), and
/// the outbox, one JSON file per user in the drafts folder holding every
/// submission not yet taken by the server. Both are wiped on sign-out. Sends
/// run one at a time ([SerialRunner]) whoever asks: the open register or
/// the shell's sync.
class RegisterRepositoryImpl implements RegisterRepository {
  /// Creates the repository.
  RegisterRepositoryImpl(this._api, JsonFileCache cache, JsonFileCache outbox)
    : _cached = CachedReads(cache),
      _outbox = JsonOutbox<PendingMarks>(
        outbox,
        name: 'register_outbox',
        fromJson: PendingMarks.fromJson,
        toJson: (p) => p.toJson(),
        keyOf: (p) => p.session,
      );

  final RegisterApi _api;
  final CachedReads _cached;
  final JsonOutbox<PendingMarks> _outbox;
  final _sends = SerialRunner();

  String _key(int userId, int session) => 'tp_${userId}_register_$session';

  @override
  Future<SessionRegister?> cachedRegister(int session, {required int userId}) =>
      _cached.read(_key(userId, session), SessionRegister.fromJson);

  @override
  Future<Result<SessionRegister>> fetchRegister(
    int session, {
    required int userId,
  }) => _cached.fetch(
    _key(userId, session),
    () => _api.fetchRegister(session),
    (r) => r.toJson(),
  );

  @override
  Future<Result<MarkResult>> send(PendingMarks marks) =>
      _sends.run(() => _api.markSession(marks));

  @override
  Future<List<PendingMarks>> allPending({required int userId}) =>
      _outbox.all(userId: userId);

  @override
  Future<PendingMarks?> pending(int session, {required int userId}) =>
      _outbox.find(session, userId: userId);

  @override
  Future<void> keepPending(PendingMarks marks, {required int userId}) =>
      _outbox.keep(marks, userId: userId);

  @override
  Future<void> clearPending(int session, {required int userId}) =>
      _outbox.drop(session, userId: userId);

  @override
  Future<FlushResult> flushPending({required int userId}) => _outbox.flush(
    userId: userId,
    runner: _sends,
    send: _api.markSession,
    isRefused: (p) => p.refused != null,
    markRefused: (p, f) => p.copyWith(refused: refusalText(f)),
  );
}
