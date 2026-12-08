import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/domain/discipline_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/discipline/discipline_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/discipline/discipline_rows.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Discipline: the public records on the student's file (web
/// `/student/discipline`), newest first, with how many are open and the
/// demerit points. Read-only; a row opens the record. Reads
/// [DisciplineBloc].
class DisciplinePage extends StatelessWidget {
  /// Creates the page.
  const DisciplinePage({this.onOpen, super.key});

  /// Opens a record.
  final ValueChanged<DisciplineRecord>? onOpen;

  static const _placeholder = StudentDiscipline(
    count: 3,
    items: [
      DisciplineRecord(
        id: '1',
        incidentDate: '2026-11-28',
        category: 'behavior',
        description: 'A short line about what happened, two lines long.',
      ),
      DisciplineRecord(
        id: '2',
        incidentDate: '2026-11-15',
        category: 'attendance',
        description: 'A short line about what happened, two lines long.',
      ),
      DisciplineRecord(
        id: '3',
        incidentDate: '2026-10-24',
        category: 'dress_code',
        description: 'A short line about what happened.',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<DisciplineBloc>();
    return BlocListener<DisciplineBloc, DisciplineState>(
      listenWhen: (a, b) =>
          a is DisciplineReady &&
          a.refreshing &&
          b is DisciplineReady &&
          b.failure != null,
      listener: (context, _) => HToast.error(context, t.student.refreshFailed),
      child: BlocBuilder<DisciplineBloc, DisciplineState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.student.discipline.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const DisciplineEvent.refreshed());
            await bloc.stream
                .firstWhere((s) => s is! DisciplineReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            DisciplineLoading() => [
              HSkeleton(enabled: true, child: _body(context, _placeholder)),
            ],
            DisciplineFailed(:final failure) => [_failed(context, failure)],
            DisciplineRestricted(:final restriction) => [
              RestrictionView(restriction: restriction),
            ],
            DisciplineReady(:final discipline) => [_body(context, discipline)],
          },
        ),
      ),
    );
  }

  Widget _failed(BuildContext context, Failure failure) {
    final t = Translations.of(context);
    final off = failure is ModuleDisabled;
    return HCard(
      elevation: HCardElevation.flat,
      child: HEmptyState(
        compact: true,
        icon: off ? HIcons.lock : HIcons.warning,
        tone: off ? HTone.neutral : HTone.warning,
        title: off
            ? t.student.discipline.offTitle
            : t.student.discipline.loadFailedTitle,
        message: off
            ? t.student.discipline.offMessage
            : failureMessage(failure, t),
        actionLabel: off ? null : t.common.retry,
        onAction: off
            ? null
            : () => context.read<DisciplineBloc>().add(
                const DisciplineEvent.refreshed(),
              ),
      ),
    );
  }

  Widget _body(BuildContext context, StudentDiscipline d) {
    final t = Translations.of(context).student.discipline;
    if (d.items.isEmpty) {
      return HCard(
        elevation: HCardElevation.flat,
        child: HEmptyState(
          compact: true,
          icon: HIcons.checkCircle,
          tone: HTone.success,
          title: t.emptyTitle,
          message: t.emptyMessage,
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(t.intro, tone: HTextTone.secondary),
        HSpace.gap3,
        DisciplineSummaryCard(summary: disciplineSummary(d.items)),
        HSpace.gap4,
        SectionCard(
          title: t.recordsTitle,
          rows: [
            for (final r in d.items)
              DisciplineRowView(
                record: r,
                onOpen: onOpen == null
                    ? null
                    : () {
                        unawaited(HHaptics.selection());
                        onOpen!(r);
                      },
              ),
          ],
        ),
        HSpace.gap2,
        HText(
          t.pointsNote,
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
      ],
    );
  }
}
