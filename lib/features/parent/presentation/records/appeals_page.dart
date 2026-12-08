import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_records.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/ward_read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// The Ward's appeals (§49.3), read-only: what was appealed, to whom, where
/// it stands and the outcome. Reads `ReadCubit<WardAppeals>`.
class ParentAppealsPage extends StatelessWidget {
  /// Creates the page.
  const ParentAppealsPage({super.key});

  static const _placeholder = WardAppeals(
    appeals: [
      WardAppeal(
        id: 0,
        kindLabel: 'Suspension (§9)',
        consequence: 'What the appeal is against, in full',
        authorityLabel: 'Dean',
        filedAt: '2026-01-01',
        statusLabel: 'Pending',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    return WardReadPage<WardAppeals>(
      title: t.appealsTitle,
      failedTitle: t.appealsFailed,
      placeholder: _placeholder,
      builder: (context, a) => [
        HText(
          t.appealsNote,
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
        HSpace.gap3,
        SectionCard(
          title: t.appealsTitle,
          empty: t.appealsNone,
          rows: [for (final x in a.appeals) _AppealRow(x)],
        ),
      ],
    );
  }
}

class _AppealRow extends StatelessWidget {
  const _AppealRow(this.a);
  final WardAppeal a;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    final tone = switch (a.status) {
      'upheld' || 'allowed' => HTone.success,
      'dismissed' || 'out_of_time' || 'refused' => HTone.danger,
      _ => HTone.info,
    };
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: HSpace.x2,
            runSpacing: HSpace.x1,
            children: [
              HStatusPill(a.statusLabel, tone: tone),
              HText(
                a.kindLabel,
                style: HTextStyle.labelMd,
                tone: HTextTone.secondary,
              ),
            ],
          ),
          HSpace.gap1,
          HText(a.consequence, style: HTextStyle.titleSm),
          HText(
            t.filedOn(
              date: isoDateLabel(a.filedAt, 'd MMM yyyy'),
              authority: a.authorityLabel,
            ),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (a.decidedAt != null)
            HText(
              t.decidedOn(date: isoDateLabel(a.decidedAt, 'd MMM yyyy')),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            )
          else if (a.decisionDue != null)
            HText(
              t.decisionBy(date: isoDateLabel(a.decisionDue, 'EEE d MMM')),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
        ],
      ),
    );
  }
}
