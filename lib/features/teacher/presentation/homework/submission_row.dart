import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:intl/intl.dart';

/// One student's hand-in: name and ID, when it came in (late in danger),
/// and the mark on the right once given.
class SubmissionRow extends StatelessWidget {
  /// Creates the row.
  const SubmissionRow({
    required this.submission,
    required this.max,
    required this.onTap,
    super.key,
  });

  /// The hand-in.
  final Submission submission;

  /// Out of, or `null`.
  final int? max;

  /// Opens the grade sheet; `null` reads only.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.homework;
    final s = submission;
    final at = s.submittedAt == null
        ? null
        : DateTime.tryParse(s.submittedAt!)?.toLocal();
    final mark = s.marksObtained == null
        ? (s.feedback.isNotEmpty ? t.feedbackOnly : null)
        : max == null
        ? '${s.marksObtained}'
        : t.markOf(marks: s.marksObtained!, max: max!);
    final row = Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(s.name, style: HTextStyle.titleSm),
                Wrap(
                  spacing: HSpace.x2,
                  children: [
                    HText(
                      s.stdId,
                      style: HTextStyle.bodySm,
                      tone: HTextTone.tertiary,
                      tabular: true,
                    ),
                    if (at != null)
                      HText(
                        t.submittedAt(
                          date: DateFormat('EEE d MMM, HH:mm').format(at),
                        ),
                        style: HTextStyle.bodySm,
                        tone: HTextTone.secondary,
                      ),
                    if (s.status == 'late')
                      HText(
                        t.late,
                        style: HTextStyle.bodySm,
                        tone: HTextTone.danger,
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (mark != null) ...[
            HSpace.hgap3,
            HText(
              mark,
              style: HTextStyle.figure,
              weight: FontWeight.w700,
              tabular: true,
            ),
          ],
          if (onTap != null) ...[
            HSpace.hgap2,
            const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
          ],
        ],
      ),
    );
    return onTap == null
        ? row
        : HPressable(onPressed: onTap, pressedScale: 1, builder: (_, _) => row);
  }
}
