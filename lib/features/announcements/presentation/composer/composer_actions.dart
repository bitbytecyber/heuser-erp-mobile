import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/composer/composer_cubit.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// The composer's two buttons, pinned at the bottom: keep it as a draft,
/// or send it (after the confirmation).
class ComposerActions extends StatelessWidget {
  /// Creates the bar.
  const ComposerActions({
    required this.busy,
    required this.onSave,
    required this.onSend,
    super.key,
  });

  /// What is on its way, if anything.
  final ComposerBusy? busy;

  /// Saves the draft.
  final VoidCallback onSave;

  /// Starts sending.
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).announcements;
    return Padding(
      padding: const EdgeInsets.all(HSpace.gutter),
      child: CappedText(
        child: Row(
          children: [
            Expanded(
              child: HButton.outline(
                label: t.saveDraft,
                loading: busy == ComposerBusy.saving,
                onPressed: busy != null ? null : onSave,
              ),
            ),
            HSpace.hgap3,
            Expanded(
              child: HButton.filled(
                label: t.send,
                icon: HIcons.send,
                loading: busy == ComposerBusy.sending,
                onPressed: busy != null ? null : onSend,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
