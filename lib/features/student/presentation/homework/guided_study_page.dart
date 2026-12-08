import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/guided_study.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/guided_study_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/guided_study_cards.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';

/// Guided Study (§42) and the Distinction Track (§41): each subject the
/// student is placed in, the weekly class and who takes it, and extension
/// work. Reads [GuidedStudyBloc].
class GuidedStudyPage extends StatelessWidget {
  /// Creates the page.
  const GuidedStudyPage({super.key});

  static const _placeholder = GuidedStudy(
    guided: [
      GuidedPlacement(
        subject: 'Subject',
        since: '2026-01-01',
        stream: GuidedStream(
          name: 'Subject – Teacher Associate',
          weekday: 'Monday',
          startsAt: '14:00:00',
          endsAt: '15:00:00',
          room: 'R100',
          takenBy: 'Teacher name',
        ),
      ),
    ],
    distinction: [
      DistinctionPlacement(
        subject: 'Subject',
        since: '2026-01-01',
        extensionWork: 'Extension work set by the Head of Academics.',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final g = t.student.guided;
    final bloc = context.read<GuidedStudyBloc>();
    return BlocBuilder<GuidedStudyBloc, GuidedStudyState>(
      builder: (context, state) => HLargeTitleScaffold(
        title: g.title,
        refreshLabel: t.common.loading,
        onRefresh: () async {
          bloc.add(const GuidedStudyEvent.refreshed());
          await bloc.stream
              .firstWhere((s) => s is! GuidedStudyReady || !s.refreshing)
              .timeout(
                const Duration(seconds: 15),
                onTimeout: () => bloc.state,
              );
        },
        children: switch (state) {
          GuidedStudyLoading() => [
            const HSkeleton(
              enabled: true,
              child: GuidedStudyBody(study: _placeholder),
            ),
          ],
          GuidedStudyFailed(:final failure) => [
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.warning,
                tone: HTone.warning,
                title: g.loadFailedTitle,
                message: failureMessage(failure, t),
                actionLabel: t.common.retry,
                onAction: () => bloc.add(const GuidedStudyEvent.refreshed()),
              ),
            ),
          ],
          GuidedStudyRestricted(:final restriction) => [
            RestrictionView(restriction: restriction),
          ],
          GuidedStudyReady(:final study) => [GuidedStudyBody(study: study)],
        },
      ),
    );
  }
}
