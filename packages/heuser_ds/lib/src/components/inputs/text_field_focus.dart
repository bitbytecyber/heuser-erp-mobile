import 'package:flutter/services.dart' show SystemChannels;
import 'package:flutter/widgets.dart';

/// Makes a field's whole box the target. The editor and the trailing button
/// win their own taps; this takes the rest (padding, icon, label).
class TextFieldTapTarget extends StatelessWidget {
  /// Wraps the field's frame.
  const TextFieldTapTarget({
    required this.focus,
    required this.enabled,
    required this.readOnly,
    required this.child,
    this.onTap,
    super.key,
  });

  /// The editor's focus.
  final FocusNode focus;

  /// Whether the field takes input at all.
  final bool enabled;

  /// A read-only field (a picker) never raises the keyboard.
  final bool readOnly;

  /// The field's own tap callback.
  final VoidCallback? onTap;

  /// The frame.
  final Widget child;

  void _tap() {
    if (!focus.hasFocus) {
      focus.requestFocus();
    } else if (!readOnly) {
      // Focused with the keyboard put away: bring it back.
      SystemChannels.textInput.invokeMethod<void>('TextInput.show').ignore();
    }
    onTap?.call();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.translucent,
    excludeFromSemantics: true,
    onTap: enabled ? _tap : null,
    child: child,
  );
}

/// "Next" on the keyboard: moves focus from [current] to the next *text
/// field* in reading order. Flutter's default stops on the next focusable
/// control, which is usually the field's own show/hide button, and the
/// keyboard closes. With no field after it, [current] simply unfocuses.
void focusNextTextField(FocusNode current) {
  final scope = current.nearestScope;
  if (scope == null) return;
  final ordered = _ReadingOrder().of(scope, current);
  for (final node in ordered.skip(ordered.indexOf(current) + 1)) {
    final field = node.context?.findAncestorStateOfType<EditableTextState>();
    if (field != null) {
      node.requestFocus();
      return;
    }
  }
  current.unfocus();
}

/// Reading order of a scope's focusable nodes (the sort is protected API).
class _ReadingOrder extends ReadingOrderTraversalPolicy {
  List<FocusNode> of(FocusScopeNode scope, FocusNode current) =>
      sortDescendants(scope.traversalDescendants, current).toList();
}
