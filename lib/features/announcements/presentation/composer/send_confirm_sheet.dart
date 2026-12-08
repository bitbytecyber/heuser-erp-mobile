import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/audience_options.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcement_draft.dart';

/// Asked before an announcement goes out: how many people it reaches and
/// the first of them, how they will get it, and that it cannot be taken
/// back. Resolves `true` to send.
class SendConfirmSheet extends StatelessWidget {
  /// Creates the sheet.
  const SendConfirmSheet({
    required this.draft,
    required this.preview,
    super.key,
  });

  /// What is being sent.
  final AnnouncementDraft draft;

  /// Who it reaches (the server's count, writes nothing).
  final AudiencePreview preview;

  /// Shows the sheet.
  static Future<bool> ask(
    BuildContext context, {
    required AnnouncementDraft draft,
    required AudiencePreview preview,
  }) async =>
      await HBottomSheet.show<bool>(
        context,
        builder: (_) => SendConfirmSheet(draft: draft, preview: preview),
      ) ??
      false;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.announcements;
    final shown = preview.sampleUsers.take(5).toList();
    final more = preview.count - shown.length;
    return HBottomSheet(
      title: t.confirmTitle,
      closeLabel: tr.common.close,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          HText(t.confirmReach(n: preview.count), style: HTextStyle.titleMd),
          HSpace.gap3,
          HCard(
            elevation: HCardElevation.flat,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final p in shown)
                  Padding(
                    padding: const EdgeInsets.only(bottom: HSpace.x1),
                    child: HText(
                      [
                        p.displayName,
                        if (p.role.isNotEmpty) p.role,
                      ].join(' · '),
                      style: HTextStyle.bodySm,
                    ),
                  ),
                if (more > 0)
                  HText(
                    t.andMore(n: more),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
              ],
            ),
          ),
          HSpace.gap3,
          HText(
            draft.email ? t.confirmHowEmail : t.confirmHow,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (draft.priority == 'urgent') ...[
            HSpace.gap2,
            HText(
              t.confirmUrgent,
              style: HTextStyle.bodySm,
              tone: HTextTone.danger,
            ),
          ],
          HSpace.gap2,
          HText(
            t.confirmFinal,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          HSpace.gap4,
          HButton.filled(
            label: t.confirmSend(n: preview.count),
            icon: HIcons.send,
            onPressed: () => Navigator.of(context).pop(true),
          ),
          HSpace.gap2,
          HButton.ghost(
            label: tr.common.cancel,
            onPressed: () => Navigator.of(context).pop(false),
          ),
        ],
      ),
    );
  }
}
