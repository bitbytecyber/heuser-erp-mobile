import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/records/title_pill.dart';

/// A decision the student may still appeal: what it is, to whom and by
/// when, and "Appeal this".
class AppealableRow extends StatelessWidget {
  /// Creates the row.
  const AppealableRow({
    required this.item,
    required this.busy,
    required this.onAppeal,
    super.key,
  });

  /// The decision.
  final Appealable item;

  /// Its appeal is being filed.
  final bool busy;

  /// Opens the appeal sheet.
  final VoidCallback onAppeal;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.appeals;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HText(item.label, style: HTextStyle.titleSm),
          HText(
            t.appealBy(
              authority: item.authorityLabel,
              date: isoDateLabel(item.filingDeadline, 'EEE d MMM'),
            ),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (!item.inTime) ...[
            HSpace.gap1,
            HText(
              t.outOfTime,
              style: HTextStyle.bodySm,
              tone: HTextTone.danger,
            ),
          ],
          HSpace.gap2,
          HButton.tonal(
            label: t.appealThis,
            size: HButtonSize.sm,
            loading: busy,
            onPressed: busy ? null : onAppeal,
          ),
        ],
      ),
    );
  }
}

/// An appeal on file: what it is against, the status, where it went and
/// when it is decided, and the grounds as written.
class AppealView extends StatelessWidget {
  /// Creates the row.
  const AppealView({required this.appeal, super.key});

  /// The appeal.
  final AppealRow appeal;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.appeals;
    final a = appeal;
    final (label, tone) = switch (a.status) {
      AppealStatus.open => (t.status.open, HTone.info),
      AppealStatus.outOfTime => (t.status.outOfTime, HTone.neutral),
      AppealStatus.allowed => (t.status.allowed, HTone.success),
      AppealStatus.allowedInPart => (t.status.allowedInPart, HTone.info),
      AppealStatus.dismissed => (t.status.dismissed, HTone.neutral),
      AppealStatus.unknown => (a.statusLabel, HTone.neutral),
    };
    final filed = isoDateLabel(a.filedAt, 'd MMM yyyy');
    final meta = [
      if (a.filedVia == 'office')
        t.filedByOffice(date: filed)
      else
        t.filed(date: filed),
      t.toAuthority(authority: a.authorityLabel),
      if (a.status == AppealStatus.open && a.decisionDue != null)
        t.decisionBy(date: isoDateLabel(a.decisionDue, 'EEE d MMM')),
      if (a.status != AppealStatus.open && a.decidedAt != null)
        t.decided(date: isoDateLabel(a.decidedAt, 'd MMM yyyy')),
    ];
    final c = context.h.colors;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TitlePill(
            title: a.consequence,
            pill: HStatusPill(label, tone: tone),
          ),
          for (final m in meta)
            HText(m, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          if (a.grounds.isNotEmpty) ...[
            HSpace.gap2,
            DecoratedBox(
              decoration: BoxDecoration(
                color: c.surfaceAlt,
                borderRadius: HRadius.smAll,
              ),
              child: Padding(
                padding: const EdgeInsets.all(HSpace.x3),
                child: Semantics(label: t.yourGrounds, child: HText(a.grounds)),
              ),
            ),
          ],
          if (a.status != AppealStatus.open) ...[
            HSpace.gap2,
            HText(
              t.outcomeSent,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          ],
        ],
      ),
    );
  }
}
