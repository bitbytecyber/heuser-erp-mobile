import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';

/// The answer to a meeting request: what to say, and whether to keep the
/// request open or close it. Resolves with the reply, or `null`.
abstract final class RespondSheet {
  /// Shows the sheet.
  static Future<MeetingReply?> show(
    BuildContext context, {
    String current = '',
  }) => HBottomSheet.show<MeetingReply>(
    context,
    builder: (_) => _Body(current: current),
  );
}

class _Body extends StatefulWidget {
  const _Body({required this.current});
  final String current;

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  late final _text = TextEditingController(text: widget.current);
  String _status = 'responded';
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.meetings;
    return HBottomSheet(
      title: t.respondTitle,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HTextField(
            controller: _text,
            label: t.respondLabel,
            hint: t.respondHint,
            minLines: 3,
            maxLines: 6,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            error: _error,
          ),
          HSpace.gap3,
          HText(t.respondAs, style: HTextStyle.labelLg),
          HSpace.gap1,
          HSegmented<String>(
            segments: [
              HSegment(value: 'responded', label: t.keepOpen),
              HSegment(value: 'closed', label: t.closeIt),
            ],
            value: _status,
            onChanged: (v) => setState(() => _status = v),
          ),
          HSpace.gap4,
          HButton.filled(
            label: t.respond,
            onPressed: () {
              final text = _text.text.trim();
              if (text.isEmpty) {
                setState(() => _error = t.respondRequired);
                return;
              }
              Navigator.of(context).pop((comment: text, status: _status));
            },
          ),
        ],
      ),
    );
  }
}
