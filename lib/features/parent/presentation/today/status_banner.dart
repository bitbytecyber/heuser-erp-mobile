import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_status.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// The status banner (the web's `ParentStatusBanner`): a suspension or a
/// probation in force, in the college's fixed wording per ground: what it
/// is, the rule, since when and what lifts it. Never the internal reason.
class StatusBanner extends StatelessWidget {
  /// Creates the banner; renders nothing when [status] is clear.
  const StatusBanner(this.status, {super.key});

  /// The status.
  final WardStatus status;

  @override
  Widget build(BuildContext context) {
    final s = status.suspension;
    final p = status.probation;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (s != null) _Suspension(s),
        if (s != null && p != null) HSpace.gap3,
        if (p != null) _Probation(p),
      ],
    );
  }
}

class _Suspension extends StatelessWidget {
  const _Suspension(this.s);
  final StatusSuspension s;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.today;
    return _Frame(
      tone: HTone.danger,
      pill: t.suspended,
      outcome: s.outcome,
      rows: [
        (t.ruleLabel, s.rule),
        (t.sinceLabel, isoDateLabel(s.startsOn, 'd MMM yyyy')),
        (t.liftLabel, s.liftCondition),
      ],
      footer: s.means,
    );
  }
}

class _Probation extends StatelessWidget {
  const _Probation(this.p);
  final StatusProbation p;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.today;
    return _Frame(
      tone: HTone.warning,
      pill: t.onProbation,
      outcome: p.outcome,
      rows: [
        (t.ruleLabel, p.rule),
        (t.sinceLabel, isoDateLabel(p.startsOn, 'd MMM yyyy')),
        if (p.endsOn != null)
          (t.untilLabel, isoDateLabel(p.endsOn, 'd MMM yyyy')),
        (t.exitLabel, p.exitConditions),
      ],
      conditions: [for (final c in p.conditions) c.text],
      footer: p.referred ? t.referred : '',
    );
  }
}

/// A status card: a pill, the ground, labelled facts, then conditions.
class _Frame extends StatelessWidget {
  const _Frame({
    required this.tone,
    required this.pill,
    required this.outcome,
    required this.rows,
    required this.footer,
    this.conditions = const [],
  });

  final HTone tone;
  final String pill;
  final String outcome;
  final List<(String, String)> rows;
  final List<String> conditions;
  final String footer;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.today;
    final c = context.h.colors;
    return HCard(
      elevation: HCardElevation.flat,
      color: tone == HTone.danger ? c.dangerSoft : c.warningSoft,
      borderColor: tone == HTone.danger ? c.dangerSoft : c.warningSoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HStatusPill(pill, tone: tone, solid: true),
          HSpace.gap2,
          HText(outcome, style: HTextStyle.titleMd),
          HSpace.gap3,
          for (final (label, value) in rows)
            if (value.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: HSpace.x2),
                child: MergeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HText(
                        label,
                        style: HTextStyle.labelSm,
                        tone: HTextTone.secondary,
                      ),
                      HText(value),
                    ],
                  ),
                ),
              ),
          if (conditions.isNotEmpty) ...[
            HText(
              t.conditionsLabel,
              style: HTextStyle.labelSm,
              tone: HTextTone.secondary,
            ),
            for (final line in conditions)
              HText('· $line', style: HTextStyle.bodySm),
            HSpace.gap2,
          ],
          if (footer.isNotEmpty)
            HText(footer, style: HTextStyle.bodySm, tone: HTextTone.secondary),
        ],
      ),
    );
  }
}
