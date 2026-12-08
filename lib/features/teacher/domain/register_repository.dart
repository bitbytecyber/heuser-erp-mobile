import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/outbox_flush.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';

/// A class's register, cache first, and its marks: sent at once and kept on
/// the phone (the outbox) until the server has taken them.
abstract interface class RegisterRepository {
  /// The register as last read on this phone, or `null`.
  Future<SessionRegister?> cachedRegister(int session, {required int userId});

  /// Reads the register; a success is cached.
  Future<Result<SessionRegister>> fetchRegister(
    int session, {
    required int userId,
  });

  /// Sends [marks] (`POST …/mark/`). Not retried: the caller decides.
  Future<Result<MarkResult>> send(PendingMarks marks);

  /// The submission waiting for [session], or `null`.
  Future<PendingMarks?> pending(int session, {required int userId});

  /// Every submission waiting on this phone (Today's "not sent yet").
  Future<List<PendingMarks>> allPending({required int userId});

  /// Keeps [marks] until [clearPending]; replaces any older one for the
  /// same class (it carries the latest marks).
  Future<void> keepPending(PendingMarks marks, {required int userId});

  /// Drops the submission for [session].
  Future<void> clearPending(int session, {required int userId});

  /// Sends every waiting submission (the shell's sync, on reconnect and
  /// resume): one taken is dropped, one refused by a rule is kept with the
  /// server's reason and not sent again until its register opens.
  Future<FlushResult> flushPending({required int userId});
}
