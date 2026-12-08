import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_step.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// The parent-level steps as a timeline, newest first: what the college did
/// (in the SOP's words), for which subject, when, and under which rule.
/// [limit] trims it for Today, with [onAll] to see every step.
class StepsTimeline extends StatelessWidget {
  /// Creates the timeline.
  const StepsTimeline({required this.steps, this.limit, this.onAll, super.key});

  /// Newest first.
  final List<WardStep> steps;

  /// Show only the first [limit].
  final int? limit;

  /// Opens every step.
  final VoidCallback? onAll;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.today;
    final shown = limit == null ? steps : steps.take(limit!).toList();
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(t.stepsTitle, style: HTextStyle.titleMd),
          HSpace.gap3,
          if (steps.isEmpty)
            HText(t.stepsEmpty, tone: HTextTone.secondary)
          else
            HTimeline(
              entries: [
                for (final s in shown)
                  HTimelineEntry(
                    title: '${s.kindLabel} · ${s.subject ?? t.stepOverall}',
                    timestamp: [
                      isoDateLabel(s.on, 'd MMM yyyy'),
                      if (s.rule.isNotEmpty) s.rule,
                      if (s.status == 'lifted') t.stepLifted,
                      if (s.status == 'recovering') t.stepRecovering,
                    ].join(' · '),
                    subtitle: s.action,
                    tone: s.status == 'lifted' ? HTone.neutral : HTone.warning,
                  ),
              ],
            ),
          if (onAll != null && limit != null && steps.length > limit!) ...[
            HSpace.gap2,
            Align(
              alignment: Alignment.centerLeft,
              child: HButton.ghost(
                label: t.stepsAll,
                size: HButtonSize.sm,
                onPressed: onAll,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
