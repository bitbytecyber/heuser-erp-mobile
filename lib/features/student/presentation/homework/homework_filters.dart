import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_labels.dart';

/// Above this text scale the tabs wrap as chips and rows drop the code tile.
const largeTextScale = 1.3;

/// The status tabs (To do · Handed in · Marked) over the subject chips,
/// each chip carrying how many pieces of that subject are still to do.
class HomeworkFilters extends StatelessWidget {
  /// Creates the filters.
  const HomeworkFilters({
    required this.list,
    required this.tab,
    required this.course,
    required this.onTab,
    required this.onSubject,
    super.key,
  });

  /// The list (subjects and counts).
  final HomeworkList list;

  /// The tab shown.
  final HomeworkFilter tab;

  /// The subject shown (`null`: all).
  final int? course;

  /// A tab was picked.
  final ValueChanged<HomeworkFilter> onTab;

  /// A subject was picked (`null`: all).
  final ValueChanged<int?> onSubject;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.student.homework;
    String chip(String name, int n) =>
        n == 0 ? name : h.subjectCount(name: name, n: n);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HSpace.gutter),
          // At large text the three segments cannot fit their words: the
          // tabs wrap as chips instead.
          child: MediaQuery.textScalerOf(context).scale(1) > largeTextScale
              ? Wrap(
                  spacing: HSpace.x2,
                  runSpacing: HSpace.x2,
                  children: [
                    for (final f in HomeworkFilter.values)
                      HChip(
                        tabLabel(f, t),
                        selected: f == tab,
                        onTap: () => onTab(f),
                      ),
                  ],
                )
              : HSegmented<HomeworkFilter>(
                  value: tab,
                  onChanged: onTab,
                  segments: [
                    for (final f in HomeworkFilter.values)
                      HSegment(value: f, label: tabLabel(f, t)),
                  ],
                ),
        ),
        if (list.subjects.length > 1) ...[
          HSpace.gap3,
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: HSpace.gutter),
            child: Row(
              children: [
                HChip(
                  chip(h.allSubjects, toDoCount(list.items)),
                  selected: course == null,
                  onTap: () => onSubject(null),
                ),
                for (final s in list.subjects) ...[
                  HSpace.hgap2,
                  HChip(
                    chip(s.name, toDoCount(list.items, course: s.course)),
                    selected: course == s.course,
                    onTap: () => onSubject(s.course),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
