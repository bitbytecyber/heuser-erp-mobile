import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// A bottom sheet that asks for one piece of text (an appeal's grounds, a
/// cancellation reason). Resolves with the trimmed text, or `null` when
/// dismissed. With `requiredMessage` an empty answer is refused in place.
abstract final class TextPromptSheet {
  /// Shows the sheet.
  static Future<String?> show(
    BuildContext context, {
    required String title,
    required String label,
    required String send,
    String? hint,
    String? requiredMessage,
    int maxLength = 255,
  }) => HBottomSheet.show<String>(
    context,
    builder: (_) => _Body(
      title: title,
      label: label,
      hint: hint,
      send: send,
      requiredMessage: requiredMessage,
      maxLength: maxLength,
    ),
  );
}

class _Body extends StatefulWidget {
  const _Body({
    required this.title,
    required this.label,
    required this.hint,
    required this.send,
    required this.requiredMessage,
    required this.maxLength,
  });
  final String title;
  final String label;
  final String? hint;
  final String send;
  final String? requiredMessage;
  final int maxLength;

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  final _text = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _send() {
    final v = _text.text.trim();
    if (v.isEmpty && widget.requiredMessage != null) {
      setState(() => _error = widget.requiredMessage);
      return;
    }
    Navigator.of(context).pop(v);
  }

  @override
  Widget build(BuildContext context) => HBottomSheet(
    title: widget.title,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HTextField(
          controller: _text,
          label: widget.label,
          hint: widget.hint,
          autofocus: true,
          maxLines: 4,
          minLines: 2,
          maxLength: widget.maxLength,
          error: _error,
        ),
        HSpace.gap3,
        HButton.filled(label: widget.send, onPressed: _send),
      ],
    ),
  );
}
