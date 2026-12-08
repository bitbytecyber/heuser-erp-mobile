import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_records.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/ward_read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// The Ward's subject and teacher change requests (Part B), read-only: what
/// was asked, where it stands, the outcome with its rule. Reads
/// `ReadCubit<WardSubjectChanges>`.
class ParentChangesPage extends StatelessWidget {
  /// Creates the page.
  const ParentChangesPage({super.key});

  static const _placeholder = WardSubjectChanges(
    requests: [
      WardSubjectChange(
        id: 0,
        categoryLabel: 'Drop only',
        what: 'drop a subject',
        submittedAt: '2026-01-01',
        studentStatus: 'Where the request stands',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    return WardReadPage<WardSubjectChanges>(
      title: t.changesTitle,
      failedTitle: t.changesFailed,
      placeholder: _placeholder,
      builder: (context, c) => [
        HText(
          t.changesNote,
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
        HSpace.gap3,
        SectionCard(
          title: t.changesTitle,
          empty: t.changesNone,
          rows: [for (final r in c.requests) _ChangeRow(r)],
        ),
      ],
    );
  }
}

class _ChangeRow extends StatelessWidget {
  const _ChangeRow(this.r);
  final WardSubjectChange r;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    final (label, tone) = switch ((r.outcome, r.withdrawnAt)) {
      (_, final String _) => (t.withdrawn, HTone.neutral),
      ('approved', _) => (t.approved, HTone.success),
      ('refused', _) => (t.refused, HTone.danger),
      _ => (t.inProgress, HTone.info),
    };
    final what = r.what.isEmpty
        ? ''
        : '${r.what[0].toUpperCase()}${r.what.substring(1)}';
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: HText(what, style: HTextStyle.titleSm)),
              HSpace.hgap2,
              HStatusPill(label, tone: tone),
            ],
          ),
          HText(
            r.categoryLabel,
            style: HTextStyle.labelSm,
            tone: HTextTone.secondary,
          ),
          HSpace.gap1,
          HText(r.studentStatus, tone: HTextTone.secondary),
          if (r.rule case final rule? when rule.isNotEmpty)
            HText(rule, style: HTextStyle.labelSm, tone: HTextTone.secondary),
          for (final line in [
            if (r.submittedAt != null)
              t.submittedOn(date: isoDateLabel(r.submittedAt, 'd MMM yyyy')),
            if (r.effectiveOn != null)
              t.effectiveOn(date: isoDateLabel(r.effectiveOn, 'd MMM yyyy')),
            if (r.withdrawnAt != null)
              t.withdrawnOn(date: isoDateLabel(r.withdrawnAt, 'd MMM yyyy')),
            if (r.appealOutcome case final o?) t.appealOutcome(outcome: o),
          ])
            HText(line, style: HTextStyle.bodySm, tone: HTextTone.secondary),
        ],
      ),
    );
  }
}
