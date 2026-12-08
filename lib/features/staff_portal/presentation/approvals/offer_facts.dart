import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';

/// What the web's approval card shows of an admissions offer: the hold (or
/// the Admission Manager's "asked again"), the scholarships with their
/// reasons and total, what is due now and monthly, each fee after
/// scholarships, the condition and the reply-by date. The figures are
/// changed on the web, which the card says.
class OfferFacts extends StatelessWidget {
  /// Creates the facts.
  const OfferFacts({required this.item, super.key});

  /// The offer as listed.
  final ApprovalItem item;

  @override
  Widget build(BuildContext context) {
    final d = Translations.of(context).staffPortal.decide;
    final total = percentLabel(item.scholarshipPercent);
    final note = item.held ? item.holdNote : item.reason;
    Widget card(List<Widget> rows) => HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, r) in rows.indexed) ...[if (i > 0) HSpace.gap3, r],
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (note.isNotEmpty) ...[
          HCard(
            elevation: HCardElevation.flat,
            color: context.h.colors.warningSoft,
            child: HKeyValue(
              label: item.held ? d.heldNote : d.askedAgain,
              value: note,
            ),
          ),
          HSpace.gap4,
        ],
        card([
          HKeyValue(
            label: d.scholarshipTotal,
            value: total.isEmpty ? d.noScholarship : total,
          ),
          for (final s in item.scholarships)
            HKeyValue(
              label: s.name,
              value: [
                percentLabel(s.percent),
                if (s.reason.isNotEmpty) s.reason,
              ].join(' · '),
            ),
        ]),
        HSpace.gap4,
        card([
          if (item.dueNow != null)
            HKeyValue(label: d.dueNow, value: formatMoneyString(item.dueNow)),
          if (item.monthly != null && parseMoney(item.monthly) != 0)
            HKeyValue(label: d.monthly, value: formatMoneyString(item.monthly)),
          if (item.fees.isNotEmpty) HText(d.fees, style: HTextStyle.titleSm),
          for (final f in item.fees)
            HKeyValue(
              label: f.label,
              value: parseMoney(f.net) == parseMoney(f.amount)
                  ? formatMoneyString(f.net)
                  : d.feeLine(
                      net: formatMoneyString(f.net),
                      gross: formatMoneyString(f.amount),
                    ),
              inline: true,
            ),
        ]),
        HSpace.gap4,
        card([
          if (item.conditions.isNotEmpty)
            HKeyValue(label: d.condition, value: item.conditions),
          HKeyValue(
            label: d.replyBy,
            value: item.deadline == null
                ? d.noDeadline
                : isoDateLabel(item.deadline, 'd MMM y'),
          ),
          HText(
            d.editOnWeb,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
        ]),
      ],
    );
  }
}
