import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/score_row.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/section_card.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_band.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_bloc.dart';

/// The scrolling part of the marks sheet: band, notes, the caller's
/// sections, the filter and the students.
class SittingBody extends StatelessWidget {
  /// Creates the body.
  const SittingBody({required this.state, super.key});

  /// The sheet's state.
  final SittingState state;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.marks;
    final bloc = context.read<SittingBloc>();
    final s = state.sitting;
    final pad = EdgeInsets.fromLTRB(
      HSpace.gutter,
      HSpace.x4,
      HSpace.gutter,
      MediaQuery.paddingOf(context).bottom + HSpace.x6,
    );
    final List<Widget> content;
    if (s == null) {
      content = [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            HSpace.gutter,
            MediaQuery.paddingOf(context).top + HSpace.x8,
            HSpace.gutter,
            0,
          ),
          sliver: SliverToBoxAdapter(
            child: state.loadFailure == null
                ? HSkeleton(
                    enabled: true,
                    child: Column(
                      children: [
                        for (var i = 0; i < 6; i++)
                          ScoreRow(
                            candidate: Candidate(
                              student: i,
                              groupId: 0,
                              fullName: 'Student name',
                              stdId: '2026000000',
                            ),
                            entry: null,
                            max: 50,
                            editable: true,
                            selected: false,
                            unsent: false,
                          ),
                      ],
                    ),
                  )
                : HCard(
                    elevation: HCardElevation.flat,
                    child: HEmptyState(
                      compact: true,
                      icon: HIcons.warning,
                      tone: HTone.warning,
                      title: t.sittingLoadFailed,
                      message: failureMessage(state.loadFailure!, tr),
                      actionLabel: tr.common.retry,
                      onAction: () => bloc.add(const SittingEvent.refreshed()),
                    ),
                  ),
          ),
        ),
      ];
    } else {
      final mine = [
        for (final g in s.sections)
          if (g.mine) g,
      ];
      final rows = state.shown;
      final mineRows = [
        for (final c in s.candidates)
          if (mine.any((g) => g.id == c.groupId)) c,
      ];
      final marked = mineRows.where((c) {
        final e = state.entryFor(c);
        return e != null && (e.state != Score.sat || e.text.isNotEmpty);
      }).length;
      final note = !isLive(s)
          ? t.cancelled(
              reason: s.cancelReason.isEmpty ? '' : ': ${s.cancelReason}',
            )
          : mine.isEmpty
          ? t.notYours
          : t.rules;
      content = [
        SliverToBoxAdapter(
          child: SittingBand(
            sitting: s,
            marked: marked,
            total: mine.isEmpty ? s.candidates.length : mineRows.length,
            backLabel: tr.common.back,
          ),
        ),
        SliverPadding(
          padding: pad,
          sliver: SliverList.list(
            children: [
              HText(note, style: HTextStyle.bodySm, tone: HTextTone.secondary),
              HSpace.gap3,
              for (final g in mine) ...[
                SheetSectionCard(section: g, state: state),
                HSpace.gap3,
              ],
              Wrap(
                spacing: HSpace.x2,
                runSpacing: HSpace.x2,
                children: [
                  if (mine.length > 1) ...[
                    HChip(
                      t.allSections,
                      selected: state.section == null,
                      onTap: () =>
                          bloc.add(const SittingEvent.sectionShown(null)),
                    ),
                    for (final g in mine)
                      HChip(
                        classLabel(g.name),
                        selected: state.section == g.id,
                        onTap: () => bloc.add(SittingEvent.sectionShown(g.id)),
                      ),
                  ],
                  HChip(
                    t.onlyLeft,
                    selected: state.onlyLeft,
                    onTap: () => bloc.add(const SittingEvent.onlyLeftToggled()),
                  ),
                ],
              ),
              HSpace.gap3,
              for (final c in rows)
                ScoreRow(
                  key: ValueKey(c.student),
                  candidate: c,
                  entry: state.entryFor(c),
                  max: s.maxMarks,
                  editable: canEnter(c, s),
                  selected: state.cursor == c.student,
                  unsent: state.changes.any((x) => x.student == c.student),
                  refused: state.refusedStudent == c.student,
                  onTap: () => bloc.add(SittingEvent.picked(c.student)),
                ),
            ],
          ),
        ),
      ];
    }
    return ColoredBox(
      color: context.h.colors.surface,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          HSliverRefresh(
            onRefresh: () async => bloc.add(const SittingEvent.refreshed()),
            semanticsLabel: tr.common.loading,
          ),
          ...content,
        ],
      ),
    );
  }
}
