import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';

/// The words for [f], preferring the server's own `detail` where the
/// student portal sends one to show verbatim (a refused challan, the
/// finance lock) over the generic copy.
String serverText(Failure f, Translations t) => switch (f) {
  NotFound(:final message?) ||
  Forbidden(:final message?) ||
  Conflict(:final message?) => message,
  _ => failureMessage(f, t),
};
