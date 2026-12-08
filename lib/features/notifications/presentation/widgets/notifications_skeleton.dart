import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/inbox_item.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/widgets/notification_card.dart';

/// The inbox while its first page loads: the real group header and cards
/// with placeholder text, shimmering, so the swap to the list is in place.
class NotificationsSkeleton extends StatelessWidget {
  /// Creates the skeleton.
  const NotificationsSkeleton({super.key});

  static const _placeholder = [
    InboxItem(
      id: -1,
      categoryLabel: 'Category',
      title: 'A notification title',
      body: 'A line or two of the notification text goes here.',
    ),
    InboxItem(
      id: -2,
      categoryLabel: 'Category',
      title: 'Another notification',
      body: 'A line of text.',
    ),
    InboxItem(
      id: -3,
      categoryLabel: 'Category',
      title: 'A third notification title',
      body: 'A line or two of the notification text goes here.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HSpace.gutter,
        HSpace.x3,
        HSpace.gutter,
        HSpace.x2,
      ),
      child: HSkeleton(
        enabled: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HText(
              t.notifications.today.toUpperCase(),
              style: HTextStyle.labelSm,
              tone: HTextTone.secondary,
            ),
            for (final item in _placeholder) ...[
              HSpace.gap2,
              NotificationCard(item: item, onTap: () {}),
            ],
          ],
        ),
      ),
    );
  }
}
