import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// Asks before a form with something typed is closed (the close button,
/// system Back); an untouched one closes at once. `Navigator.pop` after a
/// send is not stopped.
class DiscardGuard extends StatelessWidget {
  /// Guards [child] while [dirty].
  const DiscardGuard({required this.dirty, required this.child, super.key});

  /// There is something to lose.
  final bool dirty;

  /// The form.
  final Widget child;

  @override
  Widget build(BuildContext context) => PopScope<Object?>(
    canPop: !dirty,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) unawaited(_ask(context));
    },
    child: child,
  );

  Future<void> _ask(BuildContext context) async {
    final t = Translations.of(context).common;
    final navigator = Navigator.of(context);
    FocusManager.instance.primaryFocus?.unfocus();
    final discard = await HDialog.confirm(
      context,
      title: t.discardTitle,
      confirmLabel: t.discard,
      cancelLabel: t.keepEditing,
      destructive: true,
    );
    if (discard && context.mounted) navigator.pop();
  }
}
