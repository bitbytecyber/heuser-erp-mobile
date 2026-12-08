import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/band_parts.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/brand_band.dart';

/// A piece of homework's band: subject and teacher, the title, the mark as
/// the big figure once it is in, and a strip with where it stands and what
/// it is out of. [item] `null` draws [caption] alone.
class HomeworkDetailBand extends StatelessWidget {
  /// Creates the band.
  const HomeworkDetailBand({
    required this.caption,
    required this.now,
    this.item,
    super.key,
  });

  /// Shown until the piece loads (the title from the list).
  final String caption;

  /// The piece.
  final HomeworkItem? item;

  /// The clock the deadline is read against.
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.student.homework;
    final c = context.h.colors;
    final i = item;
    if (i == null) {
      return BrandBand(
        child: BandTitleRow(title: caption, backLabel: h.back),
      );
    }
    final got = i.marksObtained;
    final max = i.maxMarks;
    final marked = i.status == HomeworkStatus.graded;
    final due = i.due;
    final facts = [
      if (max != null && !(marked && got != null)) h.outOf(max: max),
      if (marked && i.handedInAt != null)
        h.handedInOn(when: whenLabel(i.handedInAt!, now, t)),
      if (i.assignedDate case final d?)
        h.setOn(date: isoDateLabel(d, 'EEE d MMM')),
    ].join(' · ');
    final standing = isOverdue(i, now)
        ? h.wasDue(when: whenLabel(due!, now, t))
        : isToDo(i)
        ? (due == null ? h.noDeadline : h.dueOn(when: whenLabel(due, now, t)))
        : itemWhen(i, now, t);
    return BrandBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BandTitleRow(
            title: [i.subject, ?i.teacher].join(' · '),
            backLabel: h.back,
          ),
          HSpace.gap2,
          HText(i.title, style: HTextStyle.headlineMd, color: c.onBrandFill),
          if (marked && got != null && max != null) ...[
            HSpace.gap2,
            Semantics(
              label: h.scoreSemantics(got: got, max: max),
              excludeSemantics: true,
              child: MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.3,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '$got',
                        style: context.h.type.displayXl.copyWith(
                          color: c.onBrandFill,
                        ),
                      ),
                      TextSpan(
                        text: '/$max',
                        style: context.h.type.displayMd.copyWith(
                          color: c.onBrandFill.withValues(
                            alpha: HOpacity.muted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          HSpace.gap3,
          BandStrip(
            lines: [(standing, true), if (facts.isNotEmpty) (facts, false)],
          ),
        ],
      ),
    );
  }
}
