import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/applications/presentation/widgets/application_card.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/inbox_item.dart';

/// One inbox entry: unread entries carry the brand tint and dot.
class NotificationCard extends StatelessWidget {
  /// Creates the card.
  const NotificationCard({required this.item, required this.onTap, super.key});

  /// The entry.

  final InboxItem item;

  /// Opens it.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final c = context.h.colors;
    return HCard(
      onTap: onTap,
      color: item.isRead ? null : c.brandSoft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: HSpace.x1),
            child: Semantics(
              label: item.isRead ? null : t.notifications.unreadA11y,
              child: HBadge(count: item.isRead ? 0 : null, tone: HTone.brand),
            ),
          ),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Unread reads stronger through tone (and the card tint and
                // dot), not a hand-picked weight.
                HText(
                  item.title,
                  style: HTextStyle.titleSm,
                  tone: item.isRead ? HTextTone.secondary : HTextTone.primary,
                ),
                if (item.body.isNotEmpty) ...[
                  HSpace.gap1,
                  HText(
                    item.body,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                    maxLines: 3,
                  ),
                ],
                HSpace.gap1,
                HText(
                  [
                    if (item.categoryLabel.isNotEmpty) item.categoryLabel,
                    relativeTime(item.createdAtTime, t),
                  ].join(' · '),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.tertiary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
