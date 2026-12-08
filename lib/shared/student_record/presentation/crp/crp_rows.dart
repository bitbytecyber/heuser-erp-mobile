import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/crp_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';

/// One of the student's places: the CRP, its group and status, the CRP %
/// (kept apart from class attendance), Leave while it can be left, and a
/// withdrawal with its appeal.
class PlaceRow extends StatelessWidget {
  /// Creates the row.
  const PlaceRow({
    required this.place,
    required this.today,
    required this.busyKey,
    this.onLeave,
    this.onAppeal,
    super.key,
  });

  /// The place.
  final CrpPlace place;

  /// Today (for the appeal deadline).
  final DateTime today;

  /// The action in flight, if any.
  final String? busyKey;

  /// Leave (the page confirms).
  final VoidCallback? onLeave;

  /// Appeal (the page asks for the grounds).
  final VoidCallback? onAppeal;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.crp;
    final p = place;
    final f = p.figure;
    final w = p.withdrawal;
    final live = isLivePlace(p);
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: HText(p.crpName, style: HTextStyle.titleSm)),
              HSpace.hgap2,
              Flexible(
                child: HText(
                  p.statusLabel,
                  style: HTextStyle.labelSm,
                  tone: p.status == 'held'
                      ? HTextTone.warning
                      : HTextTone.secondary,
                  align: TextAlign.right,
                ),
              ),
            ],
          ),
          HText(
            p.groupName,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (p.status == 'held') ...[
            HText(
              t.feeDue(amount: formatMoneyString(p.feeDue)),
              style: HTextStyle.bodySm,
            ),
            if (p.holdExpiresOn != null)
              HText(
                t.payBy(date: isoDateLabel(p.holdExpiresOn, 'EEE d MMM')),
                style: HTextStyle.bodySm,
                tone: HTextTone.warning,
              ),
          ],
          if (f != null && live) ...[
            HSpace.gap2,
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: HText(
                    t.crpPercent,
                    style: HTextStyle.labelSm,
                    tone: HTextTone.secondary,
                  ),
                ),
                HSpace.hgap2,
                // Flexible: "Counts after N more classes" wraps at large
                // text instead of pushing past the card.
                Flexible(
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: HText(
                      f.percent == null
                          ? t.countsAfter(n: f.activatesIn)
                          : '${percentLabel(f.percent!)}%',
                      style: f.percent == null
                          ? HTextStyle.bodySm
                          : HTextStyle.figure,
                      weight: f.percent == null ? null : FontWeight.w700,
                      tone: f.percent == null
                          ? HTextTone.tertiary
                          : HTextTone.primary,
                      align: TextAlign.end,
                      tabular: true,
                    ),
                  ),
                ),
              ],
            ),
            if (f.delivered > 0)
              HText(
                t.attendedOf(n: f.delivered, attended: '${f.attended}'),
                style: HTextStyle.bodySm,
                tone: HTextTone.tertiary,
                tabular: true,
              ),
          ],
          if (w != null) ...[
            HSpace.gap2,
            HText(
              t.withdrawn,
              style: HTextStyle.labelSm,
              tone: HTextTone.warning,
            ),
            if (w.reason.isNotEmpty)
              HText(
                w.reason,
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
            if (w.appeal case final a?)
              HText(
                switch (a.status) {
                  'upheld' => t.appealUpheld,
                  'dismissed' => t.appealDismissed,
                  _ => t.appealPending,
                },
                style: HTextStyle.labelSm,
                tone: HTextTone.secondary,
              )
            else if (canAppeal(p, today)) ...[
              HText(
                t.appealBy(date: isoDateLabel(w.appealBy, 'EEE d MMM')),
                style: HTextStyle.labelSm,
                tone: HTextTone.warning,
              ),
              if (onAppeal != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: HButton.outline(
                    label: t.appeal,
                    size: HButtonSize.sm,
                    loading: busyKey == 'appeal:${w.id}',
                    onPressed: busyKey == null ? onAppeal : null,
                  ),
                ),
            ],
          ],
          // A Guardian sees the place but cannot leave it (no [onLeave]).
          if (onLeave == null)
            const SizedBox.shrink()
          else if (leaveClosed(p))
            HText(
              t.leaveClosed,
              style: HTextStyle.bodySm,
              tone: HTextTone.tertiary,
            )
          else if (canLeavePlace(p))
            Align(
              alignment: Alignment.centerLeft,
              child: HButton.ghost(
                label: t.leave,
                size: HButtonSize.sm,
                loading: busyKey == 'leave:${p.id}',
                onPressed: busyKey == null ? onLeave : null,
              ),
            ),
        ],
      ),
    );
  }
}

/// An open CRP: name, "Suits your subjects", what it is, start, fee and
/// sign-up close; then its groups, each tappable to check and join.
class CrpOfferCard extends StatelessWidget {
  /// Creates the card.
  const CrpOfferCard({required this.crp, required this.onGroup, super.key});

  /// The CRP.
  final CrpOffer crp;

  /// A group tapped.
  final ValueChanged<CrpGroupRow> onGroup;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.crp;
    final rule = BorderSide(color: context.h.colors.divider);
    final facts = [
      if (crp.startDate != null)
        t.startsOn(date: isoDateLabel(crp.startDate, 'd MMM')),
      t.feeDue(amount: formatMoneyString(crp.fee)),
      if (crp.signupClosesOn != null)
        t.closesOn(date: isoDateLabel(crp.signupClosesOn, 'd MMM')),
    ].join(' · ');
    return HCard(
      elevation: HCardElevation.flat,
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(crp.name, style: HTextStyle.titleMd),
                if (crp.suitsYou)
                  HText(
                    t.suits,
                    style: HTextStyle.labelSm,
                    tone: HTextTone.brand,
                  ),
                if (crp.description.isNotEmpty)
                  HText(crp.description, tone: HTextTone.secondary),
                HText(
                  facts,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.tertiary,
                ),
              ],
            ),
          ),
          for (final g in crp.groups)
            DecoratedBox(
              decoration: BoxDecoration(border: Border(top: rule)),
              child: HPressable(
                onPressed: crp.openNow ? () => onGroup(g) : null,
                semanticsLabel: g.name,
                builder: (context, _) => Padding(
                  padding: const EdgeInsets.all(HSpace.x3),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HText(g.name, style: HTextStyle.titleSm),
                            for (final s in g.slots)
                              HText(
                                slotLabel(s),
                                style: HTextStyle.bodySm,
                                tone: HTextTone.secondary,
                                tabular: true,
                              ),
                            HText(
                              crp.openNow
                                  ? t.seatsLeft(n: g.seatsLeft)
                                  : t.notOpenYet,
                              style: HTextStyle.labelSm,
                              tone: HTextTone.tertiary,
                            ),
                          ],
                        ),
                      ),
                      if (crp.openNow)
                        const HIcon(
                          HIcons.chevronRight,
                          size: HIconSize.sm,
                          tone: HTextTone.tertiary,
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
