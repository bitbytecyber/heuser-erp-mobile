import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/band_parts.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/brand_band.dart';

/// The Homework page's scoreboard: back and title, the one big figure (how
/// many pieces are left to hand in) and a deeper strip with the overdue
/// count and the next deadline. [summary] `null` draws the title alone (a
/// failure, a Restriction).
class HomeworkBand extends StatelessWidget {
  /// Creates the band.
  const HomeworkBand({required this.now, this.summary, super.key});

  /// What is left; `null` hides the figure.
  final HomeworkSummary? summary;

  /// The clock the deadlines are read against.
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.student.homework;
    final s = summary;
    final next = s?.next;
    final lines = s == null
        ? const <(String, bool)>[]
        : [
            if (s.overdue > 0) (h.overdue(n: s.overdue), true),
            if (next != null) ...[
              (h.nextDue(title: next.title), s.overdue == 0),
              (
                h.nextDueWhen(
                  subject: next.subject,
                  when: whenLabel(next.due!, now, t),
                ),
                false,
              ),
            ] else if (s.toDo == 0)
              (h.nothingNext, false),
          ];
    return BrandBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BandTitleRow(title: h.title, backLabel: h.back),
          if (s != null) ...[HSpace.gap2, _Figure(count: s.toDo)],
          if (lines.isNotEmpty) ...[HSpace.gap3, BandStrip(lines: lines)],
        ],
      ),
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) {
    final h = Translations.of(context).student.homework;
    final c = context.h.colors;
    final label = count == 0 ? h.allDone : h.toHandIn(n: count);
    return Semantics(
      label: count == 0 ? label : '$count $label',
      excludeSemantics: true,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.end,
        spacing: HSpace.x3,
        children: [
          if (count > 0)
            MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.3,
              child: HText(
                '$count',
                style: HTextStyle.displayXl,
                color: c.onBrandFill,
                tabular: true,
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(bottom: HSpace.x3),
            child: HText(
              label,
              style: count == 0 ? HTextStyle.headlineMd : HTextStyle.titleLg,
              color: c.onBrandFill,
            ),
          ),
        ],
      ),
    );
  }
}
