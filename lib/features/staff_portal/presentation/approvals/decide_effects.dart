import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_rules.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/decide_words.dart';

/// What each answer does, in the office's words; only the yes answer when
/// the item has no second one (an offer already on hold).
class DecideEffects extends StatelessWidget {
  /// Creates the block.
  const DecideEffects({required this.item, super.key});

  /// The approval.
  final ApprovalItem item;

  @override
  Widget build(BuildContext context) {
    final d = Translations.of(context).staffPortal.decide;
    final (yes, no) = d.effects(item);
    Widget block(String title, String body, HTone tone) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: HSpace.x1),
          child: HIcon(
            tone == HTone.success ? HIcons.checkCircle : HIcons.close,
            size: HIconSize.sm,
            color: tone.resolveSolid(context.h).$1,
          ),
        ),
        HSpace.hgap2,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HText(title, style: HTextStyle.titleSm),
              HText(body, style: HTextStyle.bodySm, tone: HTextTone.secondary),
            ],
          ),
        ),
      ],
    );
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          block(d.ifYes(item.kind), yes, HTone.success),
          if (canDecline(item)) ...[
            HSpace.gap3,
            block(d.ifNo(item.kind), no, HTone.neutral),
          ],
        ],
      ),
    );
  }
}
