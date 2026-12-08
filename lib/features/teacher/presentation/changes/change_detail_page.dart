import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/change_request.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/changes/change_labels.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// One request the teacher raised, read-only as on the web: what was
/// asked, where it is, the outcome and when it takes effect, the appeal.
/// Only the student or academics staff withdraw a request. Reads
/// `ReadCubit<ChangeRequest>`.
class ChangeDetailPage extends StatelessWidget {
  /// Creates the page; [summary] is the list's copy.
  const ChangeDetailPage({required this.summary, super.key});

  /// The request as listed.
  final ChangeRequest summary;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.changes;
    String day(String? iso) => isoDateLabel(iso, 'EEE d MMM y');
    return ReadPage<ChangeRequest>(
      title: t.detailTitle,
      failedTitle: t.loadFailed,
      placeholder: summary,
      builder: (context, r) {
        final pill = changePill(r);
        return [
          HKeyValueGroup(
            title: r.studentName,

            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: HStatusPill(pill.label, tone: pill.tone),
              ),
              HKeyValue(label: r.categoryLabel, value: r.what),
              if (r.fromGroup != null && r.toGroup != null)
                HKeyValue(
                  label: r.subject ?? '',
                  value: t.fromTo(from: r.fromGroup!, to: r.toGroup!),
                ),
              HKeyValue(label: t.stage, value: r.stageLabel),
              if (r.gate1Due != null)
                HText(
                  t.gate1Due(date: day(r.gate1Due)),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
              if (r.outcome.isNotEmpty)
                HKeyValue(
                  label: t.outcome,
                  value: [
                    r.outcomeLabel,
                    if (r.rule.isNotEmpty) r.rule,
                  ].join(' · '),
                ),
              if (r.placedGroup != null)
                HKeyValue(label: t.placed, value: r.placedGroup!),
              if (r.effectiveOn != null)
                HKeyValue(label: t.effectiveOn, value: day(r.effectiveOn)),
              if (r.withdrawnAt != null)
                HText(
                  t.withdrawn(date: day(r.withdrawnAt)),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
            ],
          ),
          if (r.reason.isNotEmpty) ...[
            HSpace.gap4,
            HKeyValueGroup(title: t.reason, children: [HText(r.reason)]),
          ],
          if (r.appeal case final a?) ...[
            HSpace.gap4,
            HKeyValueGroup(
              title: t.appeal,
              children: [
                HText(
                  t.appealFiled(
                    date: day(a.filedAt),
                    outcome: a.outcomeLabel.isEmpty
                        ? t.appealPending
                        : a.outcomeLabel,
                  ),
                ),
              ],
            ),
          ],
          HSpace.gap3,
          HText(
            [
              if (r.submittedAt != null) t.raisedOn(date: day(r.submittedAt)),
              if (r.late) t.late,
            ].join(' · '),
            style: HTextStyle.bodySm,
            tone: HTextTone.tertiary,
          ),
        ];
      },
    );
  }
}
