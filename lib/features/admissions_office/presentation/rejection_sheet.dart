import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// Asks for the note on a rejection decision and says what the answer
/// does; resolves with the note, or `null` when cancelled.
class RejectionSheet extends StatefulWidget {
  /// Creates the sheet.
  const RejectionSheet({required this.name, required this.confirm, super.key});

  /// The applicant.
  final String name;

  /// Confirming (`true`) or overturning.
  final bool confirm;

  /// Shows the sheet.
  static Future<String?> ask(
    BuildContext context, {
    required String name,
    required bool confirm,
  }) => HBottomSheet.show<String>(
    context,
    builder: (_) => RejectionSheet(name: name, confirm: confirm),
  );

  @override
  State<RejectionSheet> createState() => _RejectionSheetState();
}

class _RejectionSheetState extends State<RejectionSheet> {
  String _note = '';

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final a = tr.admissionsOffice;
    return HBottomSheet(
      title: widget.confirm
          ? a.confirmTitle(name: widget.name)
          : a.overturnTitle(name: widget.name),
      closeLabel: tr.common.close,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          HText(
            widget.confirm ? a.confirmBody : a.overturnBody,
            style: HTextStyle.bodySm,
          ),
          HSpace.gap4,
          HTextField(
            label: a.noteLabel,
            hint: a.noteHint,
            minLines: 2,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            onChanged: (v) => setState(() => _note = v),
          ),
          HSpace.gap4,
          if (widget.confirm)
            HButton.danger(
              label: a.confirmRejection,
              onPressed: () => Navigator.of(context).pop(_note.trim()),
            )
          else
            HButton.filled(
              label: a.overturnRejection,
              onPressed: () => Navigator.of(context).pop(_note.trim()),
            ),
          HSpace.gap2,
          HButton.ghost(
            label: tr.common.cancel,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
