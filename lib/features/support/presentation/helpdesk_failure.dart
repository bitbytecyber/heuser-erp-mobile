import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/support/domain/ticket_rules.dart';

/// The words for a Helpdesk failure: "unavailable right now" when the
/// Helpdesk is off or Frappe is down, the usual copy otherwise.
String helpdeskFailureText(Failure f, Translations t) =>
    isHelpdeskUnavailable(f) ? t.helpdesk.unavailable : failureMessage(f, t);

/// A failed first load, with Try again.
class HelpdeskFailureCard extends StatelessWidget {
  /// Creates the card.
  const HelpdeskFailureCard({
    required this.failure,
    required this.title,
    required this.onRetry,
    super.key,
  });

  /// What went wrong.
  final Failure failure;

  /// The headline when it is not "unavailable".
  final String title;

  /// Try again.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final off = isHelpdeskUnavailable(failure);
    return HCard(
      elevation: HCardElevation.flat,
      child: HEmptyState(
        compact: true,
        icon: off ? HIcons.hourglass : HIcons.warning,
        tone: off ? HTone.neutral : HTone.warning,
        title: off ? t.helpdesk.unavailable : title,
        message: off ? t.helpdesk.unavailableBody : failureMessage(failure, t),
        actionLabel: t.common.retry,
        onAction: onRetry,
      ),
    );
  }
}
