import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/step_notices.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/mark_row.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/mark_style.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "Every class": the subject's marks newest first, filtered to all, missed,
/// late or excused, the first twenty shown until "Show all".
class SubjectMarks extends StatefulWidget {
  /// Creates the card.
  const SubjectMarks({required this.history, required this.onLeave, super.key});

  /// The subject's year.
  final SubjectHistory history;

  /// Opens Leave (from a mark excused by leave).
  final VoidCallback onLeave;

  @override
  State<SubjectMarks> createState() => _SubjectMarksState();
}

class _SubjectMarksState extends State<SubjectMarks> {
  static const _page = 20;
  MarkFilter _filter = MarkFilter.all;
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final counts = filterCounts(widget.history);
    final rows = marksFor(widget.history, _filter);
    final shown = _all ? rows : rows.take(_page).toList();
    String label(MarkFilter f) => switch (f) {
      MarkFilter.all => t.filter.all,
      MarkFilter.missed => t.filter.missed,
      MarkFilter.late => t.filter.late,
      MarkFilter.excused => t.filter.excused,
    };
    return SectionCard(
      title: t.everyClass,
      lead: Wrap(
        spacing: HSpace.x2,
        runSpacing: HSpace.x2,
        children: [
          for (final f in MarkFilter.values)
            // An empty filter is noise, unless it is the one chosen.
            if (f == MarkFilter.all || f == _filter || counts[f]! > 0)
              HChip(
                t.filterCount(label: label(f), n: '${counts[f]}'),
                selected: _filter == f,
                onTap: () => setState(() {
                  _filter = f;
                  _all = false;
                }),
              ),
        ],
      ),
      empty: t.noMarks,
      rows: [
        for (final c in shown)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HSpace.x3),
            child: _row(c),
          ),
        if (!_all && rows.length > _page)
          Padding(
            padding: const EdgeInsets.all(HSpace.x2),
            child: HButton.ghost(
              label: t.showAll(n: '${rows.length}'),
              onPressed: () => setState(() => _all = true),
            ),
          ),
      ],
    );
  }

  Widget _row(SubjectClass c) {
    final kind = markKind(c.state);
    return MarkRow(
      title: isoDateLabel(c.date, 'EEE d MMM'),
      subtitle: [hhmm(c.startsAt), if (c.kind.isNotEmpty) c.kind].join(' · '),
      state: c.state,
      excusedBy: c.excusedBy,
      // Excused is left out by definition; say so only for the others
      // (an open day, a support class).
      notCounted: !c.counted && kind != MarkKind.excused,
      onLeave: widget.onLeave,
    );
  }
}

/// "Steps reached": each ladder step and threshold flag in the subject, with
/// the SOP's action, in the warning tone kept for ladder steps.
class SubjectSteps extends StatelessWidget {
  /// Creates the card.
  const SubjectSteps({required this.steps, super.key});

  /// Steps, oldest first.
  final List<SubjectStep> steps;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    return SectionCard(
      title: t.stepsTitle,
      rows: [
        for (final s in steps.reversed)
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(
                  [s.kindLabel, isoDateLabel(s.on, 'd MMM')].join(' · '),
                  style: HTextStyle.titleSm,
                  tone: HTextTone.warning,
                ),
                if (s.action.isNotEmpty)
                  HText(
                    s.action,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                if (s.rule.isNotEmpty)
                  HText(
                    t.stepRule(rule: s.rule),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.tertiary,
                  ),
                if (s.emails.isNotEmpty) StepNotices(notices: s.emails),
              ],
            ),
          ),
      ],
    );
  }
}
