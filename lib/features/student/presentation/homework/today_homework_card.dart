import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_row.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Today's homework card: the most urgent pieces still to hand in and a way
/// to all homework. Nothing until the list has loaded (or under a
/// Restriction, which Today shows on its own). Reads [HomeworkBloc].
class TodayHomeworkCard extends StatelessWidget {
  /// Creates the card.
  const TodayHomeworkCard({
    required this.onAll,
    required this.onOpen,
    this.clock,
    super.key,
  });

  /// Opens the Homework page.
  final VoidCallback onAll;

  /// Opens a piece.
  final ValueChanged<HomeworkItem> onOpen;

  /// The clock (tests).
  final DateTime Function()? clock;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeworkBloc>().state;
    if (state is! HomeworkReady) return const SizedBox.shrink();
    final t = Translations.of(context).student.homework;
    final now = (clock ?? DateTime.now)();
    final items = state.list.items;
    final urgent = mostUrgent(items);
    final more = toDoCount(items) - urgent.length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HSpace.gutter,
        HSpace.x4,
        HSpace.gutter,
        0,
      ),
      child: SectionCard(
        title: t.todayTitle,
        lead: urgent.isEmpty
            ? HText(t.todayNothing, tone: HTextTone.secondary)
            : null,
        rows: [
          for (final i in urgent)
            HomeworkRow(item: i, now: now, onOpen: () => onOpen(i)),
          HListTile(
            title: more > 0 ? t.todayMore(n: more) : t.todayAll,
            icon: HIcons.studies,
            onTap: onAll,
          ),
        ],
      ),
    );
  }
}
