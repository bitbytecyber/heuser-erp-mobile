import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// Asks why a commitment is rejected. The reason is optional, as on the web
/// portal ("Reason (optional)"); resolves with it (possibly empty), or
/// `null` when dismissed.
abstract final class RejectSheet {
  /// Shows the sheet.
  static Future<String?> show(BuildContext context) =>
      HBottomSheet.show<String>(context, builder: (_) => const _RejectBody());
}

class _RejectBody extends StatefulWidget {
  const _RejectBody();

  @override
  State<_RejectBody> createState() => _RejectBodyState();
}

class _RejectBodyState extends State<_RejectBody> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  void _send() => Navigator.of(context).pop(_reason.text.trim());

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.counselling;
    return HBottomSheet(
      title: t.rejectTitle,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HTextField(
            controller: _reason,
            label: t.rejectLabel,
            hint: t.rejectHint,
            autofocus: true,
            maxLines: 4,
            minLines: 2,
            maxLength: 255,
          ),
          HSpace.gap3,
          HButton.filled(label: t.rejectSend, onPressed: _send),
        ],
      ),
    );
  }
}
