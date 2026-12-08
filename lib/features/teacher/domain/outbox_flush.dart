import 'package:heuser_erp_mobile/core/network/failure.dart';

/// What one background send of an outbox did: how many submissions the
/// server took, and how many still wait on the phone.
typedef FlushResult = ({int sent, int left});

/// The server's own words for a refusal kept on an outbox entry (shown when
/// the teacher opens it), or the failure's code.
String refusalText(Failure f) => switch (f) {
  Validation(:final message, :final code) => message ?? code,
  Forbidden(:final message) => message ?? 'forbidden',
  NotFound(:final message) => message ?? 'not_found',
  Conflict(:final message) => message ?? 'conflict',
  _ => f.runtimeType.toString(),
};
