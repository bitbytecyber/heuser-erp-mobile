import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:intl/intl.dart';

/// One piece of homework on a flat card row: the subject's code on a
/// `brandSoft` tile, the title, the class and deadline, and on the right how
/// many hand-ins wait for marks (in the figure face). Above 1.3× text the
/// tile drops so nothing truncates.
class HomeworkRow extends StatelessWidget {
  /// Creates the row.
  const HomeworkRow({required this.homework, required this.onTap, super.key});

  /// The homework.
  final TeacherHomework homework;

  /// Opens it.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.homework;
    final c = context.h.colors;
    final h = homework;
    final due = h.due?.toLocal();
    final big = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final counts = [
      if (h.students != null)
        t.handedIn(n: h.handedIn ?? 0, total: h.students!),
      if ((h.graded ?? 0) > 0) t.marked(n: h.graded!),
    ].join(' · ');
    return HPressable(
      onPressed: onTap,
      pressedScale: 1,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!big) ...[
              DecoratedBox(
                decoration: BoxDecoration(
                  color: c.brandSoft,
                  borderRadius: BorderRadius.circular(HRadius.sm),
                ),
                child: SizedBox.square(
                  dimension: HSpace.x10,
                  child: Center(
                    child: HText(
                      h.code,
                      style: HTextStyle.labelMd,
                      color: c.brandStrong,
                    ),
                  ),
                ),
              ),
              HSpace.hgap3,
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(h.title, style: HTextStyle.titleSm),
                  HText(
                    [
                      classLabel(h.groupName),
                      if (due != null)
                        t.dueOn(date: DateFormat('EEE d MMM').format(due))
                      else
                        t.noDue,
                    ].join(' · '),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                  if (counts.isNotEmpty)
                    HText(
                      counts,
                      style: HTextStyle.bodySm,
                      tone: HTextTone.tertiary,
                      tabular: true,
                    ),
                ],
              ),
            ),
            if (h.toMark > 0) ...[
              HSpace.hgap3,
              HText(
                t.toMark(n: h.toMark),
                style: HTextStyle.figure,
                weight: FontWeight.w700,
                tone: HTextTone.brand,
                tabular: true,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
