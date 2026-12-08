import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_labels.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_row.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// The list under the filters: To do split into Overdue / Due this week /
/// Later / No deadline; Handed in and Marked as one card each. An empty
/// tab says so.
class HomeworkSections extends StatelessWidget {
  /// Creates the sections.
  const HomeworkSections({
    required this.list,
    required this.tab,
    required this.course,
    required this.now,
    required this.onOpen,
    super.key,
  });

  /// The list.
  final HomeworkList list;

  /// The tab shown.
  final HomeworkFilter tab;

  /// The subject shown (`null`: all).
  final int? course;

  /// The clock deadlines are read against.
  final DateTime now;

  /// Opens a piece.
  final ValueChanged<HomeworkItem> onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.student.homework;
    final items = visibleHomework(list.items, tab: tab, course: course);
    if (items.isEmpty) {
      final none = list.items.isEmpty;
      return HCard(
        elevation: HCardElevation.flat,
        child: HEmptyState(
          compact: true,
          icon: none ? HIcons.studies : HIcons.checkCircle,
          title: none ? h.emptyTitle : h.emptyTab,
          message: none ? h.emptyBody : h.emptyTabBody,
        ),
      );
    }
    Widget card(String title, List<HomeworkItem> rows) => SectionCard(
      title: title,
      rows: [
        for (final i in rows)
          HomeworkRow(item: i, now: now, onOpen: () => onOpen(i)),
      ],
    );
    final cards = switch (tab) {
      HomeworkFilter.toDo => [
        for (final (g, rows) in groupToDo(items, now))
          card(groupTitle(g, t), rows),
      ],
      HomeworkFilter.handedIn => [card(h.tabHandedIn, items)],
      HomeworkFilter.marked => [card(h.tabMarked, items)],
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, c) in cards.indexed) ...[if (i > 0) HSpace.gap4, c],
      ],
    );
  }
}
