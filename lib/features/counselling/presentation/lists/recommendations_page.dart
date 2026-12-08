import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Recommendations still open, then decided.
typedef RecommendationBoard = ({
  RecommendationList open,
  RecommendationList decided,
});

/// Recommendations of probation or suspension: a counsellor's own (the
/// Head of Academics and the Dean: everyone's), open first, then decided
/// with the decision and, when declined, why. The Head of Academics may
/// decline an open one with a reason ([onDecline]). Reads
/// `ReadCubit<RecommendationBoard>`.
class RecommendationsPage extends StatelessWidget {
  /// Creates the page.
  const RecommendationsPage({required this.onDecline, super.key});

  /// Declines one with a reason; resolves when done.
  final Future<void> Function(Recommendation r, String note) onDecline;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.counselling;
    return ReadPage<RecommendationBoard>(
      title: t.recommendationsTitle,
      failedTitle: t.recommendationsFailed,
      placeholder: (
        open: const RecommendationList(
          recommendations: [
            Recommendation(
              id: 0,
              studentName: 'Student name',
              reason: 'Reason',
            ),
          ],
        ),
        decided: const RecommendationList(),
      ),
      builder: (context, b) {
        Widget row(Recommendation r, {required bool decide}) => WorkRow(
          title: r.studentName,
          line: '${t.wants[r.wants] ?? r.wantsLabel} · ${r.reason}',
          detail: [
            if (r.by != null)
              t.byOn(name: r.by!, date: isoDateLabel(r.at, 'd MMM')),
            if (r.declineNote.isNotEmpty)
              t.declinedBecause(reason: r.declineNote),
          ].join(' · '),
          pill: (
            label: t.outcome[r.outcome] ?? r.outcomeLabel,
            tone: switch (r.outcome) {
              'open' => HTone.warning,
              'acted' => HTone.success,
              _ => HTone.neutral,
            },
          ),
          onTap: decide && r.isOpen
              ? () => unawaited(_decline(context, r))
              : null,
        );
        return [
          SectionCard(
            title: t.openRecommendations,
            empty: t.noOpenRecommendations,
            rows: [
              for (final r in b.open.recommendations)
                row(r, decide: b.open.canDecide),
            ],
          ),
          HSpace.gap4,
          SectionCard(
            title: t.decided,
            empty: t.noDecided,
            rows: [
              for (final r in b.decided.recommendations) row(r, decide: false),
            ],
          ),
        ];
      },
    );
  }

  Future<void> _decline(BuildContext context, Recommendation r) async {
    final t = Translations.of(context).counselling;
    final note = await TextPromptSheet.show(
      context,
      title: t.declineTitle(name: r.studentName),
      label: t.declineReason,
      hint: t.declineHint,
      send: t.decline,
      requiredMessage: t.declineRequired,
    );
    if (note != null) await onDecline(r, note);
  }
}
