import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/preference_matrix.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/student_categories.dart';

/// The section's title as the student reads it.
String sectionTitle(PrefSection s, Translations t) => switch (s) {
  PrefSection.college => t.notifications.prefs.sectionCollege,
  PrefSection.classes => t.notifications.prefs.sectionClasses,
  PrefSection.wellbeing => t.notifications.prefs.sectionWellbeing,
  PrefSection.library => t.notifications.prefs.sectionLibrary,
  PrefSection.helpdesk => t.notifications.prefs.sectionHelpdesk,
  PrefSection.ward => t.notifications.prefs.sectionWard,
  PrefSection.money => t.notifications.prefs.sectionMoney,
  PrefSection.teaching => t.notifications.prefs.sectionTeaching,
  PrefSection.students => t.notifications.prefs.sectionStudents,
  PrefSection.staff => t.notifications.prefs.sectionStaff,
};

/// The channel's chip label.
String transportLabel(PrefTransport p, Translations t) => switch (p) {
  PrefTransport.inApp => t.notifications.prefs.inApp,
  PrefTransport.push => t.notifications.prefs.push,
  PrefTransport.email => t.notifications.prefs.email,
};

/// One category: its name and what it is about, then a chip per channel.
/// A required category shows its chips fixed and says so; a channel the
/// college does not use for it is a faded, untappable chip.
class CategoryRow extends StatelessWidget {
  /// Creates the row.
  const CategoryRow({
    required this.category,
    required this.cells,
    required this.onToggle,
    this.requiredLabel,
    super.key,
  });

  /// Says why a locked category cannot be turned off ("Required by college
  /// policy" for a Guardian's `parent.*` ones); the default otherwise.
  final String? requiredLabel;

  /// The category.
  final NotificationCategory category;

  /// Its resolved cells, in [PrefTransport] order.
  final List<PrefCell> cells;

  /// Flip `transport` to `enabled`.
  final void Function(PrefTransport transport, {required bool enabled})
  onToggle;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final locked = !category.allowUserDisable;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(category.label, style: HTextStyle.titleSm),
          if (category.description.isNotEmpty) ...[
            HSpace.gap1,
            HText(
              category.description,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          ],
          HSpace.gap2,
          Wrap(
            spacing: HSpace.x2,
            runSpacing: HSpace.x2,
            children: [
              for (final c in cells)
                Semantics(
                  hint: c.offered ? null : t.notifications.prefs.notOffered,
                  child: HChip(
                    transportLabel(c.transport, t),
                    icon: c.enabled ? HIcons.check : null,
                    selected: c.enabled,
                    enabled: c.editable,
                    onTap: c.editable
                        ? () {
                            HHaptics.selection().ignore();
                            onToggle(c.transport, enabled: !c.enabled);
                          }
                        : null,
                  ),
                ),
            ],
          ),
          if (locked) ...[
            HSpace.gap2,
            Row(
              children: [
                const HIcon(
                  HIcons.lock,
                  size: HIconSize.sm,
                  tone: HTextTone.tertiary,
                ),
                HSpace.hgap1,
                Expanded(
                  child: HText(
                    requiredLabel ?? t.notifications.prefs.required,
                    style: HTextStyle.labelSm,
                    tone: HTextTone.tertiary,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
